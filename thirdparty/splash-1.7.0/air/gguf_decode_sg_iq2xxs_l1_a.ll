0x00000000403202 -- gguf_decode_sg_iq2xxs_l1_a:
source_filename = "gguf_decode_sg_iq2xxs_l1_a"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v28-apple-macosx26.4.0"

%"struct.metal::_atomic" = type { i32 }
%struct.GgufColumnParams = type { i32, i32, i32, i32, i32 }
%"struct.gguf_sg::CoefSource.231" = type { i16, i32 }

@_ZZ26gguf_decode_sg_iq2xxs_l1_aPU9MTLdeviceKDF16bPU9MTLdeviceKfPU9MTLdevicehS4_S4_PU9MTLdeviceDF16bPU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceN5metal7_atomicIjvEES0_RU11MTLconstantK16GgufDecodeParamsDv2_jjjjE3lut = internal addrspace(3) global [1 x <2 x bfloat>] undef, align 4
@_ZZ26gguf_decode_sg_iq2xxs_l1_aPU9MTLdeviceKDF16bPU9MTLdeviceKfPU9MTLdevicehS4_S4_PU9MTLdeviceDF16bPU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceN5metal7_atomicIjvEES0_RU11MTLconstantK16GgufDecodeParamsDv2_jjjjE5coefs = internal addrspace(3) global [512 x float] undef, align 4
@_ZZ26gguf_decode_sg_iq2xxs_l1_aPU9MTLdeviceKDF16bPU9MTLdeviceKfPU9MTLdevicehS4_S4_PU9MTLdeviceDF16bPU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceN5metal7_atomicIjvEES0_RU11MTLconstantK16GgufDecodeParamsDv2_jjjjE7arrival = internal addrspace(3) global i32 undef, align 4
@_ZL11kIQ2XXSGrid = internal unnamed_addr addrspace(2) constant [256 x i64] [i64 578721382704613384, i64 578721382704613419, i64 578721382704617753, i64 578721382704622344, i64 578721382704622379, i64 578721382705727513, i64 578721382705731848, i64 578721382706907144, i64 578721382706907179, i64 578721382706916104, i64 578721382706916139, i64 578721382989826073, i64 578721382989830408, i64 578721382990940168, i64 578721382990949128, i64 578721382992119833, i64 578721382992124168, i64 578721383291815944, i64 578721383291815979, i64 578721383291824939, i64 578721383294109739, i64 578721455719057433, i64 578721455719061768, i64 578721455720171528, i64 578721455720175897, i64 578721456004270088, i64 578721456306264328, i64 578721456307383048, i64 578721533028468744, i64 578721533028468779, i64 578721533030762539, i64 578721533615671339, i64 578740074402285593, i64 578740074402289928, i64 578740074403399688, i64 578740074404579353, i64 578740074404583688, i64 578740074687498248, i64 578740074687498283, i64 578740074687507208, i64 578740074689792008, i64 578740074989488153, i64 578740074989492488, i64 578740074990602248, i64 578740074991786248, i64 578740147416729608, i64 578740147416729643, i64 578740147416738568, i64 578740147419023368, i64 578740147701946667, i64 578740147704245017, i64 578740148003932168, i64 578740148005046297, i64 578740224726149913, i64 578740224727255048, i64 578740225011353608, i64 578740225313347848, i64 578740225315641608, i64 578759865611585544, i64 578759865611589913, i64 578759865611594504, i64 578759865612704008, i64 578759865613888264, i64 578759865896798233, i64 578759865896802568, i64 578759865897912328, i64 578759865897912363, i64 578759866198797064, i64 578759938626033928, i64 578759938911242248, i64 578760015935440939, i64 578760015936559368, i64 583506457308694553, i64 583506457308698888, i64 583506457309808648, i64 583506457310988313, i64 583506457593907208, i64 583506457596200968, i64 583506457895901448, i64 583506457897011208, i64 583506457897015577, i64 583506530323138568, i64 583506530323147528, i64 583506530325432328, i64 583506530609465352, i64 583506530609474347, i64 583506530910341128, i64 583506607634848008, i64 583506607917766937, i64 583525149006366728, i64 583525149006375688, i64 583525149008660488, i64 583525149008664857, i64 583525149291588377, i64 583525149593569288, i64 583525222021933832, i64 583525222308317227, i64 583525299330222088, i64 583525299331340587, i64 583544940215666713, i64 583544940215671048, i64 583544940216780808, i64 583544940500879368, i64 583544940802869273, i64 583545013230110728, i64 583545013230115097, i64 583545013819607048, i64 583545090825848857, i64 588573006889486344, i64 588573006889486379, i64 588573006889495339, i64 588573007174703368, i64 588573007176992793, i64 588573007476688904, i64 588573007476688939, i64 588573079906233113, i64 588573080189152008, i64 588573157213341704, i64 588573157213341739, i64 588591698587158553, i64 588591698587162888, i64 588591698588272648, i64 588591698872371208, i64 588591698873489707, i64 588591771601602568, i64 588591771886815257, i64 588591771889113352, i64 588591849499330568, i64 588611489796467464, i64 588611489798752264, i64 588611490384779528, i64 588611640405530888, i64 1803700481349388313, i64 1803700481349392648, i64 1803700481350502408, i64 1803700481350511368, i64 1803700481351682073, i64 1803700481351686408, i64 1803700481634600968, i64 1803700481634609928, i64 1803700481635719467, i64 1803700481636894728, i64 1803700481936590873, i64 1803700481936595208, i64 1803700481937704968, i64 1803700554363832328, i64 1803700554366126088, i64 1803700554651338777, i64 1803700554951034888, i64 1803700554951039257, i64 1803700631673243673, i64 1803700631674357768, i64 1803700631958465288, i64 1803700631959574827, i64 1803700631960759048, i64 1803719173047060488, i64 1803719173047069448, i64 1803719173049354248, i64 1803719173634263048, i64 1803719173635386137, i64 1803719246062618667, i64 1803719246063802632, i64 1803719323370915848, i64 1803738964256360473, i64 1803738964256364808, i64 1803738964257474568, i64 1803738964541573128, i64 1803738964541577497, i64 1803739037270804488, i64 1803739037557140232, i64 1803739037558310937, i64 1803739037858007083, i64 1803739114865432857, i64 1803739115168532488, i64 1808485555953469448, i64 1808485555953478408, i64 1808485555954583577, i64 1808485555954592537, i64 1808485555955763208, i64 1808485556540672008, i64 1808485556540680968, i64 1808485628967917832, i64 1808485629253126187, i64 1808485629557414152, i64 1808485706865641497, i64 1808504248239458312, i64 1808504248239458347, i64 1808504320665594667, i64 1808504397974997017, i64 1808504398261328136, i64 1808524038860441608, i64 1808524038861555737, i64 1808524038861564697, i64 1808524039147952392, i64 1808524112160098312, i64 1808524189184305928, i64 1813552105534265608, i64 1813552105535375368, i64 1813552105819473928, i64 1813552105821776648, i64 1813552178548705288, i64 1813552178835036441, i64 1813552255859239688, i64 1813552256145623048, i64 1813570797231933448, i64 1813570797231937817, i64 1813570870247491592, i64 1813570870247491627, i64 1813570870833584392, i64 1813590588726446123, i64 3100737174032091144, i64 3100737174032091179, i64 3100737174032100139, i64 3100737174317303833, i64 3100737174619293739, i64 3100737247046539528, i64 3100737247047658248, i64 3100737247331747848, i64 3100737324357060633, i64 3100755865729763353, i64 3100755865729767688, i64 3100755865730877448, i64 3100755865730881817, i64 3100755866014976008, i64 3100755866017269768, i64 3100755938744207368, i64 3100755939029424427, i64 3100755939332528392, i64 3100756016053627673, i64 3100756016338831368, i64 3100756016341125128, i64 3100775656939063339, i64 3100775729953511688, i64 3100775807264032793, i64 3105522248636176648, i64 3105522248637286408, i64 3105522248638470408, i64 3105522248921384968, i64 3105522249225668633, i64 3105522321651734827, i64 3105522322237818888, i64 3105522399245244697, i64 3105540940333844488, i64 3105540940336138283, i64 3105540940619061512, i64 3105541013634615321, i64 3105560732130347033, i64 3105560804559882248, i64 3110588798216964139, i64 3110588798503290888, i64 3110588798804171033, i64 3110588871231417113, i64 3110588948540819464, i64 3110607489915759368, i64 3110627281410263048, i64 3110627354138384648], align 8
@llvm.global_ctors = appending global [0 x { i32, void ()*, i8* }] zeroinitializer

