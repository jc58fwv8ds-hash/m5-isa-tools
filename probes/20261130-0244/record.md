# 20261130-0244  mem/load_strided

- 日時: 2026-11-30T07:47:15
- 系統: memory / 対象: instruction
- 仮説: the address arithmetic of strided loads
- 変種の作り方: base: a[t]; v1: a[t*2]; v2: a[t*4+1]
- 環境: {"free_gb": 77.4, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 100 | None | None |
| v2 | variant | 100 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.894、差分 2 箇所）
- insert @60: `-` → `2704 041a 2500 a302 a080 0400`
- replace @62: `0302 1822` → `0300 1802`
- 増えた命令（番号）: [11079] / 減った命令: -

### v2（類似度 0.894、差分 2 箇所）
- insert @60: `-` → `2705 041a 2500 a302 a080 0500`
- replace @62: `0302 1822` → `0300 1802`
- 増えた命令（番号）: [11079] / 減った命令: -

## 観測事実

- v1 vs base: body 88 -> 100 bytes, 2 differing spans, regs None -> None, stack None -> None; opcodes added [11079] removed []
- v2 vs base: body 88 -> 100 bytes, 2 differing spans, regs None -> None, stack None -> None; opcodes added [11079] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
