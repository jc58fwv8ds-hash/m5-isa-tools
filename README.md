# m5-isa-tools — Apple M5 GPU (AGX3 / "G17") 機械語解析ツールチェーン

Apple M5 搭載 Mac（GPU は g17g、10コア、Metal 4、macOS 27.2 / Metal Toolchain 27.2）上で、GPU の機械語（AGX3 命令セット）を
解読・計測するために作った道具一式と、その実験記録です。外部レビューで「ツールチェーンが非公開のため再現性が低い」との
指摘を受けたことに対応して公開しています（2026-12-08）。

対象の調査自体は llama.cpp（Metal バックエンド）の量子化重み行列積（IQ2_XXS など）の高速化が出発点で、そこから
GPU 命令セットの解読・計測基盤の整備に広がっています。

## 0. このリポジトリで分かること／できること

- Apple の GPU コンパイラ（`GPUCompiler.framework` 内の libLLVM）に同梱された AGX3 逆アセンブラを、実行時にロードして
  機械語を命令単位（番号・長さ・オペランド）に分解する方法（`agxdis/`）。
- 命令番号ごとの意味を、差分実験（1点だけ変えた変種のペア）で確定させていく自動ループ（`loop/` の isaloop）。
- Metal の `MTLBinaryArchive` から GPU の機械語本体・レジスタ数・スタック使用量を取り出す方法（`harvest*.m`, `agxdump.py`）。
- 実際の本番パイプライン（llama.cpp ベースの推論エンジン）と splash ベンチマークから採取した機械語のアーカイブ、
  その解読結果（`prod/`）。
- ランタイム層（ディスパッチ・同期・Core ML 配置・自前エンジンのフック）の計測道具（`runtime/`）。
- 行列ユニット（Neural Accelerator／`matmul2d`）の速度測定（`bench/`）と、見つけて直した本番側の無駄（README 内の
  「10. 命令単位の解読」）。

調査結果の報告書本体は別リポジトリにあります：
**https://github.com/jc58fwv8ds-hash/factory-reports** の `m5-isa/` 配下。
ここ（`m5-isa-tools`）はその報告書を再現・検証するための道具と生データです。

## 1. ディレクトリ一覧

| ディレクトリ／ファイル | 内容 |
|---|---|
| `agxdis/` | libLLVM の AGX3 逆アセンブラを使う C 道具（`agxmc.c` ほか）と、候補生成・解読の Python 道具。詳細は `agxdis/README.md` |
| `agxdump.py` | `MTLBinaryArchive` から機械語本体・レジスタ数・スタックサイズを取り出す |
| `harvest.m` / `harvest2.m` | Metal ソース／metallib から計算パイプラインを作り `MTLBinaryArchive` に書き出す（Objective-C、`clang -framework Metal` 等でビルド） |
| `meta_fb.py` | `__GPU_METADATA` の FlatBuffers 構造を読む |
| `opcodes_g17.py` / `opcodes_g17.json` | 命令番号ごとの意味の対応表と、それを生成する道具。`status` が `confirmed` のものは複数の独立した実験で確認済み |
| `decoder/` | 解読器側で出現する命令番号の分類（本番専用／コンパイラが出す／解読器のみ）と、その道具 |
| `probes/` | 個々の差分実験の記録（`record.json` / `record.md` / `kernels.metal` / `repro.sh`）。257 件 |
| `loop/` | 自動差分実験ループ isaloop（`isaloop.py`, `seed*.py`, 作業キュー `queue.json`, 確定項目 `confirmed.json`） |
| `review/` | 文法スイープ・網羅性チェックなどのレビュー側ツール（`gram*.py`, `mmsweep.py`, `rv*.py`） |
| `sweep/` | ggml の全カーネル・OS 同梱ライブラリを掃引して命令番号を分類する道具と結果 |
| `bench/` | 行列ユニット・通常演算器の並走、int8 速度などの微小ベンチマーク |
| `calib/` | 読み方の正しさを確かめるための、正解が分かっているカーネルと検証スクリプト |
| `micro/` | さらに小さい単位の機械語差分の観察道具 |
| `bins/` | 解読器のテスト用に使う機械語の生データ（`.bin`/`.text`/`.code`/`.desc`） |
| `prod/` | 本番パイプライン（appllama／llama.cpp ベース）が実際にコンパイルした機械語の全量アーカイブと解読結果、被覆率（`INVENTORY.md`） |
| `runtime/` | ランタイム層の計測道具 rtloop（`DESIGN.md`, `rtbench.m`, `statebench.cpp`, `rtloop.py`, Core ML 配置計測 `coreml/`）と実測記録 `records/` |
| `thirdparty/splash-1.7.0/` | splash（Apache License 2.0）の metallib から切り出した AIR と機械語。ライセンス本文・注意書き・作り方は同フォルダの README 参照 |
| `supervision/progress-m5.md` | 調査全体の進捗ログ（日付つき） |
| `PROGRESS.md` | isaloop が自動更新する完了条件の台帳 |
| `opcodes_g17.json` と `probes/` の命令番号 | 番号そのものは Apple の GPU ISA の仕様（事実）であり、意味の記述は私たち自身の実験結果です |

