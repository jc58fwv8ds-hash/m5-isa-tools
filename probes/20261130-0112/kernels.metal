#include <metal_stdlib>
using namespace metal;

kernel void base(device atomic_uint * c [[buffer(1)]], device uint * o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t] = 1u; }
kernel void v1(device atomic_uint * c [[buffer(1)]], device uint * o [[buffer(0)]], uint t [[thread_position_in_grid]]) { atomic_fetch_or_explicit(&c[t & 7], 0x0Fu, memory_order_relaxed); }
kernel void v2(device atomic_uint * c [[buffer(1)]], device uint * o [[buffer(0)]], uint t [[thread_position_in_grid]]) { atomic_fetch_or_explicit(&c[(t + 1) & 7], 0x0Fu, memory_order_relaxed); }
