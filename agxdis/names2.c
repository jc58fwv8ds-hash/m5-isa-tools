#include <dlfcn.h>
#include <stdio.h>
#include <stdint.h>
#include <string.h>
typedef void * T;
int main(void) {
  void * h = dlopen("/System/Library/PrivateFrameworks/GPUCompiler.framework/Versions/32023/Libraries/libLLVM.dylib", RTLD_NOW);
  void (*f)(void);
  if ((f = dlsym(h, "LLVMInitializeAGX3TargetInfo"))) f();
  if ((f = dlsym(h, "LLVMInitializeAGX3TargetMC"))) f();
  T (*first)(void) = dlsym(h, "LLVMGetFirstTarget"); T (*next)(T) = dlsym(h, "LLVMGetNextTarget");
  const char * (*name)(T) = dlsym(h, "LLVMGetTargetName");
  for (T t = first(); t; t = next(t)) {
    if (strcmp(name(t), "agx3")) continue;
    uintptr_t * mii = (uintptr_t *) ((void * (*)(void)) ((uintptr_t *) t)[8])();
    for (int i = 0; i < 8; i++) printf("mii[%d] = %#lx\n", i, (unsigned long) mii[i]);
    const unsigned * idx = (const unsigned *) mii[1]; const char * data = (const char *) mii[2];
    printf("idx: %u %u %u %u %u\n", idx[0], idx[1], idx[2], idx[100], idx[17904]);
    printf("data: "); for (int i = 0; i < 120; i++) putchar(data[i] ? data[i] : '|'); printf("\n");
    printf("data@idx[5000]: %s / data@idx[9000]: %s\n", data + idx[5000], data + idx[9000]);
  }
  return 0;
}
