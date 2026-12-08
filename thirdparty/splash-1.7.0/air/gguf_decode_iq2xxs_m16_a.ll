0x0000000139a762 -- gguf_decode_iq2xxs_m16_a:
source_filename = "gguf_decode_iq2xxs_m16_a"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v28-apple-macosx26.4.0"

%"struct.mpp::tensor_ops::matmul2d_descriptor" = type { i32, i32, i32, i8, i8, i8, i32 }
%"struct.metal::_atomic" = type { i32 }
%struct.GgufColumnParams = type { i32, i32, i32, i32, i32 }
%"class.metal::cooperative_tensor" = type {}
%class.anon.125 = type { %struct.GgufColumnParams addrspace(2)*, i32*, bfloat addrspace(1)**, bfloat addrspace(1)** }
%class.anon.5097 = type { i32*, i32* }
%"struct.metal::array" = type { [2 x i32] }
%struct._tensor_t = type opaque

@_ZZ11gguf_decodeI9FmtIQ2XXSLt16EL12GgufEpilogue0EDF16bEvPU9MTLdeviceDF16bPU9MTLdevicehS5_S5_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceN5metal7_atomicIjvEES3_RU11MTLconstantK16GgufDecodeParamsDv2_jjjE5stage = internal addrspace(3) global [4096 x half] undef, align 2
@_ZZ11gguf_decodeI9FmtIQ2XXSLt16EL12GgufEpilogue0EDF16bEvPU9MTLdeviceDF16bPU9MTLdevicehS5_S5_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceN5metal7_atomicIjvEES3_RU11MTLconstantK16GgufDecodeParamsDv2_jjjE2tl = internal addrspace(3) global [1 x <2 x half>] undef, align 4
@_ZZ11gguf_decodeI9FmtIQ2XXSLt16EL12GgufEpilogue0EDF16bEvPU9MTLdeviceDF16bPU9MTLdevicehS5_S5_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceN5metal7_atomicIjvEES3_RU11MTLconstantK16GgufDecodeParamsDv2_jjjE7arrival = internal addrspace(3) global i32 undef, align 4
@_ZTAXtlN3mpp10tensor_ops19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS1_4modeE1EEE = internal unnamed_addr constant %"struct.mpp::tensor_ops::matmul2d_descriptor" { i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1 }
@_ZL11kIQ2XXSGrid = internal unnamed_addr addrspace(2) constant [256 x i64] [i64 578721382704613384, i64 578721382704613419, i64 578721382704617753, i64 578721382704622344, i64 578721382704622379, i64 578721382705727513, i64 578721382705731848, i64 578721382706907144, i64 578721382706907179, i64 578721382706916104, i64 578721382706916139, i64 578721382989826073, i64 578721382989830408, i64 578721382990940168, i64 578721382990949128, i64 578721382992119833, i64 578721382992124168, i64 578721383291815944, i64 578721383291815979, i64 578721383291824939, i64 578721383294109739, i64 578721455719057433, i64 578721455719061768, i64 578721455720171528, i64 578721455720175897, i64 578721456004270088, i64 578721456306264328, i64 578721456307383048, i64 578721533028468744, i64 578721533028468779, i64 578721533030762539, i64 578721533615671339, i64 578740074402285593, i64 578740074402289928, i64 578740074403399688, i64 578740074404579353, i64 578740074404583688, i64 578740074687498248, i64 578740074687498283, i64 578740074687507208, i64 578740074689792008, i64 578740074989488153, i64 578740074989492488, i64 578740074990602248, i64 578740074991786248, i64 578740147416729608, i64 578740147416729643, i64 578740147416738568, i64 578740147419023368, i64 578740147701946667, i64 578740147704245017, i64 578740148003932168, i64 578740148005046297, i64 578740224726149913, i64 578740224727255048, i64 578740225011353608, i64 578740225313347848, i64 578740225315641608, i64 578759865611585544, i64 578759865611589913, i64 578759865611594504, i64 578759865612704008, i64 578759865613888264, i64 578759865896798233, i64 578759865896802568, i64 578759865897912328, i64 578759865897912363, i64 578759866198797064, i64 578759938626033928, i64 578759938911242248, i64 578760015935440939, i64 578760015936559368, i64 583506457308694553, i64 583506457308698888, i64 583506457309808648, i64 583506457310988313, i64 583506457593907208, i64 583506457596200968, i64 583506457895901448, i64 583506457897011208, i64 583506457897015577, i64 583506530323138568, i64 583506530323147528, i64 583506530325432328, i64 583506530609465352, i64 583506530609474347, i64 583506530910341128, i64 583506607634848008, i64 583506607917766937, i64 583525149006366728, i64 583525149006375688, i64 583525149008660488, i64 583525149008664857, i64 583525149291588377, i64 583525149593569288, i64 583525222021933832, i64 583525222308317227, i64 583525299330222088, i64 583525299331340587, i64 583544940215666713, i64 583544940215671048, i64 583544940216780808, i64 583544940500879368, i64 583544940802869273, i64 583545013230110728, i64 583545013230115097, i64 583545013819607048, i64 583545090825848857, i64 588573006889486344, i64 588573006889486379, i64 588573006889495339, i64 588573007174703368, i64 588573007176992793, i64 588573007476688904, i64 588573007476688939, i64 588573079906233113, i64 588573080189152008, i64 588573157213341704, i64 588573157213341739, i64 588591698587158553, i64 588591698587162888, i64 588591698588272648, i64 588591698872371208, i64 588591698873489707, i64 588591771601602568, i64 588591771886815257, i64 588591771889113352, i64 588591849499330568, i64 588611489796467464, i64 588611489798752264, i64 588611490384779528, i64 588611640405530888, i64 1803700481349388313, i64 1803700481349392648, i64 1803700481350502408, i64 1803700481350511368, i64 1803700481351682073, i64 1803700481351686408, i64 1803700481634600968, i64 1803700481634609928, i64 1803700481635719467, i64 1803700481636894728, i64 1803700481936590873, i64 1803700481936595208, i64 1803700481937704968, i64 1803700554363832328, i64 1803700554366126088, i64 1803700554651338777, i64 1803700554951034888, i64 1803700554951039257, i64 1803700631673243673, i64 1803700631674357768, i64 1803700631958465288, i64 1803700631959574827, i64 1803700631960759048, i64 1803719173047060488, i64 1803719173047069448, i64 1803719173049354248, i64 1803719173634263048, i64 1803719173635386137, i64 1803719246062618667, i64 1803719246063802632, i64 1803719323370915848, i64 1803738964256360473, i64 1803738964256364808, i64 1803738964257474568, i64 1803738964541573128, i64 1803738964541577497, i64 1803739037270804488, i64 1803739037557140232, i64 1803739037558310937, i64 1803739037858007083, i64 1803739114865432857, i64 1803739115168532488, i64 1808485555953469448, i64 1808485555953478408, i64 1808485555954583577, i64 1808485555954592537, i64 1808485555955763208, i64 1808485556540672008, i64 1808485556540680968, i64 1808485628967917832, i64 1808485629253126187, i64 1808485629557414152, i64 1808485706865641497, i64 1808504248239458312, i64 1808504248239458347, i64 1808504320665594667, i64 1808504397974997017, i64 1808504398261328136, i64 1808524038860441608, i64 1808524038861555737, i64 1808524038861564697, i64 1808524039147952392, i64 1808524112160098312, i64 1808524189184305928, i64 1813552105534265608, i64 1813552105535375368, i64 1813552105819473928, i64 1813552105821776648, i64 1813552178548705288, i64 1813552178835036441, i64 1813552255859239688, i64 1813552256145623048, i64 1813570797231933448, i64 1813570797231937817, i64 1813570870247491592, i64 1813570870247491627, i64 1813570870833584392, i64 1813590588726446123, i64 3100737174032091144, i64 3100737174032091179, i64 3100737174032100139, i64 3100737174317303833, i64 3100737174619293739, i64 3100737247046539528, i64 3100737247047658248, i64 3100737247331747848, i64 3100737324357060633, i64 3100755865729763353, i64 3100755865729767688, i64 3100755865730877448, i64 3100755865730881817, i64 3100755866014976008, i64 3100755866017269768, i64 3100755938744207368, i64 3100755939029424427, i64 3100755939332528392, i64 3100756016053627673, i64 3100756016338831368, i64 3100756016341125128, i64 3100775656939063339, i64 3100775729953511688, i64 3100775807264032793, i64 3105522248636176648, i64 3105522248637286408, i64 3105522248638470408, i64 3105522248921384968, i64 3105522249225668633, i64 3105522321651734827, i64 3105522322237818888, i64 3105522399245244697, i64 3105540940333844488, i64 3105540940336138283, i64 3105540940619061512, i64 3105541013634615321, i64 3105560732130347033, i64 3105560804559882248, i64 3110588798216964139, i64 3110588798503290888, i64 3110588798804171033, i64 3110588871231417113, i64 3110588948540819464, i64 3110607489915759368, i64 3110627281410263048, i64 3110627354138384648], align 8
@llvm.global_ctors = appending global [0 x { i32, void ()*, i8* }] zeroinitializer

; Function Attrs: convergent mustprogress nounwind
define void @gguf_decode_iq2xxs_m16_a(bfloat addrspace(1)* noundef "air-buffer-no-alias" %0, i8 addrspace(1)* noundef "air-buffer-no-alias" %1, i8 addrspace(1)* noundef "air-buffer-no-alias" %2, i8 addrspace(1)* noundef "air-buffer-no-alias" %3, bfloat addrspace(1)* noundef "air-buffer-no-alias" %4, float addrspace(1)* noundef "air-buffer-no-alias" %5, %"struct.metal::_atomic" addrspace(1)* noundef "air-buffer-no-alias" %6, bfloat addrspace(1)* noundef "air-buffer-no-alias" %7, %struct.GgufColumnParams addrspace(2)* noundef align 4 dereferenceable(20) "air-buffer-no-alias" %8, <2 x i32> noundef %9, i32 noundef %10, i32 noundef %11) local_unnamed_addr #0 {
  tail call fastcc void @_Z16gguf_decode_tileI9FmtIQ2XXSLt16EL12GgufEpilogue0EDF16bEvPU9MTLdeviceDF16bPU9MTLdevicehS5_S5_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceN5metal7_atomicIjvEES3_RU11MTLconstantK16GgufDecodeParamsDv2_jjjPU14MTLthreadgroupDhPU14MTLthreadgroupDv2_DhPU14MTLthreadgroupj(bfloat addrspace(1)* noundef %0, i8 addrspace(1)* noundef %1, i8 addrspace(1)* noundef %2, i8 addrspace(1)* noundef %3, bfloat addrspace(1)* noundef %4, float addrspace(1)* noundef %5, %"struct.metal::_atomic" addrspace(1)* noundef %6, bfloat addrspace(1)* noundef %7, %struct.GgufColumnParams addrspace(2)* noundef align 4 dereferenceable(20) %8, <2 x i32> noundef %9, i32 noundef %10, i32 noundef %11, half addrspace(3)* noundef getelementptr inbounds ([4096 x half], [4096 x half] addrspace(3)* @_ZZ11gguf_decodeI9FmtIQ2XXSLt16EL12GgufEpilogue0EDF16bEvPU9MTLdeviceDF16bPU9MTLdevicehS5_S5_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceN5metal7_atomicIjvEES3_RU11MTLconstantK16GgufDecodeParamsDv2_jjjE5stage, i64 0, i64 0), <2 x half> addrspace(3)* noundef getelementptr inbounds ([1 x <2 x half>], [1 x <2 x half>] addrspace(3)* @_ZZ11gguf_decodeI9FmtIQ2XXSLt16EL12GgufEpilogue0EDF16bEvPU9MTLdeviceDF16bPU9MTLdevicehS5_S5_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceN5metal7_atomicIjvEES3_RU11MTLconstantK16GgufDecodeParamsDv2_jjjE2tl, i64 0, i64 0), i32 addrspace(3)* noundef @_ZZ11gguf_decodeI9FmtIQ2XXSLt16EL12GgufEpilogue0EDF16bEvPU9MTLdeviceDF16bPU9MTLdevicehS5_S5_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceN5metal7_atomicIjvEES3_RU11MTLconstantK16GgufDecodeParamsDv2_jjjE7arrival) #16
  ret void
}

; Function Attrs: convergent inlinehint nounwind
define internal fastcc void @_Z16gguf_decode_tileI9FmtIQ2XXSLt16EL12GgufEpilogue0EDF16bEvPU9MTLdeviceDF16bPU9MTLdevicehS5_S5_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceN5metal7_atomicIjvEES3_RU11MTLconstantK16GgufDecodeParamsDv2_jjjPU14MTLthreadgroupDhPU14MTLthreadgroupDv2_DhPU14MTLthreadgroupj(bfloat addrspace(1)* noundef %0, i8 addrspace(1)* noundef %1, i8 addrspace(1)* noundef %2, i8 addrspace(1)* noundef %3, bfloat addrspace(1)* noundef %4, float addrspace(1)* noundef %5, %"struct.metal::_atomic" addrspace(1)* noundef %6, bfloat addrspace(1)* noundef %7, %struct.GgufColumnParams addrspace(2)* noundef align 4 dereferenceable(20) %8, <2 x i32> noundef %9, i32 noundef %10, i32 noundef %11, half addrspace(3)* noundef %12, <2 x half> addrspace(3)* noundef %13, i32 addrspace(3)* noundef %14) unnamed_addr #1 {
  %16 = alloca bfloat addrspace(1)*, align 8
  %17 = alloca bfloat addrspace(1)*, align 8
  %18 = alloca i32, align 4
  %19 = tail call fastcc i64 @_ZN5metal18cooperative_tensorIfNS_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEEN3mpp10tensor_ops17__mutmul2d_detail16__operand_layoutIXtlNS4_19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS7_4modeE1EEELNS5_36__matmul2d_cooperative_operand_indexE2ENS_20execution_simdgroupsILm1EEEDF16bDhfiJEEEEE.MTL_SIZEAS() #17
  %20 = alloca i8, i64 %19, align 4
  store bfloat addrspace(1)* %4, bfloat addrspace(1)** %16, align 8, !tbaa !32
  store bfloat addrspace(1)* %7, bfloat addrspace(1)** %17, align 8, !tbaa !32
  %21 = getelementptr inbounds %struct.GgufColumnParams, %struct.GgufColumnParams addrspace(2)* %8, i64 0, i32 0
  %22 = load i32, i32 addrspace(2)* %21, align 4, !tbaa !36
  %23 = getelementptr inbounds %struct.GgufColumnParams, %struct.GgufColumnParams addrspace(2)* %8, i64 0, i32 1
  %24 = load i32, i32 addrspace(2)* %23, align 4, !tbaa !39
  %25 = extractelement <2 x i32> %9, i64 0
  %26 = shl i32 %25, 6
  %27 = shl i32 %11, 5
  %28 = add i32 %27, %26
  %29 = bitcast i32* %18 to i8*
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %29) #17
  %30 = getelementptr inbounds %struct.GgufColumnParams, %struct.GgufColumnParams addrspace(2)* %8, i64 0, i32 3
  %31 = load i32, i32 addrspace(2)* %30, align 4, !tbaa !40
  %32 = add i32 %31, %28
  store i32 %32, i32* %18, align 4, !tbaa !41
  call void @llvm.lifetime.start.p0i8(i64 -1, i8* nonnull %20)
  %33 = tail call i32 @air.get_simdgroup_size.i32() #18
  call void @__tensorops_impl_matmul2d_op_cooperative_tensor_init(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %20, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef 268435488, i32 noundef %33) #19
  br label %34

