"""Initial probe queue for isaloop, from the open points of ../README.md (2026-11-30).

Every probe: one ledger item, a base kernel and variants that differ from it in one thing. For instruction probes a
second variant changes only the operands (same operation on other values), to tell opcode bits from operand bits."""

HDR = '#include <metal_stdlib>\nusing namespace metal;\n'
HDR_T = HDR + '#include <metal_tensor>\n#include <MetalPerformancePrimitives/MetalPerformancePrimitives.h>\n'

def k1(name, body, args='device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], uint t [[thread_position_in_grid]]'):
    return {'name': name, 'src': 'kernel void %s(%s) { %s }' % (name, args, body)}

def probe(item, family, target, hypothesis, how, kernels, header=HDR, nxt=()):
    for i, k in enumerate(kernels):
        k['role'] = 'base' if i == 0 else 'variant'
    return {'key': item, 'item': item, 'family': family, 'target': target, 'hypothesis': hypothesis, 'how': how,
            'header': header, 'kernels': kernels, 'next': list(nxt)}

# --- arithmetic / memory / control: (item, float expression of x=a[t], y=b[t]) -----------------------------------
F_OPS = [
    ('fadd', 'x + y', 'y + x*0.5f'), ('fsub', 'x - y', 'y - x*0.5f'), ('fmul', 'x * y', 'y * (x+1.0f)'),
    ('fma', 'fma(x, y, 1.0f)', 'fma(y, x, 2.0f)'), ('fdiv', 'x / y', 'y / (x+1.0f)'), ('sqrt', 'sqrt(x)', 'sqrt(y)'),
    ('rsqrt', 'rsqrt(x)', 'rsqrt(y)'), ('exp', 'exp(x)', 'exp(y)'), ('exp2', 'exp2(x)', 'exp2(y)'), ('log', 'log(x)', 'log(y)'),
    ('fmin', 'min(x, y)', 'min(y, x+1.0f)'), ('fmax', 'max(x, y)', 'max(y, x+1.0f)'), ('fabs', 'fabs(x)', 'fabs(y)'),
    ('floor', 'floor(x)', 'floor(y)'), ('rint', 'rint(x)', 'rint(y)'), ('sin', 'sin(x)', 'sin(y)'),
    ('select_f', 'x < y ? x : y*2.0f', 'y < x ? y : x*2.0f'), ('f_to_h_to_f', 'float(half(x))', 'float(half(y))'),
    ('f_to_i_to_f', 'float(int(x))', 'float(int(y))'), ('f_to_u8_to_f', 'float(uchar(x))', 'float(uchar(y))'),
]
I_OPS = [
    ('iadd', 'u + v', 'v + u*3u'), ('isub', 'u - v', 'v - u*3u'), ('imul', 'u * v', 'v * (u+1u)'), ('imad', 'u * v + 7u', 'v * u + 9u'),
    ('shl', 'u << (v & 31u)', 'v << (u & 31u)'), ('shr', 'u >> (v & 31u)', 'v >> (u & 31u)'), ('and', 'u & v', 'v & (u+1u)'),
    ('or', 'u | v', 'v | (u+1u)'), ('xor', 'u ^ v', 'v ^ (u+1u)'), ('popcount', 'popcount(u)', 'popcount(v)'),
    ('clz', 'clz(u)', 'clz(v)'), ('udiv', 'u / (v|1u)', 'v / (u|1u)'), ('umin', 'min(u, v)', 'min(v, u+1u)'),
    ('extract_byte', '(u >> 8) & 0xFFu', '(v >> 16) & 0xFFu'), ('select_i', 'u < v ? u : v*2u', 'v < u ? v : u*2u'),
]
H_OPS = [('hadd', 'p + q', 'q + p*0.5h'), ('hmul', 'p * q', 'q * (p+1.0h)'), ('hfma', 'fma(p, q, 1.0h)', 'fma(q, p, 2.0h)')]
MEM = [
    ('load_u8', 'device const uchar * a [[buffer(1)]]', 'o[t] = float(a[t]);', 'o[t] = float(a[t+3]);'),
    ('load_u16', 'device const ushort * a [[buffer(1)]]', 'o[t] = float(a[t]);', 'o[t] = float(a[t+3]);'),
    ('load_u64', 'device const ulong * a [[buffer(1)]]', 'o[t] = float(uint(a[t]) ^ uint(a[t] >> 32));', 'o[t] = float(uint(a[t+3]) ^ uint(a[t+3] >> 32));'),
    ('load_f4', 'device const float4 * a [[buffer(1)]]', 'float4 v = a[t]; o[t] = v.x+v.y+v.z+v.w;', 'float4 v = a[t+3]; o[t] = v.x+v.y+v.z+v.w;'),
    ('load_h4', 'device const half4 * a [[buffer(1)]]', 'half4 v = a[t]; o[t] = float(v.x+v.y+v.z+v.w);', 'half4 v = a[t+3]; o[t] = float(v.x+v.y+v.z+v.w);'),
    ('load_constant_table', 'constant float * a [[buffer(1)]]', 'o[t] = a[t & 63];', 'o[t] = a[(t+3) & 63];'),
]

