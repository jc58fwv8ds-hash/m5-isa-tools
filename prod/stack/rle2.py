#!/usr/bin/env python3
"""Run-length listing of one GPU binary (agxmc), with meanings: python3 rle2.py file.bin"""
import json, os, subprocess, sys, tempfile
ISA = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))); sys.path.insert(0, ISA)
from agxdump import gpu_slice, sections
T = {t['opcode']: t for t in json.load(open(os.path.join(ISA, 'opcodes_g17.json')))}
inner = sections(sections(gpu_slice(open(sys.argv[1], 'rb').read()))[('__TEXT', '__compute')])
with tempfile.NamedTemporaryFile(suffix='.text', delete=False) as t: t.write(inner[('__TEXT', '__text')]); p = t.name
out = subprocess.run([os.path.join(ISA, 'agxdis', 'agxmc'), p], capture_output=True, text=True).stdout.splitlines(); os.unlink(p)
rows = []
for l in out:
    s = l.split()
    if len(s) > 3 and s[2] == 'op':
        op = int(s[3])
        if op == 14404: continue
        if rows and rows[-1][1] == op: rows[-1][2] += 1; continue
        rows.append([s[0], op, 1, ' '.join(s[4:])[:60]])
for a, op, n, rest in rows:
    t = T.get(op); m = (('' if t['status'] == 'confirmed' else '~') + t['meaning'])[:36] if t else '?'
    print(f"{a:>6s} {op:6d} x{n:<3d} {m:36s} {rest}")
