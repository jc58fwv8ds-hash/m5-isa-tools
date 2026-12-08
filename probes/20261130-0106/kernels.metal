#include <metal_stdlib>
using namespace metal;
#include <metal_tensor>
#include <MetalPerformancePrimitives/MetalPerformancePrimitives.h>

kernel void base(device const half * xa [[buffer(0)]], device float * out [[buffer(1)]], threadgroup half * sh [[threadgroup(0)]], ushort lane [[thread_index_in_simdgroup]]) {
  tensor<threadgroup half, dextents<int32_t, 2>, tensor_inline> sB(sh, dextents<int32_t, 2>(32, 32), array<int32_t, 2>({1, 32}));
  auto in = tensor((device half *) xa, dextents<int32_t, 2>(32, 16), array<int32_t, 2>({1, 32}));
  constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, 32, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate);
  mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op;
  auto a0 = in.template slice<32, 16>(0, 0); auto b0 = sB.template slice<32, 32>(0, 0);
  auto acc = op.template get_destination_cooperative_tensor<decltype(a0), decltype(b0), float>();
  for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0;
  op.run(a0, b0, acc);
  float s = 0; for (ushort e = 0; e < acc.get_capacity(); e++) s += float(acc[e]); out[lane] = s;
}
kernel void v1(device const int8_t * xa [[buffer(0)]], device float * out [[buffer(1)]], threadgroup int8_t * sh [[threadgroup(0)]], ushort lane [[thread_index_in_simdgroup]]) {
  tensor<threadgroup int8_t, dextents<int32_t, 2>, tensor_inline> sB(sh, dextents<int32_t, 2>(64, 32), array<int32_t, 2>({1, 64}));
  auto in = tensor((device int8_t *) xa, dextents<int32_t, 2>(64, 16), array<int32_t, 2>({1, 64}));
  constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, 64, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate);
  mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op;
  auto a0 = in.template slice<64, 16>(0, 0); auto b0 = sB.template slice<64, 32>(0, 0);
  auto acc = op.template get_destination_cooperative_tensor<decltype(a0), decltype(b0), int32_t>();
  for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0;
  op.run(a0, b0, acc);
  float s = 0; for (ushort e = 0; e < acc.get_capacity(); e++) s += float(acc[e]); out[lane] = s;
}
