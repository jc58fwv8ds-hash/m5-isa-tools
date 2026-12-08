#include <metal_stdlib>
using namespace metal;

kernel void base(device half * o [[buffer(0)]], device const half * a [[buffer(1)]], device const half * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { half p = a[t], q = b[t]; o[t] = p; }
kernel void v1(device half * o [[buffer(0)]], device const half * a [[buffer(1)]], device const half * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { half p = a[t], q = b[t]; o[t] = fma(p, q, 1.0h); }
kernel void v2(device half * o [[buffer(0)]], device const half * a [[buffer(1)]], device const half * b [[buffer(2)]], uint t [[thread_position_in_grid]]) { half p = a[t], q = b[t]; o[t] = fma(q, p, 2.0h); }
