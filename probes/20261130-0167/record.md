# 20261130-0167  mem/load_u16

- 日時: 2026-11-30T07:46:58
- 系統: memory / 対象: instruction
- 仮説: the load form for this type and address space
- 変種の作り方: base: device float load; v1: o[t] = float(a[t]);; v2 (other address): o[t] = float(a[t+3]);
- 環境: {"free_gb": 77.5, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 26 | None | None |
| v1 | variant | 96 | None | None |
| v2 | variant | 108 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.361、差分 3 箇所）
- insert @0: `-` → `0e00 0000 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600`
- replace @4: `2706` → `0704 0302 1822 1080 c100 8000 0000 2f00`
- replace @12: `0800` → `2000`
- 増えた命令（番号）: [610, 12105, 13519] / 減った命令: [12104]

### v2（類似度 0.328、差分 3 箇所）
- insert @0: `-` → `0e00 0000 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600`
- replace @4: `2706` → `2707 041a 2500 a302 a080 0100 0704 0300 1802 1080 c100 8000 0000 2f00`
- replace @12: `0800` → `2000`
- 増えた命令（番号）: [610, 11079, 12105, 13519] / 減った命令: [12104]

## 観測事実

- v1 vs base: body 26 -> 96 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [610, 12105, 13519] removed [12104]
- v2 vs base: body 26 -> 108 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [610, 11079, 12105, 13519] removed [12104]

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