34:                                               ; preds = %38, %15
  %35 = phi i16 [ 0, %15 ], [ %41, %38 ]
  %36 = call zeroext i16 @__tensorops_impl_matmul2d_op_cooperative_tensor_num_elements(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %20, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef %33) #19
  %37 = icmp ult i16 %35, %36
  br i1 %37, label %38, label %42

38:                                               ; preds = %34
  %39 = call i8* @__tensorops_impl_matmul2d_op_cooperative_tensor_get_element_pointer(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %20, i16 noundef zeroext %35, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef 268435488) #19
  %40 = bitcast i8* %39 to float*
  store float 0.000000e+00, float* %40, align 4, !tbaa !42
  %41 = add nuw i16 %35, 1
  br label %34, !llvm.loop !44

42:                                               ; preds = %34
  %43 = shl i32 %11, 11
  %44 = zext i32 %43 to i64
  %45 = getelementptr inbounds half, half addrspace(3)* %12, i64 %44
  %46 = extractelement <2 x i32> %9, i64 1
  %47 = lshr i32 %22, 5
  %48 = udiv i32 %47, %24
  %49 = mul i32 %48, %46
  %50 = add i32 %49, %48
  %51 = bitcast i8* %20 to %"class.metal::cooperative_tensor"*
  %52 = load i32, i32 addrspace(2)* %21, align 4, !tbaa !36
  %53 = getelementptr inbounds %struct.GgufColumnParams, %struct.GgufColumnParams addrspace(2)* %8, i64 0, i32 4
  %54 = load i32, i32 addrspace(2)* %53, align 4, !tbaa !47
  %55 = icmp eq i32 %54, 0
  %56 = mul i32 %25, 40503
  %57 = and i32 %56, 65535
  %58 = zext i32 %57 to i64
  %59 = zext i32 %48 to i64
  %60 = mul nuw nsw i64 %59, %58
  %61 = lshr i64 %60, 16
  %62 = trunc i64 %61 to i32
  %63 = select i1 %55, i32 0, i32 %62
  %64 = add i32 %63, %49
  call fastcc void @_Z17gguf_staged_stepsI9FmtIQ2XXSLt16ELt32ELt32ELt32EN5metal18cooperative_tensorIfNS1_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEEN3mpp10tensor_ops17__mutmul2d_detail16__operand_layoutIXtlNS6_19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS9_4modeE1EEELNS7_36__matmul2d_cooperative_operand_indexE2ENS1_20execution_simdgroupsILm1EEEDF16bDhfiJEEEEEEvPU9MTLdeviceDF16bPU9MTLdevicehSJ_SJ_jjPU14MTLthreadgroupDhPU14MTLthreadgroupDv2_DhjjjjbRT4_(bfloat addrspace(1)* noundef %0, i8 addrspace(1)* noundef %1, i8 addrspace(1)* noundef %2, i8 addrspace(1)* noundef %3, i32 noundef %52, i32 noundef %28, half addrspace(3)* noundef %45, <2 x half> addrspace(3)* noundef %13, i32 noundef %10, i32 noundef %49, i32 noundef %50, i32 noundef %64, i1 noundef zeroext true, %"class.metal::cooperative_tensor"* noundef nonnull align 4 %51) #19
  call void @air.simdgroup.barrier(i32 2, i32 4) #20
  %65 = load i32, i32 addrspace(2)* %23, align 4, !tbaa !39
  %66 = load i32, i32 addrspace(2)* %30, align 4, !tbaa !40
  %67 = lshr i32 %66, 6
  %68 = zext i32 %67 to i64
  %69 = getelementptr inbounds %"struct.metal::_atomic", %"struct.metal::_atomic" addrspace(1)* %6, i64 %68
  %70 = zext i32 %25 to i64
  %71 = getelementptr inbounds %"struct.metal::_atomic", %"struct.metal::_atomic" addrspace(1)* %69, i64 %70
  %72 = getelementptr inbounds %struct.GgufColumnParams, %struct.GgufColumnParams addrspace(2)* %8, i64 0, i32 2
  %73 = load i32, i32 addrspace(2)* %72, align 4, !tbaa !48
  %74 = add i32 %27, %10
  call fastcc void @_Z15gguf_store_sumsILt16EN5metal18cooperative_tensorIfNS0_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEEN3mpp10tensor_ops17__mutmul2d_detail16__operand_layoutIXtlNS5_19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS8_4modeE1EEELNS6_36__matmul2d_cooperative_operand_indexE2ENS0_20execution_simdgroupsILm1EEEDF16bDhfiJEEEEEZ16gguf_decode_tileI9FmtIQ2XXSLt16EL12GgufEpilogue0EDF16bEvPU9MTLdeviceDF16bPU9MTLdevicehSL_SL_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceNS0_7_atomicIjvEESJ_RU11MTLconstantK16GgufDecodeParamsDv2_jjjPU14MTLthreadgroupDhPU14MTLthreadgroupDv2_DhPU14MTLthreadgroupjEUljjfE_EvRT0_jjSQ_SU_jjjS15_T1_(%"class.metal::cooperative_tensor"* noundef nonnull align 4 %51, i32 noundef %65, i32 noundef %46, float addrspace(1)* noundef %5, %"struct.metal::_atomic" addrspace(1)* noundef %71, i32 noundef %73, i32 noundef %32, i32 noundef %74, i32 addrspace(3)* noundef %14, %struct.GgufColumnParams addrspace(2)* %8, i32* nonnull %18, bfloat addrspace(1)** nonnull %16, bfloat addrspace(1)** nonnull %17) #16
  call void @llvm.lifetime.end.p0i8(i64 -1, i8* nonnull %20) #17
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %29) #17
  ret void
}

; Function Attrs: argmemonly nocallback nofree nosync nounwind willreturn
declare void @llvm.lifetime.end.p0i8(i64 immarg, i8* nocapture) #2

; Function Attrs: convergent inlinehint mustprogress nounwind
define internal fastcc void @_Z15gguf_store_sumsILt16EN5metal18cooperative_tensorIfNS0_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEEN3mpp10tensor_ops17__mutmul2d_detail16__operand_layoutIXtlNS5_19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS8_4modeE1EEELNS6_36__matmul2d_cooperative_operand_indexE2ENS0_20execution_simdgroupsILm1EEEDF16bDhfiJEEEEEZ16gguf_decode_tileI9FmtIQ2XXSLt16EL12GgufEpilogue0EDF16bEvPU9MTLdeviceDF16bPU9MTLdevicehSL_SL_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceNS0_7_atomicIjvEESJ_RU11MTLconstantK16GgufDecodeParamsDv2_jjjPU14MTLthreadgroupDhPU14MTLthreadgroupDv2_DhPU14MTLthreadgroupjEUljjfE_EvRT0_jjSQ_SU_jjjS15_T1_(%"class.metal::cooperative_tensor"* noundef nonnull align 4 %0, i32 noundef %1, i32 noundef %2, float addrspace(1)* noundef %3, %"struct.metal::_atomic" addrspace(1)* noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 addrspace(3)* noundef %8, %struct.GgufColumnParams addrspace(2)* %9, i32* %10, bfloat addrspace(1)** %11, bfloat addrspace(1)** %12) unnamed_addr #3 {
  %14 = alloca %class.anon.125, align 8
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca float addrspace(1)*, align 8
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca %class.anon.5097, align 8
  %21 = getelementptr inbounds %class.anon.125, %class.anon.125* %14, i64 0, i32 0
  store %struct.GgufColumnParams addrspace(2)* %9, %struct.GgufColumnParams addrspace(2)** %21, align 8
  %22 = getelementptr inbounds %class.anon.125, %class.anon.125* %14, i64 0, i32 1
  store i32* %10, i32** %22, align 8
  %23 = getelementptr inbounds %class.anon.125, %class.anon.125* %14, i64 0, i32 2
  store bfloat addrspace(1)** %11, bfloat addrspace(1)*** %23, align 8
  %24 = getelementptr inbounds %class.anon.125, %class.anon.125* %14, i64 0, i32 3
  store bfloat addrspace(1)** %12, bfloat addrspace(1)*** %24, align 8
  store i32 %1, i32* %15, align 4, !tbaa !41
  store i32 %2, i32* %16, align 4, !tbaa !41
  store float addrspace(1)* %3, float addrspace(1)** %17, align 8, !tbaa !32
  store i32 %5, i32* %18, align 4, !tbaa !41
  store i32 %6, i32* %19, align 4, !tbaa !41
  %25 = icmp eq i32 %1, 1
  br i1 %25, label %26, label %27

26:                                               ; preds = %13
  tail call fastcc void @_Z13gguf_elementsIN5metal18cooperative_tensorIfNS0_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEEN3mpp10tensor_ops17__mutmul2d_detail16__operand_layoutIXtlNS5_19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS8_4modeE1EEELNS6_36__matmul2d_cooperative_operand_indexE2ENS0_20execution_simdgroupsILm1EEEDF16bDhfiJEEEEEZ16gguf_decode_tileI9FmtIQ2XXSLt16EL12GgufEpilogue0EDF16bEvPU9MTLdeviceDF16bPU9MTLdevicehSL_SL_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceNS0_7_atomicIjvEESJ_RU11MTLconstantK16GgufDecodeParamsDv2_jjjPU14MTLthreadgroupDhPU14MTLthreadgroupDv2_DhPU14MTLthreadgroupjEUljjfE_EvRT_T0_(%"class.metal::cooperative_tensor"* noundef nonnull align 4 %0, %struct.GgufColumnParams addrspace(2)* %9, i32* %10, bfloat addrspace(1)** %11, bfloat addrspace(1)** %12) #16
  br label %43

27:                                               ; preds = %13
  %28 = bitcast %class.anon.5097* %20 to i8*
  call void @llvm.lifetime.start.p0i8(i64 16, i8* nonnull %28) #17
  %29 = getelementptr inbounds %class.anon.5097, %class.anon.5097* %20, i64 0, i32 0
  store i32* %18, i32** %29, align 8, !tbaa !32
  %30 = getelementptr inbounds %class.anon.5097, %class.anon.5097* %20, i64 0, i32 1
  store i32* %19, i32** %30, align 8, !tbaa !32
  call fastcc void @_Z13gguf_elementsIN5metal18cooperative_tensorIfNS0_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEEN3mpp10tensor_ops17__mutmul2d_detail16__operand_layoutIXtlNS5_19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS8_4modeE1EEELNS6_36__matmul2d_cooperative_operand_indexE2ENS0_20execution_simdgroupsILm1EEEDF16bDhfiJEEEEEZ15gguf_store_sumsILt16ESE_Z16gguf_decode_tileI9FmtIQ2XXSLt16EL12GgufEpilogue0EDF16bEvPU9MTLdeviceDF16bPU9MTLdevicehSM_SM_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceNS0_7_atomicIjvEESK_RU11MTLconstantK16GgufDecodeParamsDv2_jjjPU14MTLthreadgroupDhPU14MTLthreadgroupDv2_DhPU14MTLthreadgroupjEUljjfE_EvRT0_jjSR_SV_jjjS16_T1_EUljjfE_EvRT_S18_(%"class.metal::cooperative_tensor"* noundef nonnull align 4 %0, float addrspace(1)** nonnull %17, %class.anon.5097* nonnull %20, i32* nonnull %16) #16
  call void @air.atomic.fence(i32 1, i32 5, i32 2) #21
  call void @air.wg.barrier(i32 0, i32 1) #20
  %31 = icmp eq i32 %7, 0
  br i1 %31, label %32, label %35

32:                                               ; preds = %27
  %33 = getelementptr inbounds %"struct.metal::_atomic", %"struct.metal::_atomic" addrspace(1)* %4, i64 0, i32 0
  %34 = call i32 @air.atomic.global.add.u.i32(i32 addrspace(1)* nocapture %33, i32 1, i32 0, i32 2, i1 true) #21
  store i32 %34, i32 addrspace(3)* %8, align 4, !tbaa !41
  br label %35

35:                                               ; preds = %32, %27
  call void @air.wg.barrier(i32 2, i32 1) #20
  %36 = load i32, i32 addrspace(3)* %8, align 4, !tbaa !41
  %37 = add i32 %1, -1
  %38 = icmp eq i32 %36, %37
  br i1 %38, label %39, label %42

39:                                               ; preds = %35
  call void @air.atomic.fence(i32 1, i32 5, i32 2) #21
  call fastcc void @_Z13gguf_elementsIN5metal18cooperative_tensorIfNS0_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEEN3mpp10tensor_ops17__mutmul2d_detail16__operand_layoutIXtlNS5_19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS8_4modeE1EEELNS6_36__matmul2d_cooperative_operand_indexE2ENS0_20execution_simdgroupsILm1EEEDF16bDhfiJEEEEEZ15gguf_store_sumsILt16ESE_Z16gguf_decode_tileI9FmtIQ2XXSLt16EL12GgufEpilogue0EDF16bEvPU9MTLdeviceDF16bPU9MTLdevicehSM_SM_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceNS0_7_atomicIjvEESK_RU11MTLconstantK16GgufDecodeParamsDv2_jjjPU14MTLthreadgroupDhPU14MTLthreadgroupDv2_DhPU14MTLthreadgroupjEUljjfE_EvRT0_jjSR_SV_jjjS16_T1_EUljjfE0_EvRT_S18_(%"class.metal::cooperative_tensor"* noundef nonnull align 4 %0, %class.anon.125* nonnull %14, i32* nonnull %16, i32* nonnull %15, float addrspace(1)** nonnull %17, %class.anon.5097* nonnull %20) #16
  br i1 %31, label %40, label %42

