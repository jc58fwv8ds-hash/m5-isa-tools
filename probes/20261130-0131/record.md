# 20261130-0131  op/fma

- 日時: 2026-11-30T07:46:51
- 系統: arith / 対象: instruction
- 仮説: fma adds one instruction (or a short sequence) to the base
- 変種の作り方: base: o[t] = x; v1: o[t] = fma(x, y, 1.0f); v2 (operands only): o[t] = fma(y, x, 2.0f)
- 環境: {"free_gb": 77.6, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 110 | None | None |
| v2 | variant | 110 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.848、差分 3 箇所）
- insert @66: `-` → `1040 2f08 0302 1802`
- insert @74: `-` → `2900 070a 2020 a302 3801 6000 3006 0080`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [2214, 13555] / 減った命令: -

### v2（類似度 0.848、差分 3 箇所）
- insert @66: `-` → `1040 2f08 0302 1802`
- insert @74: `-` → `2900 071a 2020 a302 3800 6100 0006 0080`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [2214, 13555] / 減った命令: -

## 観測事実

- v1 vs base: body 88 -> 110 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [2214, 13555] removed []
- v2 vs base: body 88 -> 110 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [2214, 13555] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
