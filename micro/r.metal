#include <metal_stdlib>
using namespace metal;
kernel void r1(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { float acc[1]; for (int j=0;j<1;j++) acc[j]=a[t+j];
 for (int r=0;r<8;r++) for (int j=0;j<1;j++) acc[j]=fma(acc[j],acc[(j+1)%1],a[t*r+j]);
 float s=0; for (int j=0;j<1;j++) s+=acc[j]*j; o[t]=s; }
kernel void r4(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { float acc[4]; for (int j=0;j<4;j++) acc[j]=a[t+j];
 for (int r=0;r<8;r++) for (int j=0;j<4;j++) acc[j]=fma(acc[j],acc[(j+1)%4],a[t*r+j]);
 float s=0; for (int j=0;j<4;j++) s+=acc[j]*j; o[t]=s; }
kernel void r16(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { float acc[16]; for (int j=0;j<16;j++) acc[j]=a[t+j];
 for (int r=0;r<8;r++) for (int j=0;j<16;j++) acc[j]=fma(acc[j],acc[(j+1)%16],a[t*r+j]);
 float s=0; for (int j=0;j<16;j++) s+=acc[j]*j; o[t]=s; }
kernel void r32(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { float acc[32]; for (int j=0;j<32;j++) acc[j]=a[t+j];
 for (int r=0;r<8;r++) for (int j=0;j<32;j++) acc[j]=fma(acc[j],acc[(j+1)%32],a[t*r+j]);
 float s=0; for (int j=0;j<32;j++) s+=acc[j]*j; o[t]=s; }
kernel void r64(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { float acc[64]; for (int j=0;j<64;j++) acc[j]=a[t+j];
 for (int r=0;r<8;r++) for (int j=0;j<64;j++) acc[j]=fma(acc[j],acc[(j+1)%64],a[t*r+j]);
 float s=0; for (int j=0;j<64;j++) s+=acc[j]*j; o[t]=s; }
kernel void r96(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { float acc[96]; for (int j=0;j<96;j++) acc[j]=a[t+j];
 for (int r=0;r<8;r++) for (int j=0;j<96;j++) acc[j]=fma(acc[j],acc[(j+1)%96],a[t*r+j]);
 float s=0; for (int j=0;j<96;j++) s+=acc[j]*j; o[t]=s; }
kernel void r128(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { float acc[128]; for (int j=0;j<128;j++) acc[j]=a[t+j];
 for (int r=0;r<8;r++) for (int j=0;j<128;j++) acc[j]=fma(acc[j],acc[(j+1)%128],a[t*r+j]);
 float s=0; for (int j=0;j<128;j++) s+=acc[j]*j; o[t]=s; }
kernel void r192(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { float acc[192]; for (int j=0;j<192;j++) acc[j]=a[t+j];
 for (int r=0;r<8;r++) for (int j=0;j<192;j++) acc[j]=fma(acc[j],acc[(j+1)%192],a[t*r+j]);
 float s=0; for (int j=0;j<192;j++) s+=acc[j]*j; o[t]=s; }
kernel void r256(device float * o [[buffer(0)]], device const float * a [[buffer(1)]], uint t [[thread_position_in_grid]]) { float acc[256]; for (int j=0;j<256;j++) acc[j]=a[t+j];
 for (int r=0;r<8;r++) for (int j=0;j<256;j++) acc[j]=fma(acc[j],acc[(j+1)%256],a[t*r+j]);
 float s=0; for (int j=0;j<256;j++) s+=acc[j]*j; o[t]=s; }