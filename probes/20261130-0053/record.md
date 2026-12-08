# 20261130-0053  regs/live_008

- 日時: 2026-11-30T01:08:14
- 系統: registers / 対象: GPU_METADATA
- 仮説: registers grow with 8 live floats until the array goes to the stack
- 変種の作り方: base: 4 live floats; v1: 8
- 環境: {"free_gb": 76.6, "swap": "total = 6144.00M  used = 4595.75M  free = 1548.25M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 170 | None | None |
| v1 | variant | 700 | 36 | 0 |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.244、差分 14 箇所）
- replace @56: `1ca0` → `0ca0`
- replace @60: `2705` → `1f04 0300 1822 1040 3701`
- replace @68: `a080` → `2080 1100 b702 041a 2500 a302 2080 1100 a703 041a 2500 a302 2080 1100 3700 043a 2500 a31a 2080 1100 2701 043a 2500 a31a 2080`
- replace @74: `041a` → `043a`
- replace @80: `a080` → `2080`
- replace @86: `041a` → `043a`
- replace @92: `a080` → `2080`
- replace @96: `0f04 0302` → `5f04 030a 0002 0040 9f04 0312 0802 0040 8f04 0310 1002 0040 7f04 030e`

## 観測事実

- v1 vs base: body 170 -> 700 bytes, 14 differing spans, regs None -> 36, stack None -> 0

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
