# 20261130-0172  sync/threadgroup_barrier

- 日時: 2026-11-30T07:46:59
- 系統: control / 対象: instruction
- 仮説: a threadgroup barrier between a threadgroup store and load
- 変種の作り方: same store/load, without and with threadgroup_barrier; v2 with simdgroup_barrier
- 環境: {"free_gb": 77.5, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 120 | None | None |
| v1 | variant | 126 | None | None |
| v2 | variant | 120 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.976、差分 1 箇所）
- insert @92: `-` → `2751 0006 0000`
- 増えた命令（番号）: [466] / 減った命令: -

### v2（類似度 0.817、差分 3 箇所）
- replace @70: `1406 2305` → `10e6 0f08 0304 0302 10c0 0020 2300`
- replace @78: `a30a 4080` → `a302 4480`
- replace @84: `0304 0306 11c0 0020 0f08 0304 1a06` → `0300 1a02`
- 増えた命令（番号）: - / 減った命令: -

## 観測事実

- v1 vs base: body 120 -> 126 bytes, 1 differing spans, regs None -> None, stack None -> None; opcodes added [466] removed []
- v2 vs base: body 120 -> 120 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
