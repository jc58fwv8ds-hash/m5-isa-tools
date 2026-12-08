#!/usr/bin/env python3
"""Scope 4 Core ML items through rtloop's record format: coreml/op_placement (all op_*, linear_* models) and
coreml/boundary_copy (boundary_* models). One record per item."""
import json, os, subprocess, sys, time
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.dirname(HERE)); import rtloop as R
idx = json.load(open(os.path.join(HERE, 'models', 'index.json')))
def run_set(item, names):
    while R.heavy(): print('yield', R.heavy()); time.sleep(60)
    e0 = R.env(); ver, _ = R.run(['verify']); res = {}
    for n in names:
        p = subprocess.run([os.path.join(HERE, 'cmlplan'), os.path.join(HERE, 'models', n + '.mlpackage'), '50'], capture_output=True, text=True, timeout=300)
        res[n] = json.loads(p.stdout) if p.returncode == 0 else {'error': p.stderr[-500:]}; res[n]['desc'] = idx[n]
    e1 = R.env(); rid = R.next_id(); d = os.path.join(R.REC, rid); os.makedirs(d)
    rec = {'id': rid, 'items': [item], 'args': 'coreml/cmlplan over ' + ','.join(names), 'verify': ver,
           'verified': bool(ver.get('pass')) and not e0['heavy'] and not e1['heavy'], 'result': res, 'env_before': e0, 'env_after': e1}
    json.dump(rec, open(os.path.join(d, 'record.json'), 'w'), indent=1, ensure_ascii=False)
    open(os.path.join(d, 'repro.sh'), 'w').write('#!/bin/sh\ncd %s\n../venv/bin/python build_models.py\nfor m in %s; do ./cmlplan models/$m.mlpackage 50; done\n' % (HERE, ' '.join(names)))
    s4 = json.load(open(R.S4))
    for x in s4:
        if x['item'] == item: x['status'] = '観測済み' if rec['verified'] else '未検証'; x['records'] = sorted(set(x.get('records', []) + [rid])); x.pop('note', None)
    json.dump(s4, open(R.S4, 'w'), indent=1, ensure_ascii=False); print(item, rid, rec['verified'])
run_set('coreml/op_placement', [n for n in idx if not n.startswith('boundary_')])
run_set('coreml/boundary_copy', [n for n in idx if n.startswith('boundary_')])