40:                                               ; preds = %39
  %41 = getelementptr inbounds %"struct.metal::_atomic", %"struct.metal::_atomic" addrspace(1)* %4, i64 0, i32 0
  call void @air.atomic.global.store.i32(i32 addrspace(1)* nocapture %41, i32 0, i32 0, i32 2, i1 true) #21
  br label %42

42:                                               ; preds = %40, %39, %35
  call void @llvm.lifetime.end.p0i8(i64 16, i8* nonnull %28) #17
  br label %43

43:                                               ; preds = %42, %26
  ret void
}

; Function Attrs: mustprogress nounwind willreturn
declare void @air.atomic.global.store.i32(i32 addrspace(1)* nocapture, i32, i32, i32, i1) local_unnamed_addr #4

; Function Attrs: convergent inlinehint nounwind
define internal fastcc void @_Z13gguf_elementsIN5metal18cooperative_tensorIfNS0_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEEN3mpp10tensor_ops17__mutmul2d_detail16__operand_layoutIXtlNS5_19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS8_4modeE1EEELNS6_36__matmul2d_cooperative_operand_indexE2ENS0_20execution_simdgroupsILm1EEEDF16bDhfiJEEEEEZ15gguf_store_sumsILt16ESE_Z16gguf_decode_tileI9FmtIQ2XXSLt16EL12GgufEpilogue0EDF16bEvPU9MTLdeviceDF16bPU9MTLdevicehSM_SM_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceNS0_7_atomicIjvEESK_RU11MTLconstantK16GgufDecodeParamsDv2_jjjPU14MTLthreadgroupDhPU14MTLthreadgroupDv2_DhPU14MTLthreadgroupjEUljjfE_EvRT0_jjSR_SV_jjjS16_T1_EUljjfE0_EvRT_S18_(%"class.metal::cooperative_tensor"* noundef nonnull align 4 %0, %class.anon.125* %1, i32* %2, i32* %3, float addrspace(1)** %4, %class.anon.5097* %5) unnamed_addr #5 {
  %7 = alloca [2 x i32], align 4
  %8 = bitcast %"class.metal::cooperative_tensor"* %0 to i8*
  %9 = tail call i32 @air.get_simdgroup_size.i32() #18
  %10 = bitcast [2 x i32]* %7 to i8*
  %11 = getelementptr inbounds [2 x i32], [2 x i32]* %7, i64 0, i64 0
  %12 = getelementptr inbounds [2 x i32], [2 x i32]* %7, i64 0, i64 1
  %13 = getelementptr inbounds %class.anon.5097, %class.anon.5097* %5, i64 0, i32 0
  %14 = getelementptr inbounds %class.anon.5097, %class.anon.5097* %5, i64 0, i32 1
  %15 = getelementptr inbounds %class.anon.125, %class.anon.125* %1, i64 0, i32 0
  %16 = getelementptr inbounds %class.anon.125, %class.anon.125* %1, i64 0, i32 1
  %17 = getelementptr inbounds %class.anon.125, %class.anon.125* %1, i64 0, i32 2
  br label %18

18:                                               ; preds = %78, %6
  %19 = phi i16 [ 0, %6 ], [ %79, %78 ]
  %20 = call zeroext i16 @__tensorops_impl_matmul2d_op_cooperative_tensor_num_elements(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %8, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef %9) #19
  %21 = icmp ult i16 %19, %20
  br i1 %21, label %23, label %22

22:                                               ; preds = %18
  ret void

23:                                               ; preds = %18
  %24 = call zeroext i1 @__tensorops_impl_matmul2d_op_cooperative_tensor_is_valid_element(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %8, i16 noundef zeroext %19, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef 268435488, i32 noundef %9) #19
  br i1 %24, label %25, label %78

25:                                               ; preds = %23
  call void @llvm.lifetime.start.p0i8(i64 8, i8* nonnull %10) #17
  call void @__tensorops_impl_matmul2d_op_cooperative_tensor_get_coordinate(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %8, i16 noundef zeroext %19, i8* noundef nonnull %10, i32 noundef 536870944, i32 noundef %9, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef 268435488) #19
  %26 = load i32, i32* %11, align 4, !tbaa !41
  %27 = load i32, i32* %12, align 4, !tbaa !41
  call void @llvm.lifetime.end.p0i8(i64 8, i8* nonnull %10) #17
  %28 = call i8* @__tensorops_impl_matmul2d_op_cooperative_tensor_get_element_pointer(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %8, i16 noundef zeroext %19, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef 268435488) #19
  %29 = bitcast i8* %28 to float*
  %30 = load float, float* %29, align 4, !tbaa !42
  %31 = load i32, i32* %2, align 4, !tbaa !41
  %32 = load i32, i32* %3, align 4, !tbaa !41
  %33 = icmp eq i32 %32, 0
  %34 = zext i32 %27 to i64
  %35 = zext i32 %26 to i64
  br i1 %33, label %63, label %36

36:                                               ; preds = %56, %25
  %37 = phi i32 [ %59, %56 ], [ 0, %25 ]
  %38 = phi float [ %58, %56 ], [ 0.000000e+00, %25 ]
  %39 = icmp eq i32 %37, %31
  br i1 %39, label %56, label %40

40:                                               ; preds = %36
  %41 = load float addrspace(1)*, float addrspace(1)** %4, align 8, !tbaa !32
  %42 = zext i32 %37 to i64
  %43 = shl nuw nsw i64 %42, 4
  %44 = add nuw nsw i64 %43, %34
  %45 = load i32*, i32** %13, align 8, !tbaa !49
  %46 = load i32, i32* %45, align 4, !tbaa !41
  %47 = zext i32 %46 to i64
  %48 = mul i64 %44, %47
  %49 = load i32*, i32** %14, align 8, !tbaa !51
  %50 = load i32, i32* %49, align 4, !tbaa !41
  %51 = zext i32 %50 to i64
  %52 = add i64 %48, %35
  %53 = add i64 %52, %51
  %54 = getelementptr inbounds float, float addrspace(1)* %41, i64 %53
  %55 = call fast float @air.load.device_coherent.f32.p1f32(float addrspace(1)* nocapture noundef nonnull readonly align 4 dereferenceable(4) %54) #22
  br label %56

56:                                               ; preds = %40, %36
  %57 = phi nnan ninf nsz arcp contract afn float [ %55, %40 ], [ %30, %36 ]
  %58 = fadd nnan ninf nsz arcp contract afn float %38, %57
  %59 = add nuw i32 %37, 1
  %60 = icmp eq i32 %59, %32
  br i1 %60, label %61, label %36, !llvm.loop !52

61:                                               ; preds = %56
  %62 = fptrunc float %58 to bfloat
  br label %63

63:                                               ; preds = %61, %25
  %64 = phi bfloat [ %62, %61 ], [ 0xR0000, %25 ]
  %65 = load %struct.GgufColumnParams addrspace(2)*, %struct.GgufColumnParams addrspace(2)** %15, align 8, !tbaa !53
  %66 = getelementptr inbounds %struct.GgufColumnParams, %struct.GgufColumnParams addrspace(2)* %65, i64 0, i32 2
  %67 = load i32, i32 addrspace(2)* %66, align 4, !tbaa !48
  %68 = zext i32 %67 to i64
  %69 = mul nuw i64 %34, %68
  %70 = load i32*, i32** %16, align 8, !tbaa !55
  %71 = load i32, i32* %70, align 4, !tbaa !41
  %72 = zext i32 %71 to i64
  %73 = add nuw i64 %69, %35
  %74 = add nuw i64 %73, %72
  %75 = load bfloat addrspace(1)**, bfloat addrspace(1)*** %17, align 8, !tbaa !56
  %76 = load bfloat addrspace(1)*, bfloat addrspace(1)** %75, align 8, !tbaa !32
  %77 = getelementptr inbounds bfloat, bfloat addrspace(1)* %76, i64 %74
  store bfloat %64, bfloat addrspace(1)* %77, align 2, !tbaa !57
  br label %78

78:                                               ; preds = %63, %23
  %79 = add i16 %19, 1
  br label %18, !llvm.loop !59
}

; Function Attrs: argmemonly mustprogress nofree nosync nounwind readonly willreturn
declare float @air.load.device_coherent.f32.p1f32(float addrspace(1)* nocapture noundef readonly) local_unnamed_addr #6