; Function Attrs: convergent mustprogress nounwind
define void @gguf_decode_sg_iq2xxs_l1_a(bfloat addrspace(1)* noundef "air-buffer-no-alias" %0, float addrspace(1)* noundef "air-buffer-no-alias" %1, i8 addrspace(1)* noundef "air-buffer-no-alias" %2, i8 addrspace(1)* noundef "air-buffer-no-alias" %3, i8 addrspace(1)* noundef "air-buffer-no-alias" %4, bfloat addrspace(1)* noundef "air-buffer-no-alias" %5, float addrspace(1)* noundef "air-buffer-no-alias" %6, %"struct.metal::_atomic" addrspace(1)* noundef "air-buffer-no-alias" %7, bfloat addrspace(1)* noundef "air-buffer-no-alias" %8, %struct.GgufColumnParams addrspace(2)* nocapture noundef readonly align 4 dereferenceable(20) "air-buffer-no-alias" %9, <2 x i32> noundef %10, i32 noundef %11, i32 noundef %12, i32 noundef %13) local_unnamed_addr #0 {
  %15 = getelementptr inbounds %struct.GgufColumnParams, %struct.GgufColumnParams addrspace(2)* %9, i64 0, i32 0
  %16 = load i32, i32 addrspace(2)* %15, align 4, !tbaa.struct !34, !alias.scope !39, !noalias !42
  %17 = getelementptr inbounds %struct.GgufColumnParams, %struct.GgufColumnParams addrspace(2)* %9, i64 0, i32 1
  %18 = load i32, i32 addrspace(2)* %17, align 4, !tbaa.struct !52, !alias.scope !39, !noalias !42
  %19 = getelementptr inbounds %struct.GgufColumnParams, %struct.GgufColumnParams addrspace(2)* %9, i64 0, i32 2
  %20 = load i32, i32 addrspace(2)* %19, align 4, !tbaa.struct !53, !alias.scope !39, !noalias !42
  %21 = getelementptr inbounds %struct.GgufColumnParams, %struct.GgufColumnParams addrspace(2)* %9, i64 0, i32 3
  %22 = load i32, i32 addrspace(2)* %21, align 4, !tbaa.struct !54, !alias.scope !39, !noalias !42
  %23 = getelementptr inbounds %struct.GgufColumnParams, %struct.GgufColumnParams addrspace(2)* %9, i64 0, i32 4
  %24 = load i32, i32 addrspace(2)* %23, align 4, !tbaa.struct !55, !alias.scope !39, !noalias !42
  tail call fastcc void @_ZN7gguf_sg6decodeI9FmtIQ2XXSLj1EL12GgufEpilogue0EDF16bEEvPU9MTLdeviceKDF16bPU9MTLdeviceKfPU9MTLdevicehS8_S8_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceN5metal7_atomicIjvEES4_16GgufDecodeParamsDv2_jjjjPU14MTLthreadgroupKDv2_DF16bPU14MTLthreadgroupNSE_11conditionalIXnesr5ShapeIT_EE6HasMinLi0EEDv2_ffE4typeEPU14MTLthreadgroupj(bfloat addrspace(1)* noundef %0, float addrspace(1)* noundef %1, i8 addrspace(1)* noundef %2, i8 addrspace(1)* noundef %3, i8 addrspace(1)* noundef %4, bfloat addrspace(1)* noundef %5, float addrspace(1)* noundef %6, %"struct.metal::_atomic" addrspace(1)* noundef %7, bfloat addrspace(1)* noundef %8, i32 %16, i32 %18, i32 %20, i32 %22, i32 %24, <2 x i32> noundef %10, i32 noundef %11, i32 noundef %12, i32 noundef %13, <2 x bfloat> addrspace(3)* noundef getelementptr inbounds ([1 x <2 x bfloat>], [1 x <2 x bfloat>] addrspace(3)* @_ZZ26gguf_decode_sg_iq2xxs_l1_aPU9MTLdeviceKDF16bPU9MTLdeviceKfPU9MTLdevicehS4_S4_PU9MTLdeviceDF16bPU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceN5metal7_atomicIjvEES0_RU11MTLconstantK16GgufDecodeParamsDv2_jjjjE3lut, i64 0, i64 0), float addrspace(3)* noundef getelementptr inbounds ([512 x float], [512 x float] addrspace(3)* @_ZZ26gguf_decode_sg_iq2xxs_l1_aPU9MTLdeviceKDF16bPU9MTLdeviceKfPU9MTLdevicehS4_S4_PU9MTLdeviceDF16bPU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceN5metal7_atomicIjvEES0_RU11MTLconstantK16GgufDecodeParamsDv2_jjjjE5coefs, i64 0, i64 0), i32 addrspace(3)* noundef @_ZZ26gguf_decode_sg_iq2xxs_l1_aPU9MTLdeviceKDF16bPU9MTLdeviceKfPU9MTLdevicehS4_S4_PU9MTLdeviceDF16bPU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceN5metal7_atomicIjvEES0_RU11MTLconstantK16GgufDecodeParamsDv2_jjjjE7arrival) #8
  ret void
}

; Function Attrs: convergent inlinehint nounwind
define internal fastcc void @_ZN7gguf_sg6decodeI9FmtIQ2XXSLj1EL12GgufEpilogue0EDF16bEEvPU9MTLdeviceKDF16bPU9MTLdeviceKfPU9MTLdevicehS8_S8_PU9MTLdeviceT2_PU9MTLdeviceU18MTLcoherent_devicefPU9MTLdeviceN5metal7_atomicIjvEES4_16GgufDecodeParamsDv2_jjjjPU14MTLthreadgroupKDv2_DF16bPU14MTLthreadgroupNSE_11conditionalIXnesr5ShapeIT_EE6HasMinLi0EEDv2_ffE4typeEPU14MTLthreadgroupj(bfloat addrspace(1)* noundef %0, float addrspace(1)* noundef %1, i8 addrspace(1)* noundef %2, i8 addrspace(1)* noundef %3, i8 addrspace(1)* noundef %4, bfloat addrspace(1)* noundef %5, float addrspace(1)* noundef %6, %"struct.metal::_atomic" addrspace(1)* noundef %7, bfloat addrspace(1)* noundef %8, i32 %9, i32 %10, i32 %11, i32 %12, i32 %13, <2 x i32> noundef %14, i32 noundef %15, i32 noundef %16, i32 noundef %17, <2 x bfloat> addrspace(3)* noundef %18, float addrspace(3)* noundef %19, i32 addrspace(3)* noundef %20) unnamed_addr #1 {
  %22 = alloca [2 x i8 addrspace(1)*], align 8
  %23 = alloca [2 x [2 x i32]], align 4
  %24 = alloca [2 x [2 x i32]], align 4
  %25 = alloca [1 x [2 x <2 x float>]], align 8
  %26 = alloca [4 x %"struct.gguf_sg::CoefSource.231"], align 4
  %27 = alloca [2 x [4 x <2 x bfloat>]], align 4
  %28 = alloca [1 x [2 x float]], align 4
  %29 = alloca <8 x bfloat>, align 16
  %30 = lshr i32 %9, 5
  %31 = lshr i32 %9, 8
  %32 = extractelement <2 x i32> %14, i64 1
  %33 = mul i32 %32, %31
  %34 = udiv i32 %33, %10
  %35 = add i32 %32, 1
  %36 = mul i32 %35, %31
  %37 = lshr i32 %17, 2
  %38 = and i32 %37, 4
  %39 = lshr i32 %17, 1
  %40 = and i32 %39, 3
  %41 = or i32 %38, %40
  %42 = shl nuw nsw i32 %37, 1
  %43 = and i32 %42, 4
  %44 = shl i32 %17, 1
  %45 = and i32 %44, 2
  %46 = or i32 %43, %45
  %47 = extractelement <2 x i32> %14, i64 0
  %48 = shl i32 %47, 6
  %49 = shl i32 %16, 4
  %50 = add i32 %49, %48
  %51 = lshr i32 %50, 6
  %52 = and i32 %50, 48
  %53 = shl i32 %16, 7
  %54 = zext i32 %53 to i64
  %55 = getelementptr inbounds float, float addrspace(3)* %19, i64 %54
  %56 = bitcast [2 x i8 addrspace(1)*]* %22 to i8*
  call void @llvm.lifetime.start.p0i8(i64 16, i8* nonnull %56) #9
  %57 = zext i32 %51 to i64
  %58 = zext i32 %30 to i64
  %59 = mul nuw nsw i64 %57, %58
  %60 = shl i32 %34, 3
  %61 = zext i32 %60 to i64
  %62 = add nuw nsw i64 %59, %61
  %63 = shl nuw nsw i64 %62, 6
  %64 = zext i32 %52 to i64
  %65 = or i64 %63, %64
  %66 = zext i32 %41 to i64
  %67 = or i64 %65, %66
  %68 = shl i64 %67, 3
  %69 = getelementptr inbounds i8, i8 addrspace(1)* %2, i64 %68
  %70 = getelementptr inbounds [2 x i8 addrspace(1)*], [2 x i8 addrspace(1)*]* %22, i64 0, i64 0
  store i8 addrspace(1)* %69, i8 addrspace(1)** %70, align 8, !tbaa !56
  %71 = or i64 %65, %66
  %72 = shl i64 %71, 3
  %73 = or i64 %72, 64
  %74 = getelementptr inbounds i8, i8 addrspace(1)* %2, i64 %73
  %75 = getelementptr inbounds [2 x i8 addrspace(1)*], [2 x i8 addrspace(1)*]* %22, i64 0, i64 1
  store i8 addrspace(1)* %74, i8 addrspace(1)** %75, align 8, !tbaa !56
  %76 = udiv i32 %36, %10
  %77 = shl i32 %34, 2
  %78 = bitcast [2 x [2 x i32]]* %23 to i8*
  call void @llvm.lifetime.start.p0i8(i64 16, i8* nonnull %78) #9
  %79 = bitcast [2 x [2 x i32]]* %24 to i8*
  call void @llvm.lifetime.start.p0i8(i64 16, i8* nonnull %79) #9
  %80 = zext i32 %77 to i64
  %81 = shl nuw nsw i64 %80, 9
  %82 = getelementptr inbounds bfloat, bfloat addrspace(1)* %0, i64 %81
  %83 = bitcast [1 x [2 x <2 x float>]]* %25 to i8*
  call void @llvm.lifetime.start.p0i8(i64 16, i8* nonnull %83) #9
  %84 = getelementptr inbounds [1 x [2 x <2 x float>]], [1 x [2 x <2 x float>]]* %25, i64 0, i64 0, i64 1
  store <2 x float> zeroinitializer, <2 x float>* %84, align 8, !tbaa !58
  %85 = getelementptr inbounds [1 x [2 x <2 x float>]], [1 x [2 x <2 x float>]]* %25, i64 0, i64 0, i64 0
  store <2 x float> zeroinitializer, <2 x float>* %85, align 8, !tbaa !58
  %86 = shl nuw nsw i32 %46, 1
  %87 = and i32 %86, 8
  %88 = or i32 %87, 16
  %89 = lshr exact i32 %43, 2
  %90 = mul nuw nsw i32 %89, 7
  %91 = and i32 %86, 4
  %92 = add nuw nsw i32 %90, 14
  %93 = shl nuw nsw i32 %45, 23
  br label %122

