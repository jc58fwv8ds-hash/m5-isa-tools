# splash 1.7.0 由来のデータ（Apache License 2.0）

ここのファイルは、splash 1.7.0（https://github.com/incoai/splash、Homebrew `incoai/tap/splash`）が配布する
`libexec/engine/splash.metallib` から作った派生物です。splash は Apache License 2.0 で配布されています。
ライセンス本文は `LICENSE`、splash の注意書きは `THIRD_PARTY_NOTICES` に写しを置いています（どちらも無改変）。

## 作り方（こちらで行った処理）
- `air/*.ll`：`xcrun metal-objdump -d splash.metallib` の出力（AIR、LLVM IR のテキスト）から、カーネルごとのモジュールを切り出したもの。
- `machine-code/*.text`：この M5（GPU g17g、macOS 27.2）上で `splash.metallib` の関数から計算パイプラインを作り、
  `MTLBinaryArchive` に書き出して、`../../agxdump.py --text` で取り出した機械語の本体（`__TEXT,__text`）。
  ドライバのコンパイラが生成したもので、splash のソースそのものではない。
- `machine-code/summary.txt`：同じアーカイブから読んだ機械語の大きさ・レジスタ数・スタック。

内容への変更はしていません（切り出しと抽出のみ）。解析の結果は上位の `README.md` にあります。