AIR/metallib の生データ（`fa.air`, `mul_mm.air`, `mul_mm.metallib`, `mul_mv_mma.air`, `mul_mv_mma.metallib`, `add.bin`, `add.gpu`）
は、本文中の命令差分の比較に使った実データです。

## 2. 再現手順

### 2.1 agxdis（命令単位の解読）

前提：Apple Silicon Mac、`GPUCompiler.framework` を含む macOS（M5 で確認、他の世代は未確認）。

```sh
cd agxdis
cc -o agxdis agxdis.c
cc -o agxmc agxmc.c
# 機械語（__TEXT,__text の生バイト、harvest / agxdump.py --text で取り出したもの）を渡す
./agxdis file.text
./agxmc  file.text        # 命令番号・長さ・オペランドに分解
```

`names.c` / `desc.c` / `tgt.c` / `stride.c` は、libLLVM 内部の命令記述表そのものを読み出す道具です。
その**出力**（命令記述表・命令名の文字列など）はこのリポジトリには含めていません（3章参照）。ビルドと実行は
可能ですが、出力を再配布しないでください。

### 2.2 harvest → agxdump（機械語の取り出し）

```sh
clang -framework Metal -framework Foundation -o harvest harvest.m
./harvest kernel.metal out.bin     # MTLBinaryArchive に書き出す（引数の形は harvest.m 冒頭のコメント参照）
python3 agxdump.py --text out.bin > out.text
```

### 2.3 isaloop（自動差分実験ループ）

```sh
cd loop
python3 isaloop.py seed            # キューを作る（seed.py のテンプレート参照）
python3 isaloop.py run -n 10       # 10件実行し、probes/<日付>-<連番>/ に記録
python3 isaloop.py ledger          # PROGRESS.md を更新
```

GPU を使う重い処理（llama-server 等）が同時に動いている間は譲る安全策が入っています（`isaloop.py` 冒頭のコメント参照）。

### 2.4 rtloop（ランタイム層計測）

```sh
cd runtime
clang -framework Metal -framework Foundation -o rtbench rtbench.m
./rtbench verify                   # 入口の検証：同じ微小カーネルを2回、時間差5%以内
python3 rtloop.py
```

詳細は `runtime/DESIGN.md`。

## 3. 公開していないもの（理由つき）

Apple の GPU コンパイラ（libLLVM）に内蔵された、Apple 由来の命令記述表・命令名・文字列、またそれを実行して得た
「機械語 → 命令番号」の全数掃引結果は、このリポジトリに**含めていません**。再配布可能かが不明確なためです。

| 除外したもの | 理由 |
|---|---|
| `agxdis/apple-derived/`（`agx3_opcodes.tsv`, `agx3_desc.tsv`, `libLLVM_strings.txt` 等） | libLLVM から直接取り出した命令記述表・文字列 |
| `agxdis/map/`, `agxdis/neigh/` | 上記の逆アセンブラを実行して得た「機械語→命令番号」の全数掃引結果（`map/` も `neigh/` も同種の掃引出力） |
| `agxdis/{agxdis,agxmc,desc,names,names2,stride,tgt}` などのコンパイル済み実行ファイル | ソース（`.c`）だけを公開し、実行ファイルは各自の環境でビルドする方針。ソースは公開済み |
| `calib/harvest_all`, `loop/harvest_all`, `micro/h`, `runtime/{evane,rtbench,statebench,coreml/cmlplan}`, `sweep/libsweep`, `prod/cur/harvest_fc` | 同上（コンパイル済みバイナリ。対応するソースは公開済み） |
| `loop/heartbeat.txt`, `loop/launchd.out`, `loop/loop.log` | 実行中の状態ログ（内容に意味がなく、更新され続けるだけ） |
| `runtime/venv/` | Python 仮想環境（インストール済みパッケージ。再現には `pip install` が必要で、リポジトリに含める対象ではない） |
| `runtime/src/` | 計測対象にした推論エンジン（llama.cpp ベースのフォーク、約340MB）。ISA 解析の道具そのものではなく別プロジェクトのため、今回は対象外とした（持ち主の判断。公開希望があれば別途） |
| `runtime/coreml/models/` | `build_models.py` で再生成できる Core ML テストモデル（約158MB の生成物） |
| `supervision/work/` | 調査過程の使い捨てスクリプト（約3000ファイル）。実験記録としての価値よりノイズが大きいため対象外とした（持ち主の判断） |
| `supervision/report-m5-*.md` | 報告書本体は `factory-reports` リポジトリ側にあるため、重複を避けて除外 |
| libLLVM 本体 | Apple のシステムフレームワークであり、どちら側にも含めていない |

