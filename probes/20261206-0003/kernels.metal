#include <metal_stdlib>
using namespace metal;

kernel void base(device uint * o [[buffer(0)]], device const uint * a [[buffer(1)]], uint t [[thread_position_in_grid]], uint l [[thread_index_in_threadgroup]]) { o[t] = a[t]; }
kernel void v1(device uint * o [[buffer(0)]], device const uint * a [[buffer(1)]], uint t [[thread_position_in_grid]], uint l [[thread_index_in_threadgroup]]) { threadgroup atomic_uint acc; if (l == 0) atomic_store_explicit(&acc, 0u, memory_order_relaxed); threadgroup_barrier(mem_flags::mem_threadgroup); atomic_fetch_add_explicit(&acc, a[t], memory_order_relaxed); threadgroup_barrier(mem_flags::mem_threadgroup); o[t] = atomic_load_explicit(&acc, memory_order_relaxed); }
kernel void v2(device uint * o [[buffer(0)]], device const uint * a [[buffer(1)]], uint t [[thread_position_in_grid]], uint l [[thread_index_in_threadgroup]]) { threadgroup atomic_uint acc; if (l == 0) atomic_store_explicit(&acc, 0u, memory_order_relaxed); threadgroup_barrier(mem_flags::mem_threadgroup); uint old = atomic_fetch_add_explicit(&acc, a[t], memory_order_relaxed); threadgroup_barrier(mem_flags::mem_threadgroup); o[t] = atomic_load_explicit(&acc, memory_order_relaxed) + old; }
