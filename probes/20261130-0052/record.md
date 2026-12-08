# 20261130-0052  meta/thread_position_kind

- 日時: 2026-11-30T01:08:14
- 系統: metadata / 対象: GPU_METADATA
- 仮説: the property shows up as a metadata word that changes with it
- 変種の作り方: thread_position_in_threadgroup used as well (v1)
- 環境: {"free_gb": 76.6, "swap": "total = 6144.00M  used = 4595.75M  free = 1548.25M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 112 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.840、差分 2 箇所）
- insert @74: `-` → `24a7 1006 2704 0012 2280 af0a 2000 2900 040a 2220 a002 0608 1200`
- replace @80: `10c0 0020` → `1040`

## 観測事実

- v1 vs base: body 88 -> 112 bytes, 2 differing spans, regs None -> None, stack None -> None

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
