#include <metal_stdlib>
using namespace metal;

kernel void base(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { float x = a[t], y = b[t]; o[t] = x + y; }
kernel void v1(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { float x = a[t]; float s = 0; for (uint i = 0; i < 4u; i++) s += x * float(i); o[t] = s; }
kernel void v2(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { float x = a[t], y = b[t]; float s = 0; uint n = as_type<uint>(y) % 9u; for (uint i = 0; i < n; i++) s += x * float(i); o[t] = s; }
