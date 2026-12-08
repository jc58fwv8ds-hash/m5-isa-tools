#!/bin/zsh
# build every kernel of every copied ggml metallib (prod/cur/bin/all/*.metallib) into sweep/ggml/<lib>/; yields to llama-bench
cd ~/m5bench/isa
for L in prod/cur/bin/all/*.metallib; do
  b=$(basename $L .metallib); o=sweep/ggml/$b; [ -f $o/done ] && continue; mkdir -p $o
  while pgrep -q llama-bench; do sleep 60; done
  nice -n 15 sweep/libsweep $L $o > $o/names.txt 2> $o/err.txt && touch $o/done
done
echo all-done
