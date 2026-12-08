// rtbench: runtime-layer micro-benchmarks for scope 4 (rtloop). One JSON object per run on stdout.
//   rtbench verify                 the same micro kernel twice (entry check: ratio within 5%)
//   rtbench dispatch N             empty dispatches: same encoder / new encoder / new command buffer
//   rtbench barrier N              memoryBarrier cost in a serial and a concurrent encoder
//   rtbench overlap K              K independent busy kernels: serial vs concurrent encoder
//   rtbench commit R               commit -> completion latency: waitUntilCompleted vs completion handler
//   rtbench event R                MTLSharedEvent GPU -> CPU: notify listener vs spinning on signaledValue
//   rtbench firsttouch MB          first write to a fresh buffer vs later writes (shared and private)
//   rtbench residency NBUF MB      a kernel reading NBUF buffers, with and without a residency set
//   rtbench compile                pipeline build: fresh source vs repeated (cache) vs from a binary archive
//   rtbench thermal SEC            the same kernel for SEC seconds: time series
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#include <mach/mach_time.h>
static id<MTLDevice> D; static id<MTLCommandQueue> Q; static id<MTLLibrary> L;
static double now_us(void) { static mach_timebase_info_data_t tb; if (!tb.denom) mach_timebase_info(&tb); return (double) mach_absolute_time() * tb.numer / tb.denom / 1e3; }
static NSString * SRC = @"#include <metal_stdlib>\nusing namespace metal;\n"
  "kernel void empty_k() {}\n"
  "kernel void write_k(device float * o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t] = float(t); }\n"
  "kernel void rmw_k(device float * o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t] = o[t] * 1.0001f + 1.0f; }\n"
  "kernel void busy_k(device float * o [[buffer(0)]], constant uint & n [[buffer(1)]], uint t [[thread_position_in_grid]]) {\n"
  "  float x = float(t); for (uint i = 0; i < n; i++) x = fma(x, 1.000001f, 0.5f); o[t] = x; }\n"
  "kernel void touch_k(device uint4 * o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t] = uint4(t); }\n"
  "kernel void sum_k(device const float * a [[buffer(0)]], device float * o [[buffer(1)]], uint t [[thread_position_in_grid]]) { o[t] = a[t * 64]; }\n";
static id<MTLComputePipelineState> P(NSString * n) { NSError * e = nil;
  id<MTLComputePipelineState> p = [D newComputePipelineStateWithFunction:[L newFunctionWithName:n] error:&e]; if (!p) { NSLog(@"%@", e); exit(1); } return p; }
static double gpu_us(id<MTLCommandBuffer> c) { return (c.GPUEndTime - c.GPUStartTime) * 1e6; }
static int cmpd(const void * a, const void * b) { double x = *(double *) a, y = *(double *) b; return x < y ? -1 : x > y; }
static void stats(NSMutableDictionary * r, NSString * k, double * v, int n) {
  qsort(v, n, sizeof(double), cmpd); double s = 0; for (int i = 0; i < n; i++) s += v[i];
  r[k] = @{@"median": @(v[n / 2]), @"p10": @(v[n / 10]), @"p90": @(v[n * 9 / 10]), @"mean": @(s / n), @"n": @(n)}; }
static NSString * err(id<MTLCommandBuffer> c) { return c.status == MTLCommandBufferStatusError ? [NSString stringWithFormat:@"%@", c.error] : nil; }
// one serial run of busy_k for the entry check and the thermal series
static double busy_once(id<MTLComputePipelineState> p, id<MTLBuffer> b, uint n, NSUInteger threads) {
  id<MTLCommandBuffer> c = [Q commandBuffer]; id<MTLComputeCommandEncoder> e = [c computeCommandEncoder];
  [e setComputePipelineState:p]; [e setBuffer:b offset:0 atIndex:0]; [e setBytes:&n length:4 atIndex:1];
  [e dispatchThreads:MTLSizeMake(threads, 1, 1) threadsPerThreadgroup:MTLSizeMake(256, 1, 1)]; [e endEncoding]; [c commit]; [c waitUntilCompleted];
  return gpu_us(c); }
