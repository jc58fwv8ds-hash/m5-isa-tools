#!/usr/bin/env python3
"""Descriptor neighbours: for each target opcode, its MCInstrDesc fields and the identified opcodes sharing sched_class (and flags/ts_flags).
    descnb.py [OPCODE ...]   (default: production opcodes not confirmed)"""
import csv, json, os, sys, collections
ISA = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
T = {t['opcode']: t for t in json.load(open(os.path.join(ISA, 'opcodes_g17.json')))}
D = json.load(open(os.path.join(ISA, 'prod', 'decoded.json')))
c = collections.Counter(i[1] for L in D.values() for i in L)
desc = {int(r['opcode']): r for r in csv.DictReader(open(os.path.join(ISA, 'agxdis', 'apple-derived', 'agx3_desc.tsv')), delimiter='\t')}
SPACE = {'5': 'device load', '6': 'device store', '9': 'tg load', 'a': 'tg store', 'd': 'stack load', 'e': 'stack store'}
def kind(r):
    f = int(r['flags'], 16); ts = r['ts_flags']; k = []
    if f & 0x80000: k.append('LOAD')
    if f & 0x100000: k.append('STORE')
    sp = ts[-3] if len(ts) > 3 else ''
    if k and sp in SPACE: k.append(SPACE[sp])
    return ' '.join(k)
by = collections.defaultdict(list)
for o, r in desc.items(): by[r['sched_class']].append(o)
targets = [int(x) for x in sys.argv[1:]] or sorted((o for o in c if T.get(o, {}).get('status') != 'confirmed'), key=lambda o: -c[o])
for o in targets:
    r = desc.get(o)
    if not r: print(o, 'no descriptor'); continue
    same = [x for x in by[r['sched_class']] if x != o and x in T]
    exact = [x for x in same if desc[x]['flags'] == r['flags'] and desc[x]['ts_flags'] == r['ts_flags']]
    print('%5d x%-4d ops%s defs%s sc%s %s %s %s' % (o, c[o], r['num_operands'], r['num_defs'], r['sched_class'], r['flags'], r['ts_flags'], kind(r)))
    for x in (exact or same)[:5]:
        print('        %s %5d [%s] %s' % ('=' if x in exact else '~', x, T[x]['status'][0], T[x]['meaning'][:80]))
