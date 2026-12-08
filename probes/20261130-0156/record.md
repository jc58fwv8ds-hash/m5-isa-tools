# 20261130-0156  op/xor

- 日時: 2026-11-30T07:46:56
- 系統: arith / 対象: instruction
- 仮説: xor adds one integer instruction to the base
- 変種の作り方: base: o[t] = u; v1: o[t] = u ^ v; v2 (operands only): o[t] = v ^ (u+1u)
- 環境: {"free_gb": 77.5, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 104 | None | None |
| v2 | variant | 116 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.875、差分 3 箇所）
- insert @66: `-` → `1040 2f08 0302 1802`
- insert @74: `-` → `2b00 0680 3278 a402 0480`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [13555, 17880] / 減った命令: -

### v2（類似度 0.784、差分 4 箇所）
- replace @60: `0f04` → `2f04`
- replace @66: `10c0` → `1040 0f08 0302 0002 00c0`
- insert @74: `-` → `2f01 041a 2d00 a30a 2081 2100 2304 0680 3238 a402 0481`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [11079, 13555, 17880] / 減った命令: -

## 観測事実

- v1 vs base: body 88 -> 104 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [13555, 17880] removed []
- v2 vs base: body 88 -> 116 bytes, 4 differing spans, regs None -> None, stack None -> None; opcodes added [11079, 13555, 17880] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
