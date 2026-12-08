# 20261130-0132  op/fdiv

- 日時: 2026-11-30T07:46:51
- 系統: arith / 対象: instruction
- 仮説: fdiv adds one instruction (or a short sequence) to the base
- 変種の作り方: base: o[t] = x; v1: o[t] = x / y; v2 (operands only): o[t] = y / (x+1.0f)
- 環境: {"free_gb": 77.6, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 110 | None | None |
| v2 | variant | 122 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.808、差分 4 箇所）
- insert @60: `-` → `2f08 0302 1822 1040`
- replace @64: `1822 10c0` → `0002 00c0`
- insert @74: `-` → `2f00 0438 2a20 a10a 3000 0901 1d05 0020`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [3312, 3680, 13555] / 減った命令: -

### v2（類似度 0.762、差分 4 箇所）
- replace @60: `0f04` → `2f04`
- replace @66: `10c0` → `1040 0f08 0302 0002 00c0`
- insert @74: `-` → `2900 04ca 2a20 ac0a 0308 1000 2700 0438 2a20 a10a 3000 0901 1d05 0020`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [1028, 3312, 3680, 13555] / 減った命令: -

## 観測事実

- v1 vs base: body 88 -> 110 bytes, 4 differing spans, regs None -> None, stack None -> None; opcodes added [3312, 3680, 13555] removed []
- v2 vs base: body 88 -> 122 bytes, 4 differing spans, regs None -> None, stack None -> None; opcodes added [1028, 3312, 3680, 13555] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
