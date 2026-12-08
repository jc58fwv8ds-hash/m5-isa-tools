# 20261130-0191  mm/m16_n64_k32_half

- 日時: 2026-11-30T07:47:03
- 系統: matrix / 対象: instruction
- 仮説: the matmul2d run differs from 16x32x32 half only where m16_n64_k32_half differs
- 変種の作り方: base: matmul2d 16x32x32 half->float; v1: 16x64x32 half->float
- 環境: {"free_gb": 77.5, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 422 | None | None |
| v1 | variant | 654 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.651、差分 31 箇所）
- replace @0: `b482 0138` → `a482 8138`
- replace @6: `a022 9300 6001 2786` → `a002 8300 a001 2784`
- replace @16: `2a80` → `2a00`
- replace @20: `b880` → `b980`
- replace @26: `3782` → `3780`
- replace @30: `2a80` → `2a00`
- replace @34: `7880` → `7980`
- replace @72: `2302 078a` → `2300 0792`
- 増えた命令（番号）: [1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 5697, 5697, 5698, 5698, 13226, 13226, 13226, 13226, 13226, 13226, 13226, 13226] / 減った命令: -
- メタデータの変わった語: @236 96→160, @240 64→128, @248 26→42

## 観測事実

- v1 vs base: body 422 -> 654 bytes, 31 differing spans, regs None -> None, stack None -> None; opcodes added [1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 5697, 5697, 5698, 5698, 13226, 13226, 13226, 13226, 13226, 13226, 13226, 13226] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
