# 20261130-0149  op/isub

- 日時: 2026-11-30T07:46:54
- 系統: arith / 対象: instruction
- 仮説: isub adds one integer instruction to the base
- 変種の作り方: base: o[t] = u; v1: o[t] = u - v; v2 (operands only): o[t] = v - u*3u
- 環境: {"free_gb": 77.5, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 106 | None | None |
| v2 | variant | 108 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.866、差分 3 箇所）
- insert @66: `-` → `1040 2f08 0302 1802`
- insert @74: `-` → `2f00 041a 2500 a202 0881 2100`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [12592, 13555] / 減った命令: -

### v2（類似度 0.857、差分 3 箇所）
- insert @66: `-` → `1040 2f08 0302 1802`
- insert @74: `-` → `2f00 041a 2100 a102 2803 c280 0400`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [11760, 13555] / 減った命令: -

## 観測事実

- v1 vs base: body 88 -> 106 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [12592, 13555] removed []
- v2 vs base: body 88 -> 108 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [11760, 13555] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