def seed():
    q = []
    base = k1('base', 'float x = a[t], y = b[t]; o[t] = x;')
    for name, e1, e2 in F_OPS:
        q.append(probe('op/' + name, 'arith', 'instruction', '%s adds one instruction (or a short sequence) to the base' % name,
                       'base: o[t] = x; v1: o[t] = %s; v2 (operands only): o[t] = %s' % (e1, e2),
                       [dict(base), k1('v1', 'float x = a[t], y = b[t]; o[t] = %s;' % e1), k1('v2', 'float x = a[t], y = b[t]; o[t] = %s;' % e2)]))
    iargs = 'device uint * o [[buffer(0)]], device const uint * a [[buffer(1)]], device const uint * b [[buffer(2)]], uint t [[thread_position_in_grid]]'
    for name, e1, e2 in I_OPS:
        q.append(probe('op/' + name, 'arith', 'instruction', '%s adds one integer instruction to the base' % name,
                       'base: o[t] = u; v1: o[t] = %s; v2 (operands only): o[t] = %s' % (e1, e2),
                       [k1('base', 'uint u = a[t], v = b[t]; o[t] = u;', iargs), k1('v1', 'uint u = a[t], v = b[t]; o[t] = %s;' % e1, iargs),
                        k1('v2', 'uint u = a[t], v = b[t]; o[t] = %s;' % e2, iargs)]))
    hargs = 'device half * o [[buffer(0)]], device const half * a [[buffer(1)]], device const half * b [[buffer(2)]], uint t [[thread_position_in_grid]]'
    for name, e1, e2 in H_OPS:
        q.append(probe('op/' + name, 'arith', 'instruction', '%s: the half form of the float instruction' % name,
                       'base: o[t] = p; v1: %s; v2: %s' % (e1, e2),
                       [k1('base', 'half p = a[t], q = b[t]; o[t] = p;', hargs), k1('v1', 'half p = a[t], q = b[t]; o[t] = %s;' % e1, hargs),
                        k1('v2', 'half p = a[t], q = b[t]; o[t] = %s;' % e2, hargs)]))
    for name, arg, b1, b2 in MEM:
        args = 'device float * o [[buffer(0)]], %s, uint t [[thread_position_in_grid]]' % arg
        q.append(probe('mem/' + name, 'memory', 'instruction', 'the load form for this type and address space',
                       'base: device float load; v1: %s; v2 (other address): %s' % (b1, b2),
                       [k1('base', 'o[t] = float(t);', 'device float * o [[buffer(0)]], uint t [[thread_position_in_grid]]'),
                        k1('v1', b1, args), k1('v2', b2, args)]))
    tg = 'device float * o [[buffer(0)]], device const float * a [[buffer(1)]], threadgroup float * s [[threadgroup(0)]], uint t [[thread_position_in_grid]], uint l [[thread_index_in_threadgroup]]'
    q.append(probe('sync/threadgroup_barrier', 'control', 'instruction', 'a threadgroup barrier between a threadgroup store and load',
                   'same store/load, without and with threadgroup_barrier; v2 with simdgroup_barrier',
                   [k1('base', 's[l] = a[t]; o[t] = s[l^1];', tg), k1('v1', 's[l] = a[t]; threadgroup_barrier(mem_flags::mem_threadgroup); o[t] = s[l^1];', tg),
                    k1('v2', 's[l] = a[t]; simdgroup_barrier(mem_flags::mem_threadgroup); o[t] = s[l^1];', tg)]))
    q.append(probe('mem/threadgroup_store_load', 'memory', 'instruction', 'threadgroup store and load forms',
                   'base: device only; v1: through threadgroup memory; v2: other offset',
                   [k1('base', 'o[t] = a[t];', tg), k1('v1', 's[l] = a[t]; o[t] = s[l];', tg), k1('v2', 's[l+1] = a[t]; o[t] = s[l+1];', tg)]))
    q.append(probe('simd/shuffle', 'control', 'instruction', 'simd_shuffle and simd_sum forms',
                   'base: o[t] = x; v1: simd_shuffle(x, t^3); v2: simd_sum(x)',
                   [dict(base), k1('v1', 'float x = a[t], y = b[t]; o[t] = simd_shuffle(x, ushort(t^3));'), k1('v2', 'float x = a[t], y = b[t]; o[t] = simd_sum(x);')]))
    q.append(probe('ctl/branch', 'control', 'instruction', 'a data-dependent branch and a loop',
                   'base: o[t] = x; v1: if (x > y) o[t] = x; else o[t] = y*3; v2: loop of b[t] iterations',
                   [dict(base), k1('v1', 'float x = a[t], y = b[t]; if (x > y) o[t] = x; else o[t] = y*3.0f;'),
                    k1('v2', 'float x = a[t], y = b[t]; float s = 0; for (uint i = 0; i < as_type<uint>(y) % 17u; i++) s += x*float(i); o[t] = s;')]))
    q.append(probe('atomic/add', 'memory', 'instruction', 'a device atomic add',
                   'base: store; v1: atomic_fetch_add_explicit relaxed; v2: other address',
                   [k1('base', 'o[t] = 1u;', 'device atomic_uint * c [[buffer(1)]], device uint * o [[buffer(0)]], uint t [[thread_position_in_grid]]'),
                    k1('v1', 'atomic_fetch_add_explicit(&c[t & 7], 1u, memory_order_relaxed);', 'device atomic_uint * c [[buffer(1)]], device uint * o [[buffer(0)]], uint t [[thread_position_in_grid]]'),
                    k1('v2', 'atomic_fetch_add_explicit(&c[(t+1) & 7], 1u, memory_order_relaxed);', 'device atomic_uint * c [[buffer(1)]], device uint * o [[buffer(0)]], uint t [[thread_position_in_grid]]')]))
    # --- metadata fields other than registers and stack ------------------------------------------------------------
    margs = 'device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]'
    for name, v1, v2, how in [
        ('meta/static_threadgroup_memory', 'threadgroup float s[64]; s[t & 63] = a[t]; threadgroup_barrier(mem_flags::mem_threadgroup); o[t] = s[(t+1) & 63];',
         'threadgroup float s[256]; s[t & 255] = a[t]; threadgroup_barrier(mem_flags::mem_threadgroup); o[t] = s[(t+1) & 255];', '64 then 256 floats of static threadgroup memory'),
        ('meta/buffer_count', 'o[t] = a[t] + a[t+1];', None, 'one more buffer argument (v1 reads a second buffer)'),
        ('meta/thread_position_kind', 'o[t] = a[t];', None, 'thread_position_in_threadgroup used as well (v1)'),
    ]:
        ks = [k1('base', 'o[t] = a[t];', margs)]
        if name == 'meta/buffer_count':
            ks.append(k1('v1', 'o[t] = a[t] + c[t];', margs + ', device const float * c [[buffer(2)]]'))
        elif name == 'meta/thread_position_kind':
            ks.append(k1('v1', 'o[t] = a[t] + float(l);', margs + ', uint l [[thread_index_in_threadgroup]]'))
        else:
            ks += [k1('v1', v1, margs), k1('v2', v2, margs)]
        q.append(probe(name, 'metadata', 'GPU_METADATA', 'the property shows up as a metadata word that changes with it', how, ks))
    # --- register allocation and spills ----------------------------------------------------------------------------
    for n in (8, 24, 40, 48, 56, 60, 64, 80, 112, 128):
        body = ('float acc[%d]; for (int j=0;j<%d;j++) acc[j]=a[t+j]; for (int r=0;r<8;r++) for (int j=0;j<%d;j++) '
                'acc[j]=fma(acc[j],acc[(j+1)%%%d],a[t*r+j]); float s=0; for (int j=0;j<%d;j++) s+=acc[j]*j; o[t]=s;') % (n, n, n, n, n)
        q.append(probe('regs/live_%03d' % n, 'registers', 'GPU_METADATA', 'registers grow with %d live floats until the array goes to the stack' % n,
                       'base: 4 live floats; v1: %d' % n,
                       [k1('base', 'float s = a[t]+a[t+1]+a[t+2]+a[t+3]; o[t]=s;', margs), k1('v1', body, margs)]))
    # --- matrix-unit operations ------------------------------------------------------------------------------------
    def mm(name, M, N, K, T, D, mode='multiply_accumulate'):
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
    shapes = [('mm/m16_n32_k32_half', 16, 32, 32, 'half', 'float'), ('mm/m8_n32_k32_half', 8, 32, 32, 'half', 'float'),
              ('mm/m16_n64_k32_half', 16, 64, 32, 'half', 'float'), ('mm/m16_n32_k64_half', 16, 32, 64, 'half', 'float'),
              ('mm/m16_n32_k32_int8', 16, 32, 32, 'int8_t', 'int32_t'), ('mm/m16_n32_k32_bf16', 16, 32, 32, 'bfloat', 'float'),
              ('mm/m16_n32_k32_float', 16, 32, 32, 'float', 'float'), ('mm/m16_n32_k32_half_dhalf', 16, 32, 32, 'half', 'half')]
    for item, M, N, K, T, D in shapes[1:]:
        q.append(probe(item, 'matrix', 'instruction', 'the matmul2d run differs from 16x32x32 half only where %s differs' % item.split('/')[1],
                       'base: matmul2d 16x32x32 half->float; v1: %dx%dx%d %s->%s' % (M, N, K, T, D),
                       [mm('base', 16, 32, 32, 'half', 'float'), mm('v1', M, N, K, T, D)], header=HDR_T))
    q.append(probe('mm/mode_multiply', 'matrix', 'instruction', 'multiply vs multiply_accumulate is one bit or one instruction',
                   'base: 16x32x32 half multiply_accumulate; v1: multiply', [mm('base', 16, 32, 32, 'half', 'float'), mm('v1', 16, 32, 32, 'half', 'float', 'multiply')], header=HDR_T))
    # --- kernel shape ----------------------------------------------------------------------------------------------
    for n in (64, 256, 1024):
        q.append(probe('shape/max_threads_%d' % n, 'shape', 'GPU_METADATA', 'max_total_threads_per_threadgroup(%d) changes metadata and register budget' % n,
                       'base: no attribute; v1: [[max_total_threads_per_threadgroup(%d)]] on the same body' % n,
                       [k1('base', 'o[t] = a[t]*2.0f;', margs),
                        {'name': 'v1', 'src': '[[max_total_threads_per_threadgroup(%d)]] kernel void v1(%s) { o[t] = a[t]*2.0f; }' % (n, margs)}]))
    return q + expand()


