#!/bin/zsh
# build + decode every kernel of OS metallibs into sweep/sys/<name>/ops.json; yields to llama-bench; stops under 25 GB free
cd ~/m5bench/isa
F=/System/Library/Frameworks/MetalPerformanceShaders.framework/Versions/A/Frameworks
P=/System/Library/PrivateFrameworks
for L in $F/MPSMatrix.framework/Versions/A/Resources/default.metallib $F/MPSFunctions.framework/Versions/A/Resources/default.metallib \
         $P/AccelerateGPU.framework/Versions/A/Resources/default.metallib $P/Espresso.framework/Versions/A/Resources/default.metallib \
         $F/MPSNeuralNetwork.framework/Versions/A/Resources/default.metallib $P/GESS.framework/Versions/A/Resources/mlx.metallib \
         $F/MPSNDArray.framework/Versions/A/Resources/default.metallib $F/MPSCore.framework/Versions/A/Resources/default.metallib \
         $F/MPSImage.framework/Versions/A/Resources/default.metallib /System/Library/Frameworks/CoreImage.framework/Versions/A/CoreImage.metallib; do
  n=$(echo $L | sed -E 's#.*/([A-Za-z0-9]+)\.framework/.*#\1#'); o=sweep/sys/$n
  [ -f $o/ops.json ] && continue; mkdir -p $o
  free=$(df -g ~ | tail -1 | awk '{print $4}'); [ $free -lt 25 ] && { echo "STOP disk $free GB"; exit 1; }
  while pgrep -q llama-bench; do sleep 60; done
  nice -n 15 sweep/libsweep $L $o > $o/names.txt 2> $o/err.txt
  nice -n 15 python3 sweep/reduce.py $o
done
echo all-done
