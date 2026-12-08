# 20261206-0001  atomic/tg_add

- 日時: 2026-12-06T17:44:18
- 系統: memory / 対象: instruction
- 仮説: a threadgroup atomic add, and whether using the returned old value changes the instruction
- 変種の作り方: base: plain load/store; v1: threadgroup atomic add relaxed, result unused; v2: same add whose returned old value is used (rerun 12-06: memory_order_seq_cst on a threadgroup atomic does not compile without mem_flags, METAL_RELAXED_ORDER in compiler 32023)
- 環境: {"free_gb": 141.5, "swap": "total = 4096.00M  used = 2552.94M  free = 1543.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 170 | None | None |
| v2 | variant | 212 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.605、差分 3 箇所）
- replace @56: `1ca0` → `0ca0`
- replace @60: `0f04 0302` → `1b00 0000 1f08 0300 0304 1020 2751 0006 0000 1f04 0300`
- replace @74: `0f00 0302` → `3f02 040a 2780 a302 0002 2495 1006 2a04 2b08 4b80 a502 0200 1e00 000e 0f08 0300 0204 04a0 9002 4002 3e02 e00e 2751 0006 0000 1f08 0300 1a04 10a0 4100 8000 0000 1f00 0300`
- 増えた命令（番号）: [466, 466, 574, 597, 602, 11172, 12638, 13240, 14212, 14981, 17026] / 減った命令: -

### v2（類似度 0.493、差分 4 箇所）
- replace @56: `1ca0` → `0ca0`
- replace @60: `0f04 0302` → `1b00 0000 1f08 0300 0304 1020 2751 0006 0000 1f04 0300`
- replace @74: `0f00 0302` → `3f02 040a 2380 a30a 0002 2495 1006 2a04 2b08 4b80 a502 0200 1e00 000e 2f08 2300 0304 04a0 9006 4002 3e02 e00e 2751 0006 0000 3f08 0300 1a04 10a0 4100 8000 0000 3702 040a 2f80 a312 0000 3704 213a 2800 a802 3800 3702 041a 2100 a302 a882 2100 3f02 043a 2100 a302 a880 2100 1f00 0300`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [466, 466, 574, 597, 602, 11082, 11082, 11172, 12670, 13240, 14212, 14981, 15077, 17025, 17026] / 減った命令: -

## 観測事実

- v1 vs base: body 88 -> 170 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [466, 466, 574, 597, 602, 11172, 12638, 13240, 14212, 14981, 17026] removed []
- v2 vs base: body 88 -> 212 bytes, 4 differing spans, regs None -> None, stack None -> None; opcodes added [466, 466, 574, 597, 602, 11082, 11082, 11172, 12670, 13240, 14212, 14981, 15077, 17025, 17026] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
