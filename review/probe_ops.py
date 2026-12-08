#!/usr/bin/env python3
"""Decode body_hex of probe records; write review/probe_ops.json {probe/kernel: [opcodes]}"""
import json, glob, os, subprocess, tempfile, sys
ISA = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
out = {}
for f in sorted(glob.glob(os.path.join(ISA, 'probes', '*', 'record.json'))):
    r = json.load(open(f)); pid = r['id'] + ':' + r.get('item', '')
    for k, v in (r.get('kernels') or {}).items():
        h = v.get('body_hex') if isinstance(v, dict) else None
        if not h: continue
        with tempfile.NamedTemporaryFile(suffix='.text', delete=False) as t: t.write(bytes.fromhex(h)); p = t.name
        o = subprocess.run([os.path.join(ISA, 'agxdis', 'agxmc'), p], capture_output=True, text=True).stdout.splitlines(); os.unlink(p)
        out[pid + '/' + k] = [int(l.split()[3]) for l in o if len(l.split()) > 5 and l.split()[2] == 'op']
json.dump(out, open(os.path.join(ISA, 'review', 'probe_ops.json'), 'w'))
print(len(out))
