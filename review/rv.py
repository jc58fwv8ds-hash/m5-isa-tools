#!/usr/bin/env python3
"""Review experiments (not the loop's queue): for each hypothesis, kernels v1/v2 that should contain the opcode and a
base without it. Prints the opcodes added over the base; results go to review/results.json."""
import collections, json, os, subprocess, sys, tempfile
ISA = os.path.dirname(os.path.dirname(os.path.abspath(__file__))); sys.path.insert(0, ISA)
from agxdump import gpu_slice, sections
HV = 'device uint * o [[buffer(0)]], device const uint * a [[buffer(1)]], device const uint * b [[buffer(2)]], constant uint & u [[buffer(3)]], uint t [[thread_position_in_grid]]'
FV = 'device float * o [[buffer(0)]], device const float * a [[buffer(1)]], device const float * b [[buffer(2)]], device const half * h [[buffer(3)]], uint t [[thread_position_in_grid]]'
H = {
 'bitfield_var': (HV, 'uint x = a[t], k = b[t] & 3; o[t] = x ^ k;', ['uint x = a[t], k = b[t] & 3; o[t] = (x >> (8*k)) & 0xFFu;', 'uint x = a[t], k = b[t] & 3; o[t] = (x >> (7*k)) & 0x7Fu;']),
 'fma_neg_abs': (FV, 'float x = a[t], y = b[t], z = a[t+1]; o[t] = fma(x, y, z);', ['float x = a[t], y = b[t], z = a[t+1]; o[t] = fma(-x, y, z);', 'float x = a[t], y = b[t], z = a[t+1]; o[t] = fma(x, y, -z);']),
 'fma_abs': (FV, 'float x = a[t], y = b[t], z = a[t+1]; o[t] = fma(x, y, z);', ['float x = a[t], y = b[t], z = a[t+1]; o[t] = fma(fabs(x), y, z);', 'float x = a[t], y = b[t], z = a[t+1]; o[t] = fma(x, fabs(y), z);']),
 'fma_mixed_half': (FV, 'float x = a[t], y = b[t], z = a[t+1]; o[t] = fma(x, y, z);', ['float y = b[t], z = a[t+1]; o[t] = fma(float(h[t]), y, z);', 'float x = a[t], z = a[t+1]; o[t] = fma(x, float(h[t+1]), z);']),
 'fmul_neg_mixed': (FV, 'float x = a[t], y = b[t]; o[t] = x * y;', ['float x = a[t], y = b[t]; o[t] = x * -y;', 'float y = b[t]; o[t] = float(h[t]) * y;']),
 'iadd_shifted': (HV, 'uint x = a[t], y = b[t]; o[t] = x + y;', ['uint x = a[t], y = b[t]; o[t] = x + (y << 2);', 'uint x = a[t], y = b[t]; o[t] = x + (y << 5);']),
 'iadd_64': ('device ulong * o [[buffer(0)]], device const ulong * a [[buffer(1)]], device const ulong * b [[buffer(2)]], uint t [[thread_position_in_grid]]', 'o[t] = a[t];', ['o[t] = a[t] + b[t];', 'o[t] = a[t] + 1040ul;']),
 'imad_64': ('device ulong * o [[buffer(0)]], device const uint * a [[buffer(1)]], device const ulong * b [[buffer(2)]], uint t [[thread_position_in_grid]]', 'o[t] = b[t];', ['o[t] = b[t] + ulong(a[t]) * 66ul;', 'o[t] = b[t] + ulong(a[t]) * 2112ul;']),
 'select_4op': (FV, 'float x = a[t], y = b[t]; o[t] = x;', ['float x = a[t], y = b[t], p = a[t+1], q = b[t+1]; o[t] = x < y ? p : q;', 'float x = a[t], y = b[t], p = a[t+1], q = b[t+1]; o[t] = x >= y ? p : q;']),
 'iselect_4op': (HV, 'uint x = a[t], y = b[t]; o[t] = x;', ['uint x = a[t], y = b[t], p = a[t+1], q = b[t+1]; o[t] = x < y ? p : q;', 'uint x = a[t], y = b[t], p = a[t+1], q = b[t+1]; o[t] = x == y ? p : q;']),
 'mov_imm': (HV, 'o[t] = a[t];', ['o[t] = a[t] + 0u; o[t+1] = 7u;', 'o[t] = a[t]; o[t+1] = 123456u;']),
 'uniform_load': (HV, 'o[t] = a[t];', ['o[t] = a[t] + u;', 'o[t] = a[t] << (u & 31u);']),
}
def build(hyp):
    args, base, vs = H[hyp]
    src = '#include <metal_stdlib>\nusing namespace metal;\n' + 'kernel void base(%s) { %s }\n' % (args, base) + ''.join(
        'kernel void v%d(%s) { %s }\n' % (i + 1, args, v) for i, v in enumerate(vs))
    d = tempfile.mkdtemp(); open(os.path.join(d, 'k.metal'), 'w').write(src)
    subprocess.run([os.path.join(ISA, 'loop', 'harvest_all'), os.path.join(d, 'k.metal'), d], check=True, capture_output=True)
    ops = {}
    for n in ['base'] + ['v%d' % (i + 1) for i in range(len(vs))]:
        inner = sections(sections(gpu_slice(open(os.path.join(d, n + '.bin'), 'rb').read()))[('__TEXT', '__compute')])
        p = os.path.join(d, n + '.text'); open(p, 'wb').write(inner[('__TEXT', '__text')])
        out = subprocess.run([os.path.join(ISA, 'agxdis', 'agxmc'), p], capture_output=True, text=True).stdout.splitlines()
        ops[n] = collections.Counter(int(l.split()[3]) for l in out if len(l.split()) > 3 and l.split()[2] == 'op' and l.split()[3] != '14404')
    return {v: sorted((ops[v] - ops['base']).elements()) for v in ops if v != 'base'}, src
if __name__ == '__main__':
    res = {}
    for h in (sys.argv[1:] or H):
        r, src = build(h); res[h] = {'added': r, 'src': src}; print(h.ljust(16), r)
    old = json.load(open('results.json')) if os.path.exists('results.json') else {}
    old.update(res); json.dump(old, open('results.json', 'w'), indent=1)
