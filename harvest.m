// compile a Metal source, build one compute pipeline into a binary archive and serialize it (GPU machine code)
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
int main(int argc, char ** argv) { @autoreleasepool {
  if (argc < 4) { fprintf(stderr, "usage: harvest src.metal function out.bin [-Dmacro ...]\n"); return 1; }
  id<MTLDevice> d = MTLCreateSystemDefaultDevice();
  NSString * src = [NSString stringWithContentsOfFile:@(argv[1]) encoding:NSUTF8StringEncoding error:nil];
  MTLCompileOptions * o = [MTLCompileOptions new]; o.languageVersion = MTLLanguageVersion4_0;
  NSError * e = nil; id<MTLLibrary> lib = [d newLibraryWithSource:src options:o error:&e];
  if (!lib) { NSLog(@"%@", e); return 1; }
  MTLComputePipelineDescriptor * pd = [MTLComputePipelineDescriptor new];
  pd.computeFunction = [lib newFunctionWithName:@(argv[2])];
  if (!pd.computeFunction) { fprintf(stderr, "no function %s\n", argv[2]); return 1; }
  MTLBinaryArchiveDescriptor * ad = [MTLBinaryArchiveDescriptor new];
  id<MTLBinaryArchive> ar = [d newBinaryArchiveWithDescriptor:ad error:&e];
  if (![ar addComputePipelineFunctionsWithDescriptor:pd error:&e]) { NSLog(@"%@", e); return 1; }
  if (![ar serializeToURL:[NSURL fileURLWithPath:@(argv[3])] error:&e]) { NSLog(@"%@", e); return 1; }
  id<MTLComputePipelineState> ps = [d newComputePipelineStateWithDescriptor:pd options:0 reflection:nil error:&e];
  printf("%s: maxThreads %lu, threadExecutionWidth %lu, staticTG %lu\n", argv[2], (unsigned long) ps.maxTotalThreadsPerThreadgroup,
         (unsigned long) ps.threadExecutionWidth, (unsigned long) ps.staticThreadgroupMemoryLength);
} return 0; }
