# 20261130-0068  mm/m16_n32_k32_float

- 日時: 2026-11-30T01:08:16
- 系統: matrix / 対象: instruction
- 仮説: the matmul2d run differs from 16x32x32 half only where m16_n32_k32_float differs
- 変種の作り方: base: matmul2d 16x32x32 half->float; v1: 16x32x32 float->float
- 環境: {"free_gb": 76.6, "swap": "total = 6144.00M  used = 4595.75M  free = 1548.25M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 422 | None | None |
| v1 | variant | 1178 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.100、差分 22 箇所）
- replace @0: `b482 0138` → `a482 8138`
- replace @6: `a022 9300 6001 2786 009a 2a80` → `a012 c300 a001 3784 00da 2a00`
- replace @20: `b880` → `b980`
- replace @26: `3782 009a 2a80` → `2780 00da 2a00`
- replace @34: `7880` → `7980`
- replace @40: `2300` → `2302`
- replace @48: `0281 2300` → `8280 3300 0792 30b0 a30a 4080 3302`
- replace @58: `8480 3702` → `0481 3700 043a 4900 a312 a001 2100 2700`

## 観測事実

- v1 vs base: body 422 -> 1178 bytes, 22 differing spans, regs None -> None, stack None -> None

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
