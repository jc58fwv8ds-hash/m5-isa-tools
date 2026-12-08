# 20261130-0168  mem/load_u64

- 日時: 2026-11-30T07:46:58
- 系統: memory / 対象: instruction
- 仮説: the load form for this type and address space
- 変種の作り方: base: device float load; v1: o[t] = float(uint(a[t]) ^ uint(a[t] >> 32));; v2 (other address): o[t] = float(uint(a[t+3]) ^ uint(a[t+3] >> 32));
- 環境: {"free_gb": 77.5, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 26 | None | None |
| v1 | variant | 106 | None | None |
| v2 | variant | 118 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.273、差分 4 箇所）
- replace @0: `1ca0` → `0e00 0000 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 2ca0`
- replace @4: `2706` → `0f04 0304 382a 10e0 4100 8000 0000 2b02 0680 3a38 a402 0480 2700`
- replace @12: `0800` → `2800`
- replace @16: `0302` → `0304`
- 増えた命令（番号）: [610, 13564, 17880] / 減った命令: -

### v2（類似度 0.250、差分 4 箇所）
- replace @0: `1ca0` → `0e00 0000 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 2ca0`
- replace @4: `2706` → `2707 041a 2500 a302 2081 0100 0f04 0300 380a 10e0 4100 8000 0000 2b02 0680 3a38 a402 0480 2700`
- replace @12: `0800` → `2800`
- replace @16: `0302` → `0304`
- 増えた命令（番号）: [610, 11079, 13564, 17880] / 減った命令: -

## 観測事実

- v1 vs base: body 26 -> 106 bytes, 4 differing spans, regs None -> None, stack None -> None; opcodes added [610, 13564, 17880] removed []
- v2 vs base: body 26 -> 118 bytes, 4 differing spans, regs None -> None, stack None -> None; opcodes added [610, 11079, 13564, 17880] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
