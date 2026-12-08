# 20261130-0133  op/sqrt

- 日時: 2026-11-30T07:46:51
- 系統: arith / 対象: instruction
- 仮説: sqrt adds one instruction (or a short sequence) to the base
- 変種の作り方: base: o[t] = x; v1: o[t] = sqrt(x); v2 (operands only): o[t] = sqrt(y)
- 環境: {"free_gb": 77.6, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 100 | None | None |
| v2 | variant | 100 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.894、差分 2 箇所）
- insert @74: `-` → `2f80 0418 2a20 a20a 1000 0905 1901`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [3312, 4000] / 減った命令: -
- メタデータの変わった語: @180 2→3

### v2（類似度 0.894、差分 2 箇所）
- insert @74: `-` → `2f80 0418 2a20 a20a 1000 0905 1901`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [3312, 4000] / 減った命令: -
- メタデータの変わった語: @180 2→3, @352 1→2

## 観測事実

- v1 vs base: body 88 -> 100 bytes, 2 differing spans, regs None -> None, stack None -> None; opcodes added [3312, 4000] removed []
- v2 vs base: body 88 -> 100 bytes, 2 differing spans, regs None -> None, stack None -> None; opcodes added [3312, 4000] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
