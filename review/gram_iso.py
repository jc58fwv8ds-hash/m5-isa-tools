#!/usr/bin/env python3
"""Compact view: for each target opcode, variants ordered by how isolated it is (count of other added opcodes, noise excluded)."""
import json, os, sys, collections
R = os.path.dirname(os.path.abspath(__file__)); ISA = os.path.dirname(R)
M = json.load(open(os.path.join(R, 'gram_map.json')))
T = {t['opcode']: t for t in json.load(open(os.path.join(ISA, 'opcodes_g17.json')))}
D = json.load(open(os.path.join(ISA, 'prod', 'decoded.json')))
cnt = collections.Counter(i[1] for L in D.values() for i in L)
n = int(sys.argv[1]) if len(sys.argv) > 1 else 5
sel = [int(x) for x in sys.argv[2:]]
for o, hits in M.items():
    o = int(o)
    if not hits or (sel and o not in sel): continue
    print('%d x%d %s' % (o, cnt[o], ('[%s] %s' % (T[o]['status'][0], T[o]['meaning'][:50])) if o in T else ''))
    seen = set()
    for h in hits:
        key = h[2]
        if key in seen: continue
        seen.add(key)
        print('   %d %s: %s | %s' % (h[0], h[1], h[2][:70], h[3][0][2][:40] if h[3] else ''))
        if len(seen) >= n: break
