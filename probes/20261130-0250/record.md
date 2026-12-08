# 20261130-0250  imm/fadd_magnitudes

- 日時: 2026-11-30T07:47:16
- 系統: operands / 対象: instruction
- 仮説: which float immediates stay inline in the fadd encoding and which become constant loads
- 変種の作り方: base: register operand; v1..v6: immediates 0.5, 1.0, 3.25, 100.0, 0.1, -2.0
- 環境: {"free_gb": 77.4, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 106 | None | None |
| v1 | variant | 98 | None | None |
| v2 | variant | 98 | None | None |
| v3 | variant | 98 | None | None |
| v4 | variant | 98 | None | None |
| v5 | variant | 98 | None | None |
| v6 | variant | 98 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.882、差分 3 箇所）
- delete @66: `1040 2f08 0302 1802` → `-`
- replace @84: `041a` → `044a`
- replace @88: `a002 0408 1200` → `ac02 0108 1000`
- 増えた命令（番号）: [1028] / 減った命令: [1020, 13555]

### v2（類似度 0.882、差分 3 箇所）
- delete @66: `1040 2f08 0302 1802` → `-`
- replace @84: `041a` → `04ca`
- replace @88: `a002 0408 1200` → `ac02 0108 1000`
- 増えた命令（番号）: [1028] / 減った命令: [1020, 13555]

### v3（類似度 0.863、差分 3 箇所）
- delete @66: `1040 2f08 0302 1802` → `-`
- replace @82: `2900 041a` → `2902 042a`
- replace @88: `a002 0408 1200` → `ac02 0108 1100`
- 増えた命令（番号）: [1028] / 減った命令: [1020, 13555]

### v4（類似度 0.902、差分 3 箇所）
- delete @66: `1040 2f08 0302 1802` → `-`
- replace @84: `041a` → `040a`
- replace @90: `0408 1200` → `0c02 4200`
- 増えた命令（番号）: [1021] / 減った命令: [1020, 13555]

### v5（類似度 0.922、差分 3 箇所）
- delete @66: `1040 2f08 0302 1802` → `-`
- replace @84: `041a` → `040a`
- replace @90: `0408` → `0c02`
- 増えた命令（番号）: - / 減った命令: [13555]

### v6（類似度 0.882、差分 3 箇所）
- delete @66: `1040 2f08 0302 1802` → `-`
- replace @84: `041a` → `040a`
- replace @88: `a002 0408 1200` → `ad02 0108 1100`
- 増えた命令（番号）: [1028] / 減った命令: [1020, 13555]

## 観測事実

- v1 vs base: body 106 -> 98 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [1028] removed [1020, 13555]
- v2 vs base: body 106 -> 98 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [1028] removed [1020, 13555]
- v3 vs base: body 106 -> 98 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [1028] removed [1020, 13555]
- v4 vs base: body 106 -> 98 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [1021] removed [1020, 13555]
- v5 vs base: body 106 -> 98 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [] removed [13555]
- v6 vs base: body 106 -> 98 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [1028] removed [1020, 13555]

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
