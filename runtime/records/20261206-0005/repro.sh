#!/bin/sh
# rebuild: clang -O2 -fobjc-arc -framework Foundation -framework Metal /Users/yuta/m5bench/isa/runtime/rtbench.m -o /Users/yuta/m5bench/isa/runtime/rtbench
/Users/yuta/m5bench/isa/runtime/rtbench verify
/Users/yuta/m5bench/isa/runtime/rtbench residency 64 16
