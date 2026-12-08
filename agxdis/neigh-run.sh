#!/bin/zsh
# neighborhood exploration: one bounded run per launchd firing; lock so runs never overlap
LOCK=/Users/yuta/m5bench/isa/agxdis/neigh/.run.lock
mkdir "$LOCK" 2>/dev/null || exit 0
trap 'rmdir "$LOCK"' EXIT
nice -n 10 /usr/bin/python3 /Users/yuta/m5bench/isa/agxdis/neigh.py >> /Users/yuta/m5bench/isa/agxdis/neigh/runner.out 2>&1
