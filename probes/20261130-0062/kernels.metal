#include <metal_stdlib>
using namespace metal;

kernel void base(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { float s = a[t]+a[t+1]+a[t+2]+a[t+3]; o[t]=s; }
kernel void v1(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { float acc[128]; for (int j=0;j<128;j++) acc[j]=a[t+j]; for (int r=0;r<8;r++) for (int j=0;j<128;j++) acc[j]=fma(acc[j],acc[(j+1)%128],a[t*r+j]); float s=0; for (int j=0;j<128;j++) s+=acc[j]*j; o[t]=s; }
