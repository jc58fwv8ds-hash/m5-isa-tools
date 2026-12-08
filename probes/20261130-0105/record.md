# 20261130-0105  mm/m32_n64_k64_half

- 日時: 2026-11-30T07:01:16
- 系統: matrix / 対象: instruction
- 仮説: the matmul2d run differs from 16x32x32 half only where m32_n64_k64_half differs
- 変種の作り方: base: matmul2d 16x32x32 half->float; v1: 32x64x64 half->float
- 環境: {"free_gb": 77.5, "swap": "total = 5120.00M  used = 3493.69M  free = 1626.31M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 422 | None | None |
| v1 | variant | 1282 | 104 | 0 |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.157、差分 38 箇所）
- replace @0: `b482 0138 2800 a022 9300 6001 2786 009a 2a80 a102 b880` → `0482 1006 3b00 0000 2784 001a 2a00 a11a b080`
- replace @26: `3782 009a 2a80 a102 7880` → `2780 001a 2a00 a10a 7080`
- insert @40: `-` → `3300 0780 38f0 a302 8280 3300 0700 3030 a312 4080`
- replace @44: `3830 a30a 0281 2300 0780 3830 a302 8480` → `30f0 a31a 0481`
- replace @68: `2801` → `a002`
- replace @72: `2302 078a 5830` → `2700 043a 2900`
- replace @80: `4080 3700 041a 2d00 a302 a080 2400 2700 041a 2900 a302 2001` → `2803`
- insert @116: `-` → `2500 2700 041a 2d00 a30a 2081 2500 cb00 4000 3702 041a 2100 a302 2881`

## 観測事実

- v1 vs base: body 422 -> 1282 bytes, 38 differing spans, regs None -> 104, stack None -> 0

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