; Function Attrs: convergent
declare i8* @__tensorops_impl_matmul2d_op_cooperative_tensor_get_element_pointer(i32 noundef, i32, i32, i32, i8, i8, i8, i32, i8* noundef, i16 noundef zeroext, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #7 section "air.externally_defined"

; Function Attrs: convergent
declare void @__tensorops_impl_matmul2d_op_cooperative_tensor_get_coordinate(i32 noundef, i32, i32, i32, i8, i8, i8, i32, i8* noundef, i16 noundef zeroext, i8* noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #7 section "air.externally_defined"

; Function Attrs: argmemonly nocallback nofree nosync nounwind willreturn
declare void @llvm.lifetime.start.p0i8(i64 immarg, i8* nocapture) #2

; Function Attrs: convergent
declare zeroext i1 @__tensorops_impl_matmul2d_op_cooperative_tensor_is_valid_element(i32 noundef, i32, i32, i32, i8, i8, i8, i32, i8* noundef, i16 noundef zeroext, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #7 section "air.externally_defined"

; Function Attrs: convergent
declare zeroext i16 @__tensorops_impl_matmul2d_op_cooperative_tensor_num_elements(i32 noundef, i32, i32, i32, i8, i8, i8, i32, i8* noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #7 section "air.externally_defined"

; Function Attrs: mustprogress nofree nosync nounwind readnone willreturn
declare i32 @air.get_simdgroup_size.i32() local_unnamed_addr #8

; Function Attrs: mustprogress nounwind willreturn
declare void @air.atomic.fence(i32, i32, i32) local_unnamed_addr #4

; Function Attrs: convergent mustprogress nounwind willreturn
declare void @air.wg.barrier(i32, i32) local_unnamed_addr #9

; Function Attrs: mustprogress nounwind willreturn
declare i32 @air.atomic.global.add.u.i32(i32 addrspace(1)* nocapture, i32, i32, i32, i1) local_unnamed_addr #4

; Function Attrs: convergent inlinehint nounwind
define internal fastcc void @_Z13gguf_elementsIN5metal18cooperative_tensorIfNS0_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEEN3mpp10tensor_ops17__mutmul2d_detail16__operand_layoutIXtlNS5_19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS8_4modeE1EEELNS6_36__matmul2d_cooperative_operand_indexE2ENS0_20execution_simdgroupsILm1EEEDF16bDhfiJEEEEEZ15gguf_store_sumsILt16ESE_Z16gguf_decode_tileI9FmtIQ2XXSLt16EL12GgufEpilogue0EDF16bEvPU9MTLdeviceDF16bPU9MTLdevicehSM_SM_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceNS0_7_atomicIjvEESK_RU11MTLconstantK16GgufDecodeParamsDv2_jjjPU14MTLthreadgroupDhPU14MTLthreadgroupDv2_DhPU14MTLthreadgroupjEUljjfE_EvRT0_jjSR_SV_jjjS16_T1_EUljjfE_EvRT_S18_(%"class.metal::cooperative_tensor"* noundef nonnull align 4 %0, float addrspace(1)** %1, %class.anon.5097* %2, i32* %3) unnamed_addr #5 {
  %5 = alloca [2 x i32], align 4
  %6 = bitcast %"class.metal::cooperative_tensor"* %0 to i8*
  %7 = tail call i32 @air.get_simdgroup_size.i32() #18
  %8 = bitcast [2 x i32]* %5 to i8*
  %9 = getelementptr inbounds [2 x i32], [2 x i32]* %5, i64 0, i64 0
  %10 = getelementptr inbounds [2 x i32], [2 x i32]* %5, i64 0, i64 1
  %11 = getelementptr inbounds %class.anon.5097, %class.anon.5097* %2, i64 0, i32 0
  %12 = getelementptr inbounds %class.anon.5097, %class.anon.5097* %2, i64 0, i32 1
  br label %13

13:                                               ; preds = %43, %4
  %14 = phi i16 [ 0, %4 ], [ %44, %43 ]
  %15 = call zeroext i16 @__tensorops_impl_matmul2d_op_cooperative_tensor_num_elements(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %6, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef %7) #19
  %16 = icmp ult i16 %14, %15
  br i1 %16, label %18, label %17

17:                                               ; preds = %13
  ret void

18:                                               ; preds = %13
  %19 = call zeroext i1 @__tensorops_impl_matmul2d_op_cooperative_tensor_is_valid_element(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %6, i16 noundef zeroext %14, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef 268435488, i32 noundef %7) #19
  br i1 %19, label %20, label %43

20:                                               ; preds = %18
  call void @llvm.lifetime.start.p0i8(i64 8, i8* nonnull %8) #17
  call void @__tensorops_impl_matmul2d_op_cooperative_tensor_get_coordinate(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %6, i16 noundef zeroext %14, i8* noundef nonnull %8, i32 noundef 536870944, i32 noundef %7, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef 268435488) #19
  %21 = load i32, i32* %9, align 4, !tbaa !41
  %22 = load i32, i32* %10, align 4, !tbaa !41
  call void @llvm.lifetime.end.p0i8(i64 8, i8* nonnull %8) #17
  %23 = call i8* @__tensorops_impl_matmul2d_op_cooperative_tensor_get_element_pointer(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %6, i16 noundef zeroext %14, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef 268435488) #19
  %24 = bitcast i8* %23 to float*
  %25 = load float, float* %24, align 4, !tbaa !42
  %26 = load float addrspace(1)*, float addrspace(1)** %1, align 8, !tbaa !32
  %27 = load i32, i32* %3, align 4, !tbaa !41
  %28 = zext i32 %27 to i64
  %29 = shl nuw nsw i64 %28, 4
  %30 = zext i32 %22 to i64
  %31 = add nuw nsw i64 %29, %30
  %32 = load i32*, i32** %11, align 8, !tbaa !49
  %33 = load i32, i32* %32, align 4, !tbaa !41
  %34 = zext i32 %33 to i64
  %35 = mul i64 %31, %34
  %36 = load i32*, i32** %12, align 8, !tbaa !51
  %37 = load i32, i32* %36, align 4, !tbaa !41
  %38 = zext i32 %37 to i64
  %39 = zext i32 %21 to i64
  %40 = add i64 %35, %39
  %41 = add i64 %40, %38
  %42 = getelementptr inbounds float, float addrspace(1)* %26, i64 %41
  call void @air.store.device_coherent.f32.p1f32(float %25, float addrspace(1)* nocapture noundef nonnull writeonly align 4 dereferenceable(4) %42) #23
  br label %43

43:                                               ; preds = %20, %18
  %44 = add nuw i16 %14, 1
  br label %13, !llvm.loop !60
}

; Function Attrs: argmemonly mustprogress nofree nosync nounwind willreturn
declare void @air.store.device_coherent.f32.p1f32(float, float addrspace(1)* nocapture noundef writeonly) local_unnamed_addr #10

; Function Attrs: convergent inlinehint nounwind
define internal fastcc void @_Z13gguf_elementsIN5metal18cooperative_tensorIfNS0_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEEN3mpp10tensor_ops17__mutmul2d_detail16__operand_layoutIXtlNS5_19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS8_4modeE1EEELNS6_36__matmul2d_cooperative_operand_indexE2ENS0_20execution_simdgroupsILm1EEEDF16bDhfiJEEEEEZ16gguf_decode_tileI9FmtIQ2XXSLt16EL12GgufEpilogue0EDF16bEvPU9MTLdeviceDF16bPU9MTLdevicehSL_SL_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceNS0_7_atomicIjvEESJ_RU11MTLconstantK16GgufDecodeParamsDv2_jjjPU14MTLthreadgroupDhPU14MTLthreadgroupDv2_DhPU14MTLthreadgroupjEUljjfE_EvRT_T0_(%"class.metal::cooperative_tensor"* noundef nonnull align 4 %0, %struct.GgufColumnParams addrspace(2)* %1, i32* %2, bfloat addrspace(1)** %3, bfloat addrspace(1)** %4) unnamed_addr #5 {
  %6 = alloca [2 x i32], align 4
  %7 = bitcast %"class.metal::cooperative_tensor"* %0 to i8*
  %8 = tail call i32 @air.get_simdgroup_size.i32() #18
  %9 = bitcast [2 x i32]* %6 to i8*
  %10 = getelementptr inbounds [2 x i32], [2 x i32]* %6, i64 0, i64 0
  %11 = getelementptr inbounds [2 x i32], [2 x i32]* %6, i64 0, i64 1
  %12 = getelementptr inbounds %struct.GgufColumnParams, %struct.GgufColumnParams addrspace(2)* %1, i64 0, i32 2
  br label %13

13:                                               ; preds = %38, %5
  %14 = phi i16 [ 0, %5 ], [ %39, %38 ]
  %15 = call zeroext i16 @__tensorops_impl_matmul2d_op_cooperative_tensor_num_elements(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %7, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef %8) #19
  %16 = icmp ult i16 %14, %15
  br i1 %16, label %18, label %17

17:                                               ; preds = %13
  ret void

18:                                               ; preds = %13
  %19 = call zeroext i1 @__tensorops_impl_matmul2d_op_cooperative_tensor_is_valid_element(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %7, i16 noundef zeroext %14, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef 268435488, i32 noundef %8) #19
  br i1 %19, label %20, label %38

20:                                               ; preds = %18
  call void @llvm.lifetime.start.p0i8(i64 8, i8* nonnull %9) #17
  call void @__tensorops_impl_matmul2d_op_cooperative_tensor_get_coordinate(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %7, i16 noundef zeroext %14, i8* noundef nonnull %9, i32 noundef 536870944, i32 noundef %8, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef 268435488) #19
  %21 = load i32, i32* %10, align 4, !tbaa !41
  %22 = load i32, i32* %11, align 4, !tbaa !41
  call void @llvm.lifetime.end.p0i8(i64 8, i8* nonnull %9) #17
  %23 = call i8* @__tensorops_impl_matmul2d_op_cooperative_tensor_get_element_pointer(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %7, i16 noundef zeroext %14, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef 268435488) #19
  %24 = bitcast i8* %23 to float*
  %25 = load float, float* %24, align 4, !tbaa !42
  %26 = zext i32 %22 to i64
  %27 = load i32, i32 addrspace(2)* %12, align 4, !tbaa !48
  %28 = zext i32 %27 to i64
  %29 = mul nuw i64 %28, %26
  %30 = load i32, i32* %2, align 4, !tbaa !41
  %31 = zext i32 %30 to i64
  %32 = zext i32 %21 to i64
  %33 = add nuw i64 %29, %32
  %34 = add nuw i64 %33, %31
  %35 = fptrunc float %25 to bfloat
  %36 = load bfloat addrspace(1)*, bfloat addrspace(1)** %3, align 8, !tbaa !32
  %37 = getelementptr inbounds bfloat, bfloat addrspace(1)* %36, i64 %34
  store bfloat %35, bfloat addrspace(1)* %37, align 2, !tbaa !57
  br label %38

38:                                               ; preds = %20, %18
  %39 = add nuw i16 %14, 1
  br label %13, !llvm.loop !61
}

; Function Attrs: convergent mustprogress nounwind willreturn
declare void @air.simdgroup.barrier(i32, i32) local_unnamed_addr #9

; Function Attrs: convergent inlinehint nounwind
define internal fastcc void @_Z17gguf_staged_stepsI9FmtIQ2XXSLt16ELt32ELt32ELt32EN5metal18cooperative_tensorIfNS1_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEEN3mpp10tensor_ops17__mutmul2d_detail16__operand_layoutIXtlNS6_19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS9_4modeE1EEELNS7_36__matmul2d_cooperative_operand_indexE2ENS1_20execution_simdgroupsILm1EEEDF16bDhfiJEEEEEEvPU9MTLdeviceDF16bPU9MTLdevicehSJ_SJ_jjPU14MTLthreadgroupDhPU14MTLthreadgroupDv2_DhjjjjbRT4_(bfloat addrspace(1)* noundef %0, i8 addrspace(1)* noundef %1, i8 addrspace(1)* noundef %2, i8 addrspace(1)* noundef %3, i32 noundef %4, i32 noundef %5, half addrspace(3)* noundef %6, <2 x half> addrspace(3)* noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11, i1 noundef zeroext %12, %"class.metal::cooperative_tensor"* noundef nonnull align 4 %13) unnamed_addr #1 {
  %15 = alloca %"struct.mpp::tensor_ops::matmul2d_descriptor", align 4
  %16 = alloca %"struct.mpp::tensor_ops::matmul2d_descriptor", align 4
  %17 = alloca %"struct.metal::array", align 4
  %18 = alloca %"struct.metal::array", align 4
  %19 = alloca %"struct.mpp::tensor_ops::matmul2d_descriptor", align 4
  %20 = alloca %"struct.mpp::tensor_ops::matmul2d_descriptor", align 4
  %21 = alloca %"struct.metal::array", align 4
  %22 = alloca %"struct.metal::array", align 4
  %23 = alloca %"struct.metal::array", align 4
  %24 = alloca %"struct.metal::array", align 4
  %25 = alloca %"struct.metal::array", align 4
  %26 = alloca %"struct.metal::array", align 4
  %27 = alloca %"struct.metal::array", align 4
  %28 = alloca %"struct.metal::array", align 4
  %29 = alloca %"struct.metal::array", align 4
  %30 = alloca %"struct.metal::array", align 4
  %31 = alloca %"struct.metal::array", align 4
  %32 = alloca %"struct.metal::array", align 4
  %33 = tail call fastcc i64 @_ZN5metal6tensorIU9MTLdeviceDF16bNS_7extentsIiJLm32ELm16EEEENS_13tensor_inlineEJEEE.MTL_SIZEAS() #17
  %34 = alloca i8, i64 %33, align 8
  %35 = alloca i8, i64 %33, align 8
  %36 = tail call fastcc i64 @_ZN5metal6tensorIU9MTLdeviceDF16bNS_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEENS_13tensor_inlineEJEEE.MTL_SIZEAS() #17
  %37 = alloca i8, i64 %36, align 8
  %38 = tail call fastcc i64 @_ZN5metal6tensorIU14MTLthreadgroupDhNS_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEENS_13tensor_inlineEJEEE.MTL_SIZEAS() #17
  %39 = alloca i8, i64 %38, align 8
  %40 = alloca i8, i64 %38, align 8
  %41 = tail call fastcc i64 @_ZN5metal6tensorIU14MTLthreadgroupDhNS_7extentsIiJLm32ELm32EEEENS_13tensor_inlineEJEEE.MTL_SIZEAS() #17
  %42 = alloca i8, i64 %41, align 8
  %43 = alloca i8, i64 %41, align 8
  call void @llvm.lifetime.start.p0i8(i64 -1, i8* nonnull %37)
  %44 = bitcast i8* %37 to %struct._tensor_t*
  %45 = bitcast bfloat addrspace(1)* %0 to i8 addrspace(1)*
  %46 = bitcast %"struct.metal::array"* %31 to i8*
  call void @llvm.lifetime.start.p0i8(i64 8, i8* nonnull %46) #17
  %47 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %31, i64 0, i32 0, i64 0
  store i32 %4, i32* %47, align 4, !tbaa !41
  %48 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %31, i64 0, i32 0, i64 1
  store i32 16, i32* %48, align 4, !tbaa !41
  %49 = bitcast %"struct.metal::array"* %32 to i8*
  call void @llvm.lifetime.start.p0i8(i64 8, i8* nonnull %49) #17
  %50 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %32, i64 0, i32 0, i64 0
  store i32 1, i32* %50, align 4, !tbaa !41
  %51 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %32, i64 0, i32 0, i64 1
  store i32 %4, i32* %51, align 4, !tbaa !41
  call void @air.init_strided_private_tensor.i32.global(%struct._tensor_t* nocapture nonnull writeonly %44, i16 2, i8 addrspace(1)* readnone %45, i8* nocapture nonnull readonly %46, i8* nocapture nonnull readonly %49, i8 2) #24
  call void @llvm.lifetime.end.p0i8(i64 8, i8* nonnull %49) #17
  call void @llvm.lifetime.end.p0i8(i64 8, i8* nonnull %46) #17
  %52 = lshr i32 %4, 5
  %53 = lshr i32 %5, 6
  %54 = and i32 %5, 63
  %55 = zext i32 %53 to i64
  %56 = zext i32 %52 to i64
  %57 = zext i32 %54 to i64
  %58 = shl nuw nsw i64 %56, 9
  %59 = mul nuw nsw i64 %58, %55
  %60 = shl nuw nsw i64 %57, 3
  %61 = or i64 %59, %60
  %62 = getelementptr inbounds i8, i8 addrspace(1)* %1, i64 %61
  %63 = lshr i32 %4, 1
  %64 = and i32 %63, 2147483520
  %65 = zext i32 %64 to i64
  %66 = mul nuw nsw i64 %65, %55
  %67 = shl nuw nsw i64 %57, 1
  %68 = or i64 %66, %67
  %69 = getelementptr inbounds i8, i8 addrspace(1)* %3, i64 %68
  call void @llvm.lifetime.start.p0i8(i64 -1, i8* nonnull %39)
  %70 = bitcast i8* %39 to %struct._tensor_t*
  %71 = bitcast half addrspace(3)* %6 to i8 addrspace(3)*
  %72 = bitcast %"struct.metal::array"* %29 to i8*
  call void @llvm.lifetime.start.p0i8(i64 8, i8* nonnull %72) #17
  %73 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %29, i64 0, i32 0, i64 0
  store i32 32, i32* %73, align 4, !tbaa !41
  %74 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %29, i64 0, i32 0, i64 1
  store i32 32, i32* %74, align 4, !tbaa !41
  %75 = bitcast %"struct.metal::array"* %30 to i8*
  call void @llvm.lifetime.start.p0i8(i64 8, i8* nonnull %75) #17
  %76 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %30, i64 0, i32 0, i64 0
  store i32 1, i32* %76, align 4, !tbaa !41
  %77 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %30, i64 0, i32 0, i64 1
  store i32 32, i32* %77, align 4, !tbaa !41
  call void @air.init_strided_private_tensor.i32.local(%struct._tensor_t* nocapture nonnull writeonly %70, i16 2, i8 addrspace(3)* readnone %71, i8* nocapture nonnull readonly %72, i8* nocapture nonnull readonly %75, i8 1) #24
  call void @llvm.lifetime.end.p0i8(i64 8, i8* nonnull %75) #17
  call void @llvm.lifetime.end.p0i8(i64 8, i8* nonnull %72) #17
  call void @llvm.lifetime.start.p0i8(i64 -1, i8* nonnull %40)
  %78 = getelementptr inbounds half, half addrspace(3)* %6, i64 1024
  %79 = bitcast i8* %40 to %struct._tensor_t*
  %80 = bitcast half addrspace(3)* %78 to i8 addrspace(3)*
  %81 = bitcast %"struct.metal::array"* %27 to i8*
  call void @llvm.lifetime.start.p0i8(i64 8, i8* nonnull %81) #17
  %82 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %27, i64 0, i32 0, i64 0
  store i32 32, i32* %82, align 4, !tbaa !41
  %83 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %27, i64 0, i32 0, i64 1
  store i32 32, i32* %83, align 4, !tbaa !41
  %84 = bitcast %"struct.metal::array"* %28 to i8*
  call void @llvm.lifetime.start.p0i8(i64 8, i8* nonnull %84) #17
  %85 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %28, i64 0, i32 0, i64 0
  store i32 1, i32* %85, align 4, !tbaa !41
  %86 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %28, i64 0, i32 0, i64 1
  store i32 32, i32* %86, align 4, !tbaa !41
  call void @air.init_strided_private_tensor.i32.local(%struct._tensor_t* nocapture nonnull writeonly %79, i16 2, i8 addrspace(3)* readnone %80, i8* nocapture nonnull readonly %81, i8* nocapture nonnull readonly %84, i8 1) #24
  call void @llvm.lifetime.end.p0i8(i64 8, i8* nonnull %84) #17
  call void @llvm.lifetime.end.p0i8(i64 8, i8* nonnull %81) #17
  call void @llvm.lifetime.start.p0i8(i64 -1, i8* nonnull %42)
  %87 = bitcast %"struct.metal::array"* %25 to i8*
  call void @llvm.lifetime.start.p0i8(i64 8, i8* nonnull %87) #17, !noalias !62
  %88 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %25, i64 0, i32 0, i64 0
  store i32 0, i32* %88, align 4, !tbaa !41, !noalias !62
  %89 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %25, i64 0, i32 0, i64 1
  store i32 0, i32* %89, align 4, !tbaa !41, !noalias !62
  %90 = bitcast %"struct.metal::array"* %26 to i8*
  call void @llvm.lifetime.start.p0i8(i64 8, i8* nonnull %90) #17, !noalias !62
  %91 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %26, i64 0, i32 0, i64 0
  store i32 32, i32* %91, align 4, !tbaa !41, !noalias !62
  %92 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %26, i64 0, i32 0, i64 1
  store i32 32, i32* %92, align 4, !tbaa !41, !noalias !62
  %93 = bitcast i8* %42 to %struct._tensor_t*
  call void @air.slice_private_tensor_private_tensor.s.i32(%struct._tensor_t* nocapture nonnull writeonly %93, %struct._tensor_t* nocapture nonnull readonly %70, i16 2, i8* nocapture nonnull readonly %87, i8* nocapture nonnull readonly %90) #24
  call void @llvm.lifetime.end.p0i8(i64 8, i8* nonnull %90) #17, !noalias !62
  call void @llvm.lifetime.end.p0i8(i64 8, i8* nonnull %87) #17, !noalias !62
  call void @llvm.lifetime.start.p0i8(i64 -1, i8* nonnull %43)
  %94 = bitcast %"struct.metal::array"* %23 to i8*
  call void @llvm.lifetime.start.p0i8(i64 8, i8* nonnull %94) #17, !noalias !65
  %95 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %23, i64 0, i32 0, i64 0
  store i32 0, i32* %95, align 4, !tbaa !41, !noalias !65
  %96 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %23, i64 0, i32 0, i64 1
  store i32 0, i32* %96, align 4, !tbaa !41, !noalias !65
  %97 = bitcast %"struct.metal::array"* %24 to i8*
  call void @llvm.lifetime.start.p0i8(i64 8, i8* nonnull %97) #17, !noalias !65
  %98 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %24, i64 0, i32 0, i64 0
  store i32 32, i32* %98, align 4, !tbaa !41, !noalias !65
  %99 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %24, i64 0, i32 0, i64 1
  store i32 32, i32* %99, align 4, !tbaa !41, !noalias !65
  %100 = bitcast i8* %43 to %struct._tensor_t*
  call void @air.slice_private_tensor_private_tensor.s.i32(%struct._tensor_t* nocapture nonnull writeonly %100, %struct._tensor_t* nocapture nonnull readonly %79, i16 2, i8* nocapture nonnull readonly %94, i8* nocapture nonnull readonly %97) #24
  call void @llvm.lifetime.end.p0i8(i64 8, i8* nonnull %97) #17, !noalias !65
  call void @llvm.lifetime.end.p0i8(i64 8, i8* nonnull %94) #17, !noalias !65
  %101 = icmp ult i32 %8, 32
  %102 = and i32 %8, 31
  %103 = select i1 %101, i32 %102, i32 0
  %104 = zext i32 %11 to i64
  %105 = icmp ugt i32 %10, %9
  %106 = and i1 %101, %105
  br i1 %106, label %441, label %449

107:                                              ; preds = %483, %261
  %108 = phi half [ %460, %483 ], [ %249, %261 ]
  %109 = phi i16 [ %458, %483 ], [ %250, %261 ]
  %110 = phi <2 x i32> [ %450, %483 ], [ %251, %261 ]
  %111 = phi i32 [ %11, %483 ], [ %112, %261 ]
  %112 = add nuw i32 %111, 1
  %113 = icmp uge i32 %112, %10
  %114 = and i32 %111, 1
  br i1 %484, label %226, label %115

115:                                              ; preds = %107
  %116 = shl nuw nsw i32 %114, 10
  %117 = zext i32 %116 to i64
  %118 = getelementptr inbounds half, half addrspace(3)* %501, i64 %117
  %119 = extractelement <2 x i32> %110, i64 0
  %120 = extractelement <2 x i32> %110, i64 1
  %121 = lshr i32 %120, 28
  %122 = mul nuw nsw i32 %121, 17
  %123 = shl nuw nsw i32 %122, 1
  %124 = and i32 %123, 30
  %125 = or i32 %124, 1
  %126 = call nnan ninf nsz arcp contract afn float @air.convert.f.f32.u.i32(i32 %125) #18
  %127 = lshr i32 %122, 3
  %128 = or i32 %127, 1
  %129 = call nnan ninf nsz arcp contract afn float @air.convert.f.f32.u.i32(i32 %128) #18
  %130 = getelementptr inbounds half, half addrspace(3)* %118, i64 16
  %131 = fpext half %108 to float
  %132 = fmul nnan ninf nsz arcp contract afn float %126, %131
  %133 = fmul nnan ninf nsz arcp contract afn float %132, 1.250000e-01
  %134 = insertelement <2 x float> undef, float %133, i64 0
  %135 = fmul nnan ninf nsz arcp contract afn float %129, %131
  %136 = fmul nnan ninf nsz arcp contract afn float %135, 1.250000e-01
  %137 = shufflevector <2 x float> %134, <2 x float> undef, <4 x i32> zeroinitializer
  %138 = insertelement <4 x float> undef, float %136, i64 0
  %139 = shufflevector <4 x float> %138, <4 x float> poison, <4 x i32> zeroinitializer
  br label %140

140:                                              ; preds = %140, %115
  %141 = phi i32 [ 0, %115 ], [ %224, %140 ]
  %142 = shl nuw nsw i32 %141, 2
  %143 = and i32 %142, 24
  %144 = lshr i32 %119, %143
  %145 = and i32 %144, 255
  %146 = add nuw nsw i32 %143, 16
  %147 = and i32 %146, 24
  %148 = lshr i32 %119, %147
  %149 = lshr i32 %141, 1
  %150 = mul nuw nsw i32 %149, 7
  %151 = and i32 %142, 4
  %152 = lshr i32 %120, %150
  %153 = and i32 %152, 127
  %154 = call i32 @air.popcount.i32(i32 %153) #18
  %155 = shl i32 %154, 7
  %156 = and i32 %155, 128
  %157 = or i32 %153, %156
  %158 = lshr i32 %157, %151
  %159 = add nuw nsw i32 %150, 14
  %160 = lshr i32 %120, %159
  %161 = and i32 %160, 127
  %162 = call i32 @air.popcount.i32(i32 %161) #18
  %163 = shl i32 %162, 7
  %164 = and i32 %163, 128
  %165 = or i32 %161, %164
  %166 = lshr i32 %165, %151
  %167 = zext i32 %145 to i64
  %168 = getelementptr inbounds [256 x i64], [256 x i64] addrspace(2)* @_ZL11kIQ2XXSGrid, i64 0, i64 %167
  %169 = bitcast i64 addrspace(2)* %168 to <2 x i32> addrspace(2)*
  %170 = load <2 x i32>, <2 x i32> addrspace(2)* %169, align 8, !tbaa !68
  %171 = and i32 %148, 255
  %172 = zext i32 %171 to i64
  %173 = getelementptr inbounds [256 x i64], [256 x i64] addrspace(2)* @_ZL11kIQ2XXSGrid, i64 0, i64 %172
  %174 = bitcast i64 addrspace(2)* %173 to <2 x i32> addrspace(2)*
  %175 = load <2 x i32>, <2 x i32> addrspace(2)* %174, align 8, !tbaa !68
  %176 = and i32 %141, 1
  %177 = icmp eq i32 %176, 0
  %178 = shufflevector <2 x i32> %170, <2 x i32> %175, <2 x i32> <i32 1, i32 3>
  %179 = shufflevector <2 x i32> %170, <2 x i32> %175, <2 x i32> <i32 0, i32 2>
  %180 = select i1 %177, <2 x i32> %179, <2 x i32> %178
  %181 = extractelement <2 x i32> %180, i64 0
  %182 = bitcast i32 %181 to <4 x i8>
  %183 = call fast <4 x float> @air.convert.f.v4f32.u.v4i8(<4 x i8> %182) #18
  %184 = fmul nnan ninf nsz arcp contract afn <4 x float> %137, %183
  %185 = call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %184) #18
  %186 = extractelement <2 x i32> %180, i64 1
  %187 = bitcast i32 %186 to <4 x i8>
  %188 = call fast <4 x float> @air.convert.f.v4f32.u.v4i8(<4 x i8> %187) #18
  %189 = fmul nnan ninf nsz arcp contract afn <4 x float> %139, %188
  %190 = call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %189) #18
  %191 = fneg fast <4 x half> %185
  %192 = and i32 %158, 1
  %193 = icmp ne i32 %192, 0
  %194 = insertelement <4 x i1> undef, i1 %193, i64 0
  %195 = and i32 %158, 2
  %196 = icmp ne i32 %195, 0
  %197 = insertelement <4 x i1> %194, i1 %196, i64 1
  %198 = and i32 %158, 4
  %199 = icmp ne i32 %198, 0
  %200 = insertelement <4 x i1> %197, i1 %199, i64 2
  %201 = and i32 %158, 8
  %202 = icmp ne i32 %201, 0
  %203 = insertelement <4 x i1> %200, i1 %202, i64 3
  %204 = select fast <4 x i1> %203, <4 x half> %191, <4 x half> %185
  %205 = fneg fast <4 x half> %190
  %206 = and i32 %166, 1
  %207 = icmp ne i32 %206, 0
  %208 = insertelement <4 x i1> undef, i1 %207, i64 0
  %209 = and i32 %166, 2
  %210 = icmp ne i32 %209, 0
  %211 = insertelement <4 x i1> %208, i1 %210, i64 1
  %212 = and i32 %166, 4
  %213 = icmp ne i32 %212, 0
  %214 = insertelement <4 x i1> %211, i1 %213, i64 2
  %215 = and i32 %166, 8
  %216 = icmp ne i32 %215, 0
  %217 = insertelement <4 x i1> %214, i1 %216, i64 3
  %218 = select fast <4 x i1> %217, <4 x half> %205, <4 x half> %190
  %219 = zext i32 %142 to i64
  %220 = getelementptr inbounds half, half addrspace(3)* %118, i64 %219
  %221 = bitcast half addrspace(3)* %220 to <4 x half> addrspace(3)*
  store <4 x half> %204, <4 x half> addrspace(3)* %221, align 8, !tbaa !70
  %222 = getelementptr inbounds half, half addrspace(3)* %130, i64 %219
  %223 = bitcast half addrspace(3)* %222 to <4 x half> addrspace(3)*
  store <4 x half> %218, <4 x half> addrspace(3)* %223, align 8, !tbaa !70
  %224 = add nuw nsw i32 %141, 1
  %225 = icmp eq i32 %224, 4
  br i1 %225, label %226, label %140, !llvm.loop !71

