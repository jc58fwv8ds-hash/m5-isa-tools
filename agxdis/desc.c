// AGX3 MCInstrDesc table: opcode, operands, defs, size (bytes), sched class, flags  (LLVM >= 18 layout: LastDesc[-op])
#include <dlfcn.h>
#include <stdio.h>
#include <stdint.h>
#include <string.h>
typedef void * T;
struct desc { uint16_t Opcode, NumOperands; uint8_t NumDefs, Size; uint16_t SchedClass; uint64_t Flags, TSFlags; const void * ImplicitUses, * ImplicitDefs, * OpInfo; };   // LLVM 15-style, 48 bytes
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
    const struct desc * last = (const struct desc *) mii[0]; unsigned n = (unsigned) mii[5];
    fprintf(stderr, "sizeof desc %zu, n %u, check op0 %u op1 %u op100 %u\n", sizeof(struct desc), n, last[0].Opcode, last[1].Opcode, last[100].Opcode);
    for (unsigned i = 0; i < n; i++) { const struct desc * d = &last[i];
      printf("%u\t%u\t%u\t%u\t%u\t%#llx\t%#llx\n", d->Opcode, d->NumOperands, d->NumDefs, d->Size, d->SchedClass, (unsigned long long) d->Flags, (unsigned long long) d->TSFlags); }
  }
  return 0;
}
