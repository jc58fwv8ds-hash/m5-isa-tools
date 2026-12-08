#!/bin/sh
cd /Users/yuta/m5bench/isa/runtime/coreml
../venv/bin/python build_models.py
for m in linear_r1_h256 linear_r1_h1024 linear_r1_h4096 linear_r8_h256 linear_r8_h1024 linear_r8_h4096 linear_r64_h256 linear_r64_h1024 linear_r64_h4096 linear_r512_h256 linear_r512_h1024 linear_r512_h4096 op_softmax op_layer_norm op_gelu op_silu op_rsqrt op_exp op_reduce_sum op_transpose op_cumsum op_topk op_argmax op_matmul_xxT op_erf op_sin linear_int8 linear_int4; do ./cmlplan models/$m.mlpackage 50; done
