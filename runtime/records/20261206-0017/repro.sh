#!/bin/sh
cd /Users/yuta/m5bench/isa/runtime/coreml
../venv/bin/python build_models.py
for m in boundary_none boundary_relu boundary_cumsum boundary_topk_pad boundary_sin; do ./cmlplan models/$m.mlpackage 50; done
