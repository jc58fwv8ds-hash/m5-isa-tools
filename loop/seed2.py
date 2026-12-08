#!/usr/bin/python3
"""Generation 2 of the isaloop queue, seeded by the supervisor (Muse, main side) on 2026-11-30.

Mechanical expansion along axes generation 1 (seed.py) left open, aimed at completion scope 2 (the instruction
families behind the remaining bottlenecks): more matmul2d shapes and modes, the atomic family beyond add, store
forms and strided loads, a finer register/spill boundary scan, and the immediate-operand encoding of one op
across magnitudes. Same probe schema as seed.py; appends only keys not already in queue.json and never touches
done items. Runtime-layer probes (scope 4) do NOT belong here: this driver compiles and extracts, it never
executes a kernel, so dispatch/sync behaviour needs a different harness (left for the review side).
"""
import json, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from seed import probe, k1, HDR, HDR_T  # noqa: E402

QUEUE = os.path.join(HERE, 'queue.json')
MARGS = 'device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]'


def mm(name, M, N, K, T, D, mode='multiply_accumulate'):
    # verbatim copy of the template inside seed.py's seed() (it is not importable from there)
    return {'name': name, 'src': (
        'kernel void %s(device const %s * xa [[buffer(0)]], device float * out [[buffer(1)]], threadgroup %s * sh [[threadgroup(0)]], ushort lane [[thread_index_in_simdgroup]]) {\n'
        '  tensor<threadgroup %s, dextents<int32_t, 2>, tensor_inline> sB(sh, dextents<int32_t, 2>(%d, %d), array<int32_t, 2>({1, %d}));\n'
        '  auto in = tensor((device %s *) xa, dextents<int32_t, 2>(%d, %d), array<int32_t, 2>({1, %d}));\n'
        '  constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(%d, %d, %d, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::%s);\n'
        '  mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op;\n'
        '  auto a0 = in.template slice<%d, %d>(0, 0); auto b0 = sB.template slice<%d, %d>(0, 0);\n'
        '  auto acc = op.template get_destination_cooperative_tensor<decltype(a0), decltype(b0), %s>();\n'
        '  for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0;\n  op.run(a0, b0, acc);\n'
        '  float s = 0; for (ushort e = 0; e < acc.get_capacity(); e++) s += float(acc[e]); out[lane] = s;\n}') % (
        name, T, T, T, K, N, K, T, K, M, K, M, N, K, mode, K, M, K, N, D)}


