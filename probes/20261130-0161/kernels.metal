#include <metal_stdlib>
using namespace metal;

kernel void base(device uint * o [[buffer(0)]], device const uint * a [[buffer(1)]], device const uint * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { uint u = a[t], v = b[t]; o[t] = u; }
kernel void v1(device uint * o [[buffer(0)]], device const uint * a [[buffer(1)]], device const uint * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { uint u = a[t], v = b[t]; o[t] = (u >> 8) & 0xFFu; }
kernel void v2(device uint * o [[buffer(0)]], device const uint * a [[buffer(1)]], device const uint * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { uint u = a[t], v = b[t]; o[t] = (v >> 16) & 0xFFu; }