226:                                              ; preds = %140, %107
  call void @air.simdgroup.barrier(i32 2, i32 4) #20
  %227 = or i1 %484, %113
  br i1 %227, label %248, label %228

228:                                              ; preds = %226
  %229 = zext i32 %112 to i64
  %230 = shl nuw nsw i64 %229, 9
  %231 = or i64 %230, %489
  %232 = getelementptr inbounds i8, i8 addrspace(1)* %62, i64 %231
  %233 = bitcast i8 addrspace(1)* %232 to <2 x i32> addrspace(1)*
  %234 = load <2 x i32>, <2 x i32> addrspace(1)* %233, align 8, !tbaa !70
  %235 = lshr i32 %112, 3
  %236 = lshr i32 %111, 3
  %237 = icmp eq i32 %235, %236
  br i1 %237, label %245, label %238

238:                                              ; preds = %228
  %239 = zext i32 %235 to i64
  %240 = shl nuw nsw i64 %239, 7
  %241 = or i64 %240, %490
  %242 = getelementptr inbounds i8, i8 addrspace(1)* %69, i64 %241
  %243 = bitcast i8 addrspace(1)* %242 to i16 addrspace(1)*
  %244 = load i16, i16 addrspace(1)* %243, align 2, !tbaa !72
  br label %245

245:                                              ; preds = %238, %228
  %246 = phi i16 [ %244, %238 ], [ %109, %228 ]
  %247 = bitcast i16 %246 to half
  br label %248

248:                                              ; preds = %245, %226
  %249 = phi half [ %108, %226 ], [ %247, %245 ]
  %250 = phi i16 [ %109, %226 ], [ %246, %245 ]
  %251 = phi <2 x i32> [ %110, %226 ], [ %234, %245 ]
  br i1 %12, label %252, label %261

252:                                              ; preds = %248
  call void @llvm.lifetime.start.p0i8(i64 -1, i8* nonnull %35) #17
  %253 = shl i32 %111, 5
  call void @llvm.lifetime.start.p0i8(i64 8, i8* nonnull %491) #17, !noalias !74
  store i32 %253, i32* %492, align 4, !tbaa !41, !noalias !74
  store i32 0, i32* %493, align 4, !tbaa !41, !noalias !74
  call void @llvm.lifetime.start.p0i8(i64 8, i8* nonnull %494) #17, !noalias !74
  store i32 32, i32* %495, align 4, !tbaa !41, !noalias !74
  store i32 16, i32* %496, align 4, !tbaa !41, !noalias !74
  call void @air.slice_private_tensor_private_tensor.s.i32(%struct._tensor_t* nocapture nonnull writeonly %497, %struct._tensor_t* nocapture nonnull readonly %44, i16 2, i8* nocapture nonnull readonly %491, i8* nocapture nonnull readonly %494) #24
  call void @llvm.lifetime.end.p0i8(i64 8, i8* nonnull %494) #17, !noalias !74
  call void @llvm.lifetime.end.p0i8(i64 8, i8* nonnull %491) #17, !noalias !74
  %254 = icmp eq i32 %114, 0
  %255 = tail call i32 @air.get_simdgroup_size.i32() #18
  br i1 %254, label %258, label %256

256:                                              ; preds = %252
  call void @llvm.lifetime.start.p0i8(i64 20, i8* nonnull %498) #17
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* noundef nonnull align 4 dereferenceable(20) %498, i8* noundef nonnull align 16 dereferenceable(20) bitcast (%"struct.mpp::tensor_ops::matmul2d_descriptor"* @_ZTAXtlN3mpp10tensor_ops19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS1_4modeE1EEE to i8*), i64 20, i1 false) #17, !tbaa.struct !77
  %257 = call i8* @__tensorops_impl_matmul2d_op_cooperative_tensor_get_element_pointer(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %499, i16 noundef zeroext -1, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef 268435488) #19
  call void @__tensorops_impl_matmul2d_op_run_cooperative_dv_b16_tg_f16_f32(%"struct.mpp::tensor_ops::matmul2d_descriptor"* noundef nonnull align 4 dereferenceable(20) %20, i8* noundef nonnull %35, i32 noundef 2, i8* noundef nonnull %43, i32 noundef 2, i8* noundef %257, i32 noundef %255) #19
  call void @llvm.lifetime.end.p0i8(i64 20, i8* nonnull %498) #17
  br label %260

