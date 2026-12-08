#include <metal_stdlib>
using namespace metal;

kernel void base(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { float x = a[t], y = b[t]; o[t] = x; }
kernel void v1(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { float x = a[t], y = b[t]; if (x > y) o[t] = x; else o[t] = y*3.0f; }
kernel void v2(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { float x = a[t], y = b[t]; float s = 0; for (uint i = 0; i < as_type<uint>(y) % 17u; i++) s += x*float(i); o[t] = s; }
