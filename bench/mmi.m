#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
int main() { @autoreleasepool {
  id<MTLDevice> d = MTLCreateSystemDefaultDevice(); id<MTLCommandQueue> q = [d newCommandQueue]; NSError * e = nil;
  MTLCompileOptions * o = [MTLCompileOptions new]; o.languageVersion = MTLLanguageVersion4_0;
  id<MTLLibrary> lib = [d newLibraryWithSource:[NSString stringWithContentsOfFile:@"mmi.metal" encoding:NSUTF8StringEncoding error:nil] options:o error:&e];
  if (!lib) { NSLog(@"%@", e); return 1; }
  int IT = 256, TGS = 640, NSG = 4;
  id<MTLBuffer> out = [d newBufferWithLength:TGS*8*32*4 options:MTLResourceStorageModeShared];
  const char * names[] = {"8_32_i8","16_32_i8","32_32_i8","8_32_f16","8_32_f16h"}; int Ms[] = {8,16,32,8,8}; int sz[] = {1,1,1,2,2};
  for (int w = 0; w < 2; w++) for (int c = 0; c < 5; c++) {
    id<MTLFunction> f = [lib newFunctionWithName:[NSString stringWithFormat:@"mmi_%s", names[c]]];
    id<MTLComputePipelineState> p = [d newComputePipelineStateWithFunction:f error:&e]; if (!p) { NSLog(@"%@", e); continue; }
    double best = 1e9;
    for (int rep = 0; rep < 4; rep++) {
      id<MTLCommandBuffer> cb = [q commandBuffer]; id<MTLComputeCommandEncoder> ce = [cb computeCommandEncoder];
      [ce setComputePipelineState:p]; [ce setBuffer:out offset:0 atIndex:1]; [ce setBytes:&IT length:4 atIndex:2];
      [ce setThreadgroupMemoryLength:NSG*(32*32 + Ms[c]*32)*sz[c] + 64 atIndex:0];
      [ce dispatchThreadgroups:MTLSizeMake(TGS, 1, 1) threadsPerThreadgroup:MTLSizeMake(32*NSG, 1, 1)];
      [ce endEncoding]; [cb commit]; [cb waitUntilCompleted]; best = MIN(best, cb.GPUEndTime - cb.GPUStartTime);
    }
    double ops = 2.0*Ms[c]*32*32*IT*NSG*TGS;
    if (w) printf("%-10s %7.1f us  %5.2f TOPS\n", names[c], best*1e6, ops/best/1e12);
  }
} return 0; }
