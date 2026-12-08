// evane: scope 4 sync/shared_event_gpu_ane. The handoff rem5-ane.mm uses between the GPU and the Neural Engine, rebuilt
// with public APIs: command buffer 1 runs a kernel and signals a start event; an MTLSharedEventListener block runs an
// evaluation on the Neural Engine (Core ML, here, where the engine calls _ANEClient directly) and sets a done event;
// command buffer 2 waits on the done event and runs a kernel. One JSON object on stdout.
//   evane MODEL.mlpackage R UNITS     UNITS: ane (CPU and Neural Engine), cpu (CPU only), none (listener without evaluation)
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#import <CoreML/CoreML.h>
#include <mach/mach_time.h>
static double now_us(void) { static mach_timebase_info_data_t tb; if (!tb.denom) mach_timebase_info(&tb); return (double) mach_absolute_time() * tb.numer / tb.denom / 1e3; }
static int cmpd(const void * a, const void * b) { double x = *(double *) a, y = *(double *) b; return x < y ? -1 : x > y; }
static void stats(NSMutableDictionary * r, NSString * k, double * v, int n) {
  qsort(v, n, sizeof(double), cmpd); double s = 0; for (int i = 0; i < n; i++) s += v[i];
  r[k] = @{@"median": @(v[n / 2]), @"p10": @(v[n / 10]), @"p90": @(v[n * 9 / 10]), @"mean": @(s / n), @"n": @(n)}; }
int main(int argc, char ** argv) { @autoreleasepool {
  if (argc < 4) { fprintf(stderr, "usage: evane MODEL.mlpackage R ane|cpu|none\n"); return 1; }
  NSError * e = nil; int R = atoi(argv[2]); NSString * units = @(argv[3]);
  NSMutableDictionary * r = [NSMutableDictionary dictionary]; r[@"cmd"] = @"evane"; r[@"units"] = units; r[@"model"] = @(argv[1]).lastPathComponent;
  MLModel * m = nil; MLDictionaryFeatureProvider * fin = nil;
  if (![units isEqual:@"none"]) {
    double t0 = now_us(); NSURL * url = [MLModel compileModelAtURL:[NSURL fileURLWithPath:@(argv[1])] error:&e]; if (!url) { NSLog(@"%@", e); return 1; }
    MLModelConfiguration * cfg = [MLModelConfiguration new];
    cfg.computeUnits = [units isEqual:@"ane"] ? MLComputeUnitsCPUAndNeuralEngine : MLComputeUnitsCPUOnly;
    m = [MLModel modelWithContentsOfURL:url configuration:cfg error:&e]; if (!m) { NSLog(@"%@", e); return 1; }
    r[@"compile_and_load_us"] = @(now_us() - t0);
    MLFeatureDescription * in = m.modelDescription.inputDescriptionsByName.allValues.firstObject;
    MLMultiArrayConstraint * c = in.multiArrayConstraint;
    MLMultiArray * x = [[MLMultiArray alloc] initWithShape:c.shape dataType:c.dataType error:&e];
    for (NSInteger i = 0; i < x.count; i++) x[i] = @((float) (i % 17) / 17.0f);
    fin = [[MLDictionaryFeatureProvider alloc] initWithDictionary:@{in.name: x} error:&e];
    r[@"input"] = @{@"name": in.name, @"shape": c.shape};
    double * a = malloc(sizeof(double) * R);   // evaluation alone, from the main thread
    for (int i = 0; i < R + 10; i++) { double t1 = now_us(); [m predictionFromFeatures:fin error:&e]; if (i >= 10) a[i - 10] = now_us() - t1; }
    stats(r, @"eval_alone_us", a, R);
  }
  id<MTLDevice> D = MTLCreateSystemDefaultDevice(); id<MTLCommandQueue> Q = [D newCommandQueue]; r[@"device"] = D.name;
  id<MTLLibrary> L = [D newLibraryWithSource:@"kernel void empty_k() {}" options:nil error:&e];
  id<MTLComputePipelineState> p = [D newComputePipelineStateWithFunction:[L newFunctionWithName:@"empty_k"] error:&e];
  id<MTLSharedEvent> es = [D newSharedEvent], ed = [D newSharedEvent];
  MTLSharedEventListener * li = [[MTLSharedEventListener alloc] initWithDispatchQueue:dispatch_queue_create("ane", DISPATCH_QUEUE_SERIAL)];
  double * enter = malloc(sizeof(double) * R), * eval = malloc(sizeof(double) * R), * rel = malloc(sizeof(double) * R), * tot = malloc(sizeof(double) * R), * gap = malloc(sizeof(double) * R);
  __block int fails = 0;
  for (int i = 0; i < R + 10; i++) {
    const uint64_t v = i + 1; __block double te = 0, ta = 0, ts = 0;
    id<MTLCommandBuffer> c1 = [Q commandBuffer]; id<MTLComputeCommandEncoder> x1 = [c1 computeCommandEncoder]; [x1 setComputePipelineState:p];
    [x1 dispatchThreadgroups:MTLSizeMake(1, 1, 1) threadsPerThreadgroup:MTLSizeMake(32, 1, 1)]; [x1 endEncoding];
    [c1 encodeSignalEvent:es value:v];
    [es notifyListener:li atValue:v block:^(id<MTLSharedEvent> E, uint64_t val) {
      te = now_us(); NSError * pe = nil;
      if (m && ![m predictionFromFeatures:fin error:&pe]) fails++;
      ta = now_us(); ed.signaledValue = val; ts = now_us(); }];
    id<MTLCommandBuffer> c2 = [Q commandBuffer]; [c2 encodeWaitForEvent:ed value:v];
    id<MTLComputeCommandEncoder> x2 = [c2 computeCommandEncoder]; [x2 setComputePipelineState:p];
    [x2 dispatchThreadgroups:MTLSizeMake(1, 1, 1) threadsPerThreadgroup:MTLSizeMake(32, 1, 1)]; [x2 endEncoding];
    [c1 commit]; [c2 commit]; [c2 waitUntilCompleted];
    if (i >= 10) { int k = i - 10;
      enter[k] = te - c1.GPUEndTime * 1e6; eval[k] = ta - te; rel[k] = c2.GPUEndTime * 1e6 - ts;
      tot[k] = (c2.GPUEndTime - c1.GPUEndTime) * 1e6; gap[k] = tot[k] - eval[k]; }
  }
  stats(r, @"gpu_end_to_listener_us", enter, R); stats(r, @"eval_in_listener_us", eval, R);
  stats(r, @"done_signal_to_gpu2_end_us", rel, R); stats(r, @"gpu1_end_to_gpu2_end_us", tot, R); stats(r, @"handoff_overhead_us", gap, R);
  r[@"failures"] = @(fails);
  r[@"note"] = @"times on the host clock (mach_absolute_time; GPUStartTime/EndTime are on the same clock). handoff_overhead = gpu1_end_to_gpu2_end - eval_in_listener: the cost of the two events and the listener dispatch around one evaluation";
  NSData * j = [NSJSONSerialization dataWithJSONObject:r options:0 error:&e]; fwrite(j.bytes, 1, j.length, stdout); printf("\n");
} return 0; }
