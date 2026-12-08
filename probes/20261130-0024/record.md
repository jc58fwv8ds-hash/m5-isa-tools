# 20261130-0024  op/imad

- 日時: 2026-11-30T01:08:10
- 系統: arith / 対象: instruction
- 仮説: imad adds one integer instruction to the base
- 変種の作り方: base: o[t] = u; v1: o[t] = u * v + 7u; v2 (operands only): o[t] = v * u + 9u
- 環境: {"free_gb": 76.6, "swap": "total = 6144.00M  used = 4595.75M  free = 1548.25M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 108 | None | None |
| v2 | variant | 108 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.857、差分 3 箇所）
- insert @66: `-` → `1040 2f08 0302 1802`
- insert @74: `-` → `2f00 043a 2100 a102 2880 2400 0702`
- replace @80: `10c0 0020` → `1040`

### v2（類似度 0.857、差分 3 箇所）
- insert @66: `-` → `1040 2f08 0302 1802`
- insert @74: `-` → `2f00 043a 2100 a102 2880 2400 0902`
- replace @80: `10c0 0020` → `1040`

## 観測事実

- v1 vs base: body 88 -> 108 bytes, 3 differing spans, regs None -> None, stack None -> None
- v2 vs base: body 88 -> 108 bytes, 3 differing spans, regs None -> None, stack None -> None

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
