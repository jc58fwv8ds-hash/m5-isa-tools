#include <metal_stdlib>
using namespace metal;

kernel void base(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { float x = a[t], y = b[t]; o[t] = x; }
kernel void v1(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { float x = a[t], y = b[t]; o[t] = x < y ? x : y*2.0f; }
kernel void v2(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { float x = a[t], y = b[t]; o[t] = y < x ? y : x*2.0f; }