94:                                               ; preds = %122
  %95 = lshr exact i32 %46, 1
  %96 = icmp ult i32 %34, %76
  br i1 %96, label %97, label %197

97:                                               ; preds = %94
  %98 = bitcast bfloat addrspace(1)* %82 to <8 x bfloat> addrspace(1)*
  %99 = bitcast [4 x %"struct.gguf_sg::CoefSource.231"]* %26 to i8*
  %100 = zext i32 %31 to i64
  %101 = mul nuw nsw i64 %57, %100
  %102 = bitcast [2 x [4 x <2 x bfloat>]]* %27 to i8*
  %103 = bitcast [1 x [2 x float]]* %28 to i8*
  %104 = bitcast <8 x bfloat>* %29 to i8*
  %105 = shl nuw nsw i32 %41, 2
  %106 = bitcast <8 x bfloat>* %29 to <2 x bfloat>*
  %107 = and i32 %17, 15
  %108 = or i32 %52, %107
  %109 = zext i32 %108 to i64
  %110 = shl nuw nsw i64 %109, 1
  %111 = shl nuw nsw i64 %109, 3
  %112 = getelementptr inbounds [2 x i8 addrspace(1)*], [2 x i8 addrspace(1)*]* %22, i64 0, i64 0
  %113 = getelementptr inbounds [2 x i8 addrspace(1)*], [2 x i8 addrspace(1)*]* %22, i64 0, i64 1
  %114 = getelementptr inbounds [2 x [2 x i32]], [2 x [2 x i32]]* %24, i64 0, i64 0, i64 0
  %115 = getelementptr inbounds [2 x [2 x i32]], [2 x [2 x i32]]* %23, i64 0, i64 0, i64 0
  %116 = getelementptr inbounds [2 x [2 x i32]], [2 x [2 x i32]]* %24, i64 0, i64 0, i64 1
  %117 = getelementptr inbounds [2 x [2 x i32]], [2 x [2 x i32]]* %23, i64 0, i64 0, i64 1
  %118 = getelementptr inbounds [2 x [2 x i32]], [2 x [2 x i32]]* %24, i64 0, i64 1, i64 0
  %119 = getelementptr inbounds [2 x [2 x i32]], [2 x [2 x i32]]* %23, i64 0, i64 1, i64 0
  %120 = getelementptr inbounds [2 x [2 x i32]], [2 x [2 x i32]]* %24, i64 0, i64 1, i64 1
  %121 = getelementptr inbounds [2 x [2 x i32]], [2 x [2 x i32]]* %23, i64 0, i64 1, i64 1
  br label %202

122:                                              ; preds = %122, %21
  %123 = phi i1 [ true, %21 ], [ false, %122 ]
  %124 = phi i32 [ 0, %21 ], [ 1, %122 ]
  %125 = zext i32 %124 to i64
  %126 = getelementptr inbounds [2 x i8 addrspace(1)*], [2 x i8 addrspace(1)*]* %22, i64 0, i64 %125
  %127 = load i8 addrspace(1)*, i8 addrspace(1)** %126, align 8, !tbaa !56
  %128 = bitcast i8 addrspace(1)* %127 to <2 x i32> addrspace(1)*
  %129 = load <2 x i32>, <2 x i32> addrspace(1)* %128, align 8, !tbaa !58
  %130 = extractelement <2 x i32> %129, i64 0
  %131 = lshr i32 %130, %87
  %132 = and i32 %131, 255
  %133 = lshr i32 %130, %88
  %134 = shl nuw nsw i32 %133, 8
  %135 = and i32 %134, 65280
  %136 = or i32 %132, %135
  %137 = extractelement <2 x i32> %129, i64 1
  %138 = lshr i32 %137, %90
  %139 = and i32 %138, 127
  %140 = tail call i32 @air.popcount.i32(i32 %139) #10
  %141 = shl i32 %140, 7
  %142 = and i32 %141, 128
  %143 = or i32 %142, %139
  %144 = lshr i32 %143, %91
  %145 = and i32 %144, 15
  %146 = lshr i32 %137, %92
  %147 = and i32 %146, 127
  %148 = tail call i32 @air.popcount.i32(i32 %147) #10
  %149 = shl i32 %148, 7
  %150 = and i32 %149, 128
  %151 = or i32 %150, %147
  %152 = lshr i32 %151, %91
  %153 = shl nuw nsw i32 %152, 4
  %154 = and i32 %153, 240
  %155 = or i32 %154, %145
  %156 = shl nuw nsw i32 %155, 16
  %157 = or i32 %156, %136
  %158 = or i32 %157, %93
  %159 = and i32 %137, -268435456
  %160 = or i32 %158, %159
  %161 = getelementptr inbounds [2 x [2 x i32]], [2 x [2 x i32]]* %23, i64 0, i64 %125, i64 0
  store i32 %160, i32* %161, align 4, !tbaa !35
  %162 = getelementptr inbounds i8, i8 addrspace(1)* %127, i64 512
  %163 = bitcast i8 addrspace(1)* %162 to <2 x i32> addrspace(1)*
  %164 = load <2 x i32>, <2 x i32> addrspace(1)* %163, align 8, !tbaa !58
  %165 = extractelement <2 x i32> %164, i64 0
  %166 = lshr i32 %165, %87
  %167 = and i32 %166, 255
  %168 = lshr i32 %165, %88
  %169 = shl nuw nsw i32 %168, 8
  %170 = and i32 %169, 65280
  %171 = or i32 %167, %170
  %172 = extractelement <2 x i32> %164, i64 1
  %173 = lshr i32 %172, %90
  %174 = and i32 %173, 127
  %175 = tail call i32 @air.popcount.i32(i32 %174) #10
  %176 = shl i32 %175, 7
  %177 = and i32 %176, 128
  %178 = or i32 %177, %174
  %179 = lshr i32 %178, %91
  %180 = and i32 %179, 15
  %181 = lshr i32 %172, %92
  %182 = and i32 %181, 127
  %183 = tail call i32 @air.popcount.i32(i32 %182) #10
  %184 = shl i32 %183, 7
  %185 = and i32 %184, 128
  %186 = or i32 %185, %182
  %187 = lshr i32 %186, %91
  %188 = shl nuw nsw i32 %187, 4
  %189 = and i32 %188, 240
  %190 = or i32 %189, %180
  %191 = shl nuw nsw i32 %190, 16
  %192 = or i32 %191, %171
  %193 = or i32 %192, %93
  %194 = and i32 %172, -268435456
  %195 = or i32 %193, %194
  %196 = getelementptr inbounds [2 x [2 x i32]], [2 x [2 x i32]]* %23, i64 0, i64 %125, i64 1
  store i32 %195, i32* %196, align 4, !tbaa !35
  br i1 %123, label %122, label %94, !llvm.loop !59