258:                                              ; preds = %252
  call void @llvm.lifetime.start.p0i8(i64 20, i8* nonnull %500) #17
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* noundef nonnull align 4 dereferenceable(20) %500, i8* noundef nonnull align 16 dereferenceable(20) bitcast (%"struct.mpp::tensor_ops::matmul2d_descriptor"* @_ZTAXtlN3mpp10tensor_ops19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS1_4modeE1EEE to i8*), i64 20, i1 false) #17, !tbaa.struct !77
  %259 = call i8* @__tensorops_impl_matmul2d_op_cooperative_tensor_get_element_pointer(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %499, i16 noundef zeroext -1, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef 268435488) #19
  call void @__tensorops_impl_matmul2d_op_run_cooperative_dv_b16_tg_f16_f32(%"struct.mpp::tensor_ops::matmul2d_descriptor"* noundef nonnull align 4 dereferenceable(20) %19, i8* noundef nonnull %35, i32 noundef 2, i8* noundef nonnull %42, i32 noundef 2, i8* noundef %259, i32 noundef %255) #19
  call void @llvm.lifetime.end.p0i8(i64 20, i8* nonnull %500) #17
  br label %260

260:                                              ; preds = %258, %256
  call void @llvm.lifetime.end.p0i8(i64 -1, i8* nonnull %35) #17
  br label %261

261:                                              ; preds = %260, %248
  %262 = icmp eq i32 %112, %10
  br i1 %262, label %440, label %107, !llvm.loop !82

263:                                              ; preds = %461, %273
  %264 = phi half [ %460, %461 ], [ %274, %273 ]
  %265 = phi i16 [ %458, %461 ], [ %275, %273 ]
  %266 = phi <2 x i32> [ %450, %461 ], [ %276, %273 ]
  %267 = phi i32 [ 0, %461 ], [ %277, %273 ]
  %268 = phi i32 [ 0, %461 ], [ %278, %273 ]
  %269 = icmp ne i32 %268, 0
  %270 = select i1 %269, i32 %9, i32 %11
  %271 = select i1 %269, i32 %11, i32 %10
  %272 = icmp ult i32 %270, %271
  br i1 %272, label %280, label %273

273:                                              ; preds = %438, %263
  %274 = phi half [ %264, %263 ], [ %426, %438 ]
  %275 = phi i16 [ %265, %263 ], [ %427, %438 ]
  %276 = phi <2 x i32> [ %266, %263 ], [ %428, %438 ]
  %277 = phi i32 [ %267, %263 ], [ %289, %438 ]
  %278 = add nuw nsw i32 %268, 1
  %279 = icmp eq i32 %278, 2
  br i1 %279, label %440, label %263, !llvm.loop !83

280:                                              ; preds = %438, %263
  %281 = phi half [ %426, %438 ], [ %264, %263 ]
  %282 = phi i16 [ %427, %438 ], [ %265, %263 ]
  %283 = phi <2 x i32> [ %428, %438 ], [ %266, %263 ]
  %284 = phi i32 [ %286, %438 ], [ %270, %263 ]
  %285 = phi i32 [ %289, %438 ], [ %267, %263 ]
  %286 = add i32 %284, 1
  %287 = icmp ult i32 %286, %271
  %288 = select i1 %287, i32 %286, i32 %9
  %289 = add i32 %285, 1
  %290 = icmp uge i32 %289, %462
  %291 = and i32 %285, 1
  br i1 %463, label %403, label %292

292:                                              ; preds = %280
  %293 = shl nuw nsw i32 %291, 10
  %294 = zext i32 %293 to i64
  %295 = getelementptr inbounds half, half addrspace(3)* %480, i64 %294
  %296 = extractelement <2 x i32> %283, i64 0
  %297 = extractelement <2 x i32> %283, i64 1
  %298 = lshr i32 %297, 28
  %299 = mul nuw nsw i32 %298, 17
  %300 = shl nuw nsw i32 %299, 1
  %301 = and i32 %300, 30
  %302 = or i32 %301, 1
  %303 = call nnan ninf nsz arcp contract afn float @air.convert.f.f32.u.i32(i32 %302) #18
  %304 = lshr i32 %299, 3
  %305 = or i32 %304, 1
  %306 = call nnan ninf nsz arcp contract afn float @air.convert.f.f32.u.i32(i32 %305) #18
  %307 = getelementptr inbounds half, half addrspace(3)* %295, i64 16
  %308 = fpext half %281 to float
  %309 = fmul nnan ninf nsz arcp contract afn float %303, %308
  %310 = fmul nnan ninf nsz arcp contract afn float %309, 1.250000e-01
  %311 = insertelement <2 x float> undef, float %310, i64 0
  %312 = fmul nnan ninf nsz arcp contract afn float %306, %308
  %313 = fmul nnan ninf nsz arcp contract afn float %312, 1.250000e-01
  %314 = shufflevector <2 x float> %311, <2 x float> undef, <4 x i32> zeroinitializer
  %315 = insertelement <4 x float> undef, float %313, i64 0
  %316 = shufflevector <4 x float> %315, <4 x float> poison, <4 x i32> zeroinitializer
  br label %317

317:                                              ; preds = %317, %292
  %318 = phi i32 [ 0, %292 ], [ %401, %317 ]
  %319 = shl nuw nsw i32 %318, 2
  %320 = and i32 %319, 24
  %321 = lshr i32 %296, %320
  %322 = and i32 %321, 255
  %323 = add nuw nsw i32 %320, 16
  %324 = and i32 %323, 24
  %325 = lshr i32 %296, %324
  %326 = lshr i32 %318, 1
  %327 = mul nuw nsw i32 %326, 7
  %328 = and i32 %319, 4
  %329 = lshr i32 %297, %327
  %330 = and i32 %329, 127
  %331 = call i32 @air.popcount.i32(i32 %330) #18
  %332 = shl i32 %331, 7
  %333 = and i32 %332, 128
  %334 = or i32 %330, %333
  %335 = lshr i32 %334, %328
  %336 = add nuw nsw i32 %327, 14
  %337 = lshr i32 %297, %336
  %338 = and i32 %337, 127
  %339 = call i32 @air.popcount.i32(i32 %338) #18
  %340 = shl i32 %339, 7
  %341 = and i32 %340, 128
  %342 = or i32 %338, %341
  %343 = lshr i32 %342, %328
  %344 = zext i32 %322 to i64
  %345 = getelementptr inbounds [256 x i64], [256 x i64] addrspace(2)* @_ZL11kIQ2XXSGrid, i64 0, i64 %344
  %346 = bitcast i64 addrspace(2)* %345 to <2 x i32> addrspace(2)*
  %347 = load <2 x i32>, <2 x i32> addrspace(2)* %346, align 8, !tbaa !68
  %348 = and i32 %325, 255
  %349 = zext i32 %348 to i64
  %350 = getelementptr inbounds [256 x i64], [256 x i64] addrspace(2)* @_ZL11kIQ2XXSGrid, i64 0, i64 %349
  %351 = bitcast i64 addrspace(2)* %350 to <2 x i32> addrspace(2)*
  %352 = load <2 x i32>, <2 x i32> addrspace(2)* %351, align 8, !tbaa !68
  %353 = and i32 %318, 1
  %354 = icmp eq i32 %353, 0
  %355 = shufflevector <2 x i32> %347, <2 x i32> %352, <2 x i32> <i32 1, i32 3>
  %356 = shufflevector <2 x i32> %347, <2 x i32> %352, <2 x i32> <i32 0, i32 2>
  %357 = select i1 %354, <2 x i32> %356, <2 x i32> %355
  %358 = extractelement <2 x i32> %357, i64 0
  %359 = bitcast i32 %358 to <4 x i8>
  %360 = call fast <4 x float> @air.convert.f.v4f32.u.v4i8(<4 x i8> %359) #18
  %361 = fmul nnan ninf nsz arcp contract afn <4 x float> %314, %360
  %362 = call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %361) #18
  %363 = extractelement <2 x i32> %357, i64 1
  %364 = bitcast i32 %363 to <4 x i8>
  %365 = call fast <4 x float> @air.convert.f.v4f32.u.v4i8(<4 x i8> %364) #18
  %366 = fmul nnan ninf nsz arcp contract afn <4 x float> %316, %365
  %367 = call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %366) #18
  %368 = fneg fast <4 x half> %362
  %369 = and i32 %335, 1
  %370 = icmp ne i32 %369, 0
  %371 = insertelement <4 x i1> undef, i1 %370, i64 0
  %372 = and i32 %335, 2
  %373 = icmp ne i32 %372, 0
  %374 = insertelement <4 x i1> %371, i1 %373, i64 1
  %375 = and i32 %335, 4
  %376 = icmp ne i32 %375, 0
  %377 = insertelement <4 x i1> %374, i1 %376, i64 2
  %378 = and i32 %335, 8
  %379 = icmp ne i32 %378, 0
  %380 = insertelement <4 x i1> %377, i1 %379, i64 3
  %381 = select fast <4 x i1> %380, <4 x half> %368, <4 x half> %362
  %382 = fneg fast <4 x half> %367
  %383 = and i32 %343, 1
  %384 = icmp ne i32 %383, 0
  %385 = insertelement <4 x i1> undef, i1 %384, i64 0
  %386 = and i32 %343, 2
  %387 = icmp ne i32 %386, 0
  %388 = insertelement <4 x i1> %385, i1 %387, i64 1
  %389 = and i32 %343, 4
  %390 = icmp ne i32 %389, 0
  %391 = insertelement <4 x i1> %388, i1 %390, i64 2
  %392 = and i32 %343, 8
  %393 = icmp ne i32 %392, 0
  %394 = insertelement <4 x i1> %391, i1 %393, i64 3
  %395 = select fast <4 x i1> %394, <4 x half> %382, <4 x half> %367
  %396 = zext i32 %319 to i64
  %397 = getelementptr inbounds half, half addrspace(3)* %295, i64 %396
  %398 = bitcast half addrspace(3)* %397 to <4 x half> addrspace(3)*
  store <4 x half> %381, <4 x half> addrspace(3)* %398, align 8, !tbaa !70
  %399 = getelementptr inbounds half, half addrspace(3)* %307, i64 %396
  %400 = bitcast half addrspace(3)* %399 to <4 x half> addrspace(3)*
  store <4 x half> %395, <4 x half> addrspace(3)* %400, align 8, !tbaa !70
  %401 = add nuw nsw i32 %318, 1
  %402 = icmp eq i32 %401, 4
  br i1 %402, label %403, label %317, !llvm.loop !71

403:                                              ; preds = %317, %280
  call void @air.simdgroup.barrier(i32 2, i32 4) #20
  %404 = or i1 %463, %290
  br i1 %404, label %425, label %405

405:                                              ; preds = %403
  %406 = zext i32 %288 to i64
  %407 = shl nuw nsw i64 %406, 9
  %408 = or i64 %407, %468
  %409 = getelementptr inbounds i8, i8 addrspace(1)* %62, i64 %408
  %410 = bitcast i8 addrspace(1)* %409 to <2 x i32> addrspace(1)*
  %411 = load <2 x i32>, <2 x i32> addrspace(1)* %410, align 8, !tbaa !70
  %412 = lshr i32 %288, 3
  %413 = lshr i32 %284, 3
  %414 = icmp eq i32 %412, %413
  br i1 %414, label %422, label %415

415:                                              ; preds = %405
  %416 = zext i32 %412 to i64
  %417 = shl nuw nsw i64 %416, 7
  %418 = or i64 %417, %469
  %419 = getelementptr inbounds i8, i8 addrspace(1)* %69, i64 %418
  %420 = bitcast i8 addrspace(1)* %419 to i16 addrspace(1)*
  %421 = load i16, i16 addrspace(1)* %420, align 2, !tbaa !72
  br label %422

422:                                              ; preds = %415, %405
  %423 = phi i16 [ %421, %415 ], [ %282, %405 ]
  %424 = bitcast i16 %423 to half
  br label %425

425:                                              ; preds = %422, %403
  %426 = phi half [ %281, %403 ], [ %424, %422 ]
  %427 = phi i16 [ %282, %403 ], [ %423, %422 ]
  %428 = phi <2 x i32> [ %283, %403 ], [ %411, %422 ]
  br i1 %12, label %429, label %438

429:                                              ; preds = %425
  call void @llvm.lifetime.start.p0i8(i64 -1, i8* nonnull %34) #17
  %430 = shl i32 %284, 5
  call void @llvm.lifetime.start.p0i8(i64 8, i8* nonnull %470) #17, !noalias !84
  store i32 %430, i32* %471, align 4, !tbaa !41, !noalias !84
  store i32 0, i32* %472, align 4, !tbaa !41, !noalias !84
  call void @llvm.lifetime.start.p0i8(i64 8, i8* nonnull %473) #17, !noalias !84
  store i32 32, i32* %474, align 4, !tbaa !41, !noalias !84
  store i32 16, i32* %475, align 4, !tbaa !41, !noalias !84
  call void @air.slice_private_tensor_private_tensor.s.i32(%struct._tensor_t* nocapture nonnull writeonly %476, %struct._tensor_t* nocapture nonnull readonly %44, i16 2, i8* nocapture nonnull readonly %470, i8* nocapture nonnull readonly %473) #24
  call void @llvm.lifetime.end.p0i8(i64 8, i8* nonnull %473) #17, !noalias !84
  call void @llvm.lifetime.end.p0i8(i64 8, i8* nonnull %470) #17, !noalias !84
  %431 = icmp eq i32 %291, 0
  %432 = tail call i32 @air.get_simdgroup_size.i32() #18
  br i1 %431, label %435, label %433

433:                                              ; preds = %429
  call void @llvm.lifetime.start.p0i8(i64 20, i8* nonnull %477) #17
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* noundef nonnull align 4 dereferenceable(20) %477, i8* noundef nonnull align 16 dereferenceable(20) bitcast (%"struct.mpp::tensor_ops::matmul2d_descriptor"* @_ZTAXtlN3mpp10tensor_ops19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS1_4modeE1EEE to i8*), i64 20, i1 false) #17, !tbaa.struct !77
  %434 = call i8* @__tensorops_impl_matmul2d_op_cooperative_tensor_get_element_pointer(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %478, i16 noundef zeroext -1, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef 268435488) #19
  call void @__tensorops_impl_matmul2d_op_run_cooperative_dv_b16_tg_f16_f32(%"struct.mpp::tensor_ops::matmul2d_descriptor"* noundef nonnull align 4 dereferenceable(20) %16, i8* noundef nonnull %34, i32 noundef 2, i8* noundef nonnull %43, i32 noundef 2, i8* noundef %434, i32 noundef %432) #19
  call void @llvm.lifetime.end.p0i8(i64 20, i8* nonnull %477) #17
  br label %437

