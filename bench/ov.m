#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
int main(int argc, char ** argv) { @autoreleasepool {
  id<MTLDevice> d = MTLCreateSystemDefaultDevice(); id<MTLCommandQueue> q = [d newCommandQueue]; NSError * e = nil;
  NSString * src = [NSString stringWithContentsOfFile:@"ov.metal" encoding:NSUTF8StringEncoding error:nil];
  MTLCompileOptions * o = [MTLCompileOptions new]; o.languageVersion = MTLLanguageVersion4_0;
  id<MTLLibrary> lib = [d newLibraryWithSource:src options:o error:&e]; if (!lib) { NSLog(@"%@", e); return 1; }
  const int ITM = atoi(argv[1]), ITA = atoi(argv[2]), NSG = 4, TGS = 2000;
  id<MTLBuffer> xh = [d newBufferWithLength:32*ITM*16*2 options:MTLResourceStorageModeShared];
  memset(xh.contents, 0, xh.length);
  id<MTLBuffer> out = [d newBufferWithLength:TGS*32*32*4 options:MTLResourceStorageModeShared];
  double t[3];
  for (int mode = 0; mode < 3; mode++) {
    MTLFunctionConstantValues * cv = [MTLFunctionConstantValues new];
    [cv setConstantValue:&mode type:MTLDataTypeInt atIndex:0]; [cv setConstantValue:&ITM type:MTLDataTypeInt atIndex:1]; [cv setConstantValue:&ITA type:MTLDataTypeInt atIndex:2];
    id<MTLComputePipelineState> p = [d newComputePipelineStateWithFunction:[lib newFunctionWithName:@"ov" constantValues:cv error:&e] error:&e];
    double best = 1e9;
    for (int rep = 0; rep < 4; rep++) {
      id<MTLCommandBuffer> cb = [q commandBuffer]; id<MTLComputeCommandEncoder> ce = [cb computeCommandEncoder];
      [ce setComputePipelineState:p]; [ce setBuffer:xh offset:0 atIndex:0]; [ce setBuffer:out offset:0 atIndex:1];
      [ce setThreadgroupMemoryLength:NSG*32*32*2 atIndex:0];
      [ce dispatchThreadgroups:MTLSizeMake(TGS, 1, 1) threadsPerThreadgroup:MTLSizeMake(32*NSG, 1, 1)];
      [ce endEncoding]; [cb commit]; [cb waitUntilCompleted];
      best = MIN(best, (cb.GPUEndTime - cb.GPUStartTime)*1e6);
    }
    t[mode] = best;
  }
  printf("ITM %d ITA %d: all-mm %.0f us, all-alu %.0f us, mixed %.0f us  (no overlap -> %.0f, full overlap -> %.0f)\n",
         ITM, ITA, t[0], t[1], t[2], (t[0] + t[1])/2, MAX(t[0], t[1])/2);
} return 0; }
