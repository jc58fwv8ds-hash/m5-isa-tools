#!/usr/bin/python3
"""Third and last form for the threadgroup atomic: declared inside the kernel body (threadgroup atomic_uint acc;),
not as a kernel argument. Both argument forms were rejected by the compiler on 2026-11-30 (records 0114, 0126).
Supervisor seed. Appends only if the key is new."""
import json, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from seed import probe, k1  # noqa: E402

QUEUE = os.path.join(HERE, 'queue.json')
args = ('device uint * o [[buffer(0)]], device const uint * a [[buffer(1)]], '
        'uint t [[thread_position_in_grid]], uint l [[thread_index_in_threadgroup]]')
body = ('threadgroup atomic_uint acc; if (l == 0) atomic_store_explicit(&acc, 0u, memory_order_relaxed); '
        'threadgroup_barrier(mem_flags::mem_threadgroup); atomic_fetch_add_explicit(&acc, a[t], ORDER); '
        'threadgroup_barrier(mem_flags::mem_threadgroup); o[t] = atomic_load_explicit(&acc, memory_order_relaxed);')
p = probe('atomic/tg_add3', 'memory', 'instruction', 'a threadgroup atomic add (in-body declaration), and the cost of seq_cst ordering',
          'base: plain load/store; v1: threadgroup atomic add relaxed; v2: seq_cst',
          [k1('base', 'o[t] = a[t];', args),
           k1('v1', body.replace('ORDER', 'memory_order_relaxed'), args),
           k1('v2', body.replace('ORDER', 'memory_order_seq_cst'), args)])
q = json.load(open(QUEUE))
if p['key'] not in {x['key'] for x in q}:
    q.append(p)
    with open(QUEUE + '.part', 'w') as f:
        json.dump(q, f, ensure_ascii=False, indent=1)
    os.replace(QUEUE + '.part', QUEUE)
    print('added atomic/tg_add3; queue now %d items' % len(q))
else:
    print('already present')
