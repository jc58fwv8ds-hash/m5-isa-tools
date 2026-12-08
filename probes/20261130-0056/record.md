# 20261130-0056  regs/live_048

- 日時: 2026-11-30T01:08:14
- 系統: registers / 対象: GPU_METADATA
- 仮説: registers grow with 48 live floats until the array goes to the stack
- 変種の作り方: base: 4 live floats; v1: 48
- 環境: {"free_gb": 76.6, "swap": "total = 6144.00M  used = 4595.75M  free = 1548.25M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 170 | None | None |
| v1 | variant | 2718 | 96 | 0 |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.036、差分 13 箇所）
- replace @0: `0e00 0000 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 1ca0` → `0ca0`
- replace @60: `2705` → `3705`
- replace @64: `2500` → `4500`
- replace @68: `a080` → `2080`
- replace @78: `a30a a080` → `a31a 2080`
- replace @84: `2703` → `3703`
- replace @92: `a080` → `2080 1100 2700 043a 2500 a30a 2080 1100 3701 043a 2500 a302 2080`
- replace @96: `0f04 0302` → `6f04 0300 0002 0040 5f04 030a 0802 0040 7f04 030e 1002 0040 3f04 0306`

## 観測事実

- v1 vs base: body 170 -> 2718 bytes, 13 differing spans, regs None -> 96, stack None -> 0

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
