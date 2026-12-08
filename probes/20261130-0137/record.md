# 20261130-0137  op/log

- 日時: 2026-11-30T07:46:52
- 系統: arith / 対象: instruction
- 仮説: log adds one instruction (or a short sequence) to the base
- 変種の作り方: base: o[t] = x; v1: o[t] = log(x); v2 (operands only): o[t] = log(y)
- 環境: {"free_gb": 77.6, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 102 | None | None |
| v2 | variant | 102 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.884、差分 2 箇所）
- insert @74: `-` → `2f00 040a 2a20 a402 3000 0901 0d09 0002`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [2592, 3312] / 減った命令: -

### v2（類似度 0.884、差分 2 箇所）
- insert @74: `-` → `2f00 040a 2a20 a402 3000 0901 0d09 0002`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [2592, 3312] / 減った命令: -

## 観測事実

- v1 vs base: body 88 -> 102 bytes, 2 differing spans, regs None -> None, stack None -> None; opcodes added [2592, 3312] removed []
- v2 vs base: body 88 -> 102 bytes, 2 differing spans, regs None -> None, stack None -> None; opcodes added [2592, 3312] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
