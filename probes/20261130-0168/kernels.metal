#include <metal_stdlib>
using namespace metal;

kernel void base(device float * o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t] = float(t); }
kernel void v1(device float * o [[buffer(0)]], device const ulong * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = float(uint(a[t]) ^ uint(a[t] >> 32)); }
kernel void v2(device float * o [[buffer(0)]], device const ulong * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = float(uint(a[t+3]) ^ uint(a[t+3] >> 32)); }
