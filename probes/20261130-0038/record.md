# 20261130-0038  op/hfma

- 日時: 2026-11-30T01:08:12
- 系統: arith / 対象: instruction
- 仮説: hfma: the half form of the float instruction
- 変種の作り方: base: o[t] = p; v1: fma(p, q, 1.0h); v2: fma(q, p, 2.0h)
- 環境: {"free_gb": 76.6, "swap": "total = 6144.00M  used = 4595.75M  free = 1548.25M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 110 | None | None |
| v2 | variant | 110 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.869、差分 3 箇所）
- insert @68: `-` → `8000 1708 0300 1c02 1080`
- insert @74: `-` → `3802 0602 2320 a402 f400 6000`
- replace @82: `8020` → `8000`

### v2（類似度 0.869、差分 3 箇所）
- insert @68: `-` → `8000 1708 0300 1c02 1080`
- insert @74: `-` → `3803 0602 2320 a402 8400 6100`
- replace @82: `8020` → `8000`

## 観測事実

- v1 vs base: body 88 -> 110 bytes, 3 differing spans, regs None -> None, stack None -> None
- v2 vs base: body 88 -> 110 bytes, 3 differing spans, regs None -> None, stack None -> None

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
