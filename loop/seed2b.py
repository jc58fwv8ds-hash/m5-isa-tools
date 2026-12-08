#!/usr/bin/python3
"""One corrected probe: generation 2's atomic/tg_add failed to compile because the atomic calls indexed the
threadgroup atomic pointer (&s[0]); the canonical form passes the threadgroup atomic pointer itself.
Supervisor seed, 2026-11-30. Appends only if the key is new."""
import json, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from seed import probe, k1  # noqa: E402

QUEUE = os.path.join(HERE, 'queue.json')
tgargs = ('device uint * o [[buffer(0)]], device const uint * a [[buffer(1)]], threadgroup atomic_uint * s [[threadgroup(0)]], '
          'uint t [[thread_position_in_grid]], uint l [[thread_index_in_threadgroup]]')
body = ('if (l == 0) atomic_store_explicit(s, 0u, memory_order_relaxed); threadgroup_barrier(mem_flags::mem_threadgroup); '
        'atomic_fetch_add_explicit(s, a[t], ORDER); threadgroup_barrier(mem_flags::mem_threadgroup); '
        'o[t] = atomic_load_explicit(s, memory_order_relaxed);')
p = probe('atomic/tg_add2', 'memory', 'instruction', 'a threadgroup atomic add (pointer-direct form), and the cost of seq_cst ordering',
          'base: plain load/store; v1: threadgroup atomic add relaxed; v2: seq_cst',
          [k1('base', 'o[t] = a[t];', tgargs),
           k1('v1', body.replace('ORDER', 'memory_order_relaxed'), tgargs),
           k1('v2', body.replace('ORDER', 'memory_order_seq_cst'), tgargs)])
q = json.load(open(QUEUE))
if p['key'] not in {x['key'] for x in q}:
    q.append(p)
    with open(QUEUE + '.part', 'w') as f:
        json.dump(q, f, ensure_ascii=False, indent=1)
    os.replace(QUEUE + '.part', QUEUE)
    print('added atomic/tg_add2; queue now %d items' % len(q))
else:
    print('already present')