197:                                              ; preds = %279, %94
  %198 = icmp ugt i32 %10, 1
  %199 = add i32 %50, %12
  br i1 %198, label %498, label %200

200:                                              ; preds = %197
  %201 = zext i32 %11 to i64
  br label %573

202:                                              ; preds = %279, %97
  %203 = phi <8 x bfloat> addrspace(1)* [ %98, %97 ], [ %372, %279 ]
  %204 = phi i32 [ %34, %97 ], [ %254, %279 ]
  %205 = phi <64 x bfloat> [ undef, %97 ], [ %482, %279 ]
  %206 = phi <64 x bfloat> [ undef, %97 ], [ %484, %279 ]
  %207 = phi <64 x float> [ undef, %97 ], [ %486, %279 ]
  call void @llvm.lifetime.start.p0i8(i64 32, i8* nonnull %99) #9
  %208 = shl i32 %204, 3
  br label %210

209:                                              ; preds = %250
  tail call void @air.simdgroup.barrier(i32 2, i32 4) #11
  br label %256

210:                                              ; preds = %250, %202
  %211 = phi i32 [ 0, %202 ], [ %251, %250 ]
  %212 = shl nuw nsw i32 %211, 5
  %213 = add i32 %212, %17
  %214 = icmp ult i32 %213, 128
  br i1 %214, label %215, label %250

215:                                              ; preds = %210
  %216 = lshr i32 %213, 4
  %217 = add nuw i32 %216, %208
  %218 = lshr i32 %217, 3
  %219 = zext i32 %218 to i64
  %220 = add nuw nsw i64 %101, %219
  %221 = shl nuw nsw i64 %220, 7
  %222 = or i64 %221, %110
  %223 = getelementptr inbounds i8, i8 addrspace(1)* %4, i64 %222
  %224 = bitcast i8 addrspace(1)* %223 to i16 addrspace(1)*
  %225 = load i16, i16 addrspace(1)* %224, align 2, !tbaa !62
  %226 = zext i32 %217 to i64
  %227 = add nuw nsw i64 %59, %226
  %228 = shl nuw i64 %227, 9
  %229 = or i64 %228, %111
  %230 = getelementptr inbounds i8, i8 addrspace(1)* %2, i64 %229
  %231 = bitcast i8 addrspace(1)* %230 to <2 x i32> addrspace(1)*
  %232 = load <2 x i32>, <2 x i32> addrspace(1)* %231, align 8, !tbaa !58
  %233 = extractelement <2 x i32> %232, i64 0
  %234 = and i32 %233, 255
  %235 = lshr i32 %233, 8
  %236 = and i32 %235, 65280
  %237 = or i32 %234, %236
  %238 = extractelement <2 x i32> %232, i64 1
  %239 = and i32 %238, 15
  %240 = lshr i32 %238, 10
  %241 = and i32 %240, 240
  %242 = or i32 %241, %239
  %243 = shl nuw nsw i32 %242, 16
  %244 = or i32 %243, %237
  %245 = and i32 %238, -268435456
  %246 = or i32 %244, %245
  %247 = zext i32 %211 to i64
  %248 = getelementptr inbounds [4 x %"struct.gguf_sg::CoefSource.231"], [4 x %"struct.gguf_sg::CoefSource.231"]* %26, i64 0, i64 %247, i32 0
  store i16 %225, i16* %248, align 4, !tbaa.struct !64
  %249 = getelementptr inbounds [4 x %"struct.gguf_sg::CoefSource.231"], [4 x %"struct.gguf_sg::CoefSource.231"]* %26, i64 0, i64 %247, i32 1
  store i32 %246, i32* %249, align 4, !tbaa.struct !55
  br label %250

250:                                              ; preds = %215, %210
  %251 = add nuw nsw i32 %211, 1
  %252 = icmp eq i32 %251, 4
  br i1 %252, label %209, label %210, !llvm.loop !65

253:                                              ; preds = %276
  tail call void @air.simdgroup.barrier(i32 2, i32 4) #11
  %254 = add nuw i32 %204, 1
  %255 = icmp ult i32 %254, %76
  br label %281

256:                                              ; preds = %276, %209
  %257 = phi i32 [ 0, %209 ], [ %277, %276 ]
  %258 = shl nuw nsw i32 %257, 5
  %259 = add i32 %258, %17
  %260 = icmp ult i32 %259, 128
  br i1 %260, label %261, label %276

261:                                              ; preds = %256
  %262 = zext i32 %257 to i64
  %263 = getelementptr inbounds [4 x %"struct.gguf_sg::CoefSource.231"], [4 x %"struct.gguf_sg::CoefSource.231"]* %26, i64 0, i64 %262, i32 0
  %264 = bitcast i16* %263 to half*
  %265 = load half, half* %264, align 4, !tbaa.struct !64
  %266 = getelementptr inbounds [4 x %"struct.gguf_sg::CoefSource.231"], [4 x %"struct.gguf_sg::CoefSource.231"]* %26, i64 0, i64 %262, i32 1
  %267 = load i32, i32* %266, align 4, !tbaa.struct !55
  %268 = fpext half %265 to float
  %269 = lshr i32 %267, 27
  %270 = or i32 %269, 1
  %271 = tail call nnan ninf nsz arcp contract afn float @air.convert.f.f32.u.i32(i32 %270) #10
  %272 = fmul nnan ninf nsz arcp contract afn float %271, %268
  %273 = fmul nnan ninf nsz arcp contract afn float %272, 1.250000e-01
  %274 = zext i32 %259 to i64
  %275 = getelementptr inbounds float, float addrspace(3)* %55, i64 %274
  store float %273, float addrspace(3)* %275, align 4, !tbaa !66
  br label %276

276:                                              ; preds = %261, %256
  %277 = add nuw nsw i32 %257, 1
  %278 = icmp eq i32 %277, 4
  br i1 %278, label %253, label %256, !llvm.loop !68

279:                                              ; preds = %496
  call void @llvm.lifetime.end.p0i8(i64 32, i8* nonnull %99) #9
  %280 = icmp eq i32 %254, %76
  br i1 %280, label %197, label %202, !llvm.loop !69

281:                                              ; preds = %496, %253
  %282 = phi <8 x bfloat> addrspace(1)* [ %203, %253 ], [ %372, %496 ]
  %283 = phi i32 [ 0, %253 ], [ %292, %496 ]
  %284 = phi <64 x bfloat> [ %205, %253 ], [ %482, %496 ]
  %285 = phi <64 x bfloat> [ %206, %253 ], [ %484, %496 ]
  %286 = phi <64 x float> [ %207, %253 ], [ %486, %496 ]
  %287 = icmp ne i32 %283, 3
  %288 = load i8 addrspace(1)*, i8 addrspace(1)** %112, align 8, !tbaa !56
  %289 = getelementptr inbounds i8, i8 addrspace(1)* %288, i64 1024
  store i8 addrspace(1)* %289, i8 addrspace(1)** %112, align 8, !tbaa !56
  %290 = load i8 addrspace(1)*, i8 addrspace(1)** %113, align 8, !tbaa !56
  %291 = getelementptr inbounds i8, i8 addrspace(1)* %290, i64 1024
  store i8 addrspace(1)* %291, i8 addrspace(1)** %113, align 8, !tbaa !56
  %292 = add nuw nsw i32 %283, 1
  %293 = select i1 %287, i1 true, i1 %255
  br i1 %293, label %294, label %369

