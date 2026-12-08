#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
int main() { @autoreleasepool {
  id<MTLDevice> d = MTLCreateSystemDefaultDevice(); id<MTLCommandQueue> q = [d newCommandQueue]; NSError * e = nil;
  MTLCompileOptions * o = [MTLCompileOptions new]; o.languageVersion = MTLLanguageVersion4_0;
  id<MTLLibrary> lib = [d newLibraryWithSource:[NSString stringWithContentsOfFile:@"mmu.metal" encoding:NSUTF8StringEncoding error:nil] options:o error:&e];
  if (!lib) { NSLog(@"%@", e); return 1; }
  int IT = 256, TGS = 640, NSG = 4;
  id<MTLBuffer> xh = [d newBufferWithLength:32*IT*64*2 options:MTLResourceStorageModeShared]; memset(xh.contents, 0, xh.length);
  id<MTLBuffer> out = [d newBufferWithLength:TGS*8*32*4 options:MTLResourceStorageModeShared];
  int cfg[][3] = {{8,32,1},{8,32,0},{16,32,1},{16,32,0},{8,64,1},{8,64,0},{16,64,1},{16,64,0},{8,128,1},{8,128,0},{32,32,0},{32,64,0},{64,64,0}};
  for (int w = 0; w < 2; w++) for (int c = 0; c < 13; c++) {
    int M = cfg[c][0], C = cfg[c][1], A = cfg[c][2];
    id<MTLComputePipelineState> p = [d newComputePipelineStateWithFunction:[lib newFunctionWithName:[NSString stringWithFormat:@"mmu_%d_%d_%d", M, C, A]] error:&e];
    double best = 1e9;
    for (int rep = 0; rep < 4; rep++) {
      id<MTLCommandBuffer> cb = [q commandBuffer]; id<MTLComputeCommandEncoder> ce = [cb computeCommandEncoder];
      [ce setComputePipelineState:p]; [ce setBuffer:xh offset:0 atIndex:0]; [ce setBuffer:out offset:0 atIndex:1]; [ce setBytes:&IT length:4 atIndex:2];
      [ce setThreadgroupMemoryLength:NSG*(C*32 + M*32)*2 atIndex:0];
      [ce dispatchThreadgroups:MTLSizeMake(TGS, 1, 1) threadsPerThreadgroup:MTLSizeMake(32*NSG, 1, 1)];
      [ce endEncoding]; [cb commit]; [cb waitUntilCompleted]; best = MIN(best, cb.GPUEndTime - cb.GPUStartTime);
    }
    double flops = 2.0*M*C*32*IT*NSG*TGS;
    if (w) printf("M %2d C %3d A from %s: %7.1f us  %5.2f TFLOPS (useful at 8 tokens: %5.2f)\n", M, C, A ? "device" : "tgroup", best*1e6, flops/best/1e12, flops/best/1e12*8/M);
  }
} return 0; }
