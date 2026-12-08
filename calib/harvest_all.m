#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
int main(int argc, char ** argv) { @autoreleasepool {
  id<MTLDevice> d = MTLCreateSystemDefaultDevice(); NSError * e = nil;
  NSString * src = [NSString stringWithContentsOfFile:@(argv[1]) encoding:NSUTF8StringEncoding error:nil];
  MTLCompileOptions * o = [MTLCompileOptions new]; o.languageVersion = MTLLanguageVersion4_0;
  id<MTLLibrary> lib = [d newLibraryWithSource:src options:o error:&e]; if (!lib) { NSLog(@"%@", e); return 1; }
  for (NSString * n in lib.functionNames) {
    MTLComputePipelineDescriptor * pd = [MTLComputePipelineDescriptor new]; pd.computeFunction = [lib newFunctionWithName:n];
    id<MTLBinaryArchive> ar = [d newBinaryArchiveWithDescriptor:[MTLBinaryArchiveDescriptor new] error:&e];
    [ar addComputePipelineFunctionsWithDescriptor:pd error:&e];
    [ar serializeToURL:[NSURL fileURLWithPath:[NSString stringWithFormat:@"%s/%@.bin", argv[2], n]] error:&e];
  }
} return 0; }
