# 20261130-0054  regs/live_024

- 日時: 2026-11-30T01:08:14
- 系統: registers / 対象: GPU_METADATA
- 仮説: registers grow with 24 live floats until the array goes to the stack
- 変種の作り方: base: 4 live floats; v1: 24
- 環境: {"free_gb": 76.6, "swap": "total = 6144.00M  used = 4595.75M  free = 1548.25M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 170 | None | None |
| v1 | variant | 1420 | 51 | 0 |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.123、差分 10 箇所）
- replace @56: `1ca0` → `0ca0`
- replace @60: `2705` → `3705`
- replace @66: `a312 a080` → `a302 2080`
- replace @72: `3702` → `2702`
- replace @80: `a080 1100 2703 041a 2500 a30a a080` → `2080`
- replace @96: `0f04` → `3f04 0300 0002 0040 1f04`
- replace @100: `1802 1040 5f04 0308 1806 1040 4f04 0306 0006` → `0802`
- replace @124: `0802` → `1002`

## 観測事実

- v1 vs base: body 170 -> 1420 bytes, 10 differing spans, regs None -> 51, stack None -> 0

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
