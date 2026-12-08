#include <metal_stdlib>
using namespace metal;
kernel void k0(uint t [[thread_position_in_grid]]) {}
kernel void k1(device float * o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t] = 1.0f; }
kernel void k2(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = a[t]; }
kernel void k3(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = a[t]*3.0f; }
kernel void k4(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = a[t]*3.0f + 1.0f; }
kernel void k5(device half * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = half(a[t]); }
kernel void k6(device half * o [[buffer(0)]], device const uchar * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = half(a[t]); }
kernel void k7(device half * o [[buffer(0)]], device const uchar * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = half(float(a[t])); }
kernel void k8(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], threadgroup float * s [[threadgroup(0)]], uint t [[thread_position_in_grid]], uint l [[thread_index_in_threadgroup]]) { s[l] = a[t]; threadgroup_barrier(mem_flags::mem_threadgroup); o[t] = s[l^1]; }
kernel void k9(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], threadgroup float * s [[threadgroup(0)]], uint t [[thread_position_in_grid]], uint l [[thread_index_in_threadgroup]]) { s[l] = a[t]; simdgroup_barrier(mem_flags::mem_threadgroup); o[t] = s[l^1]; }
kernel void k10(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { float x = a[t]; o[t] = x < 0 ? -x*3.0f : x*3.0f; }
kernel void k11(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = a[t] + a[t+1]; }
kernel void k12(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = simd_shuffle(a[t], t^3); }
kernel void k13(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = float(popcount(as_type<uint>(a[t]))); }
