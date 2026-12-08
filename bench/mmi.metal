#include <metal_stdlib>
#include <metal_tensor>
#include <MetalPerformancePrimitives/MetalPerformancePrimitives.h>
using namespace metal;
template<int M, int C, typename T, typename D>
kernel void mmi(device float * out [[buffer(1)]], constant int & IT [[buffer(2)]], threadgroup T * sh [[threadgroup(0)]],
                uint tg [[threadgroup_position_in_grid]], ushort sg [[simdgroup_index_in_threadgroup]], ushort lane [[thread_index_in_simdgroup]]) {
  threadgroup T * stB = sh + sg*(C*32 + M*32);
  threadgroup T * stA = stB + C*32;
  for (int i = lane; i < C*32; i += 32) stB[i] = T(i % 7);
  for (int i = lane; i < M*32; i += 32) stA[i] = T(i % 5);
  simdgroup_barrier(mem_flags::mem_threadgroup);
  tensor<threadgroup T, dextents<int32_t, 2>, tensor_inline> sB(stB, dextents<int32_t, 2>(32, C), array<int32_t, 2>({1, 32}));
  tensor<threadgroup T, dextents<int32_t, 2>, tensor_inline> sA(stA, dextents<int32_t, 2>(32, M), array<int32_t, 2>({1, 32}));
  constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(M, C, 32, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate);
  mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op;
  auto a0 = sA.template slice<32, M>(0, 0); auto b0 = sB.template slice<32, C>(0, 0);
  auto acc = op.template get_destination_cooperative_tensor<decltype(a0), decltype(b0), D>();
  for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0;
  for (int s = 0; s < IT; s++) op.run(a0, b0, acc);
  float r = 0; for (ushort e = 0; e < acc.get_capacity(); e++) r += float(acc[e]);
  out[(tg*8 + sg)*32 + lane] = r;
}
#define V(M,C,T,D,N) template [[host_name("mmi_" #M "_" #C "_" N)]] kernel void mmi<M,C,T,D>(device float *, constant int &, threadgroup T *, uint, ushort, ushort);
V(8,32,int8_t,int,"i8") V(16,32,int8_t,int,"i8") V(32,32,int8_t,int,"i8") V(8,32,half,float,"f16") V(8,32,half,half,"f16h")