`PROGRESS.md` の「①b 解読器側」の行は `agxdis/map/`（非公開）に基づく集計です。集計結果の数値は公開していますが、
元データの全数掃引結果は非公開のままです。

### splash について

`thirdparty/splash-1.7.0/` は Apache License 2.0 で配布されている splash の `splash.metallib` から、AIR の抜き出しと
機械語の抽出のみを行った派生物です（内容は変えていません）。ライセンス本文・注意書き・作り方は同フォルダの README を
参照してください。

## 4. 主な知見（解析ノート）

以下は調査中に得られた知見のアーカイブです（2026-11-29〜の記録を元に整理）。

### 4.1 M5 の機械語は既存のツールで表示できない

- `xcrun metal-objdump -d --arch-name=agx3`（agx2・agx1 も）は `no instruction printer for target` で止まる。
- M1 世代向けの Asahi `applegpu` で解くと、ほとんどが `<disassembly failed>` になる（命令形式が異なる）。

**確かめ方**：`harvest` で作ったアーカイブから GPU 部分を取り出し（`agxdump.py --text`）、上の2つに渡す。

### 4.2 アーカイブの中身

1. アーカイブは fat Mach-O（`0xcbfebabe`）で、AIR と Apple GPU（cputype `0x01000013`）の2つの部分を持つ。
2. GPU 部分の `__TEXT,__compute` は、パイプラインごとにもう1つの Mach-O になっている。
3. その中の `__TEXT,__text` が機械語の本体。ほかに `__GPU_METADATA`、`__GPU_STATS_MD`、`__GPU_LD_MD`（関数名）がある。
4. 本体の先頭には 2バイトの `0x0006` が詰め物として並び、終わりは `0e00 0000`。

レジスタ数とスタックサイズの読み方（`__GPU_METADATA` 内の `01 03 01 01` の直後）は `calib/check.sh` と
`calib/regs.metal` / `calib/tensor.metal` で確認できます（詳細は旧版 README の記述を参照：本節末尾に統合）。

### 4.3 命令単位の解読で分かったこと（2026-11-30〜）

- 行列ユニット（MXU）の1命令は 16×16×16 のタイルを処理する。半精度・bf16 は 5698（最初の段）と 5697（積算）、
  int8 は 11189 と 11188。
- M=8 の行列演算は、M=16 と機械語が完全に同じになる（タイルが M16 単位のため同じ時間がかかる）。
- 左オペランド（device）と右オペランド（threadgroup）の読み込みは専用命令（13547・13226、int8 は 13529・13202）。
- f32 の左オペランドでは行列ユニットの命令が現れない（2864・2866 の並びになる）――ただし matmul2d の `relaxed_precision`
  フラグが立っている場合はこの限りではない。その場合は専用命令5691（16x16x16、f32左オペランド）が出る。2026-12-12、
  rem5（llama.cpp フォーク、Qwen4-35B-A3B）の実際のプリフィル実行で確認：支配的な行列積カーネル
  `kernel_mul_mm_q8_0_f32` はこちら側（5691）で動いており、2864には落ちていない。4.6 参照。
- simdgroup_barrier は命令にならない。threadgroup_barrier は1命令（466）。
- デバイスのアトミック演算は、加算・最小・最大・交換・論理演算がすべて同じ命令（10914）。
- f32 の除算は「逆数（3680）× 乗算」、exp は「乗算 + exp2（1294）」、log は「log2（2592）× 定数」に展開される。

