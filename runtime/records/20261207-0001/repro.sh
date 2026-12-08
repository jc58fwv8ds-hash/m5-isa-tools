#!/bin/zsh
# sync/shared_event_gpu_ane: GPU signal -> listener -> Core ML evaluation -> done signal -> GPU wait (rem5-ane.mm's handoff, public APIs)
cd ~/m5bench/isa/runtime && clang -fobjc-arc -O2 evane.m -framework Foundation -framework Metal -framework CoreML -o evane
for m in linear_r8_h1024 linear_r64_h1024 linear_r512_h1024 linear_r512_h4096; do for u in none cpu ane; do ./evane coreml/models/$m.mlpackage 200 $u; done; done
