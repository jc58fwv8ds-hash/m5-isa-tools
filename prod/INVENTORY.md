# 範囲① 本番層の母数（appllama 本番で実際にコンパイルされたパイプライン）

パイプライン 151 本、命令（詰め物を除く）81417、読めない箇所 0。母数 = 現れる命令番号 315 種。
被覆率（番号）: 確定 89（28%）、推定を含む 128（41%）。被覆率（命令の出現数）: 確定 66%、推定を含む 83%。

| 命令番号 | 出現数 | カーネル数 | 状態 | 意味 |
|---|---|---|---|---|
| 615 | 4052 | 40 | 確定 | stack store (spill): one per element of a private array or cooperative tensor spilled to the stack; read back with 14982 |
| 14982 | 3169 | 139 | 確定 | load from a slot-addressed space into a register: the stack fill paired with 615 (n-1 per n spilled values) in the main program, the uniform/constant-buffer read in the preamble |
| 1020 | 2760 | 131 | 確定 | f32 add, register + register |
| 11082 | 2682 | 145 | 確定 | integer add, register + register |
| 12105 | 2650 | 79 | 確定 | narrow integer (8/16-bit) -> f32 convert |
| 11079 | 2610 | 124 | 確定 | integer add of an immediate (address offset such as t+3) |
| 3312 | 2459 | 116 | 確定 | f32 multiply, register x register |
| 2216 | 2441 | 13 | 確定 | f32 fused multiply-add with a 16-bit (half) source as the second operand, converted inside the instruction |
| 17195 | 2084 | 108 | 確定 | 16-bit shift right / bitfield extract by an immediate (ushort >> 3, (x >> 2) & 3); in the stack probes it splits 16-bit slot indices |
| 11095 | 2078 | 96 | 推定 | 16-bit integer add, register + register |
| 2232 | 1920 | 7 | 推定 | f32 fused multiply-add of two 16-bit (half) multiplicands with an f32 addend (the f16 K·Q dot in flash_attn_ext_vec) |
| 2212 | 1827 | 86 | 確定 | f32 fused multiply-add, all registers |
| 11757 | 1536 | 145 | 確定 | integer multiply-add with an addend register (a*b+c, a*u+b, t*u+a) |
| 12320 | 1430 | 55 | 未解明 |  |
| 12104 | 1405 | 125 | 確定 | integer (32-bit) -> f32 convert |
| 11089 | 1380 | 111 | 確定 | 16-bit integer add of an immediate, also the 16-bit shift left by an immediate (the 16-bit sibling of 11079) |
| 11085 | 1274 | 146 | 確定 | part of a 64-bit integer add (with 11082 and 12387) |
| 12387 | 1260 | 145 | 確定 | part of a 64-bit integer add: the carry between the halves (with 11082 and 11085) |
| 454 | 1225 | 107 | 確定 | bitwise and with an immediate, 16-bit |
| 574 | 1097 | 118 | 確定 | set a register to zero (loop counters, zero vector elements; a nonzero constant is 12715) |
| 597 | 1032 | 150 | 推定 | end of a divergent region: restores the lanes after a loop or branch (2 after a while loop, 1 after a do-while) |
| 13237 | 1011 | 95 | 確定 | threadgroup load, 32-bit (computed address) |
| 602 | 989 | 150 | 推定 | loop head: part of the entry guard of a loop whose trip count may be zero (absent in do-while) |
| 11724 | 956 | 143 | 推定 | integer compare for a loop or branch condition |
| 612 | 918 | 131 | 推定 | preamble only (918 of 918 in production): writes a register into a uniform slot (k5) for the main program |
| 12289 | 901 | 134 | 確定 | integer compare-and-select with an immediate (umin, ?:) |
| 2864 | 840 | 33 | 確定 | 8x8 multiply-accumulate with an f32 operand (simdgroup_matrix half x float or float x float -> float): the non-MXU path matmul2d falls back to with f32 operands, 8 per 16x16x16 block; kernel_mul_mv_mma (half weights x float activations) uses it in production (840 in 33 kernels) |
| 15203 | 792 | 15 | 確定 | simd_shuffle_down |
| 606 | 758 | 117 | 推定 | control flow (loop), part |
| 17168 | 750 | 100 | 確定 | bitfield extract from a 16-bit source into 32 bits (shift, width): (lane >> 1) & 3, lane >> 2 in the matmul2d loop form; was mislabelled the loop branch (the loop is 599/478/597) |
| 482 | 698 | 150 | 確定 | forward branch past a loop when no lane enters it (offset always positive; absent in do-while) |
| 3317 | 657 | 15 | 推定 | f32 multiply of two 16-bit (half) sources |
| 445 | 646 | 94 | 確定 | bitwise and with an immediate of up to 8 bits, 16-bit source widened to 32 bits (lane & 1 in the matmul2d loop form; uint(ushort) & 255); a wider immediate is 447 |
| 11067 | 641 | 103 | 未解明 |  |
| 12947 | 631 | 36 | 推定 | address arithmetic of stack (private) accesses, second form |
| 11080 | 631 | 112 | 未解明 |  |
| 443 | 624 | 47 | 確定 | bitwise and |
| 5697 | 616 | 36 | 確定 | MXU 16x16x16 multiply-accumulate, 16-bit operands (half/bf16), later K chunks |
| 13547 | 616 | 36 | 確定 | MXU left-operand (A, tokens) load from device, 16-bit |
| 3328 | 612 | 20 | 未解明 |  |
| 14209 | 607 | 63 | 確定 | threadgroup store |
| 15078 | 576 | 6 | 確定 | step of a simd_shuffle with a computed lane index (4 per shuffle, with 12340 x3, 11089 x3) |
| 13226 | 560 | 36 | 確定 | MXU right-operand (B) load from threadgroup memory, 16-bit (one per 16x16 block of B) |
| 10605 | 557 | 35 | 確定 | f32 compare-and-select (min, max, ?:) |
| 17165 | 557 | 109 | 確定 | bitfield extract (shift-and-mask with constant position and width; extract_bits; x >> 24) |
| 12412 | 543 | 41 | 未解明 |  |
| 13546 | 539 | 27 | 確定 | device load, 64-bit (half4) |
| 11083 | 519 | 104 | 未解明 |  |
| 14980 | 508 | 151 | 確定 | read a 32-bit special register into a register: thread_position_in_grid (sr62), threadgroup_position_in_grid (sr55) |
| 15311 | 508 | 109 | 推定 | part of a 64-bit shift left by an immediate (with 15230, 15320) |
| 13552 | 474 | 19 | 未解明 |  |
| 12340 | 466 | 40 | 推定 | lane-index arithmetic inside a computed-index simd_shuffle |
| 442 | 426 | 81 | 確定 | bitwise and with an immediate (32-bit) |
| 610 | 400 | 43 | 推定 | uniform/argument fetch (a buffer address before its first use) |
| 14981 | 390 | 149 | 確定 | read a 16-bit special register into a register: thread_index_in_threadgroup (sr25), thread_index_in_simdgroup (sr46), simdgroup_index_in_threadgroup (sr47); was mislabelled threadgroup load (that probe forwarded the stored value, no load) |
| 2276 | 384 | 12 | 未解明 |  |
| 12290 | 376 | 72 | 確定 | integer compare with an immediate, then select (?: with a constant test; cond field 15 = bit test, 12 = equal) |
| 11170 | 369 | 138 | 推定 | integer compare of two registers into the predicate register (loop condition) |
| 15230 | 366 | 104 | 推定 | part of a 64-bit shift left by an immediate (with 15311, 15320) |
| 478 | 364 | 126 | 確定 | loop back-edge: backward branch, one per loop (nested, sequential, do-while); offset always negative |
| 12715 | 360 | 107 | 確定 | move an immediate into a register |
| 3313 | 338 | 58 | 推定 | f32 multiply with a 16-bit (half) source operand |
| 13522 | 324 | 60 | 未解明 |  |
| 13555 | 321 | 24 | 確定 | device load, 32-bit |
| 11721 | 320 | 90 | 推定 | 64-bit multiply-add of a 32-bit value by an immediate (address arithmetic) |
| 13528 | 310 | 59 | 未解明 |  |
| 706 | 302 | 151 | 確定 | end of program |
| 11756 | 298 | 84 | 確定 | integer multiply, no addend (imul); with an addend register it is 11757 |
| 10225 | 295 | 41 | 確定 | f32 -> integer convert |
| 16969 | 294 | 61 | 未解明 |  |
| 14245 | 288 | 47 | 未解明 |  |
| 15320 | 287 | 104 | 未解明 |  |
| 17685 | 279 | 36 | 未解明 |  |
| 598 | 278 | 124 | 未解明 |  |
| 12589 | 270 | 32 | 確定 | integer subtract from an immediate (imm - x; 0u - x, 31 - msb in clz) |
| 12300 | 268 | 81 | 確定 | integer compare-and-select (umin, ?:) |
| 13520 | 256 | 2 | 未解明 |  |
| 13519 | 249 | 60 | 確定 | device load, 16-bit (half) |
| 575 | 233 | 101 | 推定 | companion of a 16-bit special-register read (14981): appears with lane/simdgroup/thread-in-threadgroup indices; earlier read as count of active lanes |
| 13525 | 232 | 64 | 未解明 |  |
| 16957 | 231 | 57 | 推定 | shift right, arithmetic (int), immediate amount |
| 13582 | 222 | 73 | 確定 | device load, 128-bit (float4) |
| 11169 | 218 | 58 | 確定 | integer compare with an immediate into the predicate register (loop guard, break condition) |
| 13531 | 208 | 25 | 未解明 |  |
| 11172 | 203 | 87 | 未解明 |  |
| 12605 | 185 | 36 | 推定 | 16-bit integer subtract, register - register |
| 466 | 180 | 101 | 確定 | threadgroup barrier |
| 15341 | 176 | 23 | 未解明 |  |
| 17169 | 173 | 56 | 未解明 |  |
| 13588 | 173 | 39 | 未解明 |  |
| 13570 | 165 | 108 | 未解明 |  |
| 12592 | 165 | 65 | 確定 | integer subtract, register - register |
| 3792 | 164 | 11 | 確定 | f32 round to nearest even (rint) |
| 10229 | 164 | 11 | 未解明 |  |
| 10737 | 162 | 2 | 確定 | f16 compare-and-select (min, max, ?:) |
| 13561 | 160 | 106 | 未解明 |  |
| 11098 | 158 | 43 | 未解明 |  |
| 11733 | 153 | 50 | 未解明 |  |
| 13273 | 132 | 10 | 未解明 |  |
| 17333 | 128 | 99 | 確定 | device store, 32-bit |
| 13202 | 128 | 2 | 確定 | MXU right-operand load from threadgroup memory, int8 |
| 2868 | 128 | 2 | 未解明 |  |
| 14221 | 127 | 48 | 未解明 |  |
| 2884 | 124 | 2 | 推定 | simdgroup_matrix 8x8 multiply-accumulate, half x half -> float |
| 1021 | 121 | 41 | 確定 | f32 add with a 16-bit (half) second source: a half register, or an immediate exact in half (100.0, 65504.0) |
| 1028 | 121 | 56 | 確定 | f32 add with a short float immediate (seen: 0.25 0.5 1 2.5 3.25 7 17 31 -2); other constants use 1021 (exact in half) or a 32-bit constant operand of 1020 (0.1, 1/3, 1e10) |
| 444 | 116 | 30 | 未解明 |  |
| 17880 | 113 | 30 | 確定 | bitwise xor |
| 12716 | 112 | 34 | 未解明 |  |
| 3329 | 112 | 4 | 未解明 |  |
| 12593 | 111 | 41 | 未解明 |  |
| 447 | 108 | 12 | 推定 | bitwise and with an immediate wider than 8 bits, 16-bit source widened to 32 bits (uint(ushort) & 0x7FF) |
| 12603 | 106 | 34 | 未解明 |  |
| 17166 | 99 | 18 | 確定 | shift right, logical (uint), register amount; also bitfield extract at a register offset ((a >> b) & m, extract_bits) |
| 13534 | 99 | 36 | 未解明 |  |
| 12614 | 98 | 64 | 未解明 |  |
| 16994 | 97 | 24 | 確定 | simd_sum, f32 (one instruction) |
| 13535 | 96 | 2 | 未解明 |  |
| 15359 | 94 | 14 | 未解明 |  |
| 11071 | 94 | 37 | 未解明 |  |
| 603 | 91 | 73 | 推定 | test of the predicate before a loop-skip branch (with 482) |
| 3680 | 89 | 42 | 確定 | f32 reciprocal (division = multiply by reciprocal) |
| 1294 | 89 | 31 | 確定 | f32 exp2 (exp = exp2 of x*log2 e) |
| 599 | 86 | 45 | 確定 | lanes leave a loop: one per exit condition (a break adds one) |
| 11086 | 86 | 46 | 未解明 |  |
| 12239 | 85 | 81 | 未解明 |  |
| 16975 | 84 | 79 | 未解明 |  |
| 595 | 81 | 49 | 未解明 |  |
| 14983 | 78 | 3 | 未解明 |  |
| 15314 | 75 | 49 | 未解明 |  |
| 3321 | 74 | 33 | 未解明 |  |
| 12416 | 73 | 20 | 未解明 |  |
| 3688 | 72 | 29 | 未解明 |  |
| 17167 | 72 | 3 | 未解明 |  |
| 14496 | 69 | 12 | 確定 | bitwise or |
| 12407 | 65 | 46 | 未解明 |  |
| 5691 | 64 | 1 | 確定 | MXU 16x16x16 multiply-accumulate with an f32 left operand (relaxed_precision matmul2d only; without it f32 lowers to 8x8 simdgroup-matrix ops 2868/2870 and no MXU). 64 in upstream kernel_mul_mm. Confirmed 2026-12-12 against a running rem5 prefill: this is the opcode the dominant prefill matmul kernel (kernel_mul_mm_q8_0_f32, kernel_mul_mm_bf16_f32) actually dispatches on, see 4.6 |
| 1038 | 61 | 11 | 確定 | f32 -> f16 convert (corrected 12-06: was listed as the reverse) |
| 456 | 61 | 14 | 確定 | bitwise and, 16-bit |
| 719 | 61 | 26 | 推定 | part of a 64-bit shift right by an immediate (with 17165) |
| 13529 | 56 | 3 | 確定 | MXU left-operand load from device, int8 |
| 12377 | 53 | 22 | 未解明 |  |
| 12591 | 49 | 28 | 確定 | integer subtract with an immediate |
| 13189 | 47 | 14 | 確定 | threadgroup load, 16-bit (computed address) |
| 12411 | 46 | 22 | 未解明 |  |
| 17360 | 45 | 37 | 確定 | device store, 128-bit (float4/uint4) |
| 17192 | 45 | 8 | 未解明 |  |
| 427 | 41 | 36 | 未解明 |  |
| 12391 | 40 | 3 | 未解明 |  |
| 11759 | 39 | 39 | 未解明 |  |
| 13249 | 38 | 15 | 未解明 |  |
| 13225 | 38 | 7 | 未解明 |  |
| 12317 | 37 | 16 | 未解明 |  |
| 14197 | 37 | 11 | 未解明 |  |
| 415 | 34 | 34 | 未解明 |  |
| 14468 | 33 | 33 | 未解明 |  |
| 12946 | 33 | 33 | 未解明 |  |
| 11088 | 33 | 33 | 未解明 |  |
| 14480 | 32 | 16 | 未解明 |  |
| 14161 | 32 | 16 | 未解明 |  |
| 13250 | 32 | 2 | 未解明 |  |
| 13227 | 32 | 1 | 未解明 |  |
| 17010 | 29 | 21 | 推定 | simd_max, f32 |
| 13579 | 29 | 20 | 未解明 |  |
| 17339 | 29 | 20 | 未解明 |  |
| 3316 | 28 | 9 | 未解明 |  |
| 13201 | 28 | 5 | 未解明 |  |
| 11068 | 27 | 13 | 未解明 |  |
| 11760 | 27 | 10 | 推定 | integer multiply-subtract by an immediate (b - a*3) |
| 11758 | 26 | 12 | 未解明 |  |
| 17362 | 26 | 3 | 未解明 |  |
| 11737 | 26 | 7 | 未解明 |  |
| 11181 | 26 | 26 | 未解明 |  |
| 13548 | 24 | 1 | 未解明 |  |
| 11084 | 24 | 17 | 未解明 |  |
| 12436 | 24 | 10 | 未解明 |  |
| 11720 | 24 | 24 | 推定 | 64-bit multiply by an immediate (with two 11082) |
| 10891 | 24 | 2 | 確定 | count-leading-zeros core (clz = imm - this via 12589; clz(0) fixed up by 12288) |
| 17361 | 24 | 2 | 未解明 |  |
| 13584 | 24 | 1 | 未解明 |  |
| 13564 | 23 | 9 | 推定 | device load, 64-bit integer |
| 12298 | 22 | 13 | 未解明 |  |
| 11074 | 22 | 9 | 未解明 |  |
| 12357 | 21 | 13 | 未解明 |  |
| 12362 | 21 | 13 | 未解明 |  |
| 3320 | 21 | 6 | 確定 | f32 multiply by an immediate |
| 14222 | 20 | 2 | 未解明 |  |
| 12234 | 19 | 12 | 未解明 |  |
| 12382 | 18 | 5 | 推定 | compare with an immediate, then select, 16-bit values (half ?: on a bit test) |
| 12299 | 18 | 9 | 未解明 |  |
| 11188 | 16 | 1 | 確定 | MXU 16x16x16 multiply-accumulate, int8 operands |
| 12393 | 16 | 1 | 未解明 |  |
| 12590 | 15 | 10 | 未解明 |  |
| 11072 | 15 | 13 | 未解明 |  |
| 12577 | 15 | 2 | 未解明 |  |
| 12319 | 14 | 4 | 未解明 |  |
| 886 | 14 | 7 | 確定 | f16 multiply by an immediate |
| 637 | 13 | 3 | 未解明 |  |
| 11753 | 13 | 13 | 確定 | integer multiply by an immediate |
| 10626 | 13 | 12 | 確定 | f32 compare-and-select with an immediate (min, max, ?:) |
| 12578 | 13 | 1 | 未解明 |  |
| 12595 | 13 | 10 | 未解明 |  |
| 12246 | 13 | 10 | 未解明 |  |
| 2592 | 13 | 3 | 確定 | f32 log2 (log = log2 x * ln 2) |
| 12287 | 12 | 6 | 未解明 |  |
| 12576 | 12 | 2 | 未解明 |  |
| 15312 | 12 | 2 | 確定 | shift left, register amount |
| 17012 | 12 | 9 | 未解明 |  |
| 11814 | 12 | 12 | 未解明 |  |
| 12397 | 12 | 11 | 未解明 |  |
| 11075 | 12 | 3 | 未解明 |  |
| 11725 | 11 | 11 | 未解明 |  |
| 17348 | 11 | 8 | 未解明 |  |
| 14206 | 10 | 10 | 未解明 |  |
| 13234 | 10 | 10 | 確定 | threadgroup atomic read-modify-write, static address (threadgroup variable declared in the body) |
| 11762 | 10 | 10 | 推定 | integer multiply by an immediate, second form |
| 11767 | 10 | 10 | 未解明 |  |
| 10629 | 10 | 5 | 未解明 |  |
| 2213 | 10 | 7 | 推定 | f32 fused multiply-add with a 16-bit (half) addend |
| 12240 | 9 | 8 | 未解明 |  |
| 13573 | 9 | 3 | 未解明 |  |
| 17170 | 9 | 3 | 推定 | 16-bit shift right by a register amount |
| 10625 | 9 | 3 | 未解明 |  |
| 11726 | 8 | 5 | 未解明 |  |
| 17342 | 8 | 1 | 確定 | device store, 64-bit (uint2/float2) |
| 1298 | 8 | 1 | 未解明 |  |
| 13583 | 8 | 1 | 未解明 |  |
| 796 | 8 | 1 | 確定 | f16 add |
| 12386 | 7 | 4 | 未解明 |  |
| 11761 | 7 | 7 | 未解明 |  |
| 13549 | 6 | 2 | 未解明 |  |
| 11178 | 6 | 6 | 未解明 |  |
| 12378 | 6 | 2 | 未解明 |  |
| 17879 | 6 | 2 | 確定 | bitwise xor with an immediate (32-bit) |
| 12573 | 6 | 2 | 未解明 |  |
| 12236 | 6 | 2 | 未解明 |  |
| 15321 | 6 | 2 | 未解明 |  |
| 720 | 6 | 2 | 推定 | part of a 64-bit shift right by a register (with 17166) |
| 15089 | 6 | 1 | 確定 | simd_shuffle_xor |
| 12594 | 6 | 3 | 未解明 |  |
| 2228 | 6 | 3 | 確定 | f32 fused multiply-add with a 16-bit (half) source as the first operand |
| 5664 | 5 | 3 | 未解明 |  |
| 12717 | 5 | 2 | 未解明 |  |
| 14212 | 5 | 1 | 推定 | threadgroup store, form used by atomic_store_explicit (14206 for a static address) |
| 11106 | 5 | 1 | 未解明 |  |
| 17297 | 4 | 4 | 未解明 |  |
| 11107 | 4 | 2 | 未解明 |  |
| 11110 | 4 | 2 | 未解明 |  |
| 11111 | 4 | 2 | 未解明 |  |
| 14173 | 4 | 2 | 未解明 |  |
| 2886 | 4 | 2 | 推定 | simdgroup_matrix 8x8 multiply, half x half -> float, first (accumulator known zero) |
| 17363 | 4 | 2 | 未解明 |  |
| 14247 | 4 | 1 | 未解明 |  |
| 14246 | 4 | 1 | 未解明 |  |
| 5659 | 4 | 1 | 未解明 |  |
| 1025 | 4 | 1 | 推定 | f32 add with both sources 16-bit (half) |
| 5669 | 4 | 4 | 未解明 |  |
| 12247 | 4 | 4 | 未解明 |  |
| 17893 | 4 | 1 | 確定 | bitwise xor, 16-bit |
| 646 | 3 | 2 | 未解明 |  |
| 10742 | 3 | 3 | 未解明 |  |
| 10732 | 3 | 3 | 未解明 |  |
| 10583 | 3 | 3 | 未解明 |  |
| 2880 | 3 | 1 | 未解明 |  |
| 460 | 2 | 1 | 未解明 |  |
| 12110 | 2 | 1 | 未解明 |  |
| 17883 | 2 | 1 | 未解明 |  |
| 643 | 2 | 2 | 未解明 |  |
| 12965 | 2 | 1 | 未解明 |  |
| 17306 | 2 | 1 | 未解明 |  |
| 11741 | 2 | 1 | 未解明 |  |
| 12944 | 2 | 1 | 未解明 |  |
| 11789 | 2 | 2 | 未解明 |  |
| 12388 | 2 | 2 | 未解明 |  |
| 17020 | 2 | 2 | 未解明 |  |
| 10746 | 2 | 2 | 未解明 |  |
| 15368 | 2 | 2 | 未解明 |  |
| 11791 | 2 | 1 | 未解明 |  |
| 13537 | 2 | 1 | 未解明 |  |
| 13543 | 2 | 1 | 未解明 |  |
| 2220 | 2 | 1 | 確定 | f32 fused multiply-add with an immediate multiplier |
| 3872 | 2 | 2 | 確定 | f32 reciprocal square root |
| 12235 | 2 | 1 | 未解明 |  |
| 3968 | 2 | 1 | 未解明 |  |
| 10606 | 2 | 1 | 未解明 |  |
| 12417 | 2 | 1 | 未解明 |  |
| 12385 | 1 | 1 | 未解明 |  |
| 17324 | 1 | 1 | 推定 | device store, 64-bit (half4) |
| 17684 | 1 | 1 | 未解明 |  |
| 11754 | 1 | 1 | 未解明 |  |
| 634 | 1 | 1 | 未解明 |  |
| 13240 | 1 | 1 | 確定 | threadgroup atomic read-modify-write, computed address (add/max/min/or/exchange/compare-exchange share it) |
| 14509 | 1 | 1 | 推定 | 16-bit bitwise or |
| 11795 | 1 | 1 | 推定 | 16-bit integer multiply |
| 11765 | 1 | 1 | 未解明 |  |
| 12616 | 1 | 1 | 未解明 |  |
| 619 | 1 | 1 | 未解明 |  |
| 12582 | 1 | 1 | 未解明 |  |
| 12413 | 1 | 1 | 未解明 |  |
| 13558 | 1 | 1 | 未解明 |  |
| 12119 | 1 | 1 | 未解明 |  |
| 2882 | 1 | 1 | 未解明 |  |
| 3808 | 1 | 1 | 確定 | f32 floor |
| 3824 | 1 | 1 | 未解明 |  |
| 2214 | 1 | 1 | 確定 | f32 fused multiply-add with an immediate addend |
| 3344 | 1 | 1 | 未解明 |  |
| 12238 | 1 | 1 | 未解明 |  |
| 3504 | 1 | 1 | 未解明 |  |
| 3120 | 1 | 1 | 未解明 |  |
| 10616 | 1 | 1 | 未解明 |  |
| 10615 | 1 | 1 | 未解明 |  |
| 12338 | 1 | 1 | 未解明 |  |
| 11766 | 1 | 1 | 未解明 |  |
| 12310 | 1 | 1 | 未解明 |  |
| 12043 | 1 | 1 | 未解明 |  |
