# 20261130-0242  mem/store_f4

- 日時: 2026-11-30T07:47:14
- 系統: memory / 対象: instruction
- 仮説: a float4 store form
- 変種の作り方: base: scalar store; v1: float4 store; v2 (other address): float4 store
- 環境: {"free_gb": 77.4, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 88 | None | None |
| v2 | variant | 100 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.841、差分 3 箇所）
- replace @56: `1ca0` → `4ca0`
- replace @62: `0302 1822 10c0` → `0308 782a 1080`
- replace @76: `0302 0106 10c0` → `0308 610e 1080`
- 増えた命令（番号）: [13582, 17360] / 減った命令: [13555, 17333]
- メタデータの変わった語: @180 2→5

### v2（類似度 0.787、差分 4 箇所）
- replace @56: `1ca0` → `4ca0`
- insert @60: `-` → `2707 041a 2500 a302 2082 0100`
- replace @62: `0302 1822 10c0` → `0300 780a 1080`
- replace @76: `0302 0106 10c0` → `0308 610e 1080`
- 増えた命令（番号）: [11079, 13582, 17360] / 減った命令: [13555, 17333]
- メタデータの変わった語: @180 2→5

## 観測事実

- v1 vs base: body 88 -> 88 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [13582, 17360] removed [13555, 17333]
- v2 vs base: body 88 -> 100 bytes, 4 differing spans, regs None -> None, stack None -> None; opcodes added [11079, 13582, 17360] removed [13555, 17333]

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
