# 範囲①b 解読器側の分類

解読器が知る命令番号 6788 種（neigh 掃引で飽和）。コンパイル済みの出力で見た番号は合計 886 種。

| 分類 | 種類（解読器の中） | 説明 |
|---|---|---|
| 本番 | 315 | appllama 本番のパイプライン 151 本に現れる |
| コンパイラが出しうる | 568 | 本番には無いが、ここでコンパイルしたもの（実験・ggml 全カーネル・OS のライブラリ）に現れる |
| 解読器でだけ読める | 5905 | どのコンパイル出力にも現れない（グラフィックス・別段階の命令、未使用の符号化を含む見込み） |

コンパイラが出しうる 568 種の内訳：ggml・実験で出る 204、OS ライブラリでだけ出る 367。
コンパイル出力に現れたのに解読器の表に無い番号：3 種 [11840, 11843, 11844]。

出典ごとの番号数（コンパイラが出しうる分類のうち、その出典に現れたもの）：sys/GESS 290、sys/MPSNeuralNetwork 204、sys/MPSImage 200、sys/Espresso 184、sys/MPSNDArray 94、ggml/mul_mm 65、sys/MPSMatrix 61、sys/AccelerateGPU 58、sys/MPSCore 38、probes 36、ggml/quantize 26、ggml/argsort 25、ggml/mul_mv 25、ggml/fa_vec_q4_1 24、ggml/fa_vec_q5_1 24、ggml/fa_vec_q4_0 24、ggml/fa_vec_q5_0 21、work/tp 21、ggml/conv 20、ggml/fa_vec_q8_0 19、ggml/fa_aux 19、ggml/fa_vec_f16 17、ggml/misc 17、ggml/mul_mv_mma 14、ggml/fa_tensor 13、prod/cur 10、ggml/ssm 10、work/meta 8、ggml/softmax 7、ggml/unary 7、ggml/upscale 6、work/mmconf 5、ggml/rope 4、work/r057 4、work/r057g 4、ggml/norm 4、work/mmconf3 4、work/mmconf4 3、ggml/reduce 3、work/tg 3、ggml/fa_vec_f32 3、work/abl 2、ggml/binbcast 2、ggml/pool 2、ggml/tri 2、work/mm646 1、work/mmconf2 1、work/r057x 1、review 1、ggml/wkv 1

## コンパイラが出しうる番号（出現数の多い順、上位 60）

