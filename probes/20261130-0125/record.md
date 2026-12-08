# 20261130-0125  simd/more_forms

- 日時: 2026-11-30T07:01:19
- 系統: control / 対象: instruction
- 仮説: simd shuffle-down, broadcast and shuffle-xor forms
- 変種の作り方: base: o[t] = x; v1: simd_shuffle_down(x, 1); v2: simd_broadcast(x, 0); v3: simd_shuffle_xor(x, 1)
- 環境: {"free_gb": 77.5, "swap": "total = 5120.00M  used = 3493.69M  free = 1626.31M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 106 | None | None |
| v1 | variant | 96 | None | None |
| v2 | variant | 96 | None | None |
| v3 | variant | 96 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.851、差分 2 箇所）
- delete @66: `1040 2f08 0302 1802` → `-`
- replace @82: `2900 041a 2220 a002 0408 1200` → `2f00 211a 2000 ab02 7800`

### v2（類似度 0.851、差分 2 箇所）
- delete @66: `1040 2f08 0302 1802` → `-`
- replace @82: `2900 041a 2220 a002 0408 1200` → `2f00 211a 2000 a802 3800`

### v3（類似度 0.851、差分 2 箇所）
- delete @66: `1040 2f08 0302 1802` → `-`
- replace @82: `2900 041a 2220 a002 0408 1200` → `2f00 211a 2000 a902 7800`

## 観測事実

- v1 vs base: body 106 -> 96 bytes, 2 differing spans, regs None -> None, stack None -> None
- v2 vs base: body 106 -> 96 bytes, 2 differing spans, regs None -> None, stack None -> None
- v3 vs base: body 106 -> 96 bytes, 2 differing spans, regs None -> None, stack None -> None

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
