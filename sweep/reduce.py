#!/usr/bin/env python3
"""reduce.py DIR: decode every DIR/*.bin (one pipeline each, names in DIR/names.txt) with agxmc, write DIR/ops.json
{opcode: [count, kernels, example kernel]} plus the kernel count, then delete the .bin files."""
import collections, glob, json, os, subprocess, sys, tempfile
ISA = os.path.dirname(os.path.dirname(os.path.abspath(__file__))); sys.path.insert(0, ISA)
from agxdump import gpu_slice, sections
D = sys.argv[1]
names = {}
for l in open(os.path.join(D, 'names.txt')):
    s = l.split(None, 1)
    if len(s) == 2: names[s[0]] = s[1].strip()
cnt = collections.Counter(); kern = collections.Counter(); ex = {}; nk = 0; bad = 0
for f in sorted(glob.glob(os.path.join(D, '*.bin'))):
    i = os.path.basename(f)[:-4]
    try:
        inner = sections(sections(gpu_slice(open(f, 'rb').read()))[('__TEXT', '__compute')])
        text = inner[('__TEXT', '__text')]
    except Exception:
        bad += 1; os.unlink(f); continue
    with tempfile.NamedTemporaryFile(suffix='.text', delete=False) as t: t.write(text); p = t.name
    out = subprocess.run([os.path.join(ISA, 'agxdis', 'agxmc'), p], capture_output=True, text=True).stdout.splitlines(); os.unlink(p)
    c = collections.Counter(int(l.split()[3]) for l in out if len(l.split()) > 3 and l.split()[2] == 'op')
    c.pop(14404, None)
    cnt.update(c); kern.update(c.keys()); nk += 1
    for o in c: ex.setdefault(o, names.get(i, i))
    os.unlink(f)
json.dump({'kernels': nk, 'unreadable': bad, 'ops': {str(o): [cnt[o], kern[o], ex[o]] for o in cnt}}, open(os.path.join(D, 'ops.json'), 'w'))
print(D, 'kernels', nk, 'opcodes', len(cnt), 'unreadable', bad)