294:                                              ; preds = %294, %281
  %295 = phi i1 [ false, %294 ], [ true, %281 ]
  %296 = phi i32 [ 1, %294 ], [ 0, %281 ]
  %297 = zext i32 %296 to i64
  %298 = getelementptr inbounds [2 x i8 addrspace(1)*], [2 x i8 addrspace(1)*]* %22, i64 0, i64 %297
  %299 = load i8 addrspace(1)*, i8 addrspace(1)** %298, align 8, !tbaa !56
  %300 = bitcast i8 addrspace(1)* %299 to <2 x i32> addrspace(1)*
  %301 = load <2 x i32>, <2 x i32> addrspace(1)* %300, align 8, !tbaa !58
  %302 = extractelement <2 x i32> %301, i64 0
  %303 = lshr i32 %302, %87
  %304 = and i32 %303, 255
  %305 = lshr i32 %302, %88
  %306 = shl nuw nsw i32 %305, 8
  %307 = and i32 %306, 65280
  %308 = or i32 %304, %307
  %309 = extractelement <2 x i32> %301, i64 1
  %310 = lshr i32 %309, %90
  %311 = and i32 %310, 127
  %312 = tail call i32 @air.popcount.i32(i32 %311) #10
  %313 = shl i32 %312, 7
  %314 = and i32 %313, 128
  %315 = or i32 %314, %311
  %316 = lshr i32 %315, %91
  %317 = and i32 %316, 15
  %318 = lshr i32 %309, %92
  %319 = and i32 %318, 127
  %320 = tail call i32 @air.popcount.i32(i32 %319) #10
  %321 = shl i32 %320, 7
  %322 = and i32 %321, 128
  %323 = or i32 %322, %319
  %324 = lshr i32 %323, %91
  %325 = shl nuw nsw i32 %324, 4
  %326 = and i32 %325, 240
  %327 = or i32 %326, %317
  %328 = shl nuw nsw i32 %327, 16
  %329 = or i32 %328, %308
  %330 = or i32 %329, %93
  %331 = and i32 %309, -268435456
  %332 = or i32 %330, %331
  %333 = getelementptr inbounds [2 x [2 x i32]], [2 x [2 x i32]]* %24, i64 0, i64 %297, i64 0
  store i32 %332, i32* %333, align 4, !tbaa !35
  %334 = getelementptr inbounds i8, i8 addrspace(1)* %299, i64 512
  %335 = bitcast i8 addrspace(1)* %334 to <2 x i32> addrspace(1)*
  %336 = load <2 x i32>, <2 x i32> addrspace(1)* %335, align 8, !tbaa !58
  %337 = extractelement <2 x i32> %336, i64 0
  %338 = lshr i32 %337, %87
  %339 = and i32 %338, 255
  %340 = lshr i32 %337, %88
  %341 = shl nuw nsw i32 %340, 8
  %342 = and i32 %341, 65280
  %343 = or i32 %339, %342
  %344 = extractelement <2 x i32> %336, i64 1
  %345 = lshr i32 %344, %90
  %346 = and i32 %345, 127
  %347 = tail call i32 @air.popcount.i32(i32 %346) #10
  %348 = shl i32 %347, 7
  %349 = and i32 %348, 128
  %350 = or i32 %349, %346
  %351 = lshr i32 %350, %91
  %352 = and i32 %351, 15
  %353 = lshr i32 %344, %92
  %354 = and i32 %353, 127
  %355 = tail call i32 @air.popcount.i32(i32 %354) #10
  %356 = shl i32 %355, 7
  %357 = and i32 %356, 128
  %358 = or i32 %357, %354
  %359 = lshr i32 %358, %91
  %360 = shl nuw nsw i32 %359, 4
  %361 = and i32 %360, 240
  %362 = or i32 %361, %352
  %363 = shl nuw nsw i32 %362, 16
  %364 = or i32 %363, %343
  %365 = or i32 %364, %93
  %366 = and i32 %344, -268435456
  %367 = or i32 %365, %366
  %368 = getelementptr inbounds [2 x [2 x i32]], [2 x [2 x i32]]* %24, i64 0, i64 %297, i64 1
  store i32 %367, i32* %368, align 4, !tbaa !35
  br i1 %295, label %294, label %369, !llvm.loop !59

369:                                              ; preds = %294, %281
  %370 = shl nuw i32 %283, 1
  br label %373

371:                                              ; preds = %451
  %372 = getelementptr inbounds <8 x bfloat>, <8 x bfloat> addrspace(1)* %282, i64 64
  br i1 %293, label %491, label %496

373:                                              ; preds = %451, %369
  %374 = phi i32 [ 0, %369 ], [ %452, %451 ]
  %375 = phi <64 x bfloat> [ %284, %369 ], [ %482, %451 ]
  %376 = phi <64 x bfloat> [ %285, %369 ], [ %484, %451 ]
  %377 = phi <64 x float> [ %286, %369 ], [ %486, %451 ]
  call void @llvm.lifetime.start.p0i8(i64 32, i8* nonnull %102) #9
  call void @llvm.lifetime.start.p0i8(i64 8, i8* nonnull %103) #9
  %378 = zext i32 %374 to i64
  %379 = add nuw nsw i32 %374, %370
  %380 = shl i32 %379, 4
  br label %381

381:                                              ; preds = %434, %373
  %382 = phi i32 [ 0, %373 ], [ %442, %434 ]
  %383 = zext i32 %382 to i64
  %384 = getelementptr inbounds [2 x [2 x i32]], [2 x [2 x i32]]* %23, i64 0, i64 %383, i64 %378
  %385 = load i32, i32* %384, align 4, !tbaa !35
  %386 = and i32 %385, 255
  %387 = zext i32 %386 to i64
  %388 = getelementptr inbounds [256 x i64], [256 x i64] addrspace(2)* @_ZL11kIQ2XXSGrid, i64 0, i64 %387
  %389 = bitcast i64 addrspace(2)* %388 to <2 x i32> addrspace(2)*
  %390 = load <2 x i32>, <2 x i32> addrspace(2)* %389, align 8, !tbaa !70
  %391 = lshr i32 %385, 8
  %392 = and i32 %391, 255
  %393 = zext i32 %392 to i64
  %394 = getelementptr inbounds [256 x i64], [256 x i64] addrspace(2)* @_ZL11kIQ2XXSGrid, i64 0, i64 %393
  %395 = bitcast i64 addrspace(2)* %394 to <2 x i32> addrspace(2)*
  %396 = load <2 x i32>, <2 x i32> addrspace(2)* %395, align 8, !tbaa !70
  %397 = and i32 %385, 16777216
  %398 = icmp eq i32 %397, 0
  %399 = shufflevector <2 x i32> %390, <2 x i32> %396, <2 x i32> <i32 1, i32 3>
  %400 = shufflevector <2 x i32> %390, <2 x i32> %396, <2 x i32> <i32 0, i32 2>
  %401 = select i1 %398, <2 x i32> %400, <2 x i32> %399
  %402 = extractelement <2 x i32> %401, i64 0
  %403 = extractelement <2 x i32> %401, i64 1
  %404 = lshr i32 %385, 16
  %405 = and i32 %404, 255
  br label %406

406:                                              ; preds = %406, %381
  %407 = phi i32 [ 0, %381 ], [ %432, %406 ]
  %408 = icmp ult i32 %407, 2
  %409 = select i1 %408, i32 %402, i32 %403
  %410 = bitcast i32 %409 to <4 x i8>
  %411 = shl nuw nsw i32 %407, 1
  %412 = lshr i32 %405, %411
  %413 = and i32 %411, 2
  %414 = extractelement <4 x i8> %410, i32 %413
  %415 = tail call nnan ninf nsz arcp contract afn float @air.convert.f.f32.u.i8(i8 %414) #10
  %416 = insertelement <2 x float> undef, float %415, i64 0
  %417 = or i32 %413, 1
  %418 = extractelement <4 x i8> %410, i32 %417
  %419 = tail call nnan ninf nsz arcp contract afn float @air.convert.f.f32.u.i8(i8 %418) #10
  %420 = insertelement <2 x float> %416, float %419, i64 1
  %421 = fneg fast <2 x float> %420
  %422 = and i32 %412, 1
  %423 = icmp ne i32 %422, 0
  %424 = insertelement <2 x i1> undef, i1 %423, i64 0
  %425 = and i32 %412, 2
  %426 = icmp ne i32 %425, 0
  %427 = insertelement <2 x i1> %424, i1 %426, i64 1
  %428 = select reassoc nsz arcp contract afn <2 x i1> %427, <2 x float> %421, <2 x float> %420
  %429 = tail call fast <2 x bfloat> @air.convert.f.v2bf16.f.v2f32(<2 x float> %428) #10
  %430 = zext i32 %407 to i64
  %431 = getelementptr inbounds [2 x [4 x <2 x bfloat>]], [2 x [4 x <2 x bfloat>]]* %27, i64 0, i64 %383, i64 %430
  store <2 x bfloat> %429, <2 x bfloat>* %431, align 4, !tbaa !58
  %432 = add nuw nsw i32 %407, 1
  %433 = icmp eq i32 %432, 4
  br i1 %433, label %434, label %406, !llvm.loop !72

434:                                              ; preds = %406
  %435 = shl i32 %382, 3
  %436 = add nuw nsw i32 %435, %380
  %437 = or i32 %436, %41
  %438 = zext i32 %437 to i64
  %439 = getelementptr inbounds float, float addrspace(3)* %55, i64 %438
  %440 = load float, float addrspace(3)* %439, align 4, !tbaa !66
  %441 = getelementptr inbounds [1 x [2 x float]], [1 x [2 x float]]* %28, i64 0, i64 0, i64 %383
  store float %440, float* %441, align 4, !tbaa !66
  %442 = add nuw nsw i32 %382, 1
  %443 = icmp eq i32 %442, 2
  br i1 %443, label %444, label %381, !llvm.loop !73

444:                                              ; preds = %434
  call void @llvm.lifetime.start.p0i8(i64 16, i8* nonnull %104) #9
  %445 = shl i32 %374, 5
  %446 = or i32 %445, %105
  %447 = or i32 %446, %95
  %448 = zext i32 %447 to i64
  %449 = getelementptr inbounds <8 x bfloat>, <8 x bfloat> addrspace(1)* %282, i64 %448
  %450 = load <8 x bfloat>, <8 x bfloat> addrspace(1)* %449, align 16, !tbaa !58
  store <8 x bfloat> %450, <8 x bfloat>* %29, align 16, !tbaa !58
  br label %454

