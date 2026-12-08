# 20261130-0031  op/clz

- 日時: 2026-11-30T01:08:11
- 系統: arith / 対象: instruction
- 仮説: clz adds one integer instruction to the base
- 変種の作り方: base: o[t] = u; v1: o[t] = clz(u); v2 (operands only): o[t] = clz(v)
- 環境: {"free_gb": 76.6, "swap": "total = 6144.00M  used = 4595.75M  free = 1548.25M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 118 | None | None |
| v2 | variant | 118 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.816、差分 2 箇所）
- insert @74: `-` → `2f80 001a 2a00 ab0a 0800 2703 24fa 2d00 a20a 0081 2100 0201 0f80 26a0 0702 8004`
- replace @80: `10c0 0020` → `1040`
- メタデータの変わった語: @180 2→3

### v2（類似度 0.816、差分 2 箇所）
- insert @74: `-` → `2f80 001a 2a00 ab0a 0800 2703 24fa 2d00 a20a 0081 2100 0201 0f80 26a0 0702 8004`
- replace @80: `10c0 0020` → `1040`
- メタデータの変わった語: @180 2→3, @352 1→2

## 観測事実

- v1 vs base: body 88 -> 118 bytes, 2 differing spans, regs None -> None, stack None -> None
- v2 vs base: body 88 -> 118 bytes, 2 differing spans, regs None -> None, stack None -> None

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
