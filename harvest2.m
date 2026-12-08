#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
// harvest2 lib.metallib out_dir fn [fn...] : per function, serialize the pipeline into an archive (GPU machine code)
int main(int argc, char ** argv) { @autoreleasepool {
  id<MTLDevice> d = MTLCreateSystemDefaultDevice(); NSError * e = nil;
  id<MTLLibrary> lib = [d newLibraryWithURL:[NSURL fileURLWithPath:@(argv[1])] error:&e];
  if (!lib) { NSLog(@"%@", e); return 1; }
  for (int i = 3; i < argc; i++) {
    MTLFunctionConstantValues * cv = [MTLFunctionConstantValues new];
    if (getenv("FCMMA")) {   // llama.cpp mul_mv_mma function constants (FC_MUL_MV_MMA = 2300): nsg, ne12, r2, r3, ne00, add
      short nsg = atoi(getenv("FCMMA")), one = 1; int32_t ne00 = 0; bool add = false;
      [cv setConstantValue:&nsg type:MTLDataTypeShort atIndex:2300]; [cv setConstantValue:&one type:MTLDataTypeShort atIndex:2301];
      [cv setConstantValue:&one type:MTLDataTypeShort atIndex:2302]; [cv setConstantValue:&one type:MTLDataTypeShort atIndex:2303];
      [cv setConstantValue:&ne00 type:MTLDataTypeInt atIndex:2304]; [cv setConstantValue:&add type:MTLDataTypeBool atIndex:2305];
    }
    id<MTLFunction> fn = [lib newFunctionWithName:@(argv[i]) constantValues:cv error:&e];
    if (!fn) { fn = [lib newFunctionWithName:@(argv[i])]; }
    if (!fn) { fprintf(stderr, "no fn %s (%s)\n", argv[i], e.description.UTF8String); continue; }
    MTLComputePipelineDescriptor * pd = [MTLComputePipelineDescriptor new]; pd.computeFunction = fn;
    id<MTLBinaryArchive> ar = [d newBinaryArchiveWithDescriptor:[MTLBinaryArchiveDescriptor new] error:&e];
    if (![ar addComputePipelineFunctionsWithDescriptor:pd error:&e]) { NSLog(@"%s %@", argv[i], e); continue; }
    NSString * out = [NSString stringWithFormat:@"%s/%s.bin", argv[2], argv[i]];
    [ar serializeToURL:[NSURL fileURLWithPath:out] error:&e];
    id<MTLComputePipelineState> ps = [d newComputePipelineStateWithDescriptor:pd options:0 reflection:nil error:&e];
    printf("%-50s maxThreads %4lu staticTG %6lu\n", argv[i], (unsigned long) ps.maxTotalThreadsPerThreadgroup, (unsigned long) ps.staticThreadgroupMemoryLength);
  }
} return 0; }
