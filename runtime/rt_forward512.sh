#!/bin/zsh
# scope 4 engine/i8_ring_hits, engine/ane_ffn_breakdown at prefill size 512 (otherwise identical to rt_forward.sh)
# production model with the hooked copy (runtime/src, same commit 734b2748e, RTCOUNT=1), production defaults (every
# REM5_* / APPLLAMA_* variable removed, as serve.sh does). Preconditions (the Qwen session's procedure): Local Factory has
# been quit so port 8088 is free; no other large model resident. Swap guard as serve.sh: stop past swap-at-start + 2 GB.
# Afterwards leave 8088 free and reopen Local Factory (it starts the server itself); never serve.sh start / install.sh.
set -u
MODEL=${MODEL:-$HOME/Models/qwen4-35b-a3b-uncensored/Qwen4-35B-A3B-Uncensored-AD-Q4_K_M.gguf}
lsof -nP -iTCP:8088 -sTCP:LISTEN >/dev/null 2>&1 && { echo "port 8088 is in use: quit Local Factory first"; exit 1; }
pgrep -fl "llama-server|mlx_lm|Backburner|Strata" && { echo "another large model process is running"; exit 1; }
swap() { sysctl -n vm.swapusage | sed -E 's/.*used = ([0-9.]+)M.*/\1/' | cut -d. -f1; }
base=$(swap); limit=$((base + 2048))
cd ~/m5bench/isa/runtime; out=records/forward512-$(date +%Y%m%d-%H%M); mkdir -p $out
for v in ${(k)parameters[(I)REM5_*]} ${(k)parameters[(I)APPLLAMA_*]}; do unset $v; done
RTCOUNT=1 REM5_ANE_TIMES=1 src/build/bin/llama-bench -m $MODEL -p 512 -n 0 -r 2 -ngl 99 -fa 1 > $out/bench.txt 2> $out/stderr.txt &
pid=$!
while kill -0 $pid 2>/dev/null; do
  s=$(swap); if [ $s -gt $limit ]; then echo "swap $s MB > $limit MB: stopping"; kill -TERM $pid; sleep 10; kill -KILL $pid 2>/dev/null; echo "swap-stop $s" > $out/STOPPED; break; fi
  sleep 2
done
wait $pid 2>/dev/null; echo "exit $? swap start $base end $(swap)" > $out/status.txt
grep -E "rtcount|ane eval" $out/stderr.txt > $out/counts.txt; wc -l < $out/counts.txt; cat $out/bench.txt; cat $out/status.txt
