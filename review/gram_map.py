#!/usr/bin/env python3
"""For each production opcode not confirmed, the grammar variants that produce it (fewest added opcodes first).
    gram_map.py [-n N] [OPCODE ...]   -> also writes review/gram_map.json"""
import json, os, sys, collections
R = os.path.dirname(os.path.abspath(__file__)); ISA = os.path.dirname(R)
G = json.load(open(os.path.join(R, 'gram.json')))
T = {t['opcode']: t for t in json.load(open(os.path.join(ISA, 'opcodes_g17.json')))}
D = json.load(open(os.path.join(ISA, 'prod', 'decoded.json')))
cnt = collections.Counter(i[1] for L in D.values() for i in L)
KNOWN_NOISE = {13555, 13519, 13546, 13564, 13561, 610, 14982, 612, 11079}
idx = collections.defaultdict(list)
for g, vs in G.items():
    for v, x in vs.items():
        if 'added' not in x: continue
        core = [o for o in x['added'] if o not in KNOWN_NOISE]
        for o in set(x['added']):
            idx[o].append((len(set(core)), g, v, [i for i in x['instrs'] if i[0] == o][:1]))
a = sys.argv[1:]; n = 4
if '-n' in a: k = a.index('-n'); n = int(a[k + 1]); del a[k:k + 2]
targets = [int(x) for x in a] or sorted((o for o in cnt if T.get(o, {}).get('status') != 'confirmed'), key=lambda o: -cnt[o])
out = {}
for o in targets:
    hits = sorted(idx.get(o, []))
    out[o] = hits
    st = T[o]['status'][0] if o in T else '-'
    print('%5d x%-5d %s %s' % (o, cnt[o], st, (T[o]['meaning'][:60] if o in T else '')) + ('  NO HIT' if not hits else ''))
    for h in hits[:n]: print('        [%d] %-14s %-60s %s' % (h[0], h[1], h[2][:60], (h[3][0][2][:50] if h[3] else '')))
json.dump({str(k): v for k, v in out.items()}, open(os.path.join(R, 'gram_map.json'), 'w'))
