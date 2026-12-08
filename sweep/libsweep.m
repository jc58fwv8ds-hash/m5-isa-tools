// libsweep lib.metallib outdir [max]: build every kernel function of a library into its own binary archive
// (outdir/<index>.bin). Function constants a kernel requires are set to zero / false / 1 for integer sizes.
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
int main(int argc, char ** argv) { @autoreleasepool {
  if (argc < 3) { fprintf(stderr, "usage: libsweep lib outdir [max]\n"); return 1; }
  id<MTLDevice> d = MTLCreateSystemDefaultDevice(); NSError * e = nil;
  id<MTLLibrary> lib = [d newLibraryWithURL:[NSURL fileURLWithPath:@(argv[1])] error:&e];
  if (!lib) { fprintf(stderr, "lib: %s\n", e.description.UTF8String); return 1; }
  int max = argc > 3 ? atoi(argv[3]) : 1000000, n = 0, ok = 0, idx = 0;
  for (NSString * name in lib.functionNames) {
    if (n >= max) break;
    id<MTLFunction> f0 = [lib newFunctionWithName:name];
    MTLFunctionConstantValues * cv = [MTLFunctionConstantValues new];
    if (!f0) {
      continue;
    }
    if (f0.functionType != MTLFunctionTypeKernel) continue;
    n++;
    for (NSString * k in f0.functionConstantsDictionary) {
      MTLFunctionConstant * c = f0.functionConstantsDictionary[k];
      uint8_t z[64] = {0}; if (c.type == MTLDataTypeShort || c.type == MTLDataTypeUShort || c.type == MTLDataTypeInt || c.type == MTLDataTypeUInt) z[0] = 1;
      [cv setConstantValue:z type:c.type atIndex:c.index];
    }
    id<MTLFunction> f = [lib newFunctionWithName:name constantValues:cv error:&e];
    if (!f) { fprintf(stderr, "fc %s\n", name.UTF8String); continue; }
    MTLComputePipelineDescriptor * pd = [MTLComputePipelineDescriptor new]; pd.computeFunction = f;
    id<MTLBinaryArchive> ar = [d newBinaryArchiveWithDescriptor:[MTLBinaryArchiveDescriptor new] error:&e];
    if (![ar addComputePipelineFunctionsWithDescriptor:pd error:&e]) { fprintf(stderr, "pso %s\n", name.UTF8String); continue; }
    NSString * out = [NSString stringWithFormat:@"%s/%05d.bin", argv[2], idx++];
    if (![ar serializeToURL:[NSURL fileURLWithPath:out] error:&e]) continue;
    printf("%05d %s\n", idx - 1, name.UTF8String); ok++;
  }
  fprintf(stderr, "kernels %d built %d\n", n, ok);
} return 0; }
