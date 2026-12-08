# 20261130-0146  op/f_to_i_to_f

- 日時: 2026-11-30T07:46:54
- 系統: arith / 対象: instruction
- 仮説: f_to_i_to_f adds one instruction (or a short sequence) to the base
- 変種の作り方: base: o[t] = x; v1: o[t] = float(int(x)); v2 (operands only): o[t] = float(int(y))
- 環境: {"free_gb": 77.6, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 106 | None | None |
| v2 | variant | 106 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.866、差分 2 箇所）
- insert @74: `-` → `2f00 001a 2a00 ae02 7001 2700 0002 2280 af02 6800`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [10225, 12104] / 減った命令: -

### v2（類似度 0.866、差分 2 箇所）
- insert @74: `-` → `2f00 001a 2a00 ae02 7001 2700 0002 2280 af02 6800`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [10225, 12104] / 減った命令: -
- メタデータの変わった語: @352 1→2

## 観測事実

- v1 vs base: body 88 -> 106 bytes, 2 differing spans, regs None -> None, stack None -> None; opcodes added [10225, 12104] removed []
- v2 vs base: body 88 -> 106 bytes, 2 differing spans, regs None -> None, stack None -> None; opcodes added [10225, 12104] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
