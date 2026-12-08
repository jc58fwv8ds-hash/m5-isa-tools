# 20261130-0034  op/extract_byte

- 日時: 2026-11-30T01:08:11
- 系統: arith / 対象: instruction
- 仮説: extract_byte adds one integer instruction to the base
- 変種の作り方: base: o[t] = u; v1: o[t] = (u >> 8) & 0xFFu; v2 (operands only): o[t] = (v >> 16) & 0xFFu
- 環境: {"free_gb": 76.6, "swap": "total = 6144.00M  used = 4595.75M  free = 1548.25M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 100 | None | None |
| v2 | variant | 104 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.894、差分 2 箇所）
- insert @74: `-` → `2f00 001a 2600 a102 3882 0034 0080`
- replace @80: `10c0 0020` → `1040`

### v2（類似度 0.875、差分 2 箇所）
- insert @74: `-` → `2b01 0702 2a20 a002 2300 0780 3030 a302 c4bf`
- replace @80: `10c0 0020` → `1040`
- メタデータの変わった語: @352 1→2

## 観測事実

- v1 vs base: body 88 -> 100 bytes, 2 differing spans, regs None -> None, stack None -> None
- v2 vs base: body 88 -> 104 bytes, 2 differing spans, regs None -> None, stack None -> None

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
