# 20261130-0016  op/sin

- 日時: 2026-11-30T01:08:09
- 系統: arith / 対象: instruction
- 仮説: sin adds one instruction (or a short sequence) to the base
- 変種の作り方: base: o[t] = x; v1: o[t] = sin(x); v2 (operands only): o[t] = sin(y)
- 環境: {"free_gb": 76.6, "swap": "total = 6144.00M  used = 4595.75M  free = 1548.25M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 198 | None | None |
| v2 | variant | 198 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.587、差分 2 箇所）
- insert @74: `-` → `2980 070a 2820 a30a 1802 8800 0a02 0080 490b 2485 8008 4981 2609 a008 4981 2611 a008 3981 260f a008 2100 24ca 2a20 ac12 0304 1840 3285 2780 8508 1602 3205 2b82 9506 0602 2782 0438 2a20 a60a 1000 2905 3907 2280 070a 2b00 a00a 1283 8214 0010 2200 430a 2300 a002 9604 8308 0090 0000`
- replace @80: `10c0 0020` → `1040`

### v2（類似度 0.587、差分 2 箇所）
- insert @74: `-` → `2980 070a 2820 a30a 1802 8800 0a02 0080 490b 2485 8008 4981 2609 a008 4981 2611 a008 3981 260f a008 2100 24ca 2a20 ac12 0304 1840 3285 2780 8508 1602 3205 2b82 9506 0602 2782 0438 2a20 a60a 1000 2905 3907 2280 070a 2b00 a00a 1283 8214 0010 2200 430a 2300 a002 9604 8308 0090 0000`
- replace @80: `10c0 0020` → `1040`

## 観測事実

- v1 vs base: body 88 -> 198 bytes, 2 differing spans, regs None -> None, stack None -> None
- v2 vs base: body 88 -> 198 bytes, 2 differing spans, regs None -> None, stack None -> None

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
