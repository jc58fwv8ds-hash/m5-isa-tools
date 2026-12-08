#!/usr/bin/env python3
"""Context of an opcode in the production kernels (review tool, 12-06): for OPCODE, the kernels that contain it and,
for the first N occurrences, the neighbouring instructions with operands and the known meaning of each neighbour.
    ctx.py OPCODE [-n N] [-w W] [-k KERNEL_SUBSTR]"""
import argparse, collections, functools, glob, json, os, subprocess, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__)); ISA = os.path.dirname(HERE); sys.path.insert(0, ISA)
from agxdump import gpu_slice, sections
TABLE = {t['opcode']: t for t in json.load(open(os.path.join(ISA, 'opcodes_g17.json')))}
CACHE = os.path.join(HERE, 'decoded.json')

def decode_all():
    if os.path.exists(CACHE) and os.path.getmtime(CACHE) > max(os.path.getmtime(f) for f in glob.glob(os.path.join(HERE, 'archives', '*.bin'))):
        return json.load(open(CACHE))
    res = {}
    for f in sorted(glob.glob(os.path.join(HERE, 'archives', '*.bin'))):
        inner = sections(sections(gpu_slice(open(f, 'rb').read()))[('__TEXT', '__compute')])
        with tempfile.NamedTemporaryFile(suffix='.text', delete=False) as t:
            t.write(inner[('__TEXT', '__text')]); p = t.name
        out = subprocess.run([os.path.join(ISA, 'agxdis', 'agxmc'), p], capture_output=True, text=True).stdout.splitlines(); os.unlink(p)
        L = []
        for l in out:
            s = l.split()
            if len(s) >= 6 and s[2] == 'op' and s[3] != '14404':
                L.append([int(s[0].rstrip(':'), 16), int(s[3]), int(s[5]), ' '.join(s[6:])])
        res[os.path.basename(f)[:-4]] = L
    json.dump(res, open(CACHE, 'w'))
    return res

def name(op):
    t = TABLE.get(op)
    return ('%s%s' % ('' if t['status'] == 'confirmed' else '~', t['meaning'][:50])) if t else '?'

if __name__ == '__main__':
    ap = argparse.ArgumentParser(); ap.add_argument('op', type=int); ap.add_argument('-n', type=int, default=4)
    ap.add_argument('-w', type=int, default=4); ap.add_argument('-k', default='')
    a = ap.parse_args()
    D = decode_all()
    ks = sorted(((sum(1 for i in L if i[1] == a.op), k) for k, L in D.items() if a.k in k), reverse=True)
    ks = [(c, k) for c, k in ks if c]
    print('opcode %d (%s): %d kernels, %d occurrences' % (a.op, name(a.op), len(ks), sum(c for c, _ in ks)))
    print('  top kernels:', ', '.join('%s:%d' % (k, c) for c, k in ks[:8]))
    ops_seen = collections.Counter()
    for _, k in ks:
        for i in D[k]:
            if i[1] == a.op: ops_seen[len(i[3].split())] += 1
    print('  operand counts:', dict(ops_seen))
    shown = 0
    for c, k in ks:
        L = D[k]
        for j, i in enumerate(L):
            if i[1] != a.op: continue
            print('--- %s @%x' % (k, i[0]))
            for x in L[max(0, j - a.w): j + a.w + 1]:
                print('  %s %5d len%-2d %-40s %s' % ('>>' if x is i else '  ', x[1], x[2], x[3][:40], name(x[1])))
            shown += 1
            if shown >= a.n: break
        if shown >= a.n: break
