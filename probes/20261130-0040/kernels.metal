#include <metal_stdlib>
using namespace metal;

kernel void base(device float * o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t] = float(t); }
kernel void v1(device float * o [[buffer(0)]], device const ushort * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = float(a[t]); }
kernel void v2(device float * o [[buffer(0)]], device const ushort * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = float(a[t+3]); }
