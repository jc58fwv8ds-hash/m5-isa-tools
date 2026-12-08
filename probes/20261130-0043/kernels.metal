#include <metal_stdlib>
using namespace metal;

kernel void base(device float * o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t] = float(t); }
kernel void v1(device float * o [[buffer(0)]], device const half4 * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { half4 v = a[t]; o[t] = float(v.x+v.y+v.z+v.w); }
kernel void v2(device float * o [[buffer(0)]], device const half4 * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { half4 v = a[t+3]; o[t] = float(v.x+v.y+v.z+v.w); }
