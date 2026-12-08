#!/bin/zsh
cd ~/m5bench/isa/runtime && clang++ -std=c++17 -O2 statebench.cpp -Isrc/include -Isrc/ggml/include -Lsrc/build/bin -lllama -lggml -lggml-base -Wl,-rpath,$PWD/src/build/bin -o statebench
env -i HOME="$HOME" PATH="/usr/bin:/bin" TMPDIR="${TMPDIR:-/tmp}" ./statebench "$HOME/Models/plamo-3-translate-0.8b-gguf/plamo-3-translate-0.8b-Q4_K_M.gguf" 32,128,512,2048
