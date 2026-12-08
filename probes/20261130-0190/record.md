# 20261130-0190  mm/m8_n32_k32_half

- 日時: 2026-11-30T07:47:02
- 系統: matrix / 対象: instruction
- 仮説: the matmul2d run differs from 16x32x32 half only where m8_n32_k32_half differs
- 変種の作り方: base: matmul2d 16x32x32 half->float; v1: 8x32x32 half->float
- 環境: {"free_gb": 77.5, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 422 | None | None |
| v1 | variant | 422 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.991、差分 2 箇所）
- replace @146: `0800` → `080f`
- replace @174: `0800` → `080f`
- 増えた命令（番号）: - / 減った命令: -

## 観測事実

- v1 vs base: body 422 -> 422 bytes, 2 differing spans, regs None -> None, stack None -> None; opcodes added [] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
