# 20261130-0169  mem/load_f4

- 日時: 2026-11-30T07:46:58
- 系統: memory / 対象: instruction
- 仮説: the load form for this type and address space
- 変種の作り方: base: device float load; v1: float4 v = a[t]; o[t] = v.x+v.y+v.z+v.w;; v2 (other address): float4 v = a[t+3]; o[t] = v.x+v.y+v.z+v.w;
- 環境: {"free_gb": 77.5, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 26 | None | None |
| v1 | variant | 106 | None | None |
| v2 | variant | 118 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.182、差分 3 箇所）
- replace @0: `1ca0` → `0e00 0000 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 4ca0`
- replace @4: `2706 0002 2280 af02 0800` → `0f04 0308 782a 1080 4100 8000 0000 2900 040a 2a20 a002 0408 1a00 1901 3805 0903 1807`
- replace @16: `0302` → `0308`
- 増えた命令（番号）: [610, 1020, 1020, 1020, 13582] / 減った命令: [12104]

### v2（類似度 0.167、差分 3 箇所）
- replace @0: `1ca0` → `0e00 0000 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 4ca0`
- replace @4: `2706 0002 2280 af02 0800` → `2707 041a 2500 a302 2082 0100 0f04 0300 780a 1080 4100 8000 0000 2900 040a 2a20 a002 0408 1a00 1901 3805 0903 1807`
- replace @16: `0302` → `0308`
- 増えた命令（番号）: [610, 1020, 1020, 1020, 11079, 13582] / 減った命令: [12104]

## 観測事実

- v1 vs base: body 26 -> 106 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [610, 1020, 1020, 1020, 13582] removed [12104]
- v2 vs base: body 26 -> 118 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [610, 1020, 1020, 1020, 11079, 13582] removed [12104]

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
