# 20261130-0230  mm/m16_n32_k16_half

- 日時: 2026-11-30T07:47:12
- 系統: matrix / 対象: instruction
- 仮説: the matmul2d run differs from 16x32x32 half only where m16_n32_k16_half differs
- 変種の作り方: base: matmul2d 16x32x32 half->float; v1: 16x32x16 half->float
- 環境: {"free_gb": 77.4, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 422 | None | None |
| v1 | variant | 358 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.554、差分 18 箇所）
- replace @0: `b482` → `0e00 0000 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 2482`
- replace @8: `9300` → `0300`
- replace @12: `2786 009a` → `2784 001a`
- replace @18: `a102` → `a10a`
- replace @26: `3782 009a` → `3780 001a`
- insert @44: `-` → `3870 a302 8280 3300 0780 3870 a30a 0481 2300 0788`
- replace @48: `0281 2300 0780 3830 a302 8480` → `4080`
- replace @68: `2801` → `a801`
- 増えた命令（番号）: [610] / 減った命令: [5697, 5697, 11079, 13226, 13226, 13226, 13226, 13547, 13547]
- メタデータの変わった語: @236 96→64, @248 26→17

## 観測事実

- v1 vs base: body 422 -> 358 bytes, 18 differing spans, regs None -> None, stack None -> None; opcodes added [610] removed [5697, 5697, 11079, 13226, 13226, 13226, 13226, 13547, 13547]

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
