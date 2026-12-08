# 20261130-0106  mm/m16_n32_k64_int8

- 日時: 2026-11-30T07:01:16
- 系統: matrix / 対象: instruction
- 仮説: the matmul2d run differs from 16x32x32 half only where m16_n32_k64_int8 differs
- 変種の作り方: base: matmul2d 16x32x32 half->float; v1: 16x32x64 int8_t->int32_t
- 環境: {"free_gb": 77.5, "swap": "total = 5120.00M  used = 3493.69M  free = 1626.31M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 422 | None | None |
| v1 | variant | 700 | 36 | 0 |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.239、差分 36 箇所）
- replace @0: `b482 0138 2800 a022 9300 6001 2786 009a 2a80 a102 b880` → `0482 1006 3784 001a 2a00 a10a b080`
- replace @26: `3782 009a 2a80 a102 7880` → `2780 001a 2a00 a10a 7080`
- replace @40: `2300` → `3302`
- replace @44: `3830` → `3870 a302 8280 3300 0700 3030 a312 4080 3302 0780 3070`
- replace @48: `0281 2300 0780 3830 a302 8480` → `0481`
- replace @68: `2801` → `a002`
- replace @72: `2302 078a 5830` → `2700 043a 2900`
- replace @80: `4080 3700 041a 2d00 a302 a080 2400 2700 041a 2900 a302 2001` → `a801`

## 観測事実

- v1 vs base: body 422 -> 700 bytes, 36 differing spans, regs None -> 36, stack None -> 0

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
