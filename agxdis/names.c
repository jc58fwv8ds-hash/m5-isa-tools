// all instruction names of the AGX3 backend, from its MCInstrInfo (TableGen name table)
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
    void * (*mii_ctor)(void) = (void * (*)(void)) ((uintptr_t *) t)[8];
    uintptr_t * mii = (uintptr_t *) mii_ctor();
    const unsigned * idx = (const unsigned *) mii[1]; const char * data = (const char *) mii[2];
    unsigned n = (unsigned) mii[5];
    fprintf(stderr, "opcodes %u\n", n);
    for (unsigned i = 0; i < n; i++) printf("%u\t%s\n", i, data + idx[i]);
  }
  return 0;
}
