#include <dlfcn.h>
#include <stdio.h>
#include <stdint.h>
#include <string.h>
int main(void) {
  void * h = dlopen("/System/Library/PrivateFrameworks/GPUCompiler.framework/Versions/32023/Libraries/libLLVM.dylib", RTLD_NOW);
  void (*f)(void);
  if ((f = dlsym(h, "LLVMInitializeAGX3TargetInfo"))) f();
  if ((f = dlsym(h, "LLVMInitializeAGX3TargetMC"))) f();
  void * (*first)(void) = dlsym(h, "LLVMGetFirstTarget"); void * (*next)(void *) = dlsym(h, "LLVMGetNextTarget");
  const char * (*name)(void *) = dlsym(h, "LLVMGetTargetName");
  for (void * t = first(); t; t = next(t)) {
    if (strcmp(name(t), "agx3")) continue;
    uintptr_t * mii = (uintptr_t *) ((void * (*)(void)) ((uintptr_t *) t)[8])();
    const uint8_t * p = (const uint8_t *) mii[0];
    for (int dir = -1; dir <= 1; dir += 2) for (int s = 8; s <= 96; s += 2) for (int off = 0; off < s; off += 2) {
      int ok = 1;
      for (int i = 1; i <= 50 && ok; i++) { uint16_t v; memcpy(&v, p + dir*s*i + off, 2); if (v != i) ok = 0; }
      if (ok) printf("dir %d stride %d field offset %d\n", dir, s, off);
    }
    printf("first 64 bytes at LastDesc:"); for (int i = 0; i < 64; i++) printf(" %02x", p[i]); printf("\n");
    printf("64 bytes before:"); for (int i = -64; i < 0; i++) printf(" %02x", p[i]); printf("\n");
  }
  return 0;
}
