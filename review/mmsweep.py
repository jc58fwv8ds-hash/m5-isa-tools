#!/usr/bin/env python3
"""Scope 2 sweep (12-06): matmul2d kernels varying one axis at a time (M, N, K, operand type, destination type,
simdgroups); for each, the metadata fields (meta_fb paths) and the MXU instruction counts. Compile only.
Writes review/mmsweep.json."""
import collections, itertools, json, os, subprocess, sys, tempfile
ISA = os.path.dirname(os.path.dirname(os.path.abspath(__file__))); sys.path.insert(0, ISA)
import meta_fb
from agxdump import gpu_slice, sections
HDR = '#include <metal_stdlib>\nusing namespace metal;\n#include <metal_tensor>\n#include <MetalPerformancePrimitives/MetalPerformancePrimitives.h>\n'
def kern(name, M, N, K, ty='half', dst='float', sg=1):
    acc_t = 'int' if ty == 'int8_t' else dst
    return ('kernel void %s(device const %s * xa [[buffer(0)]], device float * out [[buffer(1)]], threadgroup %s * sh [[threadgroup(0)]], ushort lane [[thread_index_in_simdgroup]]) {\n'
            '  tensor<threadgroup %s, dextents<int32_t, 2>, tensor_inline> sB(sh, dextents<int32_t, 2>(%d, %d), array<int32_t, 2>({1, %d}));\n'
            '  auto in = tensor((device %s *) xa, dextents<int32_t, 2>(%d, %d), array<int32_t, 2>({1, %d}));\n'
            '  constexpr auto desc = mpp::tensor_ops::matmul2d_descriptor(%d, %d, %d, false, true, false, mpp::tensor_ops::matmul2d_descriptor::mode::multiply_accumulate);\n'
            '  mpp::tensor_ops::matmul2d<desc, execution_simdgroups<%d>> op;\n'
            '  auto a0 = in.template slice<%d, %d>(0, 0); auto b0 = sB.template slice<%d, %d>(0, 0);\n'
            '  auto acc = op.template get_destination_cooperative_tensor<decltype(a0), decltype(b0), %s>();\n'
            '  for (ushort e = 0; e < acc.get_capacity(); e++) acc[e] = 0;\n  op.run(a0, b0, acc);\n'
            '  float s = 0; for (ushort e = 0; e < acc.get_capacity(); e++) s += float(acc[e]); out[lane] = s;\n}\n') % (
        name, ty, ty, ty, K, N, K, ty, K, M, K, M, N, K, sg, K, M, K, N, acc_t)
CASES = {}
for M, N, K in itertools.product((16, 32, 64), (16, 32, 64, 128), (16, 32, 64)):
    CASES['h_m%d_n%d_k%d' % (M, N, K)] = dict(M=M, N=N, K=K)
for M, N in ((16, 32), (32, 32), (16, 64)):
    CASES['i8_m%d_n%d_k32' % (M, N)] = dict(M=M, N=N, K=32, ty='int8_t')
    CASES['bf_m%d_n%d_k32' % (M, N)] = dict(M=M, N=N, K=32, ty='bfloat')
    CASES['hd_m%d_n%d_k32' % (M, N)] = dict(M=M, N=N, K=32, dst='half')
for sg in (2, 4):
    CASES['h_m32_n64_k32_sg%d' % sg] = dict(M=32, N=64, K=32, sg=sg)
    CASES['h_m64_n64_k32_sg%d' % sg] = dict(M=64, N=64, K=32, sg=sg)
FIELDS = ['r.0.0', 'r.0.56', 'r.0.57', 'r.0.32', 'r.0.33', 'r.0.28']
def num(v):
    if isinstance(v, int) or v is None: return v
    if isinstance(v, str) and not v.startswith('"') and len(v) >= 8: return int.from_bytes(bytes.fromhex(v[:8]), 'little')
    return v
if __name__ == '__main__':
    d = tempfile.mkdtemp(); res = {}
    for name, c in CASES.items():
        src = HDR + kern('k', **c); open(os.path.join(d, 'k.metal'), 'w').write(src)
        for f in os.listdir(d):
            if f.endswith('.bin'): os.unlink(os.path.join(d, f))
        r = subprocess.run([os.path.join(ISA, 'loop', 'harvest_all'), os.path.join(d, 'k.metal'), d], capture_output=True, text=True)
        if r.returncode or not os.path.exists(os.path.join(d, 'k.bin')):
            res[name] = {'error': (r.stderr or r.stdout)[-200:]}; print(name, 'FAILED'); continue
        p = os.path.join(d, 'k.bin'); m = meta_fb.meta_of(p); w = meta_fb.walk(m)
        inner = sections(sections(gpu_slice(open(p, 'rb').read()))[('__TEXT', '__compute')])
        tp = os.path.join(d, 'k.text'); open(tp, 'wb').write(inner[('__TEXT', '__text')])
        out = subprocess.run([os.path.join(ISA, 'agxdis', 'agxmc'), tp], capture_output=True, text=True).stdout.splitlines()
        ops = collections.Counter(int(l.split()[3]) for l in out if len(l.split()) > 5 and l.split()[2] == 'op')
        res[name] = dict(c, **{f: num(w.get(f)) for f in FIELDS}, mxu={k: ops[k] for k in (5697, 5698, 11188, 11189, 13547, 13226, 13529, 13202, 445, 17168) if ops[k]}, n_instr=sum(ops.values()) - ops[14404])
        x = res[name]; print('%-20s regs %-4s f56 %-5s f57 %-5s f32 %-4s %s' % (name, x['r.0.0'], x['r.0.56'], x['r.0.57'], x['r.0.32'], x['mxu']))
    json.dump(res, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'mmsweep.json'), 'w'), indent=1)