**機械語から見つけて直した無駄（2026-11-30）**：本番の少数行カーネル（t32mm・sg16系）で、行列演算の受け皿
（cooperative tensor）をKループの外まで持ち越すとスタックに置かれ、行列ユニット命令の直後にスタック書き込み（615）が
毎段16回並んでいた（16行で48回、32行で96回、64行で192回）。段ごとに「積算なし」で受け皿を使い捨てにし float 配列で
足し込む形に直したところ、本番の読み込みが16/32/64トークンで−10/−18/−13%速くなった（精度は元の経路と同等以上）。

### 4.4 範囲①の本番層（`prod/`）

ggml-metal の `APPLLAMA_DUMP_PIPELINES=<dir>` で、本番の9件通しがコンパイルした151本のパイプラインを書き出し、
全81,417命令を読めない箇所0で分解した。母数は現れる命令番号315種。被覆率は `prod/INVENTORY.md` と `PROGRESS.md` 参照。

### 4.5 isaloop（自動差分実験ループ、2026-11-30〜）

差分実験を自動で回し続けて記録を溜める仕組み。ループが行うのは観測と記録までで、解釈はしない。

- `loop/seed.py`：作業キューの型紙。1件の実験は台帳の1項目に対応し、基準のカーネルと1点だけ違う変種で構成する。
- `loop/isaloop.py seed | run [-n N] | ledger`：コンパイル→機械語/レジスタ/スタック/メタデータ語の抽出→基準との
  16ビット語単位の差分→`probes/<日付>-<連番>/` への記録→台帳更新、の順で実行する。
- 安全策：このフォルダ内にしか書き込まない。重い計測（llama-server等）が動いている間は譲る。ディスク空き
  25GB割るか記録が2GBを超えたら停止。アーカイブ（.bin）は残さない。
- 台帳の状態：ループは「観測済み」までしか付けない。「確定」は `loop/confirmed.json` にレビュー側が書いた項目のみ。

### 4.6 rem5 プリフィルでの NA 発火確認（2026-12-12）

llama.cpp フォーク rem5（Qwen4-35B-A3B、Q4_K_M 主体、`attn_qkv_gate`/`token_embd`/`output` は q8_0）の実際のプリフィルで、
`REM5_DUMP_PIPELINES` で深さ3,584トークンの1チャンク（n_ubatch=512）がコンパイルした76パイプラインを回収し、本リポジトリの
`agxdis/agxmc` + `opcodes_g17.json` で逆アセンブルした（手順は2.2・2.3と同じ）。

- 時間シェアが最大のカーネル `kernel_mul_mm_q8_0_f32`（プリフィル全体の20〜33%、深さにより変動）は命令5691
  （4.3の通り、relaxed_precision 限定の f32左オペランド MXU）で発火。フォールバック（2864/2866）は確認できなかった。
  `kernel_mul_mm_bf16_f32` も同じ5691で発火。
- MoE の行列積（`kernel_mul_mm_id_q4_K_f32`等）は通常の5697（fp16/bf16）で発火。Flash Attention の主経路
  `kernel_flash_attn_ext_tensor_f16` も5697で発火（simdgroup版 `kernel_flash_attn_ext_blk` は本チャンクではコンパイル
  されるが時間シェアからは実行確認できず）。
- int8 のMXU（11188/11189）は、調べた76カーネルのどれにも現れなかった。
- `kernel_mul_mm_q8_0_f32` の実形状（M=12288,K=2048,N=512）単体を `rem5-mmcheck`（rem5リポジトリ既存ツール）で測ると
  11.60 TFLOPS。本リポジトリの `bench/mmu.m`（素のMXU天井測定、Objective-C+Metal、clangで直接コンパイル可）で同機を
  再測定した天井は16.5 TFLOPS（4.4の第三者参照値15.4 TFLOPSとほぼ一致）――効率70.3%。`bench/mmi.m`（int8天井）の
  再測定は29.3 TOPS（第三者参照値18.6より高い。条件差は未調査）。
- 詳細は rem5リポジトリ側の報告書（~/rem5-prefill-breakdown-report-20261212.md）参照。この節は公開境界を守って
  要点のみ：Apple固有の内部名・文字列の引用はなく、すべて本リポジトリのツールでのブラックボックス実測。

### 4.7 rem5 デコード／MTP検証での NA 不発火を確認（2026-12-14）

