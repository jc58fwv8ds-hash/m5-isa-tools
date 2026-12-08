#!/bin/zsh
# rebuilds the archives of this probe and prints what agxdump reads (run from anywhere)
set -e; D=${0:a:h}; ISA=${D:h:h}
mkdir -p $D/archives
$ISA/loop/harvest_all $D/kernels.metal $D/archives
python3 $ISA/agxdump.py $D/archives/*.bin
