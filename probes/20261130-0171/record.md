# 20261130-0171  mem/load_constant_table

- 日時: 2026-11-30T07:46:59
- 系統: memory / 対象: instruction
- 仮説: the load form for this type and address space
- 変種の作り方: base: device float load; v1: o[t] = a[t & 63];; v2 (other address): o[t] = a[(t+3) & 63];
- 環境: {"free_gb": 77.5, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 26 | None | None |
| v1 | variant | 98 | None | None |
| v2 | variant | 110 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.226、差分 3 箇所）
- insert @0: `-` → `0e00 0000 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600`
- replace @4: `2706 0002 2280 af02 0800` → `2306 0780 3030 a302 c08f 0f04 0300 1802 10c0 4100 8000 0000`
- replace @20: `1040` → `10c0 0020`
- 増えた命令（番号）: [442, 610, 13555] / 減った命令: [12104]

### v2（類似度 0.206、差分 3 箇所）
- insert @0: `-` → `0e00 0000 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600`
- replace @4: `2706 0002 2280 af02 0800` → `2707 0418 2d00 a302 a000 0100 2300 0780 3030 a302 c48f 0f04 0300 1802 10c0 4100 8000 0000`
- replace @20: `1040` → `10c0 0020`
- 増えた命令（番号）: [442, 610, 11089, 13555] / 減った命令: [12104]

## 観測事実

- v1 vs base: body 26 -> 98 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [442, 610, 13555] removed [12104]
- v2 vs base: body 26 -> 110 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [442, 610, 11089, 13555] removed [12104]

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
