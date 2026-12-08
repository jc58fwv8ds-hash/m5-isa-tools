#!/usr/bin/env python3
"""Build Core ML programs whose shapes vary systematically (op placement, coreml/op_placement) and models for the
copy-at-boundary measurement (coreml/boundary_copy). Writes models/<name>.mlpackage and models/index.json."""
import json, os, numpy as np, coremltools as ct
from coremltools.converters.mil import Builder as mb
fp16, fp32 = ct.converters.mil.mil.types.fp16, ct.converters.mil.mil.types.fp32
D = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'models'); os.makedirs(D, exist_ok=True)
rng = np.random.default_rng(0); idx = {}
def save(name, prog, desc):
    m = ct.convert(prog, convert_to='mlprogram', compute_precision=ct.precision.FLOAT16, compute_units=ct.ComputeUnit.ALL,
                   minimum_deployment_target=ct.target.macOS15)
    m.save(os.path.join(D, name + '.mlpackage')); idx[name] = desc; print(name)
W = lambda r, c: (rng.standard_normal((r, c)) * 0.02).astype(np.float16)
# linear: rows (tokens) x hidden
for R in (1, 8, 64, 512):
    for H in (256, 1024, 4096):
        w = W(H, H)
        @mb.program(input_specs=[mb.TensorSpec(shape=(R, H), dtype=fp16)], opset_version=ct.target.macOS15)
        def p(x): return mb.linear(x=x, weight=w)
        save('linear_r%d_h%d' % (R, H), p, {'op': 'linear', 'R': R, 'H': H})
# element-wise / reductions / attention parts, at one size
R, H = 64, 1024
ops = {
 'softmax': lambda x: mb.softmax(x=x, axis=-1),
 'layer_norm': lambda x: mb.layer_norm(x=x, axes=[-1]),
 'gelu': lambda x: mb.gelu(x=x),
 'silu': lambda x: mb.silu(x=x),
 'rsqrt': lambda x: mb.rsqrt(x=x),
 'exp': lambda x: mb.exp(x=x),
 'reduce_sum': lambda x: mb.reduce_sum(x=x, axes=[-1], keep_dims=True),
 'transpose': lambda x: mb.transpose(x=x, perm=[1, 0]),
 'cumsum': lambda x: mb.cumsum(x=x, axis=-1),
 'topk': lambda x: mb.topk(x=x, k=8, axis=-1)[0],
 'argmax': lambda x: mb.cast(x=mb.reduce_argmax(x=x, axis=-1), dtype='fp16'),
 'matmul_xxT': lambda x: mb.matmul(x=x, y=x, transpose_y=True),
 'erf': lambda x: mb.erf(x=x),
 'sin': lambda x: mb.sin(x=x),
}
for n, f in ops.items():
    @mb.program(input_specs=[mb.TensorSpec(shape=(R, H), dtype=fp16)], opset_version=ct.target.macOS15)
    def p(x): return f(x)
    save('op_%s' % n, p, {'op': n, 'R': R, 'H': H})
# int8 / int4 weights on a linear
for mode in ('int8', 'int4'):
    w = W(H, H)
    @mb.program(input_specs=[mb.TensorSpec(shape=(R, H), dtype=fp16)], opset_version=ct.target.macOS15)
    def p(x): return mb.linear(x=x, weight=w)
    m = ct.convert(p, convert_to='mlprogram', compute_precision=ct.precision.FLOAT16, minimum_deployment_target=ct.target.macOS15)
    cfg = ct.optimize.coreml.OpLinearQuantizerConfig(mode='linear_symmetric', dtype=mode, **({'granularity': 'per_block', 'block_size': 32} if mode == 'int4' else {}))
    m = ct.optimize.coreml.linear_quantize_weights(m, ct.optimize.coreml.OptimizationConfig(global_config=cfg))
    m.save(os.path.join(D, 'linear_%s.mlpackage' % mode)); idx['linear_%s' % mode] = {'op': 'linear ' + mode, 'R': R, 'H': H}; print('linear_' + mode)
# boundary: linear-linear (one device) vs linear-X-linear where X may sit elsewhere
w1, w2 = W(H, H), W(H, H)
for mid in ('none', 'relu', 'cumsum', 'topk_pad', 'sin'):
    @mb.program(input_specs=[mb.TensorSpec(shape=(R, H), dtype=fp16)], opset_version=ct.target.macOS15)
    def p(x):
        y = mb.linear(x=x, weight=w1)
        if mid == 'relu': y = mb.relu(x=y)
        elif mid == 'cumsum': y = mb.cumsum(x=y, axis=-1)
        elif mid == 'sin': y = mb.sin(x=y)
        elif mid == 'topk_pad':
            v = mb.topk(x=y, k=H // 2, axis=-1)[0]; y = mb.concat(values=[v, v], axis=-1)
        return mb.linear(x=y, weight=w2)
    save('boundary_%s' % mid, p, {'op': 'linear-%s-linear' % mid, 'R': R, 'H': H})
json.dump(idx, open(os.path.join(D, 'index.json'), 'w'), indent=1)