| 番号 | 出現数 | 出典 | 例 | 状態 | 意味 |
|---|---|---|---|---|---|
| 820 | 161319 | probes,sys/AccelerateGPU,sys/Espresso,sys/GESS,sys/MPSImage, | probe xop/fma_half | confirmed | f16 fused multiply-add, all registers |
| 2281 | 92075 | ggml/fa_aux,ggml/fa_vec_q4_0,ggml/fa_vec_q4_1,ggml/fa_vec_q5 | sys/MPSNDArray gatedDeltaChunkScan_pass1_narrow_ha | unknown |  |
| 1070 | 36153 | ggml/conv,ggml/mul_mm,ggml/quantize,sys/GESS,sys/MPSNDArray | sys/MPSNDArray gatedDeltaExponentiateGates_bfloat | unknown |  |
| 2344 | 31948 | ggml/fa_vec_f16,ggml/fa_vec_q4_0,ggml/fa_vec_q4_1,ggml/fa_ve | sys/MPSImage lanczosVerticalFullUpScale | unknown |  |
| 2277 | 29211 | ggml/fa_aux,ggml/fa_vec_q4_0,ggml/fa_vec_q4_1,ggml/misc,ggml | sys/MPSNDArray gatedDeltaChunkScan_pass1_narrow_fl | unknown |  |
| 2924 | 27022 | sys/GESS | sys/GESS steel_attention_bfloat16_bq32_bk32_bd64_w | confirmed | simdgroup_matrix 8x8 multiply-accumulate, bfloat x bfloat -> |
| 11840 | 25896 | sys/AccelerateGPU,sys/Espresso,sys/MPSCore,sys/MPSImage,sys/ | sys/MPSImage laplacian_rgba2x2_unorm8 | unknown |  |
| 12432 | 23934 | ggml/fa_vec_q4_0,ggml/fa_vec_q4_1,ggml/mul_mm,sys/Accelerate | sys/GESS argmin_int16 | unknown |  |
| 12415 | 20620 | ggml/mul_mm,ggml/mul_mv,ggml/quantize,sys/Espresso,sys/GESS, | sys/MPSNDArray ndArrayPruneGradient | unknown |  |
| 12489 | 19374 | sys/Espresso,sys/MPSCore,sys/MPSImage,sys/MPSNeuralNetwork | sys/MPSImage laplacian_rgba2x2_unorm8 | unknown |  |
| 10655 | 18147 | sys/Espresso,sys/GESS,sys/MPSCore,sys/MPSImage,sys/MPSMatrix | sys/GESS implicit_gemm_conv_2d_bfloat16_bm64_bn64_ | unknown |  |
| 15677 | 13593 | sys/AccelerateGPU,sys/Espresso,sys/MPSCore,sys/MPSImage,sys/ | sys/MPSImage laplacian_rgba2x2_unorm8 | unknown |  |
| 12324 | 12519 | sys/AccelerateGPU,sys/Espresso,sys/GESS,sys/MPSImage,sys/MPS | sys/MPSNDArray gatedDeltaChunkScan_pass1_narrow_fl | unknown |  |
| 416 | 10856 | ggml/argsort,ggml/quantize,probes,sys/Espresso,sys/GESS,sys/ | probe op/fabs | confirmed | f32 absolute value |
| 15485 | 9910 | sys/AccelerateGPU,sys/Espresso,sys/MPSImage,sys/MPSNeuralNet | sys/MPSImage lanczosVerticalUpScale | unknown |  |
| 884 | 9690 | ggml/softmax,probes,sys/AccelerateGPU,sys/Espresso,sys/GESS, | probe op/hmul | confirmed | f16 multiply |
| 12254 | 9390 | sys/GESS,sys/MPSImage,sys/MPSNeuralNetwork | sys/GESS steel_gather_mm_nt_float32_float32_bm32_b | unknown |  |
| 12108 | 9258 | sys/Espresso,sys/GESS,sys/MPSImage,sys/MPSMatrix | sys/GESS gather_qmm_rhs_nn_float16_t_gs_32_b_8_bm_ | unknown |  |
| 2260 | 9175 | ggml/mul_mv,sys/GESS | sys/GESS gemv_bfloat16_bm8_bn1_sm1_sn32_tm4_tn4_nc | unknown |  |
| 14495 | 8801 | ggml/mul_mm,ggml/quantize,probes,sys/GESS,sys/MPSImage,sys/M | probe op/udiv | likely | bitwise or with an immediate (32-bit) |
| 2467 | 8310 | sys/GESS | sys/GESS layer_normbfloat16 | unknown |  |
| 15215 | 7469 | ggml/fa_aux,sys/AccelerateGPU,sys/GESS | sys/GESS row_reduce_looped_5_reduce_prodint32 | likely | simd_shuffle_up |
| 2345 | 7355 | ggml/fa_vec_q4_0,ggml/fa_vec_q4_1,ggml/fa_vec_q5_0,ggml/fa_v | ggml/fa_vec_q5_1 kernel_flash_attn_ext_vec_q5_1_dk | unknown |  |
| 15211 | 7283 | ggml/fa_vec_f16,ggml/fa_vec_q4_0,ggml/fa_vec_q4_1,ggml/fa_ve | ggml/fa_vec_q5_1 kernel_flash_attn_ext_vec_q5_1_dk | unknown |  |
| 15581 | 7116 | sys/Espresso,sys/MPSImage,sys/MPSNeuralNetwork | sys/MPSImage laplacian_r2x2 | unknown |  |
| 2360 | 6719 | ggml/fa_vec_f16,ggml/fa_vec_q4_0,ggml/fa_vec_q4_1,ggml/fa_ve | sys/MPSNeuralNetwork cnnConv1In8xOutArrayH5x5 | unknown |  |
| 2340 | 6703 | ggml/fa_vec_q5_1,ggml/mul_mm,sys/AccelerateGPU,sys/Espresso, | sys/GESS vs_DivModcomplex64 | unknown |  |
| 15389 | 6555 | sys/MPSImage,sys/MPSNeuralNetwork | sys/MPSImage guided_filter_linear_coeffs_2x1_half | unknown |  |
| 12408 | 6335 | ggml/fa_vec_f16,ggml/fa_vec_q4_0,ggml/fa_vec_q4_1,ggml/fa_ve | sys/MPSNDArray ndArrayWinogradAMD_NCHW | unknown |  |
| 10696 | 6202 | ggml/argsort,sys/GESS,sys/MPSImage,sys/MPSMatrix,sys/MPSNDAr | sys/MPSNDArray ndArrayMathBinaryGradient | unknown |  |
| 1026 | 5993 | ggml/fa_aux,ggml/fa_tensor,ggml/mul_mm,ggml/mul_mv,ggml/mul_ | probe op/f_to_h_to_f | confirmed | f16 -> f32 convert |
| 15421 | 5840 | sys/MPSImage | sys/MPSImage MinFilter2HSinglePassRadius2 | unknown |  |
| 822 | 5720 | probes,sys/Espresso,sys/MPSNeuralNetwork | probe xop/fma_half | confirmed | f16 fused multiply-add with an immediate multiplier |
| 15613 | 5567 | sys/MPSImage,sys/MPSNeuralNetwork | sys/MPSImage laplacian_rg2x2 | unknown |  |
| 12427 | 5004 | ggml/mul_mm,sys/Espresso,sys/GESS,sys/MPSCore,sys/MPSImage,s | sys/GESS steel_gather_mm_nt_float32_float32_bm32_b | unknown |  |
| 1050 | 4935 | ggml/fa_aux,ggml/fa_vec_f16,sys/GESS | sys/GESS gn2_copybfloat16float16 | unknown |  |
| 3681 | 4888 | sys/AccelerateGPU,sys/Espresso,sys/GESS,sys/MPSImage,sys/MPS | sys/MPSNDArray quant_static_channelwise_half_fp8_e | unknown |  |
| 12392 | 4868 | ggml/argsort,ggml/conv,ggml/misc,ggml/mul_mm,ggml/mul_mv,ggm | sys/GESS looped_logsumexp_float16 | likely | compare two registers, then select, 16-bit values |
| 5667 | 4787 | ggml/quantize,sys/GESS,sys/MPSImage,sys/MPSMatrix,sys/MPSNDA | sys/MPSNDArray ndArrayMathUnary | unknown |  |
| 14931 | 4683 | sys/Espresso,sys/MPSImage,sys/MPSMatrix | sys/MPSImage median_rgb_filter_local_uchar_histogr | unknown |  |
| 15309 | 4660 | ggml/mul_mm,ggml/mul_mv,ggml/mul_mv_mma,ggml/quantize,sys/GE | sys/MPSNDArray ndArrayPooling_largeWindows | unknown |  |
| 10750 | 4612 | sys/AccelerateGPU,sys/Espresso,sys/GESS,sys/MPSImage,sys/MPS | sys/GESS ss_Remainderbfloat16 | unknown |  |
| 1060 | 4600 | sys/AccelerateGPU,sys/Espresso,sys/GESS,sys/MPSImage,sys/MPS | sys/GESS ss_ArcTan2float32 | unknown |  |
| 12318 | 4520 | ggml/fa_aux,ggml/mul_mm,ggml/upscale,sys/AccelerateGPU,sys/E | sys/GESS implicit_gemm_conv_2d_bfloat16_bm32_bn64_ | unknown |  |
| 1052 | 4479 | ggml/fa_vec_f16,ggml/fa_vec_q4_0,ggml/fa_vec_q4_1,ggml/fa_ve | sys/GESS vs_Powerbfloat16 | unknown |  |
| 11174 | 4378 | ggml/fa_aux,ggml/fa_tensor,ggml/mul_mm,ggml/mul_mv_mma,prod/ | sys/GESS implicit_gemm_conv_2d_bfloat16_bm64_bn64_ | unknown |  |
| 2272 | 4018 | ggml/mul_mv,sys/GESS,sys/MPSNDArray | sys/MPSNDArray NDArrayGatherVectorMatrixMultiply_b | unknown |  |
| 2341 | 3956 | ggml/fa_vec_q4_0,ggml/fa_vec_q4_1 | ggml/fa_vec_q4_1 kernel_flash_attn_ext_vec_q4_1_dk | unknown |  |
| 2217 | 3791 | ggml/mul_mv,ggml/mul_mv_mma,ggml/quantize,sys/Espresso,sys/G | sys/GESS g3large_DivModfloat16 | unknown |  |
| 15020 | 3775 | ggml/conv,ggml/fa_aux,ggml/fa_vec_f16,ggml/fa_vec_q4_0,ggml/ | sys/MPSNDArray ArrayMultiplyTN | unknown |  |
| 11797 | 3551 | sys/AccelerateGPU,sys/Espresso,sys/GESS,sys/MPSCore,sys/MPSI | sys/MPSNDArray ndArrayPooling_1dpass_vertical_tmpO | unknown |  |
| 15179 | 3488 | sys/GESS | sys/GESS contig_scan_exclusive_sum_complex64_compl | unknown |  |
| 10810 | 3484 | sys/Espresso,sys/MPSNeuralNetwork | sys/MPSNeuralNetwork cnnConv1In8xOutArrayH5x5 | unknown |  |
| 3345 | 3280 | ggml/fa_vec_q4_0,ggml/fa_vec_q5_0,ggml/fa_vec_q5_1,ggml/fa_v | sys/Espresso TARR_f16_image_copy_from_MTLPixelForm | unknown |  |
| 13585 | 3156 | ggml/fa_aux,ggml/fa_vec_f16,ggml/fa_vec_f32,sys/Espresso,sys | sys/GESS steel_attention_float32_bq32_bk32_bd80_wm | unknown |  |
| 10692 | 3097 | ggml/argsort,ggml/softmax,sys/Espresso,sys/GESS,sys/MPSImage | sys/MPSNDArray topkv_grad_multidestination | unknown |  |
| 12301 | 2784 | ggml/mul_mm,ggml/mul_mv,sys/Espresso,sys/GESS,sys/MPSNeuralN | sys/GESS sv_Powerfloat32 | unknown |  |
| 11818 | 2750 | sys/Espresso,sys/GESS,sys/MPSMatrix,sys/MPSNeuralNetwork | sys/GESS rader_fft_mem_4096_float_float2 | unknown |  |
| 2229 | 2530 | sys/GESS,sys/MPSImage | sys/GESS qvm_split_k_float16_t_gs_32_b_8_spk_32 | unknown |  |
| 10645 | 2527 | sys/Espresso,sys/GESS,sys/MPSImage,sys/MPSMatrix | sys/GESS looped_softmax_bfloat16 | unknown |  |
