# 20261130-0073  shape/max_threads_1024

- 日時: 2026-11-30T01:08:17
- 系統: shape / 対象: GPU_METADATA
- 仮説: max_total_threads_per_threadgroup(1024) changes metadata and register budget
- 変種の作り方: base: no attribute; v1: [[max_total_threads_per_threadgroup(1024)]] on the same body
- 環境: {"free_gb": 76.6, "swap": "total = 6144.00M  used = 4595.75M  free = 1548.25M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 100 | None | None |
| v1 | variant | 100 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 1.000、差分 0 箇所）

## 観測事実

- v1 vs base: body 100 -> 100 bytes, 0 differing spans, regs None -> None, stack None -> None, identical machine code

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