def gen2():
    q = []
    # --- matrix shapes and modes beyond generation 1 ---
    for item, M, N, K, T, D in [
        ('mm/m32_n32_k32_half', 32, 32, 32, 'half', 'float'),
        ('mm/m16_n16_k32_half', 16, 16, 32, 'half', 'float'),
        ('mm/m16_n128_k32_half', 16, 128, 32, 'half', 'float'),
        ('mm/m16_n32_k16_half', 16, 32, 16, 'half', 'float'),
        ('mm/m16_n32_k128_half', 16, 32, 128, 'half', 'float'),
        ('mm/m32_n64_k64_half', 32, 64, 64, 'half', 'float'),
        ('mm/m16_n32_k64_int8', 16, 32, 64, 'int8_t', 'int32_t'),
    ]:
        q.append(probe(item, 'matrix', 'instruction',
                       'the matmul2d run differs from 16x32x32 half only where %s differs' % item.split('/')[1],
                       'base: matmul2d 16x32x32 half->float; v1: %dx%dx%d %s->%s' % (M, N, K, T, D),
                       [mm('base', 16, 32, 32, 'half', 'float'), mm('v1', M, N, K, T, D)], header=HDR_T))
    q.append(probe('mm/mode_multiply_bf16', 'matrix', 'instruction', 'multiply vs multiply_accumulate for bf16',
                   'base: 16x32x32 bf16 multiply_accumulate; v1: multiply',
                   [mm('base', 16, 32, 32, 'bfloat', 'float'), mm('v1', 16, 32, 32, 'bfloat', 'float', 'multiply')], header=HDR_T))
    # --- atomics beyond add ---
    aargs = 'device atomic_uint * c [[buffer(1)]], device uint * o [[buffer(0)]], uint t [[thread_position_in_grid]]'
    for name, fn, val in [('max', 'atomic_fetch_max_explicit', '5u'), ('min', 'atomic_fetch_min_explicit', '3u'),
                          ('exchange', 'atomic_exchange_explicit', '7u'), ('and', 'atomic_fetch_and_explicit', '0xF0u'),
                          ('or', 'atomic_fetch_or_explicit', '0x0Fu'), ('xor', 'atomic_fetch_xor_explicit', '0xFFu')]:
        q.append(probe('atomic/' + name, 'memory', 'instruction', 'a device atomic %s' % name,
                        'base: plain store; v1: %s relaxed; v2 (other address)' % fn,
                        [k1('base', 'o[t] = 1u;', aargs),
                         k1('v1', '%s(&c[t & 7], %s, memory_order_relaxed);' % (fn, val), aargs),
                         k1('v2', '%s(&c[(t + 1) & 7], %s, memory_order_relaxed);' % (fn, val), aargs)]))
    tgargs = ('device uint * o [[buffer(0)]], device const uint * a [[buffer(1)]], threadgroup atomic_uint * s [[threadgroup(0)]], '
              'uint t [[thread_position_in_grid]], uint l [[thread_index_in_threadgroup]]')
    tgbody = ('atomic_store_explicit(&s[0], 0u, memory_order_relaxed); threadgroup_barrier(mem_flags::mem_threadgroup); '
              'atomic_fetch_add_explicit(&s[0], a[t], ORDER); threadgroup_barrier(mem_flags::mem_threadgroup); '
              'o[t] = atomic_load_explicit(&s[0], memory_order_relaxed);')
    q.append(probe('atomic/tg_add', 'memory', 'instruction', 'a threadgroup atomic add, and the cost of seq_cst ordering',
                   'base: plain load/store; v1: threadgroup atomic add relaxed; v2: seq_cst',
                   [k1('base', 'o[t] = a[t];', tgargs),
                    k1('v1', tgbody.replace('ORDER', 'memory_order_relaxed'), tgargs),
                    k1('v2', tgbody.replace('ORDER', 'memory_order_seq_cst'), tgargs)]))
    # --- stores and strided loads ---
    f4args = 'device float4 * o [[buffer(0)]], device const float4 * a [[buffer(1)]], uint t [[thread_position_in_grid]]'
    h4args = 'device half4 * o [[buffer(0)]], device const half4 * a [[buffer(1)]], uint t [[thread_position_in_grid]]'
    q.append(probe('mem/store_f4', 'memory', 'instruction', 'a float4 store form',
                   'base: scalar store; v1: float4 store; v2 (other address): float4 store',
                   [k1('base', 'o[t] = a[t];', MARGS), k1('v1', 'o[t] = a[t];', f4args), k1('v2', 'o[t] = a[t + 3];', f4args)]))
    q.append(probe('mem/store_h4', 'memory', 'instruction', 'a half4 store form',
                   'base: scalar store; v1: half4 store; v2 (other address): half4 store',
                   [k1('base', 'o[t] = a[t];', MARGS), k1('v1', 'o[t] = a[t];', h4args), k1('v2', 'o[t] = a[t + 3];', h4args)]))
    q.append(probe('mem/load_strided', 'memory', 'instruction', 'the address arithmetic of strided loads',
                   'base: a[t]; v1: a[t*2]; v2: a[t*4+1]',
                   [k1('base', 'o[t] = a[t];', MARGS), k1('v1', 'o[t] = a[t * 2];', MARGS), k1('v2', 'o[t] = a[t * 4 + 1];', MARGS)]))
    # --- register/spill boundary, finer steps (generation 1: 48 -> stack 0, 56 -> stack 240) ---
    for n in (44, 52, 54, 58, 62):
        body = ('float acc[%d]; for (int j=0;j<%d;j++) acc[j]=a[t+j]; for (int r=0;r<8;r++) for (int j=0;j<%d;j++) '
                'acc[j]=fma(acc[j],acc[(j+1)%%%d],a[t*r+j]); float s=0; for (int j=0;j<%d;j++) s+=acc[j]*j; o[t]=s;') % (n, n, n, n, n)
        q.append(probe('regs/live_%03d' % n, 'registers', 'GPU_METADATA',
                       'the register/stack boundary between 48 and 64 live floats, at %d' % n,
                       'base: 4 live floats; v1: %d' % n,
                       [k1('base', 'float s = a[t]+a[t+1]+a[t+2]+a[t+3]; o[t]=s;', MARGS), k1('v1', body, MARGS)]))
    # --- immediate-operand encoding across magnitudes ---
    iks = [k1('base', 'float x = a[t], y = b[t]; o[t] = x + y;')]
    for i, imm in enumerate(['0.5f', '1.0f', '3.25f', '100.0f', '0.1f', '-2.0f']):
        iks.append(k1('v%d' % (i + 1), 'float x = a[t]; o[t] = x + %s;' % imm))
    q.append(probe('imm/fadd_magnitudes', 'operands', 'instruction',
                   'which float immediates stay inline in the fadd encoding and which become constant loads',
                   'base: register operand; v1..v6: immediates 0.5, 1.0, 3.25, 100.0, 0.1, -2.0', iks))
    # --- control and simd forms ---
    fbase = k1('base', 'float x = a[t], y = b[t]; o[t] = x + y;')
    q.append(probe('ctl/loop_forms', 'control', 'instruction', 'constant-trip vs dynamic-trip loop bodies',
                   'base: straight line; v1: for loop, constant 4 trips; v2: for loop, trip count from data',
                   [dict(fbase),
                    k1('v1', 'float x = a[t]; float s = 0; for (uint i = 0; i < 4u; i++) s += x * float(i); o[t] = s;'),
                    k1('v2', 'float x = a[t], y = b[t]; float s = 0; uint n = as_type<uint>(y) % 9u; for (uint i = 0; i < n; i++) s += x * float(i); o[t] = s;')]))
    q.append(probe('simd/more_forms', 'control', 'instruction', 'simd shuffle-down, broadcast and shuffle-xor forms',
                   'base: o[t] = x; v1: simd_shuffle_down(x, 1); v2: simd_broadcast(x, 0); v3: simd_shuffle_xor(x, 1)',
                   [dict(fbase),
                    k1('v1', 'float x = a[t]; o[t] = simd_shuffle_down(x, ushort(1));'),
                    k1('v2', 'float x = a[t]; o[t] = simd_broadcast(x, ushort(0));'),
                    k1('v3', 'float x = a[t]; o[t] = simd_shuffle_xor(x, ushort(1));')]))
    return q


if __name__ == '__main__':
    q = json.load(open(QUEUE)) if os.path.exists(QUEUE) else []
    have = {p['key'] for p in q}
    new = [p for p in gen2() if p['key'] not in have]
    q += new
    with open(QUEUE + '.part', 'w') as f:
        json.dump(q, f, ensure_ascii=False, indent=1)
    os.replace(QUEUE + '.part', QUEUE)
    print('added %d probes; queue now %d items, %d pending' % (len(new), len(q), sum(1 for p in q if not p.get('done'))))
