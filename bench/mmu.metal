#include <metal_stdlib>
#include <metal_tensor>
#include <MetalPerformancePrimitives/MetalPerformancePrimitives.h>
using namespace metal;
// matmul2d throughput: M (tokens) x C (weight rows) x 32, A from device (ADEV=1) or threadgroup, B in threadgroup
template<int M, int C, int ADEV>
kernel void mmu(device const half * xh [[buffer(0)]], device float * out [[buffer(1)]], constant int & IT [[buffer(2)]], threadgroup half * sh [[threadgroup(0)]],
                uint tg [[threadgroup_position_in_grid]], ushort sg [[simdgroup_index_in_threadgroup]], ushort lane [[thread_index_in_simdgroup]]) {
  threadgroup half * stB = sh + sg*(C*32 + M*32);
  threadgroup half * stA = stB + C*32;
  for (int i = lane; i < C*32; i += 32) stB[i] = half(i % 7) * 0.01h;
  for (int i = lane; i < M*32; i += 32) stA[i] = half(i % 5) * 0.01h;
  simdgroup_barrier(mem_flags::mem_threadgroup);
  tensor<threadgroup half, dextents<int32_t, 2>, tensor_inline> sB(stB, dextents<int32_t, 2>(32, C), array<int32_t, 2>({1, 32}));
  tensor<threadgroup half, dextents<int32_t, 2>, tensor_inline> sA(stA, dextents<int32_t, 2>(32, M), array<int32_t, 2>({1, 32}));
  auto in = tensor((device half *) xh, dextents<int32_t, 2>(32*IT, M), array<int32_t, 2>({1, 32*IT}));
  constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(M, C, 32, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate);
  mpp::tensor_ops::matmul2d<desc, execution_simdgroups<1>> op;
  auto a0 = sA.template slice<32, M>(0, 0); auto b0 = sB.template slice<32, C>(0, 0);
  auto acc = op.template get_destination_cooperative_tensor<decltype(a0), decltype(b0), float>();
  for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0.0f;
  for (int s = 0; s < IT; s++) {
    if (ADEV) { auto a = in.template slice<32, M>(s*32, 0); op.run(a, b0, acc); }
    else op.run(a0, b0, acc);
  }
  float r = 0; for (ushort e = 0; e < acc.get_capacity(); e++) r += acc[e];
  out[(tg*8 + sg)*32 + lane] = r;
}
#define V(M,C,A) template [[host_name("mmu_" #M "_" #C "_" #A)]] kernel void mmu<M,C,A>(device const half *, device float *, constant int &, threadgroup half *, uint, ushort, ushort);
V(8,32,1) V(8,32,0) V(16,32,1) V(16,32,0) V(8,64,1) V(8,64,0) V(16,64,1) V(16,64,0) V(8,128,1) V(8,128,0) V(32,32,0) V(32,64,0) V(64,64,0)
