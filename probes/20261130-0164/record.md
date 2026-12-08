# 20261130-0164  op/hmul

- 日時: 2026-11-30T07:46:57
- 系統: arith / 対象: instruction
- 仮説: hmul: the half form of the float instruction
- 変種の作り方: base: o[t] = p; v1: p * q; v2: q * (p+1.0h)
- 環境: {"free_gb": 77.5, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 108 | None | None |
| v2 | variant | 114 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.878、差分 3 箇所）
- insert @68: `-` → `8000 1708 0300 1c02 1080`
- insert @74: `-` → `3803 0502 2220 a402 8400`
- replace @82: `8020` → `8000`
- 増えた命令（番号）: [884, 13519] / 減った命令: -

### v2（類似度 0.832、差分 4 箇所）
- replace @64: `1822` → `1c22`
- insert @68: `-` → `8000 1708 2300 0002 0080`
- insert @74: `-` → `3800 0463 2ea0 a802 0108 1002 1d03 0020`
- replace @82: `8020` → `8000`
- 増えた命令（番号）: [798, 884, 13519] / 減った命令: -

## 観測事実

- v1 vs base: body 88 -> 108 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [884, 13519] removed []
- v2 vs base: body 88 -> 114 bytes, 4 differing spans, regs None -> None, stack None -> None; opcodes added [798, 884, 13519] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
