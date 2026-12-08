# 20261130-0138  op/fmin

- 日時: 2026-11-30T07:46:52
- 系統: arith / 対象: instruction
- 仮説: fmin adds one instruction (or a short sequence) to the base
- 変種の作り方: base: o[t] = x; v1: o[t] = min(x, y); v2 (operands only): o[t] = min(y, x+1.0f)
- 環境: {"free_gb": 77.6, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 108 | None | None |
| v2 | variant | 112 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.755、差分 5 箇所）
- replace @56: `1ca0` → `0ca0`
- replace @60: `0f04 0302` → `1f04 0300`
- insert @66: `-` → `1040 2f08 0300 1802`
- replace @74: `0f00 0302` → `3202 470a 2300 a002 1401 a160 2240 1f00 0300`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [10605, 13555] / 減った命令: -

### v2（類似度 0.720、差分 5 箇所）
- replace @56: `1ca0` → `0ca0`
- replace @60: `0f04 0302` → `2f04 0300`
- replace @66: `10c0` → `1040 1f08 0300 0002 00c0`
- replace @74: `0f00 0302` → `2900 04ca 2a20 ac0a 0308 1000 1203 1e05 0120 1f00 0300`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [1028, 10605, 13555] / 減った命令: -

## 観測事実

- v1 vs base: body 88 -> 108 bytes, 5 differing spans, regs None -> None, stack None -> None; opcodes added [10605, 13555] removed []
- v2 vs base: body 88 -> 112 bytes, 5 differing spans, regs None -> None, stack None -> None; opcodes added [1028, 10605, 13555] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