435:                                              ; preds = %429
  call void @llvm.lifetime.start.p0i8(i64 20, i8* nonnull %479) #17
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* noundef nonnull align 4 dereferenceable(20) %479, i8* noundef nonnull align 16 dereferenceable(20) bitcast (%"struct.mpp::tensor_ops::matmul2d_descriptor"* @_ZTAXtlN3mpp10tensor_ops19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS1_4modeE1EEE to i8*), i64 20, i1 false) #17, !tbaa.struct !77
  %436 = call i8* @__tensorops_impl_matmul2d_op_cooperative_tensor_get_element_pointer(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i8* noundef nonnull %478, i16 noundef zeroext -1, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef 268435488) #19
  call void @__tensorops_impl_matmul2d_op_run_cooperative_dv_b16_tg_f16_f32(%"struct.mpp::tensor_ops::matmul2d_descriptor"* noundef nonnull align 4 dereferenceable(20) %15, i8* noundef nonnull %34, i32 noundef 2, i8* noundef nonnull %42, i32 noundef 2, i8* noundef %436, i32 noundef %432) #19
  call void @llvm.lifetime.end.p0i8(i64 20, i8* nonnull %479) #17
  br label %437

437:                                              ; preds = %435, %433
  call void @llvm.lifetime.end.p0i8(i64 -1, i8* nonnull %34) #17
  br label %438

438:                                              ; preds = %437, %425
  %439 = icmp eq i32 %286, %271
  br i1 %439, label %273, label %280, !llvm.loop !87

440:                                              ; preds = %481, %273, %261
  call void @llvm.lifetime.end.p0i8(i64 -1, i8* nonnull %43) #17
  call void @llvm.lifetime.end.p0i8(i64 -1, i8* nonnull %42) #17
  call void @llvm.lifetime.end.p0i8(i64 -1, i8* nonnull %40) #17
  call void @llvm.lifetime.end.p0i8(i64 -1, i8* nonnull %39) #17
  call void @llvm.lifetime.end.p0i8(i64 -1, i8* nonnull %37) #17
  ret void

441:                                              ; preds = %14
  %442 = shl nuw nsw i64 %104, 9
  %443 = shl nuw nsw i32 %103, 3
  %444 = zext i32 %443 to i64
  %445 = or i64 %442, %444
  %446 = getelementptr inbounds i8, i8 addrspace(1)* %62, i64 %445
  %447 = bitcast i8 addrspace(1)* %446 to <2 x i32> addrspace(1)*
  %448 = load <2 x i32>, <2 x i32> addrspace(1)* %447, align 8, !tbaa !70
  br label %449

449:                                              ; preds = %441, %14
  %450 = phi <2 x i32> [ %448, %441 ], [ undef, %14 ]
  %451 = shl nuw nsw i64 %104, 3
  %452 = and i64 %451, 34359738304
  %453 = zext i32 %103 to i64
  %454 = or i64 %452, %453
  %455 = shl nuw nsw i64 %454, 1
  %456 = getelementptr inbounds i8, i8 addrspace(1)* %69, i64 %455
  %457 = bitcast i8 addrspace(1)* %456 to i16 addrspace(1)*
  %458 = load i16, i16 addrspace(1)* %457, align 2, !tbaa !72
  %459 = icmp eq i32 %11, %9
  %460 = bitcast i16 %458 to half
  br i1 %459, label %481, label %461

461:                                              ; preds = %449
  %462 = sub i32 %10, %9
  %463 = icmp ugt i32 %8, 31
  %464 = shl nuw nsw i32 %8, 5
  %465 = and i32 %464, 992
  %466 = zext i32 %465 to i64
  %467 = zext i32 %8 to i64
  %468 = shl nuw nsw i64 %467, 3
  %469 = shl nuw nsw i64 %467, 1
  %470 = bitcast %"struct.metal::array"* %17 to i8*
  %471 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %17, i64 0, i32 0, i64 0
  %472 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %17, i64 0, i32 0, i64 1
  %473 = bitcast %"struct.metal::array"* %18 to i8*
  %474 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %18, i64 0, i32 0, i64 0
  %475 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %18, i64 0, i32 0, i64 1
  %476 = bitcast i8* %34 to %struct._tensor_t*
  %477 = bitcast %"struct.mpp::tensor_ops::matmul2d_descriptor"* %16 to i8*
  %478 = bitcast %"class.metal::cooperative_tensor"* %13 to i8*
  %479 = bitcast %"struct.mpp::tensor_ops::matmul2d_descriptor"* %15 to i8*
  %480 = getelementptr inbounds half, half addrspace(3)* %6, i64 %466
  br label %263

481:                                              ; preds = %449
  %482 = icmp ugt i32 %10, %11
  br i1 %482, label %483, label %440

483:                                              ; preds = %481
  %484 = icmp ugt i32 %8, 31
  %485 = shl nuw nsw i32 %8, 5
  %486 = and i32 %485, 992
  %487 = zext i32 %486 to i64
  %488 = zext i32 %8 to i64
  %489 = shl nuw nsw i64 %488, 3
  %490 = shl nuw nsw i64 %488, 1
  %491 = bitcast %"struct.metal::array"* %21 to i8*
  %492 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %21, i64 0, i32 0, i64 0
  %493 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %21, i64 0, i32 0, i64 1
  %494 = bitcast %"struct.metal::array"* %22 to i8*
  %495 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %22, i64 0, i32 0, i64 0
  %496 = getelementptr inbounds %"struct.metal::array", %"struct.metal::array"* %22, i64 0, i32 0, i64 1
  %497 = bitcast i8* %35 to %struct._tensor_t*
  %498 = bitcast %"struct.mpp::tensor_ops::matmul2d_descriptor"* %20 to i8*
  %499 = bitcast %"class.metal::cooperative_tensor"* %13 to i8*
  %500 = bitcast %"struct.mpp::tensor_ops::matmul2d_descriptor"* %19 to i8*
  %501 = getelementptr inbounds half, half addrspace(3)* %6, i64 %487
  br label %107
}

; Function Attrs: convergent
declare void @__tensorops_impl_matmul2d_op_run_cooperative_dv_b16_tg_f16_f32(%"struct.mpp::tensor_ops::matmul2d_descriptor"* noundef nonnull align 4 dereferenceable(20), i8* noundef, i32 noundef, i8* noundef, i32 noundef, i8* noundef, i32 noundef) local_unnamed_addr #7 section "air.externally_defined"

; Function Attrs: argmemonly nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i64, i1 immarg) #11

; Function Attrs: argmemonly mustprogress nounwind willreturn
declare void @air.slice_private_tensor_private_tensor.s.i32(%struct._tensor_t* nocapture writeonly, %struct._tensor_t* nocapture readonly, i16, i8* nocapture readonly, i8* nocapture readonly) local_unnamed_addr #12

; Function Attrs: mustprogress nofree nosync nounwind readnone willreturn
declare <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float>) local_unnamed_addr #8

; Function Attrs: mustprogress nofree nosync nounwind readnone willreturn
declare <4 x float> @air.convert.f.v4f32.u.v4i8(<4 x i8>) local_unnamed_addr #8

; Function Attrs: mustprogress nofree nosync nounwind readnone willreturn
declare i32 @air.popcount.i32(i32) local_unnamed_addr #8

; Function Attrs: mustprogress nofree nosync nounwind readnone willreturn
declare float @air.convert.f.f32.u.i32(i32) local_unnamed_addr #8

; Function Attrs: argmemonly mustprogress nounwind willreturn
declare void @air.init_strided_private_tensor.i32.local(%struct._tensor_t* nocapture writeonly, i16, i8 addrspace(3)* readnone, i8* nocapture readonly, i8* nocapture readonly, i8) local_unnamed_addr #12

; Function Attrs: argmemonly mustprogress nounwind willreturn
declare void @air.init_strided_private_tensor.i32.global(%struct._tensor_t* nocapture writeonly, i16, i8 addrspace(1)* readnone, i8* nocapture readonly, i8* nocapture readonly, i8) local_unnamed_addr #12

; Function Attrs: mustprogress nofree nosync readnone speculatable willreturn
define internal fastcc i64 @_ZN5metal6tensorIU14MTLthreadgroupDhNS_7extentsIiJLm32ELm32EEEENS_13tensor_inlineEJEEE.MTL_SIZEAS() unnamed_addr #13 {
  %1 = tail call fastcc i64 @_ZN5metal15__tensor_detail21__tensor_safe_extentsINS_7extentsIiJLm32ELm32EEEEvE4rankEv() #25
  %2 = trunc i64 %1 to i16
  %3 = tail call i16 @air.get_descriptor_size_tensor(i16 %2, i16 4) #18
  %4 = zext i16 %3 to i64
  ret i64 %4
}

; Function Attrs: mustprogress nofree nosync nounwind readnone willreturn
declare i16 @air.get_descriptor_size_tensor(i16, i16) local_unnamed_addr #8

; Function Attrs: mustprogress nounwind
define internal fastcc i64 @_ZN5metal15__tensor_detail21__tensor_safe_extentsINS_7extentsIiJLm32ELm32EEEEvE4rankEv() unnamed_addr #14 align 2 {
  ret i64 2
}

; Function Attrs: mustprogress nofree nosync readnone speculatable willreturn
define internal fastcc i64 @_ZN5metal6tensorIU14MTLthreadgroupDhNS_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEENS_13tensor_inlineEJEEE.MTL_SIZEAS() unnamed_addr #13 {
  %1 = tail call fastcc i64 @_ZN5metal15__tensor_detail21__tensor_safe_extentsINS_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEEvE4rankEv() #25
  %2 = trunc i64 %1 to i16
  %3 = tail call i16 @air.get_descriptor_size_tensor(i16 %2, i16 4) #18
  %4 = zext i16 %3 to i64
  ret i64 %4
}

; Function Attrs: mustprogress nounwind
define internal fastcc i64 @_ZN5metal15__tensor_detail21__tensor_safe_extentsINS_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEEvE4rankEv() unnamed_addr #14 align 2 {
  ret i64 2
}

; Function Attrs: mustprogress nofree nosync readnone speculatable willreturn
define internal fastcc i64 @_ZN5metal6tensorIU9MTLdeviceDF16bNS_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEENS_13tensor_inlineEJEEE.MTL_SIZEAS() unnamed_addr #13 {
  %1 = tail call fastcc i64 @_ZN5metal15__tensor_detail21__tensor_safe_extentsINS_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEEvE4rankEv() #25
  %2 = trunc i64 %1 to i16
  %3 = tail call i16 @air.get_descriptor_size_tensor(i16 %2, i16 4) #18
  %4 = zext i16 %3 to i64
  ret i64 %4
}

; Function Attrs: mustprogress nofree nosync readnone speculatable willreturn
define internal fastcc i64 @_ZN5metal6tensorIU9MTLdeviceDF16bNS_7extentsIiJLm32ELm16EEEENS_13tensor_inlineEJEEE.MTL_SIZEAS() unnamed_addr #13 {
  %1 = tail call fastcc i64 @_ZN5metal15__tensor_detail21__tensor_safe_extentsINS_7extentsIiJLm32ELm16EEEEvE4rankEv() #25
  %2 = trunc i64 %1 to i16
  %3 = tail call i16 @air.get_descriptor_size_tensor(i16 %2, i16 4) #18
  %4 = zext i16 %3 to i64
  ret i64 %4
}

; Function Attrs: mustprogress nounwind
define internal fastcc i64 @_ZN5metal15__tensor_detail21__tensor_safe_extentsINS_7extentsIiJLm32ELm16EEEEvE4rankEv() unnamed_addr #14 align 2 {
  ret i64 2
}

; Function Attrs: convergent
declare void @__tensorops_impl_matmul2d_op_cooperative_tensor_init(i32 noundef, i32, i32, i32, i8, i8, i8, i32, i8* noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #7 section "air.externally_defined"

; Function Attrs: mustprogress nofree nosync readnone speculatable willreturn
define internal fastcc i64 @_ZN5metal18cooperative_tensorIfNS_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEEN3mpp10tensor_ops17__mutmul2d_detail16__operand_layoutIXtlNS4_19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS7_4modeE1EEELNS5_36__matmul2d_cooperative_operand_indexE2ENS_20execution_simdgroupsILm1EEEDF16bDhfiJEEEEE.MTL_SIZEAS() unnamed_addr #13 {
  %1 = tail call fastcc i64 @_ZN3mpp10tensor_ops17__mutmul2d_detail16__operand_layoutIXtlNS0_19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS3_4modeE1EEELNS1_36__matmul2d_cooperative_operand_indexE2EN5metal20execution_simdgroupsILm1EEEDF16bDhfiJEE19thread_storage_sizeEv() #16
  ret i64 %1
}

; Function Attrs: convergent nounwind
define internal fastcc i64 @_ZN3mpp10tensor_ops17__mutmul2d_detail16__operand_layoutIXtlNS0_19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS3_4modeE1EEELNS1_36__matmul2d_cooperative_operand_indexE2EN5metal20execution_simdgroupsILm1EEEDF16bDhfiJEE19thread_storage_sizeEv() unnamed_addr #15 align 2 {
  %1 = tail call i32 @air.get_simdgroup_size.i32() #18
  %2 = tail call i64 @__tensorops_impl_matmul2d_op_cooperative_tensor_data_size(i32 noundef 2, i32 16, i32 32, i32 32, i8 0, i8 1, i8 0, i32 1, i32 noundef -1879048176, i32 noundef 268435472, i32 noundef 268435488, i32 noundef %1) #19
  ret i64 %2
}

