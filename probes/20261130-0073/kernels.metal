#include <metal_stdlib>
using namespace metal;

kernel void base(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = a[t]*2.0f; }
[[max_total_threads_per_threadgroup(1024)]] kernel void v1(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = a[t]*2.0f; }
