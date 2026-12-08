#!/bin/zsh
# Reproduces the metadata calibration: compiles kernels with known register pressure / private arrays and prints what
# agxdump.py reads. Expected: regs.metal r4..r32 no stack, r64.. stack = 4*n + 16; tensor.metal t96 stack 400, ts256 1040.
set -e
cd "${0:A:h}"
clang -fobjc-arc -framework Foundation -framework Metal harvest_all.m -o harvest_all
for f in regs tensor ops; do rm -rf out_$f; mkdir out_$f; ./harvest_all $f.metal out_$f; python3 ../agxdump.py out_$f/*.bin; done
