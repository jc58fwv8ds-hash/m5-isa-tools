#include <metal_stdlib>
#include <metal_tensor>
#include <MetalPerformancePrimitives/MetalPerformancePrimitives.h>
using namespace metal;
kernel void t0(device const half * xh [[buffer(0)]], device const float * xs [[buffer(2)]], device float * out [[buffer(1)]], threadgroup half * sh [[threadgroup(0)]], ushort lane [[thread_index_in_simdgroup]]) {
  tensor<threadgroup half, dextents<int32_t, 2>, tensor_inline> sB(sh, dextents<int32_t, 2>(32, 32), array<int32_t, 2>({1, 32}));
  auto in = tensor((device half *) xh, dextents<int32_t, 2>(32, 16), array<int32_t, 2>({1, 32}));
  constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, 32, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate);
  mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op;
  auto a0 = in.template slice<32, 16>(0, 0); auto b0 = sB.template slice<32, 32>(0, 0);
  auto acc = op.template get_destination_cooperative_tensor<decltype(a0), decltype(b0), float>();
  for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0.0f;
  op.run(a0, b0, acc);
  float s = 0; for (ushort e = 0; e < acc.get_capacity(); e++) s += acc[e];
  
  out[lane] = s;
}
kernel void t16(device const half * xh [[buffer(0)]], device const float * xs [[buffer(2)]], device float * out [[buffer(1)]], threadgroup half * sh [[threadgroup(0)]], ushort lane [[thread_index_in_simdgroup]]) {
  tensor<threadgroup half, dextents<int32_t, 2>, tensor_inline> sB(sh, dextents<int32_t, 2>(32, 32), array<int32_t, 2>({1, 32}));
  auto in = tensor((device half *) xh, dextents<int32_t, 2>(32, 16), array<int32_t, 2>({1, 32}));
  constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, 32, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate);
  mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op;
  auto a0 = in.template slice<32, 16>(0, 0); auto b0 = sB.template slice<32, 32>(0, 0);
  auto acc = op.template get_destination_cooperative_tensor<decltype(a0), decltype(b0), float>();
  for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0.0f;
  op.run(a0, b0, acc);
  float s = 0; for (ushort e = 0; e < acc.get_capacity(); e++) s += acc[e];
  float v[16]; for (int j=0;j<16;j++) v[j]=xs[lane+j]; for (int r=0;r<4;r++) for (int j=0;j<16;j++) v[j]=fma(v[j],v[(j+1)%16],xs[r*7+j]); float sv=0; for (int j=0;j<16;j++) sv+=v[j]*j; s+=sv;
  out[lane] = s;
}
kernel void t48(device const half * xh [[buffer(0)]], device const float * xs [[buffer(2)]], device float * out [[buffer(1)]], threadgroup half * sh [[threadgroup(0)]], ushort lane [[thread_index_in_simdgroup]]) {
  tensor<threadgroup half, dextents<int32_t, 2>, tensor_inline> sB(sh, dextents<int32_t, 2>(32, 32), array<int32_t, 2>({1, 32}));
  auto in = tensor((device half *) xh, dextents<int32_t, 2>(32, 16), array<int32_t, 2>({1, 32}));
  constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, 32, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate);
  mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op;
  auto a0 = in.template slice<32, 16>(0, 0); auto b0 = sB.template slice<32, 32>(0, 0);
  auto acc = op.template get_destination_cooperative_tensor<decltype(a0), decltype(b0), float>();
  for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0.0f;
  op.run(a0, b0, acc);
  float s = 0; for (ushort e = 0; e < acc.get_capacity(); e++) s += acc[e];
  float v[48]; for (int j=0;j<48;j++) v[j]=xs[lane+j]; for (int r=0;r<4;r++) for (int j=0;j<48;j++) v[j]=fma(v[j],v[(j+1)%48],xs[r*7+j]); float sv=0; for (int j=0;j<48;j++) sv+=v[j]*j; s+=sv;
  out[lane] = s;
}
kernel void t96(device const half * xh [[buffer(0)]], device const float * xs [[buffer(2)]], device float * out [[buffer(1)]], threadgroup half * sh [[threadgroup(0)]], ushort lane [[thread_index_in_simdgroup]]) {
  tensor<threadgroup half, dextents<int32_t, 2>, tensor_inline> sB(sh, dextents<int32_t, 2>(32, 32), array<int32_t, 2>({1, 32}));
  auto in = tensor((device half *) xh, dextents<int32_t, 2>(32, 16), array<int32_t, 2>({1, 32}));
  constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, 32, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate);
  mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op;
  auto a0 = in.template slice<32, 16>(0, 0); auto b0 = sB.template slice<32, 32>(0, 0);
  auto acc = op.template get_destination_cooperative_tensor<decltype(a0), decltype(b0), float>();
  for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0.0f;
  op.run(a0, b0, acc);
  float s = 0; for (ushort e = 0; e < acc.get_capacity(); e++) s += acc[e];
  float v[96]; for (int j=0;j<96;j++) v[j]=xs[lane+j]; for (int r=0;r<4;r++) for (int j=0;j<96;j++) v[j]=fma(v[j],v[(j+1)%96],xs[r*7+j]); float sv=0; for (int j=0;j<96;j++) sv+=v[j]*j; s+=sv;
  out[lane] = s;
}
kernel void ts64(device const half * xh [[buffer(0)]], device const float * xs [[buffer(2)]], device float * out [[buffer(1)]], threadgroup half * sh [[threadgroup(0)]], ushort lane [[thread_index_in_simdgroup]]) {
  tensor<threadgroup half, dextents<int32_t, 2>, tensor_inline> sB(sh, dextents<int32_t, 2>(32, 32), array<int32_t, 2>({1, 32}));
  auto in = tensor((device half *) xh, dextents<int32_t, 2>(32, 16), array<int32_t, 2>({1, 32}));
  constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, 32, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate);
  mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op;
  auto a0 = in.template slice<32, 16>(0, 0); auto b0 = sB.template slice<32, 32>(0, 0);
  auto acc = op.template get_destination_cooperative_tensor<decltype(a0), decltype(b0), float>();
  for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0.0f;
  op.run(a0, b0, acc);
  float s = 0; for (ushort e = 0; e < acc.get_capacity(); e++) s += acc[e];
  float st[64]; for (int j=0;j<64;j++) st[j]=xs[j]; s+=st[lane % 64]*st[(lane*7) % 64];
  out[lane] = s;
}
kernel void ts256(device const half * xh [[buffer(0)]], device const float * xs [[buffer(2)]], device float * out [[buffer(1)]], threadgroup half * sh [[threadgroup(0)]], ushort lane [[thread_index_in_simdgroup]]) {
  tensor<threadgroup half, dextents<int32_t, 2>, tensor_inline> sB(sh, dextents<int32_t, 2>(32, 32), array<int32_t, 2>({1, 32}));
  auto in = tensor((device half *) xh, dextents<int32_t, 2>(32, 16), array<int32_t, 2>({1, 32}));
  constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(16, 32, 32, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate);
  mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op;
  auto a0 = in.template slice<32, 16>(0, 0); auto b0 = sB.template slice<32, 32>(0, 0);
  auto acc = op.template get_destination_cooperative_tensor<decltype(a0), decltype(b0), float>();
  for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0.0f;
  op.run(a0, b0, acc);
  float s = 0; for (ushort e = 0; e < acc.get_capacity(); e++) s += acc[e];
  float st[256]; for (int j=0;j<256;j++) st[j]=xs[j]; s+=st[lane % 256]*st[(lane*7) % 256];
  out[lane] = s;
}