#!/usr/bin/env python3
"""Decode GPU binaries built from the current rem5 kernel source (copied here) and compare register count, stack
bytes, stack accesses (615) in total and after the first matrix-unit load (the K loop and what follows)."""
import collections, glob, json, os, subprocess, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__)); ISA = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ISA)
from agxdump import gpu_slice, sections, regs_stack
MXU = {13547, 13226, 11188, 11189, 5691}
def decode(f):
    inner = sections(sections(gpu_slice(open(f, 'rb').read()))[('__TEXT', '__compute')])
    regs, stack = regs_stack(inner.get(('__GPU_METADATA', '__compute'), b''))
    with tempfile.NamedTemporaryFile(suffix='.text', delete=False) as t: t.write(inner[('__TEXT', '__text')]); p = t.name
    out = subprocess.run([os.path.join(ISA, 'agxdis', 'agxmc'), p], capture_output=True, text=True).stdout.splitlines(); os.unlink(p)
    ins = []
    for l in out:
        s = l.split()
        if len(s) > 3 and s[2] == 'op' and int(s[3]) != 14404: ins.append((len(ins), int(s[3])))
    return regs, stack, ins
res = {}
for f in sorted(glob.glob(os.path.join(HERE, 'bin', '*.bin'))):
    name = os.path.basename(f)[:-4]; regs, stack, ins = decode(f)
    c = collections.Counter(o for _, o in ins)
    mx = [p for p, o in ins if o in MXU]
    after = sum(1 for p, o in ins if o == 615 and mx and p > mx[0])
    res[name] = dict(n=len(ins), regs=regs, stack=stack, st=c[615], st_after_mxu=after, mxu=len(mx))
    print(f"{name:34s} n={len(ins):5d} regs={regs} stack={stack} 615={c[615]:4d} after1stMXU={after:4d} mxu={len(mx)}")
json.dump(res, open(os.path.join(HERE, 'cmp.json'), 'w'), indent=1)
