// cmlplan model.mlpackage [reps]: compile, then (1) MLComputePlan per-operation placement with computeUnits=ALL,
// (2) prediction latency (median of reps after warm-up) for ALL, CPU_AND_NE, CPU_AND_GPU, CPU_ONLY. JSON on stdout.
#import <Foundation/Foundation.h>
#import <CoreML/CoreML.h>
#include <mach/mach_time.h>
static double now_us(void) { static mach_timebase_info_data_t tb; if (!tb.denom) mach_timebase_info(&tb); return (double) mach_absolute_time() * tb.numer / tb.denom / 1e3; }
static NSString * dev_name(id<MLComputeDeviceProtocol> d) {
  if ([d isKindOfClass:[MLCPUComputeDevice class]]) return @"CPU";
  if ([d isKindOfClass:[MLGPUComputeDevice class]]) return @"GPU";
  if ([d isKindOfClass:[MLNeuralEngineComputeDevice class]]) return @"ANE";
  return d ? NSStringFromClass([(NSObject *) d class]) : @"none"; }
static int cmpd(const void * a, const void * b) { double x = *(double *) a, y = *(double *) b; return x < y ? -1 : x > y; }
int main(int argc, char ** argv) { @autoreleasepool {
  NSError * e = nil; int reps = argc > 2 ? atoi(argv[2]) : 50;
  NSURL * src = [NSURL fileURLWithPath:@(argv[1])];
  double t0 = now_us(); NSURL * url = [MLModel compileModelAtURL:src error:&e]; double tc = now_us() - t0;
  if (!url) { fprintf(stderr, "compile: %s\n", e.description.UTF8String); return 1; }
  NSMutableDictionary * r = [NSMutableDictionary dictionary]; r[@"compile_us"] = @(tc);
  MLModelConfiguration * cfg = [MLModelConfiguration new]; cfg.computeUnits = MLComputeUnitsAll;
  dispatch_semaphore_t s = dispatch_semaphore_create(0); __block MLComputePlan * plan = nil;
  [MLComputePlan loadContentsOfURL:url configuration:cfg completionHandler:^(MLComputePlan * p, NSError * err) { plan = p; if (err) fprintf(stderr, "plan: %s\n", err.description.UTF8String); dispatch_semaphore_signal(s); }];
  dispatch_semaphore_wait(s, DISPATCH_TIME_FOREVER);
  NSMutableArray * ops = [NSMutableArray array];
  MLModelStructureProgram * prog = plan.modelStructure.program;
  for (MLModelStructureProgramOperation * op in prog.functions[@"main"].block.operations) {
    MLComputePlanDeviceUsage * u = [plan computeDeviceUsageForMLProgramOperation:op];
    MLComputePlanCost * c = [plan estimatedCostOfMLProgramOperation:op];
    NSMutableArray * sup = [NSMutableArray array]; for (id<MLComputeDeviceProtocol> d in u.supportedComputeDevices) [sup addObject:dev_name(d)];
    if ([op.operatorName isEqual:@"const"]) continue;
    [ops addObject:@{@"op": op.operatorName, @"device": u ? dev_name(u.preferredComputeDevice) : @"none", @"supported": sup, @"cost": c ? @(c.weight) : [NSNull null]}];
  }
  r[@"ops"] = ops;
  // latency per compute-unit setting
  NSDictionary * units = @{@"ALL": @(MLComputeUnitsAll), @"CPU_AND_NE": @(MLComputeUnitsCPUAndNeuralEngine), @"CPU_AND_GPU": @(MLComputeUnitsCPUAndGPU), @"CPU_ONLY": @(MLComputeUnitsCPUOnly)};
  NSMutableDictionary * lat = [NSMutableDictionary dictionary];
  for (NSString * k in units) {
    MLModelConfiguration * c2 = [MLModelConfiguration new]; c2.computeUnits = [units[k] integerValue];
    double tl = now_us(); MLModel * m = [MLModel modelWithContentsOfURL:url configuration:c2 error:&e]; tl = now_us() - tl;
    if (!m) { lat[k] = @{@"error": e.description}; continue; }
    MLFeatureDescription * in = m.modelDescription.inputDescriptionsByName.allValues.firstObject;
    MLMultiArray * a = [[MLMultiArray alloc] initWithShape:in.multiArrayConstraint.shape dataType:MLMultiArrayDataTypeFloat16 error:&e];
    for (NSInteger i = 0; i < a.count; i++) a[i] = @((i % 17) * 0.01);
    MLDictionaryFeatureProvider * fp = [[MLDictionaryFeatureProvider alloc] initWithDictionary:@{in.name: a} error:&e];
    for (int i = 0; i < 5; i++) [m predictionFromFeatures:fp error:&e];
    double * v = malloc(sizeof(double) * reps);
    for (int i = 0; i < reps; i++) { double t = now_us(); [m predictionFromFeatures:fp error:&e]; v[i] = now_us() - t; }
    qsort(v, reps, sizeof(double), cmpd);
    lat[k] = @{@"load_us": @(tl), @"median_us": @(v[reps / 2]), @"p10_us": @(v[reps / 10]), @"p90_us": @(v[reps * 9 / 10])}; free(v);
  }
  r[@"latency"] = lat;
  [[NSFileManager defaultManager] removeItemAtURL:url error:nil];
  NSData * j = [NSJSONSerialization dataWithJSONObject:r options:0 error:&e]; fwrite(j.bytes, 1, j.length, stdout); printf("\n");
} return 0; }
