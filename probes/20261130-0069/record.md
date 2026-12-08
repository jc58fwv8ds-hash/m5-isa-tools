# 20261130-0069  mm/m16_n32_k32_half_dhalf

- 日時: 2026-11-30T01:08:17
- 系統: matrix / 対象: instruction
- 仮説: the matmul2d run differs from 16x32x32 half only where m16_n32_k32_half_dhalf differs
- 変種の作り方: base: matmul2d 16x32x32 half->float; v1: 16x32x32 half->half
- 環境: {"free_gb": 76.6, "swap": "total = 6144.00M  used = 4595.75M  free = 1548.25M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 422 | None | None |
| v1 | variant | 528 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.787、差分 7 箇所）
- replace @350: `8913 3811 9911 3815 8913 3817` → `0113 7c81 0002 8111 3c81 0002 9115 3c81 0402 9117 3c81 0002 8910 3820 a119 3c81 0002`
- replace @364: `3819 9911 381b 8913 381d` → `3c12 1000 911b 3c81 0402`
- replace @376: `381f` → `3812 911d 3c81 0002 8911 3814 a11f 3c81 0402 8911 3c12 1000 a101 3c81 0002`
- replace @380: `3801` → `3812 1103 3c81 0002`
- replace @384: `3803 1901 3805 0903 3807` → `3c14 1000 2105 3c81 0002`
- replace @396: `3809 1901 380b 0903 380d` → `3814 1107 3c81 0402`
- replace @408: `180f` → `3802 1109 3c81 0002 0901 3804 210b 3c81 0002 0901 3c02 1000 110d 3c81 0402 0901 3802 110f 3c81 0002 0901 3804 0901 3c02 1000 0901 1802`

## 観測事実

- v1 vs base: body 422 -> 528 bytes, 7 differing spans, regs None -> None, stack None -> None

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
