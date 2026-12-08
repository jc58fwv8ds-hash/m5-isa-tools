#!/usr/bin/env python3
"""rtloop: scope 4 (runtime layer) measurements, one record per experiment (runtime/records/<date>-<nnnn>/).
Each record: the entry check (rtbench verify: the same kernel twice, medians within 5%; else marked unverified),
environment before/after (swap, disk, thermal, GPU statistics, heavy processes), the measurement, a repro script.
Yields to llama-bench and to a busy llama-server; 120 s limit per experiment. Updates loop/scope4.json.
    rtloop.py ITEM [ITEM ...]     (items as in loop/scope4.json, e.g. dispatch/empty_same_encoder)"""
import datetime, glob, json, os, re, subprocess, sys, time
HERE = os.path.dirname(os.path.abspath(__file__)); ISA = os.path.dirname(HERE)
RT = os.path.join(HERE, 'rtbench'); REC = os.path.join(HERE, 'records'); S4 = os.path.join(ISA, 'loop', 'scope4.json')
# item -> rtbench arguments (several items can share one run)
ARGS = {'dispatch/empty_same_encoder': ['dispatch', '2000'], 'dispatch/empty_new_encoder': ['dispatch', '2000'],
        'dispatch/empty_new_cmdbuf': ['dispatch', '2000'], 'dispatch/memory_barrier': ['barrier', '2000'],
        'dispatch/concurrent_overlap': ['overlap', '8'], 'sync/commit_latency': ['commit', '200'],
        'sync/wait_vs_handler': ['commit', '200'], 'sync/shared_event_gpu_cpu': ['event', '200'],
        'driver/first_touch': ['firsttouch', '256'], 'driver/residency_set': ['residency', '64', '16'],
        'driver/pipeline_compile_cache': ['compile'], 'driver/thermal_clock_drift': ['thermal', '60'], 'driver/clock_ramp': ['ramp', '3000']}
def sh(c):
    try: return subprocess.run(c, shell=True, capture_output=True, text=True, timeout=20).stdout.strip()
    except Exception as e: return 'error: %s' % e
def heavy():
    out = []
    if sh('pgrep -x llama-bench'): out.append('llama-bench')
    for l in sh("ps -axo pid=,%cpu=,comm= | grep -E 'llama-(server|cli)'").splitlines():
        p = l.split()
        if len(p) >= 3 and float(p[1]) > 20: out.append('%s %s%%' % (p[2].split('/')[-1], p[1]))
    return out
def env():
    gpu = sh("ioreg -r -c AGXAccelerator -d 1 | grep -o '\"Device Utilization %\"=[0-9]*\\|\"Renderer Utilization %\"=[0-9]*\\|\"In use system memory\"=[0-9]*'")
    return {'time': datetime.datetime.now().isoformat(timespec='seconds'), 'swap': sh('sysctl -n vm.swapusage'),
            'free_gb': int(sh("df -g ~ | tail -1 | awk '{print $4}'") or 0), 'therm': ' '.join(sh('pmset -g therm').split()),
            'gpu': gpu.replace('\n', ' '), 'heavy': heavy(), 'load': sh('sysctl -n vm.loadavg')}
def run(args, limit=120):
    t = time.time()
    try: p = subprocess.run([RT] + args, capture_output=True, text=True, timeout=limit)
    except subprocess.TimeoutExpired: return {'error': 'timeout %ds' % limit}, time.time() - t
    if p.returncode: return {'error': p.stderr[-2000:]}, time.time() - t
    return json.loads(p.stdout.strip().splitlines()[-1]), time.time() - t
def next_id():
    d = datetime.date.today().strftime('%Y%m%d'); n = len(glob.glob(os.path.join(REC, d + '-*'))) + 1
    return '%s-%04d' % (d, n)
def main(items):
    s4 = json.load(open(S4)); by = {x['item']: x for x in s4}
    done = {}
    for it in items:
        a = ARGS.get(it)
        if not a: print(it, 'no rtbench mapping'); continue
        while heavy(): print('yield:', heavy()); time.sleep(60)
        if int(env()['free_gb']) < 25: print('STOP: disk under 25 GB'); sys.exit(1)
        key = ' '.join(a)
        if key not in done:
            e0 = env(); ver, _ = run(['verify']); res, sec = run(a); e1 = env()
            rid = next_id(); d = os.path.join(REC, rid); os.makedirs(d)
            rec = {'id': rid, 'items': [], 'args': a, 'verify': ver, 'verified': bool(ver.get('pass')) and not e0['heavy'] and not e1['heavy'],
                   'result': res, 'sec': round(sec, 2), 'env_before': e0, 'env_after': e1}
            open(os.path.join(d, 'repro.sh'), 'w').write('#!/bin/sh\n# rebuild: clang -O2 -fobjc-arc -framework Foundation -framework Metal %s/rtbench.m -o %s\n%s verify\n%s %s\n' % (HERE, RT, RT, RT, ' '.join(a)))
            done[key] = (rid, d, rec)
        rid, d, rec = done[key]; rec['items'].append(it)
        json.dump(rec, open(os.path.join(d, 'record.json'), 'w'), indent=1, ensure_ascii=False)
        st = '観測済み' if rec['verified'] and 'error' not in rec['result'] else '未検証'
        by[it]['status'] = st; by[it].setdefault('records', []); by[it]['records'] = sorted(set(by[it]['records'] + [rid]))
        print(it, rid, st, json.dumps(rec['result'], ensure_ascii=False)[:300])
    json.dump(s4, open(S4, 'w'), indent=1, ensure_ascii=False)
if __name__ == '__main__': main(sys.argv[1:])