int main(int argc, char ** argv) { @autoreleasepool {
  if (argc < 2) { fprintf(stderr, "usage: see source\n"); return 1; }
  D = MTLCreateSystemDefaultDevice(); Q = [D newCommandQueue]; NSError * e = nil;
  L = [D newLibraryWithSource:SRC options:nil error:&e]; if (!L) { NSLog(@"%@", e); return 1; }
  NSString * cmd = @(argv[1]); int a1 = argc > 2 ? atoi(argv[2]) : 0, a2 = argc > 3 ? atoi(argv[3]) : 0;
  NSMutableDictionary * r = [NSMutableDictionary dictionary]; r[@"cmd"] = cmd; r[@"device"] = D.name;
  if ([cmd isEqual:@"verify"]) {
    id<MTLComputePipelineState> p = P(@"busy_k"); id<MTLBuffer> b = [D newBufferWithLength:4 << 20 options:MTLResourceStorageModePrivate];
    double t0 = now_us(); while (now_us() - t0 < 3e5) busy_once(p, b, 2000, 1 << 18);   // warm the clock up
    double v1[5], v2[5]; for (int i = 0; i < 5; i++) v1[i] = busy_once(p, b, 2000, 1 << 18); for (int i = 0; i < 5; i++) v2[i] = busy_once(p, b, 2000, 1 << 18);
    qsort(v1, 5, sizeof(double), cmpd); qsort(v2, 5, sizeof(double), cmpd); double x = v1[2], y = v2[2];
    r[@"run1_us"] = @(x); r[@"run2_us"] = @(y); r[@"ratio"] = @(x > y ? x / y : y / x); r[@"pass"] = @((x > y ? x / y : y / x) < 1.05);
    r[@"input"] = @{@"kernel": @"busy_k", @"iters": @2000, @"threads": @(1 << 18), @"seed": @"none (deterministic: x = t)"};
  } else if ([cmd isEqual:@"dispatch"]) {
    int N = a1 ? a1 : 2000; id<MTLComputePipelineState> p = P(@"empty_k"); MTLSize one = MTLSizeMake(1, 1, 1), tg = MTLSizeMake(32, 1, 1);
    for (int rep = 0; rep < 2; rep++) {   // rep 0 warms up
      id<MTLCommandBuffer> c = [Q commandBuffer]; id<MTLComputeCommandEncoder> en = [c computeCommandEncoder]; [en setComputePipelineState:p];
      for (int i = 0; i < N; i++) [en dispatchThreadgroups:one threadsPerThreadgroup:tg];
      [en endEncoding]; double t0 = now_us(); [c commit]; [c waitUntilCompleted];
      if (rep) { r[@"same_encoder_gpu_us_per"] = @(gpu_us(c) / N); r[@"same_encoder_wall_us_per"] = @((now_us() - t0) / N); }
      c = [Q commandBuffer];
      for (int i = 0; i < N; i++) { id<MTLComputeCommandEncoder> x = [c computeCommandEncoder]; [x setComputePipelineState:p]; [x dispatchThreadgroups:one threadsPerThreadgroup:tg]; [x endEncoding]; }
      t0 = now_us(); [c commit]; [c waitUntilCompleted];
      if (rep) { r[@"new_encoder_gpu_us_per"] = @(gpu_us(c) / N); r[@"new_encoder_wall_us_per"] = @((now_us() - t0) / N); }
      NSMutableArray * cs = [NSMutableArray array]; double t1 = now_us();
      for (int i = 0; i < N; i++) { id<MTLCommandBuffer> y = [Q commandBuffer]; id<MTLComputeCommandEncoder> x = [y computeCommandEncoder]; [x setComputePipelineState:p]; [x dispatchThreadgroups:one threadsPerThreadgroup:tg]; [x endEncoding]; [y commit]; [cs addObject:y]; }
      [cs.lastObject waitUntilCompleted];
      if (rep) { id<MTLCommandBuffer> f = cs.firstObject, l = cs.lastObject;
        r[@"new_cmdbuf_wall_us_per"] = @((now_us() - t1) / N); r[@"new_cmdbuf_gpu_span_us_per"] = @((l.GPUEndTime - f.GPUStartTime) * 1e6 / N);
        double * v = malloc(sizeof(double) * N); for (int i = 0; i < N; i++) v[i] = gpu_us(cs[i]); stats(r, @"new_cmdbuf_gpu_us_each", v, N); free(v); }
    }
    r[@"N"] = @(N);
  } else if ([cmd isEqual:@"barrier"]) {
    int N = a1 ? a1 : 2000; id<MTLComputePipelineState> p = P(@"rmw_k"); id<MTLBuffer> b = [D newBufferWithLength:4096 options:MTLResourceStorageModePrivate];
    for (int rep = 0; rep < 2; rep++) for (int conc = 0; conc < 2; conc++) for (int bar = 0; bar < 2; bar++) {
      id<MTLCommandBuffer> c = [Q commandBuffer];
      id<MTLComputeCommandEncoder> en = conc ? [c computeCommandEncoderWithDispatchType:MTLDispatchTypeConcurrent] : [c computeCommandEncoder];
      [en setComputePipelineState:p]; [en setBuffer:b offset:0 atIndex:0];
      for (int i = 0; i < N; i++) { [en dispatchThreadgroups:MTLSizeMake(1, 1, 1) threadsPerThreadgroup:MTLSizeMake(32, 1, 1)]; if (bar) [en memoryBarrierWithScope:MTLBarrierScopeBuffers]; }
      [en endEncoding]; [c commit]; [c waitUntilCompleted];
      if (rep) r[[NSString stringWithFormat:@"%@_%@_gpu_us_per", conc ? @"concurrent" : @"serial", bar ? @"barrier" : @"nobarrier"]] = @(gpu_us(c) / N);
    }
    r[@"N"] = @(N);
  } else if ([cmd isEqual:@"overlap"]) {
    int K = a1 ? a1 : 8; uint n = 20000; id<MTLComputePipelineState> p = P(@"busy_k");
    NSMutableArray * bs = [NSMutableArray array]; for (int i = 0; i < K; i++) [bs addObject:[D newBufferWithLength:4096 options:MTLResourceStorageModePrivate]];
    for (int rep = 0; rep < 2; rep++) for (int conc = 0; conc < 2; conc++) {
      id<MTLCommandBuffer> c = [Q commandBuffer];
      id<MTLComputeCommandEncoder> en = conc ? [c computeCommandEncoderWithDispatchType:MTLDispatchTypeConcurrent] : [c computeCommandEncoder];
      [en setComputePipelineState:p]; [en setBytes:&n length:4 atIndex:1];
      for (int i = 0; i < K; i++) { [en setBuffer:bs[i] offset:0 atIndex:0]; [en dispatchThreads:MTLSizeMake(1024, 1, 1) threadsPerThreadgroup:MTLSizeMake(256, 1, 1)]; }
      [en endEncoding]; [c commit]; [c waitUntilCompleted];
      if (rep) r[conc ? @"concurrent_gpu_us" : @"serial_gpu_us"] = @(gpu_us(c));
    }
    r[@"K"] = @(K); r[@"kernel"] = @"busy_k 1024 threads x 20000 fma (4 threadgroups)";
    r[@"overlap_ratio"] = @([r[@"serial_gpu_us"] doubleValue] / [r[@"concurrent_gpu_us"] doubleValue]);
  } else if ([cmd isEqual:@"commit"]) {
    int R = a1 ? a1 : 200; id<MTLComputePipelineState> p = P(@"empty_k");
    double * w = malloc(sizeof(double) * R), * h = malloc(sizeof(double) * R), * g = malloc(sizeof(double) * R);
    for (int i = 0; i < R + 10; i++) {
      id<MTLCommandBuffer> c = [Q commandBuffer]; id<MTLComputeCommandEncoder> x = [c computeCommandEncoder]; [x setComputePipelineState:p];
      [x dispatchThreadgroups:MTLSizeMake(1, 1, 1) threadsPerThreadgroup:MTLSizeMake(32, 1, 1)]; [x endEncoding];
      double t0 = now_us(); [c commit]; [c waitUntilCompleted]; double t1 = now_us();
      if (i >= 10) { w[i - 10] = t1 - t0; g[i - 10] = (c.GPUStartTime * 1e6) - t0; }   // GPUStartTime is on the same host clock (seconds)
      dispatch_semaphore_t s = dispatch_semaphore_create(0);
      c = [Q commandBuffer]; x = [c computeCommandEncoder]; [x setComputePipelineState:p];
      [x dispatchThreadgroups:MTLSizeMake(1, 1, 1) threadsPerThreadgroup:MTLSizeMake(32, 1, 1)]; [x endEncoding];
      [c addCompletedHandler:^(id<MTLCommandBuffer> cb) { dispatch_semaphore_signal(s); }];
      t0 = now_us(); [c commit]; dispatch_semaphore_wait(s, DISPATCH_TIME_FOREVER); t1 = now_us();
      if (i >= 10) h[i - 10] = t1 - t0;
    }
    stats(r, @"wait_until_completed_us", w, R); stats(r, @"completion_handler_us", h, R); stats(r, @"commit_to_gpu_start_us", g, R);
  } else if ([cmd isEqual:@"event"]) {
    int R = a1 ? a1 : 200; id<MTLComputePipelineState> p = P(@"empty_k"); id<MTLSharedEvent> ev = [D newSharedEvent];
    MTLSharedEventListener * li = [[MTLSharedEventListener alloc] initWithDispatchQueue:dispatch_queue_create("ev", DISPATCH_QUEUE_SERIAL)];
    double * nl = malloc(sizeof(double) * R), * sp = malloc(sizeof(double) * R); uint64_t v = 0;
    for (int i = 0; i < R + 10; i++) for (int mode = 0; mode < 2; mode++) {
      id<MTLCommandBuffer> c = [Q commandBuffer]; id<MTLComputeCommandEncoder> x = [c computeCommandEncoder]; [x setComputePipelineState:p];
      [x dispatchThreadgroups:MTLSizeMake(1, 1, 1) threadsPerThreadgroup:MTLSizeMake(32, 1, 1)]; [x endEncoding];
      [c encodeSignalEvent:ev value:++v];
      __block double tw = 0; dispatch_semaphore_t s = dispatch_semaphore_create(0);
      if (mode == 0) [ev notifyListener:li atValue:v block:^(id<MTLSharedEvent> E, uint64_t val) { tw = now_us(); dispatch_semaphore_signal(s); }];
      [c commit];
      if (mode == 0) dispatch_semaphore_wait(s, DISPATCH_TIME_FOREVER); else { while (ev.signaledValue < v) {}
        tw = now_us(); }
      [c waitUntilCompleted];
      if (i >= 10) (mode ? sp : nl)[i - 10] = tw - c.GPUEndTime * 1e6;
    }
    stats(r, @"gpu_end_to_listener_us", nl, R); stats(r, @"gpu_end_to_spin_us", sp, R);
    r[@"note"] = @"GPUEndTime (host clock) to the CPU seeing the signal; the event signal is encoded after the kernel in the same command buffer";
  } else if ([cmd isEqual:@"firsttouch"]) {
    int MB = a1 ? a1 : 256; NSUInteger n = (NSUInteger) MB << 20; id<MTLComputePipelineState> p = P(@"touch_k");
    for (int priv = 0; priv < 2; priv++) {
      id<MTLBuffer> b = [D newBufferWithLength:n options:priv ? MTLResourceStorageModePrivate : MTLResourceStorageModeShared];
      NSMutableArray * t = [NSMutableArray array];
      for (int k = 0; k < 4; k++) {
        id<MTLCommandBuffer> c = [Q commandBuffer]; id<MTLComputeCommandEncoder> x = [c computeCommandEncoder]; [x setComputePipelineState:p]; [x setBuffer:b offset:0 atIndex:0];
        [x dispatchThreads:MTLSizeMake(n / 16, 1, 1) threadsPerThreadgroup:MTLSizeMake(256, 1, 1)]; [x endEncoding]; [c commit]; [c waitUntilCompleted];
        [t addObject:@(gpu_us(c))];
      }
      r[priv ? @"private_gpu_us_runs" : @"shared_gpu_us_runs"] = t;
    }
    r[@"MB"] = @(MB);
  } else if ([cmd isEqual:@"residency"]) {
    int NB = a1 ? a1 : 64, MB = a2 ? a2 : 16; NSUInteger n = (NSUInteger) MB << 20; id<MTLComputePipelineState> p = P(@"sum_k");
    NSMutableArray * bs = [NSMutableArray array]; for (int i = 0; i < NB; i++) [bs addObject:[D newBufferWithLength:n options:MTLResourceStorageModePrivate]];
    id<MTLBuffer> o = [D newBufferWithLength:n / 64 options:MTLResourceStorageModePrivate];
    MTLResidencySetDescriptor * rd = [MTLResidencySetDescriptor new]; rd.initialCapacity = NB + 1;
    id<MTLResidencySet> rs = [D newResidencySetWithDescriptor:rd error:&e];
    for (id<MTLBuffer> b in bs) [rs addAllocation:b]; [rs addAllocation:o]; [rs commit]; [rs requestResidency];
    for (int rep = 0; rep < 3; rep++) for (int use = 0; use < 2; use++) {
      id<MTLCommandBuffer> c = [Q commandBuffer]; if (use) [c useResidencySet:rs];
      id<MTLComputeCommandEncoder> x = [c computeCommandEncoder]; [x setComputePipelineState:p]; [x setBuffer:o offset:0 atIndex:1];
      for (id<MTLBuffer> b in bs) { [x setBuffer:b offset:0 atIndex:0]; [x dispatchThreads:MTLSizeMake(n / 256, 1, 1) threadsPerThreadgroup:MTLSizeMake(256, 1, 1)]; }
      [x endEncoding]; double t0 = now_us(); [c commit]; [c waitUntilCompleted];
      if (rep) { r[[NSString stringWithFormat:@"%@_gpu_us_rep%d", use ? @"with_set" : @"without_set", rep]] = @(gpu_us(c));
                 r[[NSString stringWithFormat:@"%@_wall_us_rep%d", use ? @"with_set" : @"without_set", rep]] = @(now_us() - t0); }
    }
    r[@"buffers"] = @(NB); r[@"MB_each"] = @(MB);
  } else if ([cmd isEqual:@"compile"]) {
    NSString * u = [NSString stringWithFormat:@"%llu", mach_absolute_time()];
    NSString * s1 = [SRC stringByAppendingFormat:@"kernel void fresh_%@(device float * o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t] = sin(float(t)) * %@.0f; }\n", u, u];
    double t0 = now_us(); id<MTLLibrary> l1 = [D newLibraryWithSource:s1 options:nil error:&e]; double t1 = now_us();
    id<MTLFunction> f = [l1 newFunctionWithName:[@"fresh_" stringByAppendingString:u]];
    id<MTLComputePipelineState> p1 = [D newComputePipelineStateWithFunction:f error:&e]; double t2 = now_us();
    id<MTLComputePipelineState> p2 = [D newComputePipelineStateWithFunction:f error:&e]; double t3 = now_us();
    id<MTLLibrary> l2 = [D newLibraryWithSource:s1 options:nil error:&e]; double t4 = now_us();
    id<MTLComputePipelineState> p3 = [D newComputePipelineStateWithFunction:[l2 newFunctionWithName:[@"fresh_" stringByAppendingString:u]] error:&e]; double t5 = now_us();
    MTLComputePipelineDescriptor * pd = [MTLComputePipelineDescriptor new]; pd.computeFunction = f;
    id<MTLBinaryArchive> ar = [D newBinaryArchiveWithDescriptor:[MTLBinaryArchiveDescriptor new] error:&e]; [ar addComputePipelineFunctionsWithDescriptor:pd error:&e];
    NSURL * url = [NSURL fileURLWithPath:[NSString stringWithFormat:@"%@/rtbench_ar_%@.bin", NSTemporaryDirectory(), u]]; [ar serializeToURL:url error:&e];
    MTLBinaryArchiveDescriptor * ad = [MTLBinaryArchiveDescriptor new]; ad.url = url; id<MTLBinaryArchive> ar2 = [D newBinaryArchiveWithDescriptor:ad error:&e];
    MTLComputePipelineDescriptor * pd2 = [MTLComputePipelineDescriptor new]; pd2.computeFunction = [l2 newFunctionWithName:[@"fresh_" stringByAppendingString:u]]; pd2.binaryArchives = @[ar2];
    double t6 = now_us(); id<MTLComputePipelineState> p4 = [D newComputePipelineStateWithDescriptor:pd2 options:MTLPipelineOptionFailOnBinaryArchiveMiss reflection:nil error:&e]; double t7 = now_us();
    [[NSFileManager defaultManager] removeItemAtURL:url error:nil];
    r[@"source_to_library_us"] = @(t1 - t0); r[@"fresh_pipeline_us"] = @(t2 - t1); r[@"same_function_again_us"] = @(t3 - t2);
    r[@"same_source_library_again_us"] = @(t4 - t3); r[@"pipeline_from_new_library_same_source_us"] = @(t5 - t4);
    r[@"pipeline_from_binary_archive_us"] = @(t7 - t6); r[@"archive_hit"] = @(p4 != nil); (void) p1; (void) p2; (void) p3;
  } else if ([cmd isEqual:@"thermal"]) {
    int S = a1 ? a1 : 30; id<MTLComputePipelineState> p = P(@"busy_k"); id<MTLBuffer> b = [D newBufferWithLength:4 << 20 options:MTLResourceStorageModePrivate];
    NSMutableArray * ts = [NSMutableArray array]; double t0 = now_us();
    while (now_us() - t0 < S * 1e6) [ts addObject:@[@((now_us() - t0) / 1e6), @(busy_once(p, b, 20000, 1 << 18))]];
    r[@"series_s_us"] = ts; r[@"kernel"] = @"busy_k 262144 threads x 20000 fma";
  } else if ([cmd isEqual:@"ramp"]) {   // idle for IDLE ms, then the same kernel back to back for 1.5 s: the clock ramp
    int IDLE = a1 ? a1 : 3000; id<MTLComputePipelineState> p = P(@"busy_k"); id<MTLBuffer> b = [D newBufferWithLength:4 << 20 options:MTLResourceStorageModePrivate];
    busy_once(p, b, 10, 256); usleep(IDLE * 1000);
    NSMutableArray * ts = [NSMutableArray array]; double t0 = now_us();
    while (now_us() - t0 < 1.5e6) [ts addObject:@[@((now_us() - t0) / 1e3), @(busy_once(p, b, 2000, 1 << 18))]];
    r[@"idle_ms"] = @(IDLE); r[@"series_ms_us"] = ts; r[@"kernel"] = @"busy_k 262144 threads x 2000 fma";
  } else { fprintf(stderr, "unknown %s\n", argv[1]); return 1; }
  NSData * j = [NSJSONSerialization dataWithJSONObject:r options:0 error:&e]; fwrite(j.bytes, 1, j.length, stdout); printf("\n");
} return 0; }
