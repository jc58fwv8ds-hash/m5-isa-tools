#include <metal_stdlib>
using namespace metal;

kernel void base(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = a[t]; }
kernel void v1(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { threadgroup float s[64]; s[t & 63] = a[t]; threadgroup_barrier(mem_flags::mem_threadgroup); o[t] = s[(t+1) & 63]; }
kernel void v2(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { threadgroup float s[256]; s[t & 255] = a[t]; threadgroup_barrier(mem_flags::mem_threadgroup); o[t] = s[(t+1) & 255]; }