# --- B: deterministic expansion (2026-11-30): operation x type x where the second operand lives --------------------
# The operand forms separate the operand fields of an instruction: two varying registers, an immediate, a value
# uniform across the threads (from a constant buffer), a value read from threadgroup memory.
EXP_OPS = {
    'add': ('{a} + {b}', ('float', 'half', 'uint')), 'mul': ('{a} * {b}', ('float', 'half', 'uint')),
    'fma': ('fma({a}, {b}, {a})', ('float', 'half')), 'min': ('min({a}, {b})', ('float', 'half', 'uint')),
    'max': ('max({a}, {b})', ('float', 'half', 'uint')), 'and': ('{a} & {b}', ('uint', 'ushort')),
    'xor': ('{a} ^ {b}', ('uint', 'ushort')), 'shl': ('{a} << ({b} & 15)', ('uint', 'ushort')),
    'sub': ('{a} - {b}', ('float', 'half', 'uint')), 'cmp_select': ('{a} < {b} ? {a} : {b}', ('float', 'half', 'uint')),
}
IMM = {'float': '3.25f', 'half': '3.25h', 'uint': '37u', 'ushort': 'ushort(37)'}

def expand():
    q = []
    for op, (expr, types) in EXP_OPS.items():
        for T in types:
            base_args = 'device %s * o [[buffer(0)]], device const %s * a [[buffer(1)]], device const %s * b [[buffer(2)]], constant %s & u [[buffer(3)]], threadgroup %s * s [[threadgroup(0)]], uint t [[thread_position_in_grid]], uint l [[thread_index_in_threadgroup]]' % (T, T, T, T, T)
            pre = '%s x = a[t], y = b[t]; s[l] = y; threadgroup_barrier(mem_flags::mem_threadgroup); %s z = s[l ^ 1];' % (T, T)
            forms = {'reg': expr.format(a='x', b='y'), 'imm': expr.format(a='x', b=IMM[T]),
                     'uniform': expr.format(a='x', b='u'), 'tgmem': expr.format(a='x', b='z')}
            ks = [k1('base', pre + ' o[t] = x + %s(0) * y + %s(0) * z;' % (T, T) if T not in ('uint', 'ushort') else pre + ' o[t] = x | (y & %s(0)) | (z & %s(0));' % (T, T), base_args)]
            for name, e in forms.items():
                ks.append(k1('v_' + name, pre + ' o[t] = %s(%s);' % (T, e), base_args))
            q.append(probe('xop/%s_%s' % (op, T), 'operands', 'instruction',
                           '%s on %s: the opcode bits stay, the operand fields change with where the second operand lives' % (op, T),
                           'same loads in all kernels; v_reg: two registers, v_imm: an immediate, v_uniform: a constant-buffer scalar, v_tgmem: a threadgroup value', ks))
    return q
