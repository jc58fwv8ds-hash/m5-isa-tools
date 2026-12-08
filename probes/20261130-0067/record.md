# 20261130-0067  mm/m16_n32_k32_bf16

- 日時: 2026-11-30T01:08:16
- 系統: matrix / 対象: instruction
- 仮説: the matmul2d run differs from 16x32x32 half only where m16_n32_k32_bf16 differs
- 変種の作り方: base: matmul2d 16x32x32 half->float; v1: 16x32x32 bfloat->float
- 環境: {"free_gb": 76.6, "swap": "total = 6144.00M  used = 4595.75M  free = 1548.25M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 422 | None | None |
| v1 | variant | 422 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.981、差分 4 箇所）
- replace @252: `a442` → `a002`
- replace @294: `a442` → `a002`
- replace @336: `a442` → `a002`
- replace @346: `a442` → `a002`

## 観測事実

- v1 vs base: body 422 -> 422 bytes, 4 differing spans, regs None -> None, stack None -> None

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