4.6 はプリフィル（大きいN）側の NA 発火確認だったが、デコード・投機デコード検証（小さいN、本番は N=2）側は「実行されたか未確認」のまま残っていた（4.6 の `kernel_flash_attn_ext_blk` の注記）。rem5 の MTP（ドラフト長1、本番既定）を実際に動かし、`REM5_DUMP_PIPELINES` で97パイプラインを回収、本リポジトリの `agxdis/agxmc` + `opcodes_g17.json` で逆アセンブルして確認した（手順は4.6と同じ）。

- **対照実験(妥当性の確認)**：同じ回収物に含まれていたプリフィル側カーネル `kernel_mul_mm_q8_0_f32`（命令5691×64）・`kernel_flash_attn_ext_tensor_f16`（命令5697×16）は、4.6と完全に同じ命令数で発火を確認した——本ツールチェーンの再現性の裏付け。
- **デコード・検証側(N≤16)は、調べた範囲全てでMXU命令(5691/5697/5698/11188/11189)が一つも現れなかった**：
  - `kernel_flash_attn_ext_vec_f16_...nsg=1`（4.6で発火未確認だった simdgroup版 FA。今回 N=2 で実際に発火することを確認——MXU命令は無し）
  - `kernel_mul_mv_mma_q8_0_f32_...`（名前から MXU 対応を想起させるが、逆アセンブルした3形状いずれも整数加算・f16/f32加算・アドレス計算のみで、MXU命令は無し。"mma" はハードウェア行列ユニットではなく別の意味の命名と判断する）
  - `kernel_mul_mv_ext_{f32,bf16,q5_K}_f32_r1_2`（小バッチ専用の拡張mat-vec経路、いずれもMXU命令なし）
- **結論**：本番構成（MTPドラフト長1、N=2での検証）を含め、デコード側は調べた7種のカーネル全てがMXU(Neural Accelerator)不使用。4.6のプリフィル側確認と合わせ、**rem5/Qwen4では「プリフィルはNA使用・デコードはNA不使用」という二層構造であることを命令レベルで確定**した。デコード側の高速化はNAの使い方を変えても届かない層であり、帯域・カーネル選択・検証バッチの効率化が本命であることの裏付けになる。
- 詳細・測定手順は rem5リポジトリ側の報告書（~/rem5-isa-dig-report-20261214.md §3.10/§3.8）参照。この節も公開境界を守って要点のみ：Apple固有の内部名・文字列の引用はなく、すべて本リポジトリのツールでのブラックボックス実測(カーネル名はllama.cpp/ggml自身の公開ソースの命名)。

### 4.8 rem5 の既存NA対応検証カーネル(kernel_appl_sg16/sx16)の実在確認と、閾値のズレ（2026-12-14）

4.7で「デコード・検証側はNA不使用」と確認したが、rem5のソース自体には**9〜64トークンの検証バッチ向けにNAを使うカーネル(`kernel_appl_sg16`/`kernel_appl_sx16`)が既に実装されている**（既定では本番のN=2がこの下限(9)を下回るため使われないだけ）。この既存カーネルを逆アセンブルで確認し、あわせて閾値9自体の妥当性を実測した。

- **NA使用の確認**：`REM5_MM16_MIN=1`で強制的にN=2でも発火させ、`kernel_appl_sx16_q8_0_4_r1`を回収・逆アセンブルしたところ、**命令5697×4・5698×4(MXU)を含むことを確認**。名前通り本当にNeural Acceleratorを使うカーネルであることが裏付けられた。
- **閾値9の実機再検証**：`llama-batched-bench`で実N=9/16/32の検証バッチ相当を作り、このカーネルの有効(既定)/無効を比較した。

  | N | 有効(既定) | 無効 | 差 |
  |---:|---:|---:|---:|
  | 9 | 96.8 ms/round | 90.0 ms/round | 有効が7.5%遅い |
  | 16 | 4.053 s/32step | 4.009 s/32step | ほぼ同じ |
  | 32 | 7.531 s/32step | 8.209 s/32step | 有効が8.9%速い |

  **rem5のq8_0・この形状(attn_qkv_gate、K=2048,M=12288)では、実際の損益分岐点はN=16〜32の間であり、既定の閾値9ではまだ負ける。** コード中のコメントから、この閾値は別の重み型(iq2_xxs)向けに調整されたものとみられ、q8_0には早すぎる設定になっている。
