# 20261130-0144  op/select_f

- 日時: 2026-11-30T07:46:53
- 系統: arith / 対象: instruction
- 仮説: select_f adds one instruction (or a short sequence) to the base
- 変種の作り方: base: o[t] = x; v1: o[t] = x < y ? x : y*2.0f; v2 (operands only): o[t] = y < x ? y : x*2.0f
- 環境: {"free_gb": 77.6, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 116 | None | None |
| v2 | variant | 118 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.784、差分 4 箇所）
- insert @60: `-` → `2f08 0302 1822 1040`
- replace @64: `1822 10c0` → `0002 00c0`
- insert @74: `-` → `2900 0510 2a80 ac12 0b01 1000 0010 0201 1f05 8008 0320`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [3320, 10605, 13555] / 減った命令: -

### v2（類似度 0.796、差分 3 箇所）
- replace @66: `10c0` → `1040 2f08 0302 0002 00c0`
- insert @74: `-` → `2900 0510 2a80 ac12 0b00 1000 0010 0205 1f01 8204 0320 8008`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [3320, 10605, 13555] / 減った命令: -

## 観測事実

- v1 vs base: body 88 -> 116 bytes, 4 differing spans, regs None -> None, stack None -> None; opcodes added [3320, 10605, 13555] removed []
- v2 vs base: body 88 -> 118 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [3320, 10605, 13555] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