451:                                              ; preds = %460
  call void @llvm.lifetime.end.p0i8(i64 16, i8* nonnull %104) #9
  call void @llvm.lifetime.end.p0i8(i64 8, i8* nonnull %103) #9
  call void @llvm.lifetime.end.p0i8(i64 32, i8* nonnull %102) #9
  %452 = add nuw nsw i32 %374, 1
  %453 = icmp eq i32 %452, 2
  br i1 %453, label %371, label %373, !llvm.loop !74

454:                                              ; preds = %460, %444
  %455 = phi i32 [ 0, %444 ], [ %468, %460 ]
  %456 = phi <64 x bfloat> [ %375, %444 ], [ %482, %460 ]
  %457 = phi <64 x bfloat> [ %376, %444 ], [ %484, %460 ]
  %458 = phi <64 x float> [ %377, %444 ], [ %486, %460 ]
  %459 = zext i32 %455 to i64
  br label %470

460:                                              ; preds = %470
  %461 = getelementptr inbounds [1 x [2 x float]], [1 x [2 x float]]* %28, i64 0, i64 0, i64 %459
  %462 = load float, float* %461, align 4, !tbaa !66
  %463 = insertelement <2 x float> poison, float %462, i64 0
  %464 = shufflevector <2 x float> %463, <2 x float> poison, <2 x i32> zeroinitializer
  %465 = getelementptr inbounds [1 x [2 x <2 x float>]], [1 x [2 x <2 x float>]]* %25, i64 0, i64 0, i64 %459
  %466 = load <2 x float>, <2 x float>* %465, align 8, !tbaa !58
  %467 = tail call fast <2 x float> @air.fma.v2f32(<2 x float> %488, <2 x float> %464, <2 x float> %466) #10
  store <2 x float> %467, <2 x float>* %465, align 8, !tbaa !58
  %468 = add nuw nsw i32 %455, 1
  %469 = icmp eq i32 %468, 2
  br i1 %469, label %451, label %454, !llvm.loop !75

470:                                              ; preds = %470, %454
  %471 = phi i32 [ 0, %454 ], [ %489, %470 ]
  %472 = phi <2 x float> [ zeroinitializer, %454 ], [ %488, %470 ]
  %473 = phi <64 x bfloat> [ %456, %454 ], [ %482, %470 ]
  %474 = phi <64 x bfloat> [ %457, %454 ], [ %484, %470 ]
  %475 = phi <64 x float> [ %458, %454 ], [ %486, %470 ]
  %476 = zext i32 %471 to i64
  %477 = getelementptr inbounds [2 x [4 x <2 x bfloat>]], [2 x [4 x <2 x bfloat>]]* %27, i64 0, i64 %459, i64 %476
  %478 = load <2 x bfloat>, <2 x bfloat>* %477, align 4, !tbaa !58
  %479 = getelementptr inbounds <2 x bfloat>, <2 x bfloat>* %106, i64 %476
  %480 = load <2 x bfloat>, <2 x bfloat>* %479, align 4, !tbaa !58
  %481 = shufflevector <2 x bfloat> %478, <2 x bfloat> poison, <64 x i32> <i32 0, i32 1, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef>
  %482 = shufflevector <64 x bfloat> %481, <64 x bfloat> %473, <64 x i32> <i32 0, i32 1, i32 66, i32 67, i32 68, i32 69, i32 70, i32 71, i32 72, i32 73, i32 74, i32 75, i32 76, i32 77, i32 78, i32 79, i32 80, i32 81, i32 82, i32 83, i32 84, i32 85, i32 86, i32 87, i32 88, i32 89, i32 90, i32 91, i32 92, i32 93, i32 94, i32 95, i32 96, i32 97, i32 98, i32 99, i32 100, i32 101, i32 102, i32 103, i32 104, i32 105, i32 106, i32 107, i32 108, i32 109, i32 110, i32 111, i32 112, i32 113, i32 114, i32 115, i32 116, i32 117, i32 118, i32 119, i32 120, i32 121, i32 122, i32 123, i32 124, i32 125, i32 126, i32 127>
  %483 = shufflevector <2 x bfloat> %480, <2 x bfloat> poison, <64 x i32> <i32 0, i32 1, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef>
  %484 = shufflevector <64 x bfloat> %483, <64 x bfloat> %474, <64 x i32> <i32 0, i32 1, i32 66, i32 67, i32 68, i32 69, i32 70, i32 71, i32 72, i32 73, i32 74, i32 75, i32 76, i32 77, i32 78, i32 79, i32 80, i32 81, i32 82, i32 83, i32 84, i32 85, i32 86, i32 87, i32 88, i32 89, i32 90, i32 91, i32 92, i32 93, i32 94, i32 95, i32 96, i32 97, i32 98, i32 99, i32 100, i32 101, i32 102, i32 103, i32 104, i32 105, i32 106, i32 107, i32 108, i32 109, i32 110, i32 111, i32 112, i32 113, i32 114, i32 115, i32 116, i32 117, i32 118, i32 119, i32 120, i32 121, i32 122, i32 123, i32 124, i32 125, i32 126, i32 127>
  %485 = shufflevector <2 x float> %472, <2 x float> poison, <64 x i32> <i32 0, i32 1, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef, i32 undef>
  %486 = shufflevector <64 x float> %485, <64 x float> %475, <64 x i32> <i32 0, i32 1, i32 66, i32 67, i32 68, i32 69, i32 70, i32 71, i32 72, i32 73, i32 74, i32 75, i32 76, i32 77, i32 78, i32 79, i32 80, i32 81, i32 82, i32 83, i32 84, i32 85, i32 86, i32 87, i32 88, i32 89, i32 90, i32 91, i32 92, i32 93, i32 94, i32 95, i32 96, i32 97, i32 98, i32 99, i32 100, i32 101, i32 102, i32 103, i32 104, i32 105, i32 106, i32 107, i32 108, i32 109, i32 110, i32 111, i32 112, i32 113, i32 114, i32 115, i32 116, i32 117, i32 118, i32 119, i32 120, i32 121, i32 122, i32 123, i32 124, i32 125, i32 126, i32 127>
  %487 = tail call fast <64 x float> @air.simdgroup_matrix_8x8_multiply_accumulate.v64f32.v64bf16.v64bf16.v64f32(<64 x bfloat> %482, <64 x bfloat> %484, <64 x float> %486) #11
  %488 = shufflevector <64 x float> %487, <64 x float> poison, <2 x i32> <i32 0, i32 1>
  %489 = add nuw nsw i32 %471, 1
  %490 = icmp eq i32 %489, 4
  br i1 %490, label %460, label %470, !llvm.loop !76

491:                                              ; preds = %371
  %492 = load i32, i32* %114, align 4, !tbaa !35
  store i32 %492, i32* %115, align 4, !tbaa !35
  %493 = load i32, i32* %116, align 4, !tbaa !35
  store i32 %493, i32* %117, align 4, !tbaa !35
  %494 = load i32, i32* %118, align 4, !tbaa !35
  store i32 %494, i32* %119, align 4, !tbaa !35
  %495 = load i32, i32* %120, align 4, !tbaa !35
  store i32 %495, i32* %121, align 4, !tbaa !35
  br label %496

496:                                              ; preds = %491, %371
  %497 = icmp eq i32 %292, 4
  br i1 %497, label %279, label %281, !llvm.loop !77

498:                                              ; preds = %197
  %499 = lshr i32 %199, 6
  %500 = zext i32 %499 to i64
  %501 = zext i32 %32 to i64
  %502 = shl nuw nsw i64 %501, 3
  %503 = zext i32 %46 to i64
  %504 = or i64 %502, %503
  %505 = zext i32 %11 to i64
  %506 = mul i64 %504, %505
  %507 = getelementptr inbounds float, float addrspace(1)* %6, i64 %506
  %508 = zext i32 %12 to i64
  %509 = getelementptr inbounds float, float addrspace(1)* %507, i64 %508
  %510 = zext i32 %50 to i64
  %511 = getelementptr inbounds float, float addrspace(1)* %509, i64 %510
  %512 = getelementptr inbounds float, float addrspace(1)* %511, i64 %66
  br label %526

513:                                              ; preds = %526
  %514 = getelementptr inbounds %"struct.metal::_atomic", %"struct.metal::_atomic" addrspace(1)* %7, i64 %500
  tail call void @air.atomic.fence(i32 1, i32 5, i32 2) #12
  tail call void @air.wg.barrier(i32 0, i32 1) #11
  %515 = icmp eq i32 %15, 0
  br i1 %515, label %516, label %519

516:                                              ; preds = %513
  %517 = getelementptr inbounds %"struct.metal::_atomic", %"struct.metal::_atomic" addrspace(1)* %514, i64 0, i32 0
  %518 = tail call i32 @air.atomic.global.add.u.i32(i32 addrspace(1)* nocapture %517, i32 1, i32 0, i32 2, i1 true) #12
  store i32 %518, i32 addrspace(3)* %20, align 4, !tbaa !35
  br label %519

