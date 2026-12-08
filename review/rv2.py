#!/usr/bin/env python3
"""Review experiments, second batch (12-06). Each hypothesis: kernel arguments, a base body, variant bodies.
Prints, per variant, the opcodes added over the base and (with -v) the added instructions with length and operands.
Results merge into review/results.json under the same hypothesis names.
    rv2.py [-v] [HYP ...]"""
import collections, json, os, subprocess, sys, tempfile
ISA = os.path.dirname(os.path.dirname(os.path.abspath(__file__))); sys.path.insert(0, ISA)
from agxdump import gpu_slice, sections
HV = 'device uint * o [[buffer(0)]], device const uint * a [[buffer(1)]], device const uint * b [[buffer(2)]], constant uint & u [[buffer(3)]], uint t [[thread_position_in_grid]]'
IV = 'device int * o [[buffer(0)]], device const int * a [[buffer(1)]], device const int * b [[buffer(2)]], constant int & u [[buffer(3)]], uint t [[thread_position_in_grid]]'
FV = 'device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], device const half * h [[buffer(3)]], uint t [[thread_position_in_grid]]'
HH = 'device half * o [[buffer(0)]], device const float * a [[buffer(1)]], device const half * b [[buffer(2)]], uint t [[thread_position_in_grid]]'
SG = 'device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const uint * b [[buffer(2)]], device const half * h [[buffer(3)]], uint t [[thread_position_in_grid]], uint l [[thread_index_in_simdgroup]]'
SGM = 'device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const half * h [[buffer(2)]], threadgroup half * th [[threadgroup(0)]], uint t [[thread_position_in_grid]]'
TG = 'device uint * o [[buffer(0)]], device const uint * a [[buffer(1)]], threadgroup atomic_uint * s [[threadgroup(0)]], uint t [[thread_position_in_grid]], uint l [[thread_index_in_threadgroup]]'
TGI = 'device int * o [[buffer(0)]], device const int * a [[buffer(1)]], threadgroup atomic_int * s [[threadgroup(0)]], uint t [[thread_position_in_grid]], uint l [[thread_index_in_threadgroup]]'
TGB = 'if (l == 0) atomic_store_explicit(s, 0u, memory_order_relaxed); threadgroup_barrier(mem_flags::mem_threadgroup); '
TGE = ' threadgroup_barrier(mem_flags::mem_threadgroup); o[t] = atomic_load_explicit(s, memory_order_relaxed);'
H_MM_ARGS = 'device const half * xa [[buffer(0)]], device const float * xf [[buffer(1)]], device float * out [[buffer(2)]], threadgroup half * sh [[threadgroup(0)]], threadgroup float * sf [[threadgroup(1)]], constant int & n [[buffer(3)]], constant int & k [[buffer(4)]], ushort lane [[thread_index_in_simdgroup]]'
H_MM_BASE = 'out[lane] = 1.f;'
H_MM_PRE = '#include <metal_tensor>\n#include <MetalPerformancePrimitives/MetalPerformancePrimitives.h>\n'
H = {
 'ld3': ('device float * o [[buffer(0)]], device const ulong * pa [[buffer(1)]], device const ushort * s [[buffer(2)]], device const uint * ix [[buffer(3)]], device const half * h [[buffer(4)]], uint t [[thread_position_in_grid]]', 'o[t] = 1.f;',
               ['device const half2 * p = (device const half2 *) pa[t]; o[t] = float(p[ix[t] + 512].x);', 'device const half2 * p = (device const half2 *) pa[t]; o[t] = float(p[s[t] + 512].x) + float(p[s[t] + 768].y);',
                'device const half * p = (device const half *) pa[t]; o[t] = float(p[ix[t] + 1024]) + float(p[ix[t] + 1026]);', 'device const float * p = (device const float *) pa[t]; o[t] = p[ix[t] + 512] + p[ix[t] + 640];',
                'device const half4 * p = (device const half4 *) pa[t]; o[t] = float(p[ix[t] + 256].x);', 'o[t] = float(((device const half2 *) h)[ix[t] + 512].x) + float(((device const half2 *) h)[ix[t] + 513].y);']),
 'mm_f32': (H_MM_ARGS, H_MM_BASE,
   ['auto tAv = tensor(sh, dextents<int32_t, 2>(32, 32), array<int, 2>({1, 32})); auto tBv = tensor((device float *) xf, dextents<int32_t, 2>(k, n), array<int, 2>({1, 64})); constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, 32, false, true, true, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate); mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op; auto acc = op.template get_destination_cooperative_tensor<decltype(tBv), decltype(tAv), float>(); for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0; op.run(tBv, tAv, acc); float s = 0; for (ushort e = 0; e < acc.get_capacity(); e++) s += acc[e]; out[lane] = s;',
    'auto tAv = tensor(sh, dextents<int32_t, 2>(32, 32), array<int, 2>({1, 32})); auto tBv = tensor((device float *) xf, dextents<int32_t, 2>(32, 16), array<int, 2>({1, 64})); constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, 32, false, true, true, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate); mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op; auto acc = op.template get_destination_cooperative_tensor<decltype(tBv), decltype(tAv), float>(); for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0; op.run(tBv, tAv, acc); float s = 0; for (ushort e = 0; e < acc.get_capacity(); e++) s += acc[e]; out[lane] = s;',
    'auto tAv = tensor(sh, dextents<int32_t, 2>(k, 32), array<int, 2>({1, 32})); auto tBv = tensor((device float *) xf + k * lane, dextents<int32_t, 2>(k, n), array<int, 2>({1, 64})); constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, static_cast<int>(dynamic_extent), false, true, true, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate); mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op; auto acc = op.template get_destination_cooperative_tensor<decltype(tBv), decltype(tAv), float>(); for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0; op.run(tBv, tAv, acc); auto tD = tensor(out, dextents<int32_t, 2>(n, k), array<int, 2>({1, 64})); acc.store(tD);',
    'auto tC = tensor<threadgroup float, dextents<int32_t, 2>, tensor_inline>(sf, dextents<int32_t, 2>(16, 32)); auto tAv = tensor(sh, dextents<int32_t, 2>(32, 32), array<int, 2>({1, 32})); auto tBv = tensor((device half *) xa, dextents<int32_t, 2>(32, 16), array<int, 2>({1, 64})); constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, 32, false, true, true, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate); mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op; auto acc = op.template get_destination_cooperative_tensor<decltype(tBv), decltype(tAv), float>(); for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0; op.run(tBv, tAv, acc); acc.store(tC); threadgroup_barrier(mem_flags::mem_threadgroup); out[lane] = sf[lane * 3];'],
   H_MM_PRE),
 'mm_dyn': ('device const half * xa [[buffer(0)]], device const half * xb [[buffer(1)]], device float * out [[buffer(2)]], threadgroup half * sh [[threadgroup(0)]], threadgroup float * sf [[threadgroup(1)]], constant int & n [[buffer(3)]], constant int & k [[buffer(4)]], device const char * xc [[buffer(5)]], threadgroup char * sc [[threadgroup(2)]], device int * oi [[buffer(6)]], ushort lane [[thread_index_in_simdgroup]]', 'tensor<threadgroup half, dextents<int32_t, 2>, tensor_inline> sB(sh, dextents<int32_t, 2>(32, 32), array<int32_t, 2>({1, 32})); auto in = tensor((device half *) xa, dextents<int32_t, 2>(32, 16), array<int32_t, 2>({1, 32})); constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, 32, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate); mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op; auto a0 = in.template slice<32, 16>(0, 0); auto b0 = sB.template slice<32, 32>(0, 0); auto acc = op.template get_destination_cooperative_tensor<decltype(a0), decltype(b0), float>(); for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0; op.run(a0, b0, acc); float s = 0; for (ushort e = 0; e < acc.get_capacity(); e++) s += float(acc[e]); out[lane] = s;',
   ['tensor<threadgroup half, dextents<int32_t, 2>, tensor_inline> sB(sh, dextents<int32_t, 2>(32, 32), array<int32_t, 2>({1, 32})); auto in = tensor((device half *) xa, dextents<int32_t, 2>(k, n), array<int32_t, 2>({1, 32})); constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, 32, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate); mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op; auto b0 = sB.template slice<32, 32>(0, 0); auto acc = op.template get_destination_cooperative_tensor<decltype(in), decltype(b0), float>(); for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0; op.run(in, b0, acc); float s = 0; for (ushort e = 0; e < acc.get_capacity(); e++) s += float(acc[e]); out[lane] = s;', 'tensor<threadgroup half, dextents<int32_t, 2>, tensor_inline> sB(sh, dextents<int32_t, 2>(32, 32), array<int32_t, 2>({1, 32})); auto in = tensor((device half *) xa, dextents<int32_t, 2>(k, 16), array<int32_t, 2>({1, 32})); auto bt = tensor(sh, dextents<int32_t, 2>(k, 32), array<int32_t, 2>({1, 32})); constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, static_cast<int>(dynamic_extent), false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate); mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op; auto acc = op.template get_destination_cooperative_tensor<decltype(in), decltype(bt), float>(); for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0; op.run(in, bt, acc); float s = 0; for (ushort e = 0; e < acc.get_capacity(); e++) s += float(acc[e]); out[lane] = s;', 'tensor<threadgroup half, dextents<int32_t, 2>, tensor_inline> sB(sh, dextents<int32_t, 2>(32, 32), array<int32_t, 2>({1, 32})); auto in = tensor((device half *) xa, dextents<int32_t, 2>(32, 16), array<int32_t, 2>({1, 32})); constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, 32, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate); mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op; auto a0 = in.template slice<32, 16>(0, 0); auto b0 = sB.template slice<32, 32>(0, 0); auto acc = op.template get_destination_cooperative_tensor<decltype(a0), decltype(b0), float>(); for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0; op.run(a0, b0, acc); auto tD = tensor(out, dextents<int32_t, 2>(n, k), array<int, 2>({1, 64})); acc.store(tD);', 'tensor<threadgroup half, dextents<int32_t, 2>, tensor_inline> sB(sh, dextents<int32_t, 2>(32, 32), array<int32_t, 2>({1, 32})); auto in = tensor((device half *) xa, dextents<int32_t, 2>(32, 16), array<int32_t, 2>({1, 32})); constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, 32, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate); mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op; auto a0 = in.template slice<32, 16>(0, 0); auto b0 = sB.template slice<32, 32>(0, 0); auto acc = op.template get_destination_cooperative_tensor<decltype(a0), decltype(b0), float>(); for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0; op.run(a0, b0, acc); auto tD = tensor(out, dextents<int32_t, 2>(32, 16), array<int, 2>({1, 32})); acc.store(tD);', 'tensor<threadgroup half, dextents<int32_t, 2>, tensor_inline> sB(sh, dextents<int32_t, 2>(32, 32), array<int32_t, 2>({1, 32})); auto in = tensor((device half *) xa, dextents<int32_t, 2>(32, 16), array<int32_t, 2>({1, 32})); constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, 32, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate); mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op; auto a0 = in.template slice<32, 16>(0, 0); auto b0 = sB.template slice<32, 32>(0, 0); auto acc = op.template get_destination_cooperative_tensor<decltype(a0), decltype(b0), float>(); for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0; op.run(a0, b0, acc); auto tC = tensor<threadgroup float, dextents<int32_t, 2>, tensor_inline>(sf, dextents<int32_t, 2>(32, 16)); acc.store(tC); threadgroup_barrier(mem_flags::mem_threadgroup); out[lane] = sf[lane];', 'tensor<threadgroup half, dextents<int32_t, 2>, tensor_inline> sB(sh, dextents<int32_t, 2>(32, 32), array<int32_t, 2>({1, 32})); auto ta = tensor(sh + 1024, dextents<int32_t, 2>(k, 16), array<int, 2>({1, 32})); constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, 32, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate); mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op; auto b0 = sB.template slice<32, 32>(0, 0); auto acc = op.template get_destination_cooperative_tensor<decltype(ta), decltype(b0), float>(); for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0; op.run(ta, b0, acc); float s = 0; for (ushort e = 0; e < acc.get_capacity(); e++) s += float(acc[e]); out[lane] = s;', 'auto tAv = tensor(sh, dextents<int32_t, 2>(k, 32), array<int, 2>({1, 32})); auto tBv = tensor((device half *) xb + k * lane, dextents<int32_t, 2>(k, n), array<int, 2>({1, 64})); constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, static_cast<int>(dynamic_extent), false, true, true, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate); mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op; auto acc = op.template get_destination_cooperative_tensor<decltype(tBv), decltype(tAv), float>(); for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0; op.run(tBv, tAv, acc); auto tD = tensor(out, dextents<int32_t, 2>(n, k), array<int, 2>({1, 64})); acc.store(tD);'], '#include <metal_tensor>\\n#include <MetalPerformancePrimitives/MetalPerformancePrimitives.h>\\n'),
 'i64loop': ('device float * o [[buffer(0)]], device const float * a [[buffer(1)]], constant long & n [[buffer(2)]], constant ulong & un [[buffer(3)]], device const ushort * s [[buffer(4)]], device const uint * ix [[buffer(5)]], device const half * h [[buffer(6)]], device const ulong * pa [[buffer(7)]], uint t [[thread_position_in_grid]]', 'o[t] = a[t];',
               ['float x = 0; for (long i = t; i < n; i += 64) x += a[i]; o[t] = x;', 'float x = 0; for (ulong i = t; i < un; i += 64) x += a[i]; o[t] = x;',
                'float x = 0; for (int i = int(t); i < n; i += 64) x += a[i]; o[t] = x;', 'float x = 0; for (long i = t + s[t]; i < n; i += 64) x += a[i]; o[t] = x;',
                'device const half * p = h + ix[t]; o[t] = float(p[0]) + float(p[1]) + float(p[64]) + float(p[ix[t + 1]]);',
                'device const half * p = (device const half *) pa[t] + ix[t]; o[t] = float(p[0]) + float(p[3]) + float(p[s[t]]);',
                'device const half * p = (device const half *) pa[t] + s[t] * 4u; o[t] = float(p[0]) + float(p[3]) + float(p[s[t + 1]]);',
                'device const half2 * p = (device const half2 *) ((device const uchar *) pa[t] + (uint(s[t]) * 8u + 256u)); o[t] = float(p[0].x) + float(p[s[t + 1]].y);']),
 'bf_more2': ('device ushort * o [[buffer(0)]], device const uint * q [[buffer(1)]], uint t [[thread_position_in_grid]]', 'o[t] = 1;',
               ['o[t] = ushort((q[t] >> 20) & 15u);', 'o[t] = ushort((q[t] >> 16) & 255u);', 'o[t] = ushort((q[t] >> 12) & 63u);']),
 'bf_more': ('device ushort * o [[buffer(0)]], device uint * o32 [[buffer(1)]], device const uint * q [[buffer(2)]], device const ushort * s [[buffer(3)]], device const uint * sh [[buffer(4)]], device const ushort * shs [[buffer(5)]], uint t [[thread_position_in_grid]]', 'o[t] = 1; o32[t] = 1u;',
               ['o[t] = ushort((q[t] >> 8) & 15u); o32[t] = 1u;', 'o[t] = ushort((q[t] >> 24) & 15u); o32[t] = 1u;', 'o[t] = ushort(q[t] >> 4) & 15; o32[t] = 1u;',
                'o32[t] = (uint(s[t]) >> 8) & 7u; o[t] = 1;', 'o32[t] = (uint(s[t]) & 7u) << 8; o[t] = 1;', 'o32[t] = (uint(s[t]) << 8) & 0x700u; o[t] = 1;',
                'o32[t] = (q[t] >> shs[t]) & 15u; o[t] = 1;', 'o32[t] = (q[t] >> sh[t]) & 15u; o[t] = 1;', 'o32[t] = (q[t] >> (shs[t] & 7)) & 0xFu; o[t] = 1;', 'o[t] = ushort((q[t] >> sh[t]) & 15u); o32[t] = 1u;',
                'o32[t] = (uint(s[t]) >> shs[t]) & 3u; o[t] = 1;']),
 'ptr_more': ('device float * o [[buffer(0)]], device const uchar * b [[buffer(1)]], device const ushort * s [[buffer(2)]], device const uint * ix [[buffer(3)]], constant uint & n [[buffer(4)]], device const ulong * pa [[buffer(5)]], device const float * a [[buffer(6)]], uint t [[thread_position_in_grid]]', 'o[t] = 1.f;',
               ['device const uchar * p = (device const uchar *) pa[t]; p += uint(s[t]) + 7u; o[t] = float2(*(device const half2 *) p).x;',
                'device const uchar * p = (device const uchar *) pa[t]; p += ix[t]; o[t] = float(*(device const half *) p);',
                'device const uchar * p = (device const uchar *) pa[t] + uint(s[t]) * 2u; o[t] = float(*(device const half *) p) + float(*(device const half *) (p + 64));',
                'float x = 0; for (device const float * p = a + t; p < a + n; p += 64) x += *p; o[t] = x;',
                'float x = 0; device const float * e = (device const float *) pa[0]; for (device const float * p = a + t; p < e; p += 64) x += *p; o[t] = x;',
                'float x = 0; for (uint i = t; i < n; i += 64) x += a[i]; o[t] = x;']),
 'sgm_types': ('device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const half * h [[buffer(2)]], device half * oh [[buffer(3)]], uint t [[thread_position_in_grid]]', 'o[t] = a[t];',
   ['simdgroup_half8x8 C = make_filled_simdgroup_matrix<half, 8>(0); simdgroup_half8x8 A; simdgroup_half8x8 B; simdgroup_load(A, h, 8); simdgroup_load(B, h + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, oh, 8);', 'simdgroup_half8x8 C; simdgroup_load(C, h + 128, 8); simdgroup_half8x8 A; simdgroup_half8x8 B; simdgroup_load(A, h, 8); simdgroup_load(B, h + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, oh, 8);', 'simdgroup_float8x8 C = make_filled_simdgroup_matrix<float, 8>(0); simdgroup_half8x8 A; simdgroup_half8x8 B; simdgroup_load(A, h, 8); simdgroup_load(B, h + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, o, 8);', 'simdgroup_float8x8 C; simdgroup_load(C, a + 128, 8); simdgroup_half8x8 A; simdgroup_half8x8 B; simdgroup_load(A, h, 8); simdgroup_load(B, h + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, o, 8);', 'simdgroup_half8x8 C = make_filled_simdgroup_matrix<half, 8>(0); simdgroup_half8x8 A; simdgroup_float8x8 B; simdgroup_load(A, h, 8); simdgroup_load(B, a + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, oh, 8);', 'simdgroup_half8x8 C; simdgroup_load(C, h + 128, 8); simdgroup_half8x8 A; simdgroup_float8x8 B; simdgroup_load(A, h, 8); simdgroup_load(B, a + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, oh, 8);', 'simdgroup_float8x8 C = make_filled_simdgroup_matrix<float, 8>(0); simdgroup_half8x8 A; simdgroup_float8x8 B; simdgroup_load(A, h, 8); simdgroup_load(B, a + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, o, 8);', 'simdgroup_float8x8 C; simdgroup_load(C, a + 128, 8); simdgroup_half8x8 A; simdgroup_float8x8 B; simdgroup_load(A, h, 8); simdgroup_load(B, a + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, o, 8);', 'simdgroup_half8x8 C = make_filled_simdgroup_matrix<half, 8>(0); simdgroup_float8x8 A; simdgroup_half8x8 B; simdgroup_load(A, a, 8); simdgroup_load(B, h + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, oh, 8);', 'simdgroup_half8x8 C; simdgroup_load(C, h + 128, 8); simdgroup_float8x8 A; simdgroup_half8x8 B; simdgroup_load(A, a, 8); simdgroup_load(B, h + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, oh, 8);', 'simdgroup_float8x8 C = make_filled_simdgroup_matrix<float, 8>(0); simdgroup_float8x8 A; simdgroup_half8x8 B; simdgroup_load(A, a, 8); simdgroup_load(B, h + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, o, 8);', 'simdgroup_float8x8 C; simdgroup_load(C, a + 128, 8); simdgroup_float8x8 A; simdgroup_half8x8 B; simdgroup_load(A, a, 8); simdgroup_load(B, h + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, o, 8);', 'simdgroup_half8x8 C = make_filled_simdgroup_matrix<half, 8>(0); simdgroup_float8x8 A; simdgroup_float8x8 B; simdgroup_load(A, a, 8); simdgroup_load(B, a + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, oh, 8);', 'simdgroup_half8x8 C; simdgroup_load(C, h + 128, 8); simdgroup_float8x8 A; simdgroup_float8x8 B; simdgroup_load(A, a, 8); simdgroup_load(B, a + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, oh, 8);', 'simdgroup_float8x8 C = make_filled_simdgroup_matrix<float, 8>(0); simdgroup_float8x8 A; simdgroup_float8x8 B; simdgroup_load(A, a, 8); simdgroup_load(B, a + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, o, 8);', 'simdgroup_float8x8 C; simdgroup_load(C, a + 128, 8); simdgroup_float8x8 A; simdgroup_float8x8 B; simdgroup_load(A, a, 8); simdgroup_load(B, a + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, o, 8);', 'simdgroup_half8x8 C = make_filled_simdgroup_matrix<half, 8>(0); simdgroup_bfloat8x8 A; simdgroup_bfloat8x8 B; simdgroup_load(A, (device const bfloat *) h, 8); simdgroup_load(B, (device const bfloat *) h + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, oh, 8);', 'simdgroup_half8x8 C; simdgroup_load(C, h + 128, 8); simdgroup_bfloat8x8 A; simdgroup_bfloat8x8 B; simdgroup_load(A, (device const bfloat *) h, 8); simdgroup_load(B, (device const bfloat *) h + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, oh, 8);', 'simdgroup_float8x8 C = make_filled_simdgroup_matrix<float, 8>(0); simdgroup_bfloat8x8 A; simdgroup_bfloat8x8 B; simdgroup_load(A, (device const bfloat *) h, 8); simdgroup_load(B, (device const bfloat *) h + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, o, 8);', 'simdgroup_float8x8 C; simdgroup_load(C, a + 128, 8); simdgroup_bfloat8x8 A; simdgroup_bfloat8x8 B; simdgroup_load(A, (device const bfloat *) h, 8); simdgroup_load(B, (device const bfloat *) h + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, o, 8);']),
 'stk_store': ('device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const ushort * s [[buffer(2)]], device const uint * ix [[buffer(3)]], device half * oh [[buffer(4)]], device const half * h [[buffer(5)]], uint t [[thread_position_in_grid]]', 'o[t] = a[t];',
               ['thread float x[64]; for (uint i = 0; i < 64; ++i) x[i] = a[t * 64 + i]; x[s[t] & 63] = a[t]; o[t] = x[ix[t] & 63];',
                'thread float x[64]; for (uint i = 0; i < 64; ++i) x[i] = a[t * 64 + i]; x[(s[t] & 15) * 4] = 2.f; x[(s[t + 1] & 15) * 4 + 1] = 3.f; o[t] = x[ix[t] & 63];',
                'thread uint x[64]; for (uint i = 0; i < 64; ++i) x[i] = ix[t * 64 + i]; x[s[t] & 63] = 7u; o[t] = float(x[ix[t] & 63]);',
                'thread half x[64]; for (uint i = 0; i < 64; ++i) x[i] = h[t * 64 + i]; x[s[t] & 63] = h[t]; oh[t] = x[ix[t] & 63];',
                'thread half x[64]; for (uint i = 0; i < 64; ++i) x[i] = h[t * 64 + i]; x[ix[t] & 63] = h[t]; oh[t] = x[s[t] & 63];']),
 'lt_ptr2': ('device float * o [[buffer(0)]], device const half * h [[buffer(1)]], device const ulong * pa [[buffer(2)]], constant uint & u [[buffer(3)]], constant uint & w [[buffer(4)]], device const float * f [[buffer(5)]], uint t [[thread_position_in_grid]]', 'o[t] = 1.f;',
                ['device const half4 * p = (device const half4 *) pa[t]; half4 x = p[100]; o[t] = x.x + x.w;',
                 'device const half4 * p = (device const half4 *) pa[t]; half4 x = p[1]; half4 y = p[2]; o[t] = x.x + y.w;',
                 'device const float4 * p = (device const float4 *) pa[t]; float4 x = p[3]; o[t] = x.x + x.w;',
                 'device const half4 * p = (device const half4 *)(h + ulong(t) * ulong(u)); half4 x = p[0]; o[t] = x.x;',
                 'device const float * p = f + ulong(t) * ulong(w) + ulong(u) * 7ul; o[t] = p[0] + p[3];',
                 'device const half4 * p = (device const half4 *) pa[t]; p += ulong(t) * ulong(u); half4 x = p[0]; o[t] = x.x;']),
 'lt_halfmul2': ('device half * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]', 'o[t] = half(a[t]);',
                ['o[t] = half(a[t] * a[t + 7]);', 'float x = a[t] * a[t+1]; o[t] = half(x * a[t+2]);']),
 'lt_bitneg_h2': ('device half * o [[buffer(0)]], device const half * a [[buffer(1)]], device const ushort * s [[buffer(2)]], uint t [[thread_position_in_grid]]', 'o[t] = a[t];',
                ['o[t] = (s[t] & 1) ? -a[t] : a[t];', 'o[t] = (s[t] & 128) ? -a[t] : a[t];', 'o[t] = (s[t] & 4) ? a[t] : -a[t];']),
 'lt_add16b': ('device uint * o [[buffer(0)]], device const uint * a [[buffer(1)]], device const ushort * s [[buffer(2)]], uint t [[thread_position_in_grid]]', 'o[t] = a[t];',
                ['o[t] = a[t + 1] + uint(s[t + 3]);', 'o[t] = a[t] - uint(s[t]);', 'o[t] = a[t] + (uint(s[t]) << 2);']),
 'lt_ptr': ('device float * o [[buffer(0)]], device const half * h [[buffer(1)]], device const half * g [[buffer(2)]], device const ulong * pa [[buffer(3)]], constant uint & u [[buffer(4)]], uint t [[thread_position_in_grid]]', 'o[t] = 1.f;',
                ['device const half4 * p = (device const half4 *)((t & 1) ? h : g); half4 x = p[t]; o[t] = x.x + x.w;',
                 'device const half4 * p = (device const half4 *) pa[t]; half4 x = p[4]; o[t] = x.x + x.w;',
                 'device const half4 * p = (device const half4 *) pa[t]; half4 x = p[t]; o[t] = x.x + x.w;',
                 'device const half * p = (t & 1) ? h : g; o[t] = float(p[t]) + float(p[t + 1028]);',
                 'device const half4 * p = (device const half4 *)(h + ulong(t) * ulong(u)); half4 x = p[0]; half4 y = p[257]; o[t] = x.x + y.w;',
                 'device const char * p = (device const char *) pa[t]; device const char * q = p + pa[t + 1]; o[t] = float4(*(device const half4 *) q).x;']),
 # long tail (12-07)
 'lt_halfmul': ('device half * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], uint t [[thread_position_in_grid]]', 'o[t] = half(a[t]);',
                ['o[t] = half(a[t] * b[t]);', 'o[t] = half(a[t] * 3.0f);', 'o[t] = half(a[t] + b[t]);', 'o[t] = half(fma(a[t], b[t], a[t+1]));']),
 'lt_bitneg': ('device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const uint * b [[buffer(2)]], device const ushort * s [[buffer(3)]], uint t [[thread_position_in_grid]]', 'o[t] = a[t];',
                ['o[t] = (b[t] & 4u) ? -a[t] : a[t];', 'o[t] = (b[t] & (1u << (t & 7))) ? -a[t] : a[t];', 'o[t] = (s[t] & 4) ? -a[t] : a[t];', 'o[t] = (s[t] & 2) ? 0.f : a[t];', 'o[t] = select(a[t], -a[t], bool(b[t] & 16u));']),
 'lt_bitneg_h': ('device half * o [[buffer(0)]], device const half * a [[buffer(1)]], device const ushort * s [[buffer(2)]], uint t [[thread_position_in_grid]]', 'o[t] = a[t];',
                ['o[t] = (s[t] & 4) ? -a[t] : a[t];', 'o[t] = (s[t] & (1 << (t & 7))) ? -a[t] : a[t];', 'o[t] = (s[t] & 1) ? a[t+1] : a[t];']),
 'lt_add16': ('device uint * o [[buffer(0)]], device const uint * a [[buffer(1)]], device const ushort * s [[buffer(2)]], uint t [[thread_position_in_grid]]', 'o[t] = a[t];',
                ['o[t] = a[t] + uint(s[t]);', 'o[t] = uint(s[t]) + 7u;', 'o[t] = uint(s[t]) + uint(s[t+1]);', 'o[t] = uint(s[t]) * 4u + 16u;', 'o[t] = a[t] | uint(s[t]);', 'o[t] = a[t] + (uint(s[t]) << 8);']),
 'lt_unif': ('device uint * o [[buffer(0)]], constant uint & u [[buffer(1)]], constant uint & v [[buffer(2)]], device const uint * a [[buffer(3)]], uint t [[thread_position_in_grid]], uint g [[threadgroup_position_in_grid]]', 'o[t] = a[t];',
                ['o[t] = a[t + u + v];', 'o[t] = a[t + u * g];', 'o[t] = a[t + u + g];', 'o[t] = a[t] + u + v;', 'o[t] = a[t + (g << 4)];']),
 'lt_loadw': ('device float * o [[buffer(0)]], device const half * h [[buffer(1)]], constant uint & u [[buffer(2)]], uint t [[thread_position_in_grid]]', 'o[t] = 1.f;',
                ['o[t] = float(h[t]);', 'half2 x = ((device const half2 *) h)[t]; o[t] = x.x + x.y;', 'half4 x = ((device const half4 *) h)[t]; o[t] = x.x + x.y + x.z + x.w;',
                 'half4 x = ((device const half4 *) h)[t * u]; o[t] = x.x + x.y + x.z + x.w;', 'half4 x = ((device const half4 *) h)[u]; o[t] = x.x + x.y + x.z + x.w;',
                 'float4 x = float4(((device const half4 *) h)[t + u]); o[t] = dot(x, x);']),
 'u16_and': ('device uint * o [[buffer(0)]], device const ushort * a [[buffer(1)]], uint t [[thread_position_in_grid]]', 'o[t] = 1u;',
                ['o[t] = uint(a[t]) & 15u;', 'o[t] = uint(a[t]) & 1u;', 'o[t] = uint(a[t] & 255);', 'o[t] = uint(a[t]) & 0x7FFu;']),
 # 17168 / 445: bit fields of a 16-bit special register (lane index) widened to 32 bits?
 'lane_bits': ('device uint * o [[buffer(0)]], ushort l [[thread_index_in_simdgroup]], uint t [[thread_position_in_grid]]', 'o[t] = 1u;',
                ['o[t] = (uint(l) >> 1) & 3u;', 'o[t] = (uint(l) >> 3) & 1u;', 'o[t] = uint(l) & 255u;', 'o[t] = uint(l) & 7u;', 'o[t] = uint(l) >> 2;', 'o[t] = uint(l);']),
 'u16_wide': ('device uint * o [[buffer(0)]], device const ushort * a [[buffer(1)]], uint t [[thread_position_in_grid]]', 'o[t] = 1u;',
                ['o[t] = (uint(a[t]) >> 1) & 3u;', 'o[t] = uint(a[t]) & 255u;', 'o[t] = uint(a[t]) >> 4;']),
 # 16-bit integer forms (ushort arithmetic on lane-sized values)
 'u16_forms': ('device ushort * o [[buffer(0)]], device const ushort * a [[buffer(1)]], device const ushort * b [[buffer(2)]], uint t [[thread_position_in_grid]]', 'o[t] = a[t];',
                ['o[t] = a[t] + b[t];', 'o[t] = a[t] + 5;', 'o[t] = a[t] - b[t];', 'o[t] = a[t] * b[t];', 'o[t] = a[t] >> 3;', 'o[t] = a[t] << 3;', 'o[t] = a[t] >> b[t];', 'o[t] = a[t] | b[t];', 'o[t] = (a[t] >> 2) & 3;']),
 # 64-bit integer forms
 'u64_forms': ('device ulong * o [[buffer(0)]], device const ulong * a [[buffer(1)]], device const uint * b [[buffer(2)]], uint t [[thread_position_in_grid]]', 'o[t] = a[t];',
                ['o[t] = a[t] + a[t+1];', 'o[t] = a[t] + b[t];', 'o[t] = a[t] >> 7;', 'o[t] = a[t] << 7;', 'o[t] = a[t] * 3ul;', 'o[t] = ulong(b[t]) * ulong(b[t+1]);', 'o[t] = a[t] >> b[t];']),
 # extract with variable / 2-bit fields (iq sign/grid indices)
 'extract2': (HV, 'o[t] = a[t];',
                ['o[t] = (a[t] >> 1) & 3u;', 'o[t] = (a[t] >> (2u * (t & 3u))) & 3u;', 'o[t] = (a[t] >> b[t]) & 0xFFu;', 'o[t] = extract_bits(a[t], uint(b[t] & 7u), 4u);', 'o[t] = uint(ushort(a[t]) >> 4) & 15u;']),
 # special registers: thread / threadgroup / simdgroup indices
 'sreg': ('device uint * o [[buffer(0)]], uint t [[thread_position_in_grid]], uint g [[threadgroup_position_in_grid]], ushort l [[thread_index_in_simdgroup]], ushort s [[simdgroup_index_in_threadgroup]], ushort i [[thread_index_in_threadgroup]], uint n [[threads_per_grid]]', 'o[0] = 1u;',
                ['o[t] = 1u;', 'o[g] = 1u;', 'o[l] = 1u;', 'o[s] = 1u;', 'o[i] = 1u;', 'o[n] = 1u;', 'o[g * 64u + i] = 1u;']),
 # preamble: one 612 per buffer address / uniform the main program reads?
 'preamble_cnt': (HV, 'o[t] = 1u;',
                ['o[t] = a[t];', 'o[t] = a[t] + b[t];', 'o[t] = a[t] + b[t] + u;', 'o[t] = a[t] + b[t] + u + a[t+u];']),
 # 16-bit selects and shifts by an immediate
 'half_select': ('device half * o [[buffer(0)]], device const half * a [[buffer(1)]], device const uint * b [[buffer(2)]], uint t [[thread_position_in_grid]]', 'o[t] = a[t];',
                ['o[t] = (b[t] & 1u) ? -a[t] : a[t];', 'o[t] = (b[t] == 3u) ? a[t+1] : a[t];', 'o[t] = (b[t] & b[t+1]) ? -a[t] : a[t];']),
 'shr_uimm': (HV, 'o[t] = a[t];',
                ['o[t] = a[t] >> 4;', 'o[t] = a[t] >> 16;', 'o[t] = a[t] << 4;', 'o[t] = uint(ushort(a[t]) >> 3);', 'o[t] = (a[t] >> 4) + (a[t] >> 12);']),
 'cond_neg2': ('device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const uint * b [[buffer(2)]], uint t [[thread_position_in_grid]]', 'o[t] = a[t];',
                ['o[t] = (b[t] & b[t+1]) ? -a[t] : a[t];', 'o[t] = (b[t] & (1u << (t & 7u))) ? -a[t] : a[t];', 'o[t] = (b[t] == 3u) ? -a[t] : a[t];', 'o[t] = (b[t] & b[t+1]) ? a[t+1] : a[t];', 'o[t] = (b[t] < b[t+1]) ? -a[t] : a[t];']),
 # f32 FMA with half operands in each position, and f32 multiply of two halves
 'ffma_half': (FV, 'o[t] = a[t];',
                ['o[t] = fma(a[t], float(h[t]), a[t+1]);',
                 'o[t] = fma(float(h[t]), a[t], a[t+1]);',
                 'o[t] = fma(a[t], a[t+1], float(h[t]));',
                 'o[t] = fma(float(h[t]), float(h[t+1]), a[t]);',
                 'o[t] = float(h[t]) * float(h[t+1]);',
                 'o[t] = fma(float(h[t]), float(h[t+1]), float(h[t+2]));']),
 # integer multiply-add with a uniform (constant buffer) operand
 'imad_uniform': (HV, 'o[t] = a[t];',
                ['o[t] = a[t] * u + b[t];', 'o[t] = a[t] * b[t] + u;', 'o[t] = a[t] * u;', 'o[t] = t * u + a[t];']),
 # conditional negate on a bit (iq2_s / iq3_s signs)
 'cond_neg': ('device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const uint * b [[buffer(2)]], uint t [[thread_position_in_grid]]', 'o[t] = a[t];',
                ['o[t] = (b[t] & 1u) ? -a[t] : a[t];', 'o[t] = (b[t] & 8u) ? -a[t] : a[t];', 'o[t] = a[t] * ((b[t] & 4u) ? -1.0f : 1.0f);', 'o[t] = (b[t] & 2u) ? a[t] : 0.0f;', 'o[t] = (b[t] & 16u) ? a[t+1] : a[t];']),
 # 574: a register set to zero (loop counters start at 0)?
 'zero_reg': (HV, 'o[t] = a[t];',
                ['((device uint2 *) o)[t] = uint2(a[t], 0u);',
                 '((device uint4 *) o)[t] = uint4(a[t], 0u, 0u, b[t]);',
                 '((device uint2 *) o)[t] = uint2(a[t], 5u);',
                 '((device float2 *) o)[t] = float2(as_type<float>(a[t]), 0.0f);']),
 # control flow: one data-dependent loop per 478 (back-edge)? 482 = the skip-the-loop branch?
 'loop_count': (HV, 'uint s = 0; for (uint i = 0; i < b[t]; i++) s += a[i]; o[t] = s;',
                ['uint s = 0; for (uint i = 0; i < b[t]; i++) s += a[i]; for (uint j = 0; j < b[t+1]; j++) s ^= a[j+7]; o[t] = s;',
                 'uint s = 0; for (uint i = 0; i < b[t]; i++) for (uint j = 0; j < b[i]; j++) s += a[i+j]; o[t] = s;',
                 'uint s = 0; for (uint i = 0; i < b[t]; i++) { if (a[i] == 7u) break; s += a[i]; } o[t] = s;',
                 'uint s = 0; uint i = 0; do { s += a[i]; i++; } while (i < b[t]); o[t] = s;']),
 # conversion directions: f32->f16 alone, f16->f32 alone
 'cvt_dir': (HH, 'o[t] = b[t];', ['o[t] = half(a[t]);', 'o[t] = half(a[t] * 3.0f);']),
 'cvt_dir2': (FV, 'o[t] = a[t];', ['o[t] = float(h[t]);', 'o[t] = float(h[t+1]) + 0.0f;']),
 # clz / ctz / reverse
 'clz_parts': (HV, 'o[t] = a[t];', ['o[t] = clz(a[t]);', 'o[t] = clz(a[t] | 1u);', 'o[t] = ctz(a[t]);', 'o[t] = reverse_bits(a[t]);']),
 # extract
 'extract_forms': (HV, 'o[t] = a[t];', ['o[t] = (a[t] >> 8) & 0xFFu;', 'o[t] = (a[t] >> 16) & 0xFFu;', 'o[t] = (a[t] >> 4) & 0xFu;', 'o[t] = extract_bits(a[t], 3u, 5u);', 'o[t] = (a[t] >> 24);']),
 # subtraction forms
 'isub_forms': (HV, 'o[t] = a[t];', ['o[t] = a[t] - b[t];', 'o[t] = b[t] - a[t];', 'o[t] = 0u - a[t];', 'o[t] = b[t] - a[t] * 3u;']),
 # shifts
 'shr_forms': (IV, 'o[t] = a[t];', ['o[t] = a[t] >> (b[t] & 31);', 'o[t] = int(uint(a[t]) >> (uint(b[t]) & 31u));', 'o[t] = a[t] >> 5;']),
 # f32 add immediates: which constants keep the immediate form
 'fadd_imm': (FV, 'o[t] = a[t] + b[t];', ['o[t] = a[t] + 0.1f;', 'o[t] = a[t] + 100.0f;', 'o[t] = a[t] + 65504.0f;', 'o[t] = a[t] + 7.0f;', 'o[t] = a[t] + 0.25f;', 'o[t] = a[t] + 2.5f;', 'o[t] = a[t] + 1.0e10f;', 'o[t] = a[t] + 0.33333334f;', 'o[t] = a[t] + 31.0f;', 'o[t] = a[t] + 17.0f;']),
 # SIMD shuffles
 'simd_forms': (SG, 'o[t] = a[t];', ['o[t] = simd_shuffle_down(a[t], 2);', 'o[t] = simd_shuffle_up(a[t], 1);', 'o[t] = simd_broadcast(a[t], 3);', 'o[t] = simd_shuffle_xor(a[t], 2);', 'o[t] = simd_shuffle(a[t], b[t] & 31u);', 'o[t] = simd_shuffle(a[t], l ^ 3u);']),
 'simd_red': (SG, 'o[t] = a[t];', ['o[t] = simd_sum(a[t]);', 'o[t] = simd_max(a[t]);', 'o[t] = simd_min(a[t]);', 'o[t] = float(simd_sum(h[t]));', 'o[t] = simd_prefix_exclusive_sum(a[t]);', 'o[t] = simd_prefix_inclusive_sum(a[t]);', 'o[t] = float(simd_sum(b[t]));']),
 'simd_misc': (SG, 'o[t] = a[t];', ['o[t] = simd_is_first() ? 1.0f : 0.0f;', 'o[t] = float(simd_ballot(a[t] > 0.0f).operator simd_vote::vote_t());', 'o[t] = simd_any(a[t] > 0.0f) ? 1.0f : 0.0f;', 'o[t] = simd_all(a[t] > 0.0f) ? 1.0f : 0.0f;', 'o[t] = quad_shuffle_xor(a[t], 1);', 'o[t] = quad_sum(a[t]);']),
 # threadgroup atomics: the RMW itself (no reduction possible), and the reduction form
 'tg_atomic': (TG, 'o[t] = a[t];', [TGB + 'atomic_fetch_max_explicit(s, a[t], memory_order_relaxed);' + TGE,
                                       TGB + 'atomic_exchange_explicit(s, a[t], memory_order_relaxed);' + TGE,
                                       TGB + 'atomic_fetch_add_explicit(s, 1u, memory_order_relaxed);' + TGE,
                                       TGB + 'atomic_fetch_add_explicit(s, a[t], memory_order_relaxed);' + TGE,
                                       TGB + 'atomic_fetch_or_explicit(s, a[t], memory_order_relaxed);' + TGE,
                                       TGB + 'uint e = 0u; atomic_compare_exchange_weak_explicit(s, &e, a[t], memory_order_relaxed, memory_order_relaxed);' + TGE]),
 'tg_atomic_i': (TGI, 'o[t] = a[t];', [TGB.replace('0u', '0') + 'atomic_fetch_min_explicit(s, a[t], memory_order_relaxed);' + TGE,
                                        TGB.replace('0u', '0') + 'atomic_fetch_add_explicit(s, a[t], memory_order_relaxed);' + TGE]),
 # simdgroup_matrix (8x8) path, used by upstream kernel_mul_mm
 'sgmat': (SGM, 'o[t] = a[t];', ['simdgroup_half8x8 A, B; simdgroup_float8x8 C = make_filled_simdgroup_matrix<float, 8>(0.f); simdgroup_load(A, h, 8); simdgroup_load(B, h + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, (device float *) o, 8);',
   'simdgroup_half8x8 A, B; simdgroup_float8x8 C = make_filled_simdgroup_matrix<float, 8>(0.f); simdgroup_load(A, th, 8); simdgroup_load(B, th + 64, 8, 0, true); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, (device float *) o, 8);',
   'simdgroup_float8x8 A, B; simdgroup_float8x8 C = make_filled_simdgroup_matrix<float, 8>(0.f); simdgroup_load(A, a, 8); simdgroup_load(B, a + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, (device float *) o, 8);',
   'simdgroup_half8x8 A, B; simdgroup_half8x8 C = make_filled_simdgroup_matrix<half, 8>(0.h); simdgroup_load(A, h, 8); simdgroup_load(B, h + 64, 8); simdgroup_multiply_accumulate(C, A, B, C); simdgroup_store(C, th, 8); threadgroup_barrier(mem_flags::mem_threadgroup); o[t] = th[t & 63];',
   'simdgroup_half8x8 A0, A1, B; simdgroup_float8x8 C0 = make_filled_simdgroup_matrix<float, 8>(0.f), C1 = C0; simdgroup_load(A0, h, 8); simdgroup_load(A1, h + 128, 8); simdgroup_load(B, h + 64, 8); simdgroup_multiply_accumulate(C0, A0, B, C0); simdgroup_multiply_accumulate(C1, A1, B, C1); simdgroup_multiply_accumulate(C0, A1, B, C0); simdgroup_store(C0, (device float *) o, 8); simdgroup_store(C1, (device float *) o + 64, 8);']),
}
def build(args, base, vs, pre=''):
    pre = pre.replace('\\n', '\n')
    src = '#include <metal_stdlib>\nusing namespace metal;\n' + pre + 'kernel void base(%s) { %s }\n' % (args, base) + ''.join(
        'kernel void v%d(%s) { %s }\n' % (i + 1, args, v) for i, v in enumerate(vs))
    d = tempfile.mkdtemp(); open(os.path.join(d, 'k.metal'), 'w').write(src)
    r = subprocess.run([os.path.join(ISA, 'loop', 'harvest_all'), os.path.join(d, 'k.metal'), d], capture_output=True, text=True)
    if r.returncode != 0:
        return None, src, (r.stderr or r.stdout)[-600:]
    ins = {}
    for n in ['base'] + ['v%d' % (i + 1) for i in range(len(vs))]:
        inner = sections(sections(gpu_slice(open(os.path.join(d, n + '.bin'), 'rb').read()))[('__TEXT', '__compute')])
        p = os.path.join(d, n + '.text'); open(p, 'wb').write(inner[('__TEXT', '__text')])
        out = subprocess.run([os.path.join(ISA, 'agxdis', 'agxmc'), p], capture_output=True, text=True).stdout.splitlines()
        ins[n] = [(int(l.split()[3]), int(l.split()[5]), ' '.join(l.split()[6:])) for l in out if len(l.split()) > 5 and l.split()[2] == 'op' and l.split()[3] != '14404']
    cb = collections.Counter(op for op, _, _ in ins['base'])
    res = {}
    for v in ins:
        if v == 'base': continue
        cv = collections.Counter(op for op, _, _ in ins[v])
        res[v] = {'added': sorted((cv - cb).elements()), 'removed': sorted((cb - cv).elements()),
                  'added_instrs': [[op, ln, ops] for op, ln, ops in ins[v] if op in (cv - cb)]}
    return res, src, ''
if __name__ == '__main__':
    verbose = '-v' in sys.argv; names = [a for a in sys.argv[1:] if a != '-v'] or list(H)
    out = {}
    for h in names:
        r, src, err = build(*H[h][:3], **({'pre': H[h][3]} if len(H[h]) > 3 else {}))
        if r is None:
            print(h, 'COMPILE FAILED', err.replace('\n', ' ')[-300:]); continue
        out[h] = {'variants': r, 'src': src}
        for i, (v, x) in enumerate(r.items()):
            print('%-12s %-3s %-44s +%s -%s' % (h, v, H[h][2][i][:44], x['added'], x['removed']))
            if verbose:
                for op, ln, ops in x['added_instrs']: print('                  %5d len%-2d %s' % (op, ln, ops[:70]))
    fn = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'results.json')
    old = json.load(open(fn)) if os.path.exists(fn) else {}
    old.update(out); json.dump(old, open(fn, 'w'), indent=1)
