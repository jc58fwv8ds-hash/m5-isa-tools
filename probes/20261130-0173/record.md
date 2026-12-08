# 20261130-0173  mem/threadgroup_store_load

- 日時: 2026-11-30T07:46:59
- 系統: memory / 対象: instruction
- 仮説: threadgroup store and load forms
- 変種の作り方: base: device only; v1: through threadgroup memory; v2: other offset
- 環境: {"free_gb": 77.5, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 100 | None | None |
| v2 | variant | 100 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.894、差分 2 箇所）
- insert @74: `-` → `24a7 10e6 0f08 0304 0306 00c0 0020`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [14209, 14981] / 減った命令: -

### v2（類似度 0.894、差分 2 箇所）
- insert @74: `-` → `24a7 10e6 0f08 0304 0306 80c0 0020`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [14209, 14981] / 減った命令: -

## 観測事実

- v1 vs base: body 88 -> 100 bytes, 2 differing spans, regs None -> None, stack None -> None; opcodes added [14209, 14981] removed []
- v2 vs base: body 88 -> 100 bytes, 2 differing spans, regs None -> None, stack None -> None; opcodes added [14209, 14981] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
