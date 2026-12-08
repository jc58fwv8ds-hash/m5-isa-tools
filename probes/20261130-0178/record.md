# 20261130-0178  meta/buffer_count

- 日時: 2026-11-30T07:47:00
- 系統: metadata / 対象: GPU_METADATA
- 仮説: the property shows up as a metadata word that changes with it
- 変種の作り方: one more buffer argument (v1 reads a second buffer)
- 環境: {"free_gb": 77.5, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 106 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.866、差分 3 箇所）
- insert @66: `-` → `1040 2f08 0302 1802`
- insert @74: `-` → `2900 041a 2220 a002 0408 1200`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [1020, 13555] / 減った命令: -

## 観測事実

- v1 vs base: body 88 -> 106 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [1020, 13555] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
