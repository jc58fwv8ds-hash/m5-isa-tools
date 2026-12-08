#include <metal_stdlib>
using namespace metal;

kernel void base(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { float x = a[t], y = b[t]; o[t] = x + y; }
kernel void v1(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { float x = a[t]; o[t] = x + 0.5f; }
kernel void v2(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { float x = a[t]; o[t] = x + 1.0f; }
kernel void v3(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { float x = a[t]; o[t] = x + 3.25f; }
kernel void v4(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { float x = a[t]; o[t] = x + 100.0f; }
kernel void v5(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { float x = a[t]; o[t] = x + 0.1f; }
kernel void v6(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { float x = a[t]; o[t] = x + -2.0f; }
