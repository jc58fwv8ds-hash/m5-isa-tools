// agxmc: decode Apple GPU machine code into AGX3 MC instructions (opcode number, byte length, operands) with the
// disassembler inside the OS's GPU compiler (GPUCompiler.framework libLLVM, loaded at run time, nothing copied).
// The shipped backend has no instruction printer and its opcode names are replaced by numbers, so the output is
// opcode numbers: names come from our own probes.      agxmc [-c cpu] [-f features] file.text
#include <dlfcn.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef struct { const char * p; size_t n; } SR;
typedef struct { const void * ptr; size_t len; } AR;
typedef struct { const void * lhs; const void * rhs; uint8_t lk, rk; } Twine;
static const char * LIB = "/System/Library/PrivateFrameworks/GPUCompiler.framework/Versions/32023/Libraries/libLLVM.dylib";
int main(int argc, char ** argv) {
  const char * cpu = "g17g-a0", * feat = "", * path = NULL; const char * tri = "agx3";
  for (int i = 1; i < argc; i++) {
    if (!strcmp(argv[i], "-c")) cpu = argv[++i]; else if (!strcmp(argv[i], "-f")) feat = argv[++i];
    else if (!strcmp(argv[i], "-t")) tri = argv[++i]; else path = argv[i];
  }
  void * h = dlopen(LIB, RTLD_NOW); if (!h) { fprintf(stderr, "%s\n", dlerror()); return 1; }
  void (*f)(void);
  const char * inits[] = { "LLVMInitializeAGX3TargetInfo", "LLVMInitializeAGX3TargetMC", "LLVMInitializeAGX3Disassembler", NULL };
  for (int i = 0; inits[i]; i++) if ((f = dlsym(h, inits[i]))) f();
  void * (*first)(void) = dlsym(h, "LLVMGetFirstTarget"); void * (*next)(void *) = dlsym(h, "LLVMGetNextTarget");
  const char * (*name)(void *) = dlsym(h, "LLVMGetTargetName");
  uintptr_t * T = NULL;
  for (void * t = first(); t; t = next(t)) if (!strcmp(name(t), "agx3")) T = t;
  if (!T) { fprintf(stderr, "no agx3 target\n"); return 1; }
  void (*triple_ctor)(void *, const Twine *) = dlsym(h, "_ZN4llvm6TripleC1ERKNS_5TwineE");
  void (*opts_ctor)(void *) = dlsym(h, "_ZN4llvm15MCTargetOptionsC1Ev");
  void (*ctx_ctor)(void *, const void *, const void *, const void *, const void *, const void *, const void *, int, SR) =
      dlsym(h, "_ZN4llvm9MCContextC1ERKNS_6TripleEPKNS_9MCAsmInfoEPKNS_14MCRegisterInfoEPKNS_15MCSubtargetInfoEPKNS_9SourceMgrEPKNS_15MCTargetOptionsEbNS_9StringRefE");
  void * (*nulls)(void) = dlsym(h, "_ZN4llvm5nullsEv");
  void * triple = calloc(1, 512); Twine tw = { tri, NULL, 3, 1 }; triple_ctor(triple, &tw);
  void * opts = calloc(1, 8192); opts_ctor(opts);
  void * (*mri_fn)(const void *) = (void *) T[10];
  void * (*sti_fn)(const void *, SR, SR) = (void *) T[11];
  void * (*mai_fn)(const void *, const void *, const void *) = (void *) T[6];
  void * (*dis_fn)(const void *, const void *, void *) = (void *) T[16];
  void * mri = mri_fn(triple);
  SR c = { cpu, strlen(cpu) }, fe = { feat, strlen(feat) };
  void * sti = sti_fn(triple, c, fe);
  void * mai = mai_fn(mri, triple, opts);
  void * ctx = calloc(1, 1 << 16); SR empty = { "", 0 };
  ctx_ctor(ctx, triple, mai, mri, sti, NULL, opts, 1, empty);
  void * dis = dis_fn(T, sti, ctx);
  if (!dis) { fprintf(stderr, "no disassembler (mri %p sti %p mai %p)\n", mri, sti, mai); return 2; }
  typedef int (*getinst_t)(void *, void *, uint64_t *, AR, uint64_t, void *);
  getinst_t getinst = (getinst_t) (*(void ***) dis)[2];
  if (!path) { printf("ok\n"); return 0; }
  if (getenv("AGXMC_BATCH")) {   // the file holds 16-byte candidates: decode the first instruction of each -> "index op len"
    FILE * fb = fopen(path, "rb"); uint8_t rec[16]; long idx = getenv("AGXMC_START") ? atol(getenv("AGXMC_START")) : 0; void * os0 = nulls();
    setvbuf(stdout, NULL, _IOLBF, 0); fseek(fb, idx*16, SEEK_SET);
    while (fread(rec, 1, 16, fb) == 16) {
      uint8_t inst[256]; memset(inst, 0, sizeof inst);
      *(void **) (inst + 16) = inst + 32; *(uint32_t *) (inst + 28) = 6;
      uint64_t size = 0; AR bytes = { rec, 16 };
      int st = getinst(dis, inst, &size, bytes, 0, os0);
      if (st == 3 || st == 1) printf("%ld %u %llu\n", idx, *(uint32_t *) inst, (unsigned long long) size);
      else printf("%ld - 0\n", idx);
      idx++;
    }
    return 0;
  }
  FILE * fp = fopen(path, "rb"); fseek(fp, 0, SEEK_END); long n = ftell(fp); fseek(fp, 0, SEEK_SET);
  uint8_t * buf = malloc(n); fread(buf, 1, n, fp); fclose(fp);
  void * os = nulls();
  long pc = 0;
  while (pc < n) {
    uint8_t inst[256]; memset(inst, 0, sizeof inst);
    *(void **) (inst + 16) = inst + 32; *(uint32_t *) (inst + 24) = 0; *(uint32_t *) (inst + 28) = 6;   // SmallVector<MCOperand, 6>
    uint64_t size = 0; AR bytes = { buf + pc, (size_t) (n - pc) };
    int st = getinst(dis, inst, &size, bytes, (uint64_t) pc, os);
    unsigned op = *(uint32_t *) inst, nops = *(uint32_t *) (inst + 24);
    uint8_t * ops = *(uint8_t **) (inst + 16);
    printf("%5lx: ", pc);
    long len = size ? (long) size : 2;
    for (long i = 0; i < len && i < 16; i++) printf("%02x", buf[pc + i]);
    printf("%*s", (int) (34 - 2 * (len < 16 ? len : 16)), "");
    if (st == 3 || st == 1) {
      printf("op %5u  len %2llu %s", op, (unsigned long long) size, st == 1 ? "(soft) " : "");
      for (unsigned k = 0; k < nops; k++) {
        uint8_t kind = ops[16 * k]; int64_t v; memcpy(&v, ops + 16 * k + 8, 8);
        if (kind == 1) printf(" r%u", (unsigned) v); else if (kind == 2) printf(" #%lld", (long long) v);
        else if (kind == 0) printf(" -"); else printf(" k%u:%llx", kind, (unsigned long long) v);
      }
      printf("\n");
    } else printf("<fail %d>\n", st);
    pc += len;
  }
  return 0;
}