; Function Attrs: convergent
declare i64 @__tensorops_impl_matmul2d_op_cooperative_tensor_data_size(i32 noundef, i32, i32, i32, i8, i8, i8, i32, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #7 section "air.externally_defined"

attributes #0 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { convergent inlinehint nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" }
attributes #2 = { argmemonly nocallback nofree nosync nounwind willreturn }
attributes #3 = { convergent inlinehint mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" }
attributes #4 = { mustprogress nounwind willreturn }
attributes #5 = { convergent inlinehint nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" }
attributes #6 = { argmemonly mustprogress nofree nosync nounwind readonly willreturn }
attributes #7 = { convergent "approx-func-fp-math"="true" "frame-pointer"="all" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #8 = { mustprogress nofree nosync nounwind readnone willreturn }
attributes #9 = { convergent mustprogress nounwind willreturn }
attributes #10 = { argmemonly mustprogress nofree nosync nounwind willreturn }
attributes #11 = { argmemonly nofree nounwind willreturn }
attributes #12 = { argmemonly mustprogress nounwind willreturn }
attributes #13 = { mustprogress nofree nosync readnone speculatable willreturn "deferred-static-alloca-size" }
attributes #14 = { mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #15 = { convergent nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #16 = { convergent nobuiltin "no-builtins" }
attributes #17 = { nounwind }
attributes #18 = { nounwind readnone willreturn }
attributes #19 = { convergent nobuiltin nounwind "no-builtins" }
attributes #20 = { convergent nounwind willreturn }
attributes #21 = { nounwind willreturn }
attributes #22 = { argmemonly nofree nosync nounwind readonly willreturn }
attributes #23 = { argmemonly nofree nosync nounwind willreturn }
attributes #24 = { argmemonly nounwind willreturn }
attributes #25 = { nobuiltin "no-builtins" }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.kernel = !{!15}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 27, i32 2]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{i32 7, !"air.max_device_buffers", i32 31}
!4 = !{i32 7, !"air.max_constant_buffers", i32 31}
!5 = !{i32 7, !"air.max_threadgroup_buffers", i32 31}
!6 = !{i32 7, !"air.max_textures", i32 128}
!7 = !{i32 7, !"air.max_read_write_textures", i32 8}
!8 = !{i32 7, !"air.max_samplers", i32 16}
!9 = !{!"Apple metal version 32023.922 (metalfe-32023.922.4)"}
!10 = !{i32 2, i32 8, i32 0}
!11 = !{!"Metal", i32 4, i32 0, i32 0}
!12 = !{!"air.compile.denorms_disable"}
!13 = !{!"air.compile.fast_math_enable"}
!14 = !{!"air.compile.framebuffer_fetch_enable"}
!15 = !{void (bfloat addrspace(1)*, i8 addrspace(1)*, i8 addrspace(1)*, i8 addrspace(1)*, bfloat addrspace(1)*, float addrspace(1)*, %"struct.metal::_atomic" addrspace(1)*, bfloat addrspace(1)*, %struct.GgufColumnParams addrspace(2)*, <2 x i32>, i32, i32)* @gguf_decode_iq2xxs_m16_a, !16, !17}
!16 = !{}
!17 = !{!18, !19, !20, !21, !22, !23, !24, !26, !27, !29, !30, !31}
!18 = !{i32 0, !"air.buffer", !"air.location_index", i32 0, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.arg_type_size", i32 2, !"air.arg_type_align_size", i32 2, !"air.arg_type_name", !"bfloat", !"air.arg_name", !"input"}
!19 = !{i32 1, !"air.buffer", !"air.location_index", i32 1, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.arg_type_size", i32 1, !"air.arg_type_align_size", i32 1, !"air.arg_type_name", !"uchar", !"air.arg_name", !"w0"}
!20 = !{i32 2, !"air.buffer", !"air.location_index", i32 2, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.arg_type_size", i32 1, !"air.arg_type_align_size", i32 1, !"air.arg_type_name", !"uchar", !"air.arg_name", !"w1"}
!21 = !{i32 3, !"air.buffer", !"air.location_index", i32 3, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.arg_type_size", i32 1, !"air.arg_type_align_size", i32 1, !"air.arg_type_name", !"uchar", !"air.arg_name", !"meta"}
!22 = !{i32 4, !"air.buffer", !"air.location_index", i32 4, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.arg_type_size", i32 2, !"air.arg_type_align_size", i32 2, !"air.arg_type_name", !"bfloat", !"air.arg_name", !"output"}
!23 = !{i32 5, !"air.buffer", !"air.location_index", i32 5, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"partials"}
!24 = !{i32 6, !"air.buffer", !"air.location_index", i32 6, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.struct_type_info", !25, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"metal::_atomic", !"air.arg_name", !"counters"}
!25 = !{i32 0, i32 4, i32 0, !"uint", !"__s"}
!26 = !{i32 7, !"air.buffer", !"air.location_index", i32 7, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.arg_type_size", i32 2, !"air.arg_type_align_size", i32 2, !"air.arg_type_name", !"bfloat", !"air.arg_name", !"aux"}
!27 = !{i32 8, !"air.buffer", !"air.buffer_size", i32 20, !"air.location_index", i32 8, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !28, !"air.arg_type_size", i32 20, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"GgufDecodeParams", !"air.arg_name", !"p"}
!28 = !{i32 0, i32 4, i32 0, !"uint", !"input_size", i32 4, i32 4, i32 0, !"uint", !"splits", i32 8, i32 4, i32 0, !"uint", !"out_stride", i32 12, i32 4, i32 0, !"uint", !"out_offset", i32 16, i32 4, i32 0, !"uint", !"spread"}
!29 = !{i32 9, !"air.threadgroup_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"group"}
!30 = !{i32 10, !"air.thread_index_in_simdgroup", !"air.arg_type_name", !"uint", !"air.arg_name", !"simd_lane"}
!31 = !{i32 11, !"air.simdgroup_index_in_threadgroup", !"air.arg_type_name", !"uint", !"air.arg_name", !"simd_group"}
!32 = !{!33, !33, i64 0}
!33 = !{!"any pointer", !34, i64 0}
!34 = !{!"omnipotent char", !35, i64 0}
!35 = !{!"Simple C++ TBAA"}
!36 = !{!37, !38, i64 0}
!37 = !{!"_ZTS16GgufDecodeParams", !38, i64 0, !38, i64 4, !38, i64 8, !38, i64 12, !38, i64 16}
!38 = !{!"int", !34, i64 0}
!39 = !{!37, !38, i64 4}
!40 = !{!37, !38, i64 12}
!41 = !{!38, !38, i64 0}
!42 = !{!43, !43, i64 0}
!43 = !{!"float", !34, i64 0}
!44 = distinct !{!44, !45, !46}
!45 = !{!"llvm.loop.mustprogress"}
!46 = !{!"llvm.loop.unroll.enable"}
!47 = !{!37, !38, i64 16}
!48 = !{!37, !38, i64 8}
!49 = !{!50, !33, i64 0}
!50 = !{!"_ZTSZ15gguf_store_sumsILt16EN5metal18cooperative_tensorIfNS0_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEEN3mpp10tensor_ops17__mutmul2d_detail16__operand_layoutIXtlNS5_19matmul2d_descriptorELi16ELi32ELi32ELb0ELb1ELb0ELNS8_4modeE1EEELNS6_36__matmul2d_cooperative_operand_indexE2ENS0_20execution_simdgroupsILm1EEEDF16bDhfiJEEEEEZ16gguf_decode_tileI9FmtIQ2XXSLt16EL12GgufEpilogue0EDF16bEvPU9MTLdeviceDF16bPU9MTLdevicehSL_SL_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceNS0_7_atomicIjvEESJ_RU11MTLconstantK16GgufDecodeParamsDv2_jjjPU14MTLthreadgroupDhPU14MTLthreadgroupDv2_DhPU14MTLthreadgroupjEUljjfE_EvRT0_jjSQ_SU_jjjS15_T1_EUljjjE_", !33, i64 0, !33, i64 8}
!51 = !{!50, !33, i64 8}
!52 = distinct !{!52, !45}
!53 = !{!54, !33, i64 0}
!54 = !{!"_ZTSZ16gguf_decode_tileI9FmtIQ2XXSLt16EL12GgufEpilogue0EDF16bEvPU9MTLdeviceDF16bPU9MTLdevicehS5_S5_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceN5metal7_atomicIjvEES3_RU11MTLconstantK16GgufDecodeParamsDv2_jjjPU14MTLthreadgroupDhPU14MTLthreadgroupDv2_DhPU14MTLthreadgroupjEUljjfE_", !33, i64 0, !33, i64 8, !33, i64 16, !33, i64 24}
!55 = !{!54, !33, i64 8}
!56 = !{!54, !33, i64 16}
!57 = !{!58, !58, i64 0}
!58 = !{!"bfloat", !34, i64 0}
!59 = distinct !{!59, !45, !46}
!60 = distinct !{!60, !45, !46}
!61 = distinct !{!61, !45, !46}
!62 = !{!63}
!63 = distinct !{!63, !64, !"_ZZNK5metal6tensorIU14MTLthreadgroupDhNS_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEENS_13tensor_inlineEJEE5sliceIJLm32ELm32EEJiiEEENS_9enable_ifIXaaaaaagtclL_ZNS_13__tensor_baseIS5_vE8get_rankEvEELi0Efraa16is_convertible_vIT0_iEeqsZT_clL_ZNS9_8get_rankEvEEeqsZT0_clL_ZNS9_8get_rankEvEEENS_15__tensor_detail21__tensor_with_extentsINS2_IiJXspT_EEEES5_E4typeEE4typeEDpSA_ENKUlTpTnmNS_17_integer_sequenceImJXspT_EEEEE_clIJLm0ELm1EEEEDaSK_: argument 0"}
!64 = distinct !{!64, !"_ZZNK5metal6tensorIU14MTLthreadgroupDhNS_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEENS_13tensor_inlineEJEE5sliceIJLm32ELm32EEJiiEEENS_9enable_ifIXaaaaaagtclL_ZNS_13__tensor_baseIS5_vE8get_rankEvEELi0Efraa16is_convertible_vIT0_iEeqsZT_clL_ZNS9_8get_rankEvEEeqsZT0_clL_ZNS9_8get_rankEvEEENS_15__tensor_detail21__tensor_with_extentsINS2_IiJXspT_EEEES5_E4typeEE4typeEDpSA_ENKUlTpTnmNS_17_integer_sequenceImJXspT_EEEEE_clIJLm0ELm1EEEEDaSK_"}
!65 = !{!66}
!66 = distinct !{!66, !67, !"_ZZNK5metal6tensorIU14MTLthreadgroupDhNS_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEENS_13tensor_inlineEJEE5sliceIJLm32ELm32EEJiiEEENS_9enable_ifIXaaaaaagtclL_ZNS_13__tensor_baseIS5_vE8get_rankEvEELi0Efraa16is_convertible_vIT0_iEeqsZT_clL_ZNS9_8get_rankEvEEeqsZT0_clL_ZNS9_8get_rankEvEEENS_15__tensor_detail21__tensor_with_extentsINS2_IiJXspT_EEEES5_E4typeEE4typeEDpSA_ENKUlTpTnmNS_17_integer_sequenceImJXspT_EEEEE_clIJLm0ELm1EEEEDaSK_: argument 0"}
!67 = distinct !{!67, !"_ZZNK5metal6tensorIU14MTLthreadgroupDhNS_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEENS_13tensor_inlineEJEE5sliceIJLm32ELm32EEJiiEEENS_9enable_ifIXaaaaaagtclL_ZNS_13__tensor_baseIS5_vE8get_rankEvEELi0Efraa16is_convertible_vIT0_iEeqsZT_clL_ZNS9_8get_rankEvEEeqsZT0_clL_ZNS9_8get_rankEvEEENS_15__tensor_detail21__tensor_with_extentsINS2_IiJXspT_EEEES5_E4typeEE4typeEDpSA_ENKUlTpTnmNS_17_integer_sequenceImJXspT_EEEEE_clIJLm0ELm1EEEEDaSK_"}
!68 = !{!69, !69, i64 0}
!69 = !{!"long", !34, i64 0}
!70 = !{!34, !34, i64 0}
!71 = distinct !{!71, !45, !46}
!72 = !{!73, !73, i64 0}
!73 = !{!"short", !34, i64 0}
!74 = !{!75}
!75 = distinct !{!75, !76, !"_ZZNK5metal6tensorIU9MTLdeviceDF16bNS_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEENS_13tensor_inlineEJEE5sliceIJLm32ELm16EEJjiEEENS_9enable_ifIXaaaaaagtclL_ZNS_13__tensor_baseIS5_vE8get_rankEvEELi0Efraa16is_convertible_vIT0_iEeqsZT_clL_ZNS9_8get_rankEvEEeqsZT0_clL_ZNS9_8get_rankEvEEENS_15__tensor_detail21__tensor_with_extentsINS2_IiJXspT_EEEES5_E4typeEE4typeEDpSA_ENKUlTpTnmNS_17_integer_sequenceImJXspT_EEEEE_clIJLm0ELm1EEEEDaSK_: argument 0"}
!76 = distinct !{!76, !"_ZZNK5metal6tensorIU9MTLdeviceDF16bNS_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEENS_13tensor_inlineEJEE5sliceIJLm32ELm16EEJjiEEENS_9enable_ifIXaaaaaagtclL_ZNS_13__tensor_baseIS5_vE8get_rankEvEELi0Efraa16is_convertible_vIT0_iEeqsZT_clL_ZNS9_8get_rankEvEEeqsZT0_clL_ZNS9_8get_rankEvEEENS_15__tensor_detail21__tensor_with_extentsINS2_IiJXspT_EEEES5_E4typeEE4typeEDpSA_ENKUlTpTnmNS_17_integer_sequenceImJXspT_EEEEE_clIJLm0ELm1EEEEDaSK_"}
!77 = !{i64 0, i64 4, !41, i64 4, i64 4, !41, i64 8, i64 4, !41, i64 12, i64 1, !78, i64 13, i64 1, !78, i64 14, i64 1, !78, i64 16, i64 4, !80}
!78 = !{!79, !79, i64 0}
!79 = !{!"bool", !34, i64 0}
!80 = !{!81, !81, i64 0}
!81 = !{!"_ZTSN3mpp10tensor_ops19matmul2d_descriptor4modeE", !34, i64 0}
!82 = distinct !{!82, !45}
!83 = distinct !{!83, !45}
!84 = !{!85}
!85 = distinct !{!85, !86, !"_ZZNK5metal6tensorIU9MTLdeviceDF16bNS_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEENS_13tensor_inlineEJEE5sliceIJLm32ELm16EEJjiEEENS_9enable_ifIXaaaaaagtclL_ZNS_13__tensor_baseIS5_vE8get_rankEvEELi0Efraa16is_convertible_vIT0_iEeqsZT_clL_ZNS9_8get_rankEvEEeqsZT0_clL_ZNS9_8get_rankEvEEENS_15__tensor_detail21__tensor_with_extentsINS2_IiJXspT_EEEES5_E4typeEE4typeEDpSA_ENKUlTpTnmNS_17_integer_sequenceImJXspT_EEEEE_clIJLm0ELm1EEEEDaSK_: argument 0"}
!86 = distinct !{!86, !"_ZZNK5metal6tensorIU9MTLdeviceDF16bNS_7extentsIiJLm18446744073709551615ELm18446744073709551615EEEENS_13tensor_inlineEJEE5sliceIJLm32ELm16EEJjiEEENS_9enable_ifIXaaaaaagtclL_ZNS_13__tensor_baseIS5_vE8get_rankEvEELi0Efraa16is_convertible_vIT0_iEeqsZT_clL_ZNS9_8get_rankEvEEeqsZT0_clL_ZNS9_8get_rankEvEEENS_15__tensor_detail21__tensor_with_extentsINS2_IiJXspT_EEEES5_E4typeEE4typeEDpSA_ENKUlTpTnmNS_17_integer_sequenceImJXspT_EEEEE_clIJLm0ELm1EEEEDaSK_"}
!87 = distinct !{!87, !45}
