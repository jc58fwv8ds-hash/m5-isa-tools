// agxdis: disassemble Apple GPU machine code with the AGX3 disassembler inside the OS's own GPU compiler
// (GPUCompiler.framework's libLLVM, loaded at run time; nothing of it is copied).
//   agxdis [-t triple] [-c cpu] [-f features] file.text   (raw __TEXT,__text bytes, e.g. from agxdump.py --text)
#include <dlfcn.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef void * Dis;
typedef Dis (*create_t)(const char *, const char *, const char *, void *, int, void *, void *);
typedef size_t (*disasm_t)(Dis, uint8_t *, uint64_t, uint64_t, char *, size_t);
typedef void (*init_t)(void);
static const char * LIB = "/System/Library/PrivateFrameworks/GPUCompiler.framework/Versions/32023/Libraries/libLLVM.dylib";
int main(int argc, char ** argv) {
  const char * triple = "agx3", * cpu = "g17g", * feat = "", * path = NULL; int maxn = 1 << 30;
  for (int i = 1; i < argc; i++) {
    if (!strcmp(argv[i], "-t")) triple = argv[++i]; else if (!strcmp(argv[i], "-c")) cpu = argv[++i];
    else if (!strcmp(argv[i], "-f")) feat = argv[++i]; else if (!strcmp(argv[i], "-n")) maxn = atoi(argv[++i]); else path = argv[i];
  }
  void * h = dlopen(getenv("AGX_LLVM") ? getenv("AGX_LLVM") : LIB, RTLD_NOW | RTLD_LOCAL);
  if (!h) { fprintf(stderr, "dlopen: %s\n", dlerror()); return 1; }
  const char * inits[] = { "LLVMInitializeAGX3TargetInfo", "LLVMInitializeAGX3TargetMC", "LLVMInitializeAGX3Disassembler",
                           "LLVMInitializeAGX3AsmPrinter", "LLVMInitializeAGX2TargetInfo", "LLVMInitializeAGX2TargetMC",
                           "LLVMInitializeAGX2Disassembler", "LLVMInitializeAGX2AsmPrinter", NULL };
  for (int i = 0; inits[i]; i++) { init_t f = (init_t) dlsym(h, inits[i]); if (f) f(); }
  create_t create = (create_t) dlsym(h, "LLVMCreateDisasmCPUFeatures");
  disasm_t dis = (disasm_t) dlsym(h, "LLVMDisasmInstruction");
  Dis d = create(triple, cpu, feat, NULL, 0, NULL, NULL);
  if (!d) { fprintf(stderr, "no disassembler for triple %s cpu %s\n", triple, cpu); return 2; }
  if (!path) { printf("ok %s %s\n", triple, cpu); return 0; }
  FILE * f = fopen(path, "rb"); fseek(f, 0, SEEK_END); long n = ftell(f); fseek(f, 0, SEEK_SET);
  uint8_t * buf = malloc(n); fread(buf, 1, n, f); fclose(f);
  char out[512]; long pc = 0; int count = 0;
  while (pc < n && count < maxn) {
    size_t len = dis(d, buf + pc, n - pc, pc, out, sizeof(out));
    printf("%5lx: ", pc);
    for (size_t i = 0; i < (len ? len : 2) && i < 16; i++) printf("%02x", buf[pc + i]);
    printf("%*s %s\n", (int) (34 - 2*((len ? len : 2) < 16 ? (len ? len : 2) : 16)), "", len ? out : "<unknown>");
    pc += len ? len : 2; count++;
  }
  return 0;
}
