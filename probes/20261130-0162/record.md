# 20261130-0162  op/select_i

- 日時: 2026-11-30T07:46:57
- 系統: arith / 対象: instruction
- 仮説: select_i adds one integer instruction to the base
- 変種の作り方: base: o[t] = u; v1: o[t] = u < v ? u : v*2u; v2 (operands only): o[t] = v < u ? v : u*2u
- 環境: {"free_gb": 77.5, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 114 | None | None |
| v2 | variant | 116 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.792、差分 4 箇所）
- insert @60: `-` → `2f08 0302 1822 1040`
- replace @64: `1822 10c0` → `0002 00c0`
- insert @74: `-` → `2f00 041a 2d00 a312 2081 1400 0201 1f05 8008 0520`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [11079, 12300, 13555] / 減った命令: -

### v2（類似度 0.804、差分 3 箇所）
- replace @66: `10c0` → `1040 2f08 0302 0002 00c0`
- insert @74: `-` → `2f00 041a 2d00 a312 2080 1400 0205 1f01 8204 0520 8008`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [11079, 12300, 13555] / 減った命令: -

## 観測事実

- v1 vs base: body 88 -> 114 bytes, 4 differing spans, regs None -> None, stack None -> None; opcodes added [11079, 12300, 13555] removed []
- v2 vs base: body 88 -> 116 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [11079, 12300, 13555] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