- 本番(`-np 1`、N=2固定)では閾値がどちらに転んでも実害がない(N=2はどちらにしても閾値9を下回る)ため、rem5側では閾値そのものの変更は見送った(事実の記録のみ)。詳細は rem5リポジトリ側の報告書（~/rem5-isa-dig-report-20261214.md §6.1）参照。公開境界：Apple固有の内部名・文字列の引用なし。

### 4.9 N=2のデコード/MTP検証にNAが効かないのは設計の見落としではなく、タイルサイズの物理制約と確認（2026-12-15）

4.7〜4.8で「デコード・検証(N=2)はNA不使用、既存のNA対応カーネルの閾値もN=2には届かない」ことまでは確認していたが、今回は一歩進めて「N=2専用に新しく機械語を書けば、この制約を回避できないか」を検討した。**結論：回避できない。これは調査不足ではなく、命令フォーマットそのものの制約。**

- **命令単位での根拠**：M=8の行列演算はM=16と機械語が完全に同じになる(タイル単位がM16のため、同じ命令・同じ時間がかかる)。NAの行列演算命令は固定16×16×16タイル単位で発行され、「16行のうち2行だけ処理する」という指示を命令フォーマット自体が表現できない。rem5側の`appl_mm16`ディスパッチ自体も`NR = N<=16 ? 1 : N<=32 ? 2 : 4`(16幅のタイル1回がN=1〜16のどれでも同じ)という形でこれを前提にしている。
- **実測での裏付け**：§4.8の実測(`REM5_MM16_MIN=1`でN=2を強制)では33.79 tok/sと、既定(NA不使用、41.4〜42.23 tok/s)より明確に遅かった——2行分の有効な仕事のために16幅タイルの固定コストを全額払う形になり、タイルの制約から予測される結果と完全に一致する。N=9/16/32の既存データ(§4.8)でも、N=9とN=16がほぼ同じ時間になっている(どちらも同じNR=1の1タイル分)ことが、タイルが固定コストである直接証拠になっている。
- **隣接案(MoEのトークン×エキスパートまとめ)も同じ制約に落ちると判断**：本番のMoE(expert_count=256、expert_used_count=8)では、N=2トークン×8エキスパート=最大16の(トークン,エキスパート)組ができるため、「これを1つの16幅タイルにまとめられないか」を検討したが、各エキスパートの重みは互いに異なるため、これは単一の密な行列演算にはならない(エキスパートごとに別々の小さな演算が必要)。rem5の既存グループ化カーネル(`REM5_MMID_MIN`、既定8トークン)も、同じ理由(低トークン数ではエキスパートの重複がほぼ無く、まとめる利点が出ない)で既に調整済みであり、N=2では新たな機会にならないと判断した。
- **結論**：N=2のデコード/MTP検証でNAを使って高速化する道は、ハンドアセンブルも含めて**物理的に閉じている**(ハードウェアのタイル粒度の制約であり、工夫で回避できる類の制約ではない)。公開境界：命令番号(5697/5698)はすでに公開側に記載済みのもののみ、Apple固有の内部名・文字列の引用なし。

## 5. 残っていること

- 命令の長さの規則を解いて、命令の種類ごとに数える。
- 重みを読み込み時に並べ替える。
- simdgroup ごとに作業の段をずらして、復号と行列積を重ねる。

## ライセンス

このリポジトリ内の私たち自身の道具・記録は MIT License（`LICENSE` 参照）です。ただし Apple 由来の命令記述表等の出力は含めておらず、再配布も許諾しません。
`thirdparty/splash-1.7.0/` は splash 自身のライセンス（Apache License 2.0、同フォルダ内の `LICENSE` 参照）に従います。

## Related repositories

- [local-factory-for-mac](https://github.com/jc58fwv8ds-hash/local-factory-for-mac) — local AI development tool
- [rem5-serve](https://github.com/jc58fwv8ds-hash/rem5-serve) — inference server for Qwen4-35B-A3B on Apple M5
- [m5-isa-tools](https://github.com/jc58fwv8ds-hash/m5-isa-tools) — M5 GPU instruction-set analysis tools
- [factory-reports](https://github.com/jc58fwv8ds-hash/factory-reports) — development reports, including failures
- [llama.cpp fork (rem5 branch)](https://github.com/jc58fwv8ds-hash/llama.cpp/tree/rem5) — M5-optimized inference engine source
