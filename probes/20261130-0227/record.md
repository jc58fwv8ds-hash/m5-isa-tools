# 20261130-0227  mm/m32_n32_k32_half

- 日時: 2026-11-30T07:47:11
- 系統: matrix / 対象: instruction
- 仮説: the matmul2d run differs from 16x32x32 half only where m32_n32_k32_half differs
- 変種の作り方: base: matmul2d 16x32x32 half->float; v1: 32x32x32 half->float
- 環境: {"free_gb": 77.4, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 422 | None | None |
| v1 | variant | 590 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.625、差分 35 箇所）
- replace @0: `b482 0138` → `a482 8138`
- replace @6: `a022 9300 6001 2786 009a 2a80` → `a012 c300 a001 2784 00da 2a00`
- replace @20: `b880` → `b980`
- replace @26: `3782 009a 2a80` → `3780 00da 2a00`
- replace @34: `7880` → `7980`
- replace @72: `2302 078a 5830` → `2300 0792 58b0`
- replace @140: `8000` → `8100 0000 0004`
- replace @156: `0002 4700 4700` → `0006 8700 0700`
- 増えた命令（番号）: [1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 5697, 5697, 5698, 5698, 13547, 13547, 13547, 13547] / 減った命令: -
- メタデータの変わった語: @236 96→176, @240 64→128, @248 26→45

## 観測事実

- v1 vs base: body 422 -> 590 bytes, 35 differing spans, regs None -> None, stack None -> None; opcodes added [1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 1020, 5697, 5697, 5698, 5698, 13547, 13547, 13547, 13547] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
