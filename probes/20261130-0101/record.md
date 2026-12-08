# 20261130-0101  mm/m16_n16_k32_half

- 日時: 2026-11-30T07:01:15
- 系統: matrix / 対象: instruction
- 仮説: the matmul2d run differs from 16x32x32 half only where m16_n16_k32_half differs
- 変種の作り方: base: matmul2d 16x32x32 half->float; v1: 16x16x32 half->float
- 環境: {"free_gb": 77.5, "swap": "total = 5120.00M  used = 3493.69M  free = 1626.31M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 422 | None | None |
| v1 | variant | 306 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.703、差分 17 箇所）
- replace @0: `b482` → `2482`
- replace @8: `9300` → `0300`
- replace @12: `2786 009a` → `2784 001a`
- replace @26: `3782 009a` → `3780 001a`
- replace @72: `2302 078a` → `2300 0788`
- replace @158: `4700 4700` → `c700 0700`
- replace @170: `6700 4700` → `e700 0700`
- replace @186: `8300 4100` → `a300 0100`
- メタデータの変わった語: @236 96→64, @240 64→32, @248 26→17

## 観測事実

- v1 vs base: body 422 -> 306 bytes, 17 differing spans, regs None -> None, stack None -> None

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
