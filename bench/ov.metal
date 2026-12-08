#include <metal_stdlib>
#include <metal_tensor>
#include <MetalPerformancePrimitives/MetalPerformancePrimitives.h>
using namespace metal;
// role per simdgroup: 0 = matmul2d 16x32x32 half, 1 = ALU (int/float mix like a decoder), MODE: 0 all mm, 1 all alu, 2 even sg mm / odd alu
constant int MODE [[function_constant(0)]];
constant int ITM  [[function_constant(1)]];
constant int ITA  [[function_constant(2)]];
kernel void ov(device const half * xh [[buffer(0)]], device float * out [[buffer(1)]], threadgroup half * sh [[threadgroup(0)]],
               uint tg [[threadgroup_position_in_grid]], ushort sg [[simdgroup_index_in_threadgroup]], ushort lane [[thread_index_in_simdgroup]]) {
  threadgroup half * st = sh + sg*32*32;
  for (int i = lane; i < 32*32; i += 32) st[i] = half(i % 7) * 0.01h;
  simdgroup_barrier(mem_flags::mem_threadgroup);
  const bool mm = MODE == 0 || (MODE == 2 && (sg & 1) == 0);
  float r = 0;
  if (mm) {
    auto in = tensor((device half *) xh, dextents<int32_t, 2>(32*ITM, 16), array<int32_t, 2>({1, 32*ITM}));
    tensor<threadgroup half, dextents<int32_t, 2>, tensor_inline> sT(st, dextents<int32_t, 2>(32, 32), array<int32_t, 2>({1, 32}));
    constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, 32, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate);
    mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op;
    auto a0 = in.template slice<32, 16>(0, 0); auto b0 = sT.template slice<32, 32>(0, 0);
    auto acc = op.template get_destination_cooperative_tensor<decltype(a0), decltype(b0), float>();
    for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0.0f;
    for (int s = 0; s < ITM; s++) { auto a = in.template slice<32, 16>(s*32, 0); op.run(a, b0, acc); }
    for (ushort e = 0; e < acc.get_capacity(); e++) r += acc[e];
  } else {
    uint x = lane * 2654435761u + tg; float f = 0;
    for (int s = 0; s < ITA; s++) {
      x = x * 1664525u + 1013904223u;
      const uchar4 g = as_type<uchar4>(x);
      const uint sgn = popcount(x >> 7) & 1;
      half4 h = half4(float4(g) * 0.125f) * (sgn ? -1.0h : 1.0h);
      f += float(h.x + h.y) * float(h.z - h.w);
    }
    r = f;
  }
  out[(tg*32 + sg)*32 + lane] = r;
}