519:                                              ; preds = %516, %513
  tail call void @air.wg.barrier(i32 2, i32 1) #11
  %520 = load i32, i32 addrspace(3)* %20, align 4, !tbaa !35
  %521 = add i32 %10, -1
  %522 = icmp eq i32 %520, %521
  br i1 %522, label %523, label %599

523:                                              ; preds = %519
  tail call void @air.atomic.fence(i32 1, i32 5, i32 2) #12
  %524 = getelementptr inbounds float, float addrspace(1)* %6, i64 %508
  %525 = getelementptr inbounds float, float addrspace(1)* %524, i64 %510
  br label %541

526:                                              ; preds = %526, %498
  %527 = phi i1 [ true, %498 ], [ false, %526 ]
  %528 = phi i32 [ 0, %498 ], [ 1, %526 ]
  %529 = shl nuw nsw i32 %528, 3
  %530 = zext i32 %529 to i64
  %531 = getelementptr inbounds float, float addrspace(1)* %512, i64 %530
  %532 = zext i32 %528 to i64
  %533 = getelementptr inbounds [1 x [2 x <2 x float>]], [1 x [2 x <2 x float>]]* %25, i64 0, i64 0, i64 %532
  %534 = load <2 x float>, <2 x float>* %533, align 8
  %535 = extractelement <2 x float> %534, i64 0
  tail call void @air.store.device_coherent.f32.p1f32(float %535, float addrspace(1)* nocapture noundef nonnull writeonly align 4 dereferenceable(4) %531) #13
  %536 = extractelement <2 x float> %534, i64 1
  %537 = getelementptr inbounds float, float addrspace(1)* %531, i64 %505
  tail call void @air.store.device_coherent.f32.p1f32(float %536, float addrspace(1)* nocapture noundef nonnull writeonly align 4 dereferenceable(4) %537) #13
  br i1 %527, label %526, label %513, !llvm.loop !78

538:                                              ; preds = %540
  %539 = getelementptr inbounds %"struct.metal::_atomic", %"struct.metal::_atomic" addrspace(1)* %514, i64 0, i32 0
  tail call void @air.atomic.global.store.i32(i32 addrspace(1)* nocapture %539, i32 0, i32 0, i32 2, i1 true) #12
  br label %573

540:                                              ; preds = %570
  br i1 %515, label %538, label %573

541:                                              ; preds = %570, %523
  %542 = phi i32 [ 0, %523 ], [ %571, %570 ]
  %543 = zext i32 %542 to i64
  %544 = getelementptr inbounds [1 x [2 x <2 x float>]], [1 x [2 x <2 x float>]]* %25, i64 0, i64 0, i64 %543
  %545 = load <2 x float>, <2 x float>* %544, align 8, !tbaa !58
  %546 = shl i32 %542, 3
  %547 = zext i32 %546 to i64
  %548 = getelementptr inbounds float, float addrspace(1)* %525, i64 %547
  %549 = getelementptr inbounds float, float addrspace(1)* %548, i64 %66
  br label %550

550:                                              ; preds = %565, %541
  %551 = phi i32 [ 0, %541 ], [ %568, %565 ]
  %552 = phi <2 x float> [ zeroinitializer, %541 ], [ %567, %565 ]
  %553 = icmp eq i32 %551, %32
  br i1 %553, label %565, label %554

554:                                              ; preds = %550
  %555 = zext i32 %551 to i64
  %556 = shl nuw nsw i64 %555, 3
  %557 = or i64 %556, %503
  %558 = mul i64 %557, %505
  %559 = getelementptr inbounds float, float addrspace(1)* %549, i64 %558
  %560 = tail call fast float @air.load.device_coherent.f32.p1f32(float addrspace(1)* nocapture noundef nonnull readonly align 4 dereferenceable(4) %559) #14
  %561 = insertelement <2 x float> undef, float %560, i64 0
  %562 = getelementptr inbounds float, float addrspace(1)* %559, i64 %505
  %563 = tail call fast float @air.load.device_coherent.f32.p1f32(float addrspace(1)* nocapture noundef nonnull readonly align 4 dereferenceable(4) %562) #14
  %564 = insertelement <2 x float> %561, float %563, i64 1
  br label %565

565:                                              ; preds = %554, %550
  %566 = phi nnan ninf nsz arcp contract afn <2 x float> [ %564, %554 ], [ %545, %550 ]
  %567 = fadd nnan ninf nsz arcp contract afn <2 x float> %552, %566
  %568 = add nuw i32 %551, 1
  %569 = icmp eq i32 %568, %10
  br i1 %569, label %570, label %550, !llvm.loop !79

570:                                              ; preds = %565
  store <2 x float> %567, <2 x float>* %544, align 8, !tbaa !58
  %571 = add nuw nsw i32 %542, 1
  %572 = icmp eq i32 %571, 2
  br i1 %572, label %540, label %541, !llvm.loop !80

573:                                              ; preds = %540, %538, %200
  %574 = phi i64 [ %201, %200 ], [ %505, %538 ], [ %505, %540 ]
  %575 = add i32 %199, %41
  %576 = zext i32 %46 to i64
  %577 = mul nuw nsw i64 %574, %576
  %578 = or i32 %46, 1
  %579 = zext i32 %578 to i64
  %580 = mul nuw nsw i64 %574, %579
  br label %581

581:                                              ; preds = %581, %573
  %582 = phi i32 [ 0, %573 ], [ %597, %581 ]
  %583 = shl nuw nsw i32 %582, 3
  %584 = add i32 %575, %583
  %585 = zext i32 %584 to i64
  %586 = zext i32 %582 to i64
  %587 = getelementptr inbounds [1 x [2 x <2 x float>]], [1 x [2 x <2 x float>]]* %25, i64 0, i64 0, i64 %586
  %588 = load <2 x float>, <2 x float>* %587, align 8, !tbaa !58
  %589 = add nuw nsw i64 %577, %585
  %590 = extractelement <2 x float> %588, i64 0
  %591 = fptrunc float %590 to bfloat
  %592 = getelementptr inbounds bfloat, bfloat addrspace(1)* %5, i64 %589
  store bfloat %591, bfloat addrspace(1)* %592, align 2, !tbaa !81
  %593 = add nuw nsw i64 %580, %585
  %594 = extractelement <2 x float> %588, i64 1
  %595 = fptrunc float %594 to bfloat
  %596 = getelementptr inbounds bfloat, bfloat addrspace(1)* %5, i64 %593
  store bfloat %595, bfloat addrspace(1)* %596, align 2, !tbaa !81
  %597 = add nuw nsw i32 %582, 1
  %598 = icmp eq i32 %597, 2
  br i1 %598, label %599, label %581, !llvm.loop !83

599:                                              ; preds = %581, %519
  call void @llvm.lifetime.end.p0i8(i64 16, i8* nonnull %83) #9
  call void @llvm.lifetime.end.p0i8(i64 16, i8* nonnull %79) #9
  call void @llvm.lifetime.end.p0i8(i64 16, i8* nonnull %78) #9
  call void @llvm.lifetime.end.p0i8(i64 16, i8* nonnull %56) #9
  ret void
}

; Function Attrs: argmemonly nocallback nofree nosync nounwind willreturn
declare void @llvm.lifetime.end.p0i8(i64 immarg, i8* nocapture) #2

; Function Attrs: argmemonly mustprogress nofree nosync nounwind readonly willreturn
declare float @air.load.device_coherent.f32.p1f32(float addrspace(1)* nocapture noundef readonly) local_unnamed_addr #3

; Function Attrs: mustprogress nounwind willreturn
declare void @air.atomic.global.store.i32(i32 addrspace(1)* nocapture, i32, i32, i32, i1) local_unnamed_addr #4

; Function Attrs: argmemonly mustprogress nofree nosync nounwind willreturn
declare void @air.store.device_coherent.f32.p1f32(float, float addrspace(1)* nocapture noundef writeonly) local_unnamed_addr #5

; Function Attrs: mustprogress nounwind willreturn
declare void @air.atomic.fence(i32, i32, i32) local_unnamed_addr #4

; Function Attrs: convergent mustprogress nounwind willreturn
declare void @air.wg.barrier(i32, i32) local_unnamed_addr #6

; Function Attrs: mustprogress nounwind willreturn
declare i32 @air.atomic.global.add.u.i32(i32 addrspace(1)* nocapture, i32, i32, i32, i1) local_unnamed_addr #4

; Function Attrs: convergent mustprogress nounwind willreturn
declare <64 x float> @air.simdgroup_matrix_8x8_multiply_accumulate.v64f32.v64bf16.v64bf16.v64f32(<64 x bfloat>, <64 x bfloat>, <64 x float>) local_unnamed_addr #6

