#include <dlfcn.h>
#include <stdio.h>
#include <stdint.h>
#include <string.h>
typedef void * T;
int main(void) {
  void * h = dlopen("/System/Library/PrivateFrameworks/GPUCompiler.framework/Versions/32023/Libraries/libLLVM.dylib", RTLD_NOW);
  const char * inits[] = { "LLVMInitializeAGX3TargetInfo", "LLVMInitializeAGX3TargetMC", "LLVMInitializeAGX3Disassembler", "LLVMInitializeAGX3AsmPrinter", "LLVMInitializeAGX3Target", "LLVMInitializeAGX3AsmParser", NULL };
  for (int i = 0; inits[i]; i++) { void (*f)(void) = dlsym(h, inits[i]); if (f) f(); }
  T (*first)(void) = dlsym(h, "LLVMGetFirstTarget"); T (*next)(T) = dlsym(h, "LLVMGetNextTarget");
  const char * (*name)(T) = dlsym(h, "LLVMGetTargetName"); const char * (*desc)(T) = dlsym(h, "LLVMGetTargetDescription");
  for (T t = first(); t; t = next(t)) {
    printf("%-10s %s\n", name(t), desc(t));
    if (strncmp(name(t), "agx", 3) == 0) { uintptr_t * w = (uintptr_t *) t; for (int i = 0; i < 26; i++) printf("  [%2d] %#lx%s\n", i, (unsigned long) w[i], (w[i] && (const char *) w[i] == name(t)) ? "  <- Name" : ""); }
  }
  return 0;
}
