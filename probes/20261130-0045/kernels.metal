#include <metal_stdlib>
using namespace metal;

kernel void base(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], threadgroup float * s [[threadgroup(0)]], uint t [[thread_position_in_grid]], uint l [[thread_index_in_threadgroup]]) { s[l] = a[t]; o[t] = s[l^1]; }
kernel void v1(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], threadgroup float * s [[threadgroup(0)]], uint t [[thread_position_in_grid]], uint l [[thread_index_in_threadgroup]]) { s[l] = a[t]; threadgroup_barrier(mem_flags::mem_threadgroup); o[t] = s[l^1]; }
kernel void v2(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], threadgroup float * s [[threadgroup(0)]], uint t [[thread_position_in_grid]], uint l [[thread_index_in_threadgroup]]) { s[l] = a[t]; simdgroup_barrier(mem_flags::mem_threadgroup); o[t] = s[l^1]; }