; Function Attrs: mustprogress nofree nosync nounwind readnone willreturn
declare <2 x float> @air.fma.v2f32(<2 x float>, <2 x float>, <2 x float>) local_unnamed_addr #7

; Function Attrs: argmemonly nocallback nofree nosync nounwind willreturn
declare void @llvm.lifetime.start.p0i8(i64 immarg, i8* nocapture) #2

; Function Attrs: mustprogress nofree nosync nounwind readnone willreturn
declare <2 x bfloat> @air.convert.f.v2bf16.f.v2f32(<2 x float>) local_unnamed_addr #7

; Function Attrs: mustprogress nofree nosync nounwind readnone willreturn
declare float @air.convert.f.f32.u.i8(i8) local_unnamed_addr #7

; Function Attrs: mustprogress nofree nosync nounwind readnone willreturn
declare i32 @air.popcount.i32(i32) local_unnamed_addr #7

; Function Attrs: mustprogress nofree nosync nounwind readnone willreturn
declare float @air.convert.f.f32.u.i32(i32) local_unnamed_addr #7

; Function Attrs: convergent mustprogress nounwind willreturn
declare void @air.simdgroup.barrier(i32, i32) local_unnamed_addr #6

attributes #0 = { convergent mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { convergent inlinehint nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="2048" "no-builtins" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" }
attributes #2 = { argmemonly nocallback nofree nosync nounwind willreturn }
attributes #3 = { argmemonly mustprogress nofree nosync nounwind readonly willreturn }
attributes #4 = { mustprogress nounwind willreturn }
attributes #5 = { argmemonly mustprogress nofree nosync nounwind willreturn }
attributes #6 = { convergent mustprogress nounwind willreturn }
attributes #7 = { mustprogress nofree nosync nounwind readnone willreturn }
attributes #8 = { convergent nobuiltin "no-builtins" }
attributes #9 = { nounwind }
attributes #10 = { nounwind readnone willreturn }
attributes #11 = { convergent nounwind willreturn }
attributes #12 = { nounwind willreturn }
attributes #13 = { argmemonly nofree nosync nounwind willreturn }
attributes #14 = { argmemonly nofree nosync nounwind readonly willreturn }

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
!15 = !{void (bfloat addrspace(1)*, float addrspace(1)*, i8 addrspace(1)*, i8 addrspace(1)*, i8 addrspace(1)*, bfloat addrspace(1)*, float addrspace(1)*, %"struct.metal::_atomic" addrspace(1)*, bfloat addrspace(1)*, %struct.GgufColumnParams addrspace(2)*, <2 x i32>, i32, i32, i32)* @gguf_decode_sg_iq2xxs_l1_a, !16, !17}
!16 = !{}
!17 = !{!18, !19, !20, !21, !22, !23, !24, !25, !27, !28, !30, !31, !32, !33}
!18 = !{i32 0, !"air.buffer", !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 1, !"air.arg_type_size", i32 2, !"air.arg_type_align_size", i32 2, !"air.arg_type_name", !"bfloat", !"air.arg_name", !"table"}
!19 = !{i32 1, !"air.buffer", !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 1, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"sums"}
!20 = !{i32 2, !"air.buffer", !"air.location_index", i32 2, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.arg_type_size", i32 1, !"air.arg_type_align_size", i32 1, !"air.arg_type_name", !"uchar", !"air.arg_name", !"w0"}
!21 = !{i32 3, !"air.buffer", !"air.location_index", i32 3, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.arg_type_size", i32 1, !"air.arg_type_align_size", i32 1, !"air.arg_type_name", !"uchar", !"air.arg_name", !"w1"}
!22 = !{i32 4, !"air.buffer", !"air.location_index", i32 4, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.arg_type_size", i32 1, !"air.arg_type_align_size", i32 1, !"air.arg_type_name", !"uchar", !"air.arg_name", !"meta"}
!23 = !{i32 5, !"air.buffer", !"air.location_index", i32 5, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.arg_type_size", i32 2, !"air.arg_type_align_size", i32 2, !"air.arg_type_name", !"bfloat", !"air.arg_name", !"out"}
!24 = !{i32 6, !"air.buffer", !"air.location_index", i32 6, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"float", !"air.arg_name", !"partials"}
!25 = !{i32 7, !"air.buffer", !"air.location_index", i32 7, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.struct_type_info", !26, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"metal::_atomic", !"air.arg_name", !"counters"}
!26 = !{i32 0, i32 4, i32 0, !"uint", !"__s"}
!27 = !{i32 8, !"air.buffer", !"air.location_index", i32 8, i32 1, !"air.read", !"air.address_space", i32 1, !"air.arg_type_size", i32 2, !"air.arg_type_align_size", i32 2, !"air.arg_type_name", !"bfloat", !"air.arg_name", !"aux"}
!28 = !{i32 9, !"air.buffer", !"air.buffer_size", i32 20, !"air.location_index", i32 9, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !29, !"air.arg_type_size", i32 20, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"GgufDecodeParams", !"air.arg_name", !"p"}
!29 = !{i32 0, i32 4, i32 0, !"uint", !"input_size", i32 4, i32 4, i32 0, !"uint", !"splits", i32 8, i32 4, i32 0, !"uint", !"out_stride", i32 12, i32 4, i32 0, !"uint", !"out_offset", i32 16, i32 4, i32 0, !"uint", !"spread"}
!30 = !{i32 10, !"air.threadgroup_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"tg"}
!31 = !{i32 11, !"air.thread_index_in_threadgroup", !"air.arg_type_name", !"uint", !"air.arg_name", !"tid"}
!32 = !{i32 12, !"air.simdgroup_index_in_threadgroup", !"air.arg_type_name", !"uint", !"air.arg_name", !"sg"}
!33 = !{i32 13, !"air.thread_index_in_simdgroup", !"air.arg_type_name", !"uint", !"air.arg_name", !"lane"}
!34 = !{i64 0, i64 4, !35, i64 4, i64 4, !35, i64 8, i64 4, !35, i64 12, i64 4, !35, i64 16, i64 4, !35}
!35 = !{!36, !36, i64 0}
!36 = !{!"int", !37, i64 0}
!37 = !{!"omnipotent char", !38, i64 0}
!38 = !{!"Simple C++ TBAA"}
!39 = !{!40}
!40 = distinct !{!40, !41, !"air-alias-scope-arg(9)"}
!41 = distinct !{!41, !"air-alias-scopes(gguf_decode_sg_iq2xxs_l1_a)"}
!42 = !{!43, !44, !45, !46, !47, !48, !49, !50, !51}
!43 = distinct !{!43, !41, !"air-alias-scope-arg(0)"}
!44 = distinct !{!44, !41, !"air-alias-scope-arg(1)"}
!45 = distinct !{!45, !41, !"air-alias-scope-arg(2)"}
!46 = distinct !{!46, !41, !"air-alias-scope-arg(3)"}
!47 = distinct !{!47, !41, !"air-alias-scope-arg(4)"}
!48 = distinct !{!48, !41, !"air-alias-scope-arg(5)"}
!49 = distinct !{!49, !41, !"air-alias-scope-arg(6)"}
!50 = distinct !{!50, !41, !"air-alias-scope-arg(7)"}
!51 = distinct !{!51, !41, !"air-alias-scope-arg(8)"}
!52 = !{i64 0, i64 4, !35, i64 4, i64 4, !35, i64 8, i64 4, !35, i64 12, i64 4, !35}
!53 = !{i64 0, i64 4, !35, i64 4, i64 4, !35, i64 8, i64 4, !35}
!54 = !{i64 0, i64 4, !35, i64 4, i64 4, !35}
!55 = !{i64 0, i64 4, !35}
!56 = !{!57, !57, i64 0}
!57 = !{!"any pointer", !37, i64 0}
!58 = !{!37, !37, i64 0}
!59 = distinct !{!59, !60, !61}
!60 = !{!"llvm.loop.mustprogress"}
!61 = !{!"llvm.loop.unroll.enable"}
!62 = !{!63, !63, i64 0}
!63 = !{!"short", !37, i64 0}
!64 = !{i64 0, i64 2, !62, i64 4, i64 4, !35}
!65 = distinct !{!65, !60, !61}
!66 = !{!67, !67, i64 0}
!67 = !{!"float", !37, i64 0}
!68 = distinct !{!68, !60, !61}
!69 = distinct !{!69, !60}
!70 = !{!71, !71, i64 0}
!71 = !{!"long", !37, i64 0}
!72 = distinct !{!72, !60, !61}
!73 = distinct !{!73, !60, !61}
!74 = distinct !{!74, !60, !61}
!75 = distinct !{!75, !60, !61}
!76 = distinct !{!76, !60, !61}
!77 = distinct !{!77, !60, !61}
!78 = distinct !{!78, !60, !61}
!79 = distinct !{!79, !60}
!80 = distinct !{!80, !60, !61}
!81 = !{!82, !82, i64 0}
!82 = !{!"bfloat", !37, i64 0}
!83 = distinct !{!83, !60, !61}
