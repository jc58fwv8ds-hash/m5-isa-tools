#include <metal_stdlib>
using namespace metal;

kernel void base(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = a[t]; }
kernel void v1(device float4 * o [[buffer(0)]], device const float4 * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = a[t]; }
kernel void v2(device float4 * o [[buffer(0)]], device const float4 * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = a[t + 3]; }
