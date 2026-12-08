# 20261130-0058  regs/live_060

- 日時: 2026-11-30T01:08:14
- 系統: registers / 対象: GPU_METADATA
- 仮説: registers grow with 60 live floats until the array goes to the stack
- 変種の作り方: base: 4 live floats; v1: 60
- 環境: {"free_gb": 76.6, "swap": "total = 6144.00M  used = 4595.75M  free = 1548.25M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 170 | None | None |
| v1 | variant | 3514 | 61 | 256 |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.053、差分 11 箇所）
- replace @56: `1ca0` → `0ca0`
- replace @60: `2705` → `2f04 0300 1822 1040 3701`
- replace @66: `a312 a080 1100` → `a302 2080 0100 3b00 0708 2680 a402 2f04 0302 1806 1040`
- replace @78: `a30a a080 1100 2703` → `a302 2080 0100 2b00 0708 2690 a40a 2f04 0302 1806 1040 3703`
- replace @90: `a30a a080` → `a302 2080`
- replace @96: `0f04` → `3b00 0708 26a0 a40a 2f04`
- delete @100: `1802 1040 5f04 0308` → `-`
- replace @112: `4f04 0306 0006 0040` → `3700 043a 2500 a302 2080 0100 2b00 0708 26b0 a412`

## 観測事実

- v1 vs base: body 170 -> 3514 bytes, 11 differing spans, regs None -> 61, stack None -> 256

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
