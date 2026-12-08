// harvest_fc lib.metallib outdir fn fcbase b0,b1,... : build one pipeline with bool function constants at fcbase+i
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
int main(int argc, char ** argv) { @autoreleasepool {
  if (argc < 6) { fprintf(stderr, "usage: harvest_fc lib outdir fn fcbase b0,b1,..\n"); return 1; }
  id<MTLDevice> d = MTLCreateSystemDefaultDevice(); NSError * e = nil;
  id<MTLLibrary> lib = [d newLibraryWithURL:[NSURL fileURLWithPath:@(argv[1])] error:&e];
  if (!lib) { NSLog(@"%@", e); return 1; }
  MTLFunctionConstantValues * cv = [MTLFunctionConstantValues new];
  int base = atoi(argv[4]), i = 0;
  for (char * t = strtok(argv[5], ","); t; t = strtok(NULL, ","), i++) { bool b = atoi(t) != 0; [cv setConstantValue:&b type:MTLDataTypeBool atIndex:base + i]; }
  id<MTLFunction> fn = [lib newFunctionWithName:@(argv[3]) constantValues:cv error:&e];
  if (!fn) { NSLog(@"%@", e); return 1; }
  MTLComputePipelineDescriptor * pd = [MTLComputePipelineDescriptor new]; pd.computeFunction = fn;
  id<MTLBinaryArchive> ar = [d newBinaryArchiveWithDescriptor:[MTLBinaryArchiveDescriptor new] error:&e];
  if (![ar addComputePipelineFunctionsWithDescriptor:pd error:&e]) { NSLog(@"%@", e); return 1; }
  NSString * out = [NSString stringWithFormat:@"%s/%s.bin", argv[2], argv[3]];
  if (![ar serializeToURL:[NSURL fileURLWithPath:out] error:&e]) { NSLog(@"%@", e); return 1; }
  printf("%s\n", out.UTF8String);
} return 0; }
