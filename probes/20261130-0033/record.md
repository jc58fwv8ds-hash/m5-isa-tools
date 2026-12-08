# 20261130-0033  op/umin

- 日時: 2026-11-30T01:08:11
- 系統: arith / 対象: instruction
- 仮説: umin adds one integer instruction to the base
- 変種の作り方: base: o[t] = u; v1: o[t] = min(u, v); v2 (operands only): o[t] = min(v, u+1u)
- 環境: {"free_gb": 76.6, "swap": "total = 6144.00M  used = 4595.75M  free = 1548.25M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 108 | None | None |
| v2 | variant | 112 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.857、差分 3 箇所）
- insert @66: `-` → `1040 2f08 0302 1802`
- insert @74: `-` → `2200 470a 2700 ac02 0081 a000 2038`
- replace @80: `10c0 0020` → `1040`

### v2（類似度 0.800、差分 4 箇所）
- replace @60: `0f04` → `2f04`
- replace @66: `10c0` → `1040 0f08 0302 0002 00c0`
- insert @74: `-` → `2f01 041a 2d00 a30a 2081 2100 0201 1e05 0520`
- replace @80: `10c0 0020` → `1040`

## 観測事実

- v1 vs base: body 88 -> 108 bytes, 3 differing spans, regs None -> None, stack None -> None
- v2 vs base: body 88 -> 112 bytes, 4 differing spans, regs None -> None, stack None -> None

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
