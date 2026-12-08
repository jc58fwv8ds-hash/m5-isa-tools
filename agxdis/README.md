# agxdis — M5 (G17) の機械語を OS の GPU コンパイラ自身で解読する

macOS の `GPUCompiler.framework/Versions/32023/Libraries/libLLVM.dylib`（システムの共有キャッシュ内）には、
AGX3 ターゲットの逆アセンブラ部が入っています。命令表示部は同梱されず、命令名は番号に置き換えられています。
ここの道具は、そのライブラリを実行時に読み込んで使います。ライブラリから取り出した資料（命令記述表・文字列など、`apple-derived/`）と、逆アセンブラを実行して得た掃引の結果（`map/`）は、非公開リポジトリ側にだけ置き、公開しません（2026-11-30、持ち主の決定）。ライブラリ本体はどちらにも含めません。

| ファイル | 役割 |
|---|---|
| `agxmc.c` | LLVM の部品（Triple、MCRegisterInfo、MCSubtargetInfo、MCAsmInfo、MCContext、MCDisassembler）を C から組み立て、`getInstruction` を呼ぶ。出力は命令ごとの「番号・長さ・オペランド」。`AGXMC_BATCH=1` では、16バイトずつの候補の先頭1命令を解読する |
| `fuzzdec.py` | 候補を一括で解読する。解読器が異常終了する候補は記録して飛ばす。GPU では何も実行しない |
| `gen3.py` | 先頭3バイトを全通り並べ、残りのバイトを 0・ランダム・0xFF で埋めた候補を作る |
| `summarize.py` | 命令番号ごとの件数と長さを集計する（`map/g17_decoder_opcodes.json`） |
| `names.c`・`desc.c`・`tgt.c`・`stride.c` | ターゲット構造体と命令記述表（MCInstrDesc、LLVM 15 形の 48 バイト、全 17,905 種、うち擬似命令 256）の読み出し。出力は `apple-derived/` |

## 分かっていること（2026-11-30）
- **ターゲットの指定**：triple は `agx3`、CPU は `g17g-a0`。
- **ターゲット構造体の欄**：[6] AsmInfo、[8] InstrInfo、[10] RegInfo、[11] SubtargetInfo、[16] Disassembler、[17] InstPrinter（空）。
- **実カーネルの解読**：appllama・llama.cpp・splash のカーネル5本を、読めない箇所 0 で解読した。命令は 2〜14 バイトの可変長。
- **解読器側の G17 の命令の種類**（GPU 上では実行していない）：
  - 先頭3バイトを全通り並べた掃引4回とランダム 20 万件で、5,765 種類。
  - 回を重ねるごとに 4,900 → 5,357 → 5,606 → 5,765 と増えていて、まだ飽和していない。
  - 一部の候補では、解読器自身が異常終了する（`LLVM ERROR`）。
