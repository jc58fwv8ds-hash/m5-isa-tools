#!/usr/bin/env python3
"""Scope 1 (production layer): every pipeline the production run compiled (prod/archives, from
APPLLAMA_DUMP_PIPELINES), decoded with agxdis/agxmc; the set of opcode numbers that appear is the denominator, and
opcodes_g17.json (reviewed) gives the coverage. Writes prod/inventory.json and prod/INVENTORY.md."""
import collections, glob, json, os, subprocess, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__)); ISA = os.path.dirname(HERE)
sys.path.insert(0, ISA)
from agxdump import gpu_slice, sections, regs_stack
table = {t['opcode']: t for t in json.load(open(os.path.join(ISA, 'opcodes_g17.json')))}
per_op = collections.Counter(); per_op_kernels = collections.defaultdict(set); kernels = {}
for f in sorted(glob.glob(os.path.join(HERE, 'archives', '*.bin'))):
    name = os.path.basename(f)[:-4]
    inner = sections(sections(gpu_slice(open(f, 'rb').read()))[('__TEXT', '__compute')])
    text = inner[('__TEXT', '__text')]; regs, stack = regs_stack(inner.get(('__GPU_METADATA', '__compute'), b''))
    with tempfile.NamedTemporaryFile(suffix='.text', delete=False) as t:
        t.write(text); p = t.name
    out = subprocess.run([os.path.join(ISA, 'agxdis', 'agxmc'), p], capture_output=True, text=True).stdout.splitlines(); os.unlink(p)
    ops = [int(l.split()[3]) for l in out if len(l.split()) > 3 and l.split()[2] == 'op']
    fails = sum(1 for l in out if '<fail' in l)
    c = collections.Counter(o for o in ops if o != 14404)
    kernels[name] = {'instrs': sum(c.values()), 'distinct': len(c), 'undecoded': fails, 'regs': regs, 'stack': stack,
                     'labelled_instrs': sum(v for k, v in c.items() if k in table)}
    for k, v in c.items():
        per_op[k] += v; per_op_kernels[k].add(name)
ops = sorted(per_op, key=lambda k: -per_op[k])
conf = {k for k, t in table.items() if t['status'] == 'confirmed'}
inv = {'kernels': kernels, 'opcodes': [{'opcode': k, 'static_count': per_op[k], 'kernels': len(per_op_kernels[k]),
        'status': table[k]['status'] if k in table else 'unknown', 'meaning': table[k]['meaning'] if k in table else ''} for k in ops]}
json.dump(inv, open(os.path.join(HERE, 'inventory.json'), 'w'), indent=1)
tot = sum(per_op.values())
L = ['# 範囲① 本番層の母数（appllama 本番で実際にコンパイルされたパイプライン）', '',
     'パイプライン %d 本、命令（詰め物を除く）%d、読めない箇所 %d。母数 = 現れる命令番号 %d 種。' % (
         len(kernels), tot, sum(k['undecoded'] for k in kernels.values()), len(per_op)),
     '被覆率（番号）: 確定 %d（%.0f%%）、推定を含む %d（%.0f%%）。被覆率（命令の出現数）: 確定 %.0f%%、推定を含む %.0f%%。' % (
         len(conf & set(per_op)), 100 * len(conf & set(per_op)) / len(per_op), len(set(table) & set(per_op)),
         100 * len(set(table) & set(per_op)) / len(per_op), 100 * sum(per_op[k] for k in conf if k in per_op) / tot,
         100 * sum(per_op[k] for k in table if k in per_op) / tot), '',
     '| 命令番号 | 出現数 | カーネル数 | 状態 | 意味 |', '|---|---|---|---|---|']
for o in inv['opcodes']:
    L.append('| %d | %d | %d | %s | %s |' % (o['opcode'], o['static_count'], o['kernels'], {'confirmed': '確定', 'likely': '推定', 'unknown': '未解明'}[o['status']], o['meaning']))
open(os.path.join(HERE, 'INVENTORY.md'), 'w').write('\n'.join(L) + '\n')
print(L[2]); print(L[3])
