#!/bin/zsh
# scope 4 engine/state_save_restore on the production model with the hooked copy (runtime/src), production defaults
# (env -i: no REM5_* / APPLLAMA_*). Same preconditions as rt_forward.sh: Local Factory quit so 8088 is free, no other
# large model resident, swap guard at swap-at-start + 2 GB. Afterwards reopen Local Factory; never serve.sh / install.sh.
set -u
MODEL=${MODEL:-$HOME/Models/qwen4-35b-a3b-uncensored/Qwen4-35B-A3B-Uncensored-AD-Q4_K_M.gguf}
lsof -nP -iTCP:8088 -sTCP:LISTEN >/dev/null 2>&1 && { echo "port 8088 is in use: quit Local Factory first"; exit 1; }
pgrep -fl "llama-server|mlx_lm|Backburner|Strata" && { echo "another large model process is running"; exit 1; }
swap() { sysctl -n vm.swapusage | sed -E 's/.*used = ([0-9.]+)M.*/\1/' | cut -d. -f1; }
base=$(swap); limit=$((base + 2048))
cd ~/m5bench/isa/runtime; out=records/state-$(date +%Y%m%d-%H%M); mkdir -p $out
env -i HOME="$HOME" PATH="/usr/bin:/bin" TMPDIR="$PWD/$out" ./statebench $MODEL 32,128,512,2048 > $out/state.json 2> $out/stderr.txt &
pid=$!
while kill -0 $pid 2>/dev/null; do
  s=$(swap); if [ $s -gt $limit ]; then echo "swap $s MB > $limit MB: stopping"; kill -TERM $pid; sleep 10; kill -KILL $pid 2>/dev/null; echo "swap-stop $s" > $out/STOPPED; break; fi
  sleep 2
done
wait $pid 2>/dev/null; echo "exit $? swap start $base end $(swap)" > $out/status.txt; cat $out/state.json $out/status.txt
