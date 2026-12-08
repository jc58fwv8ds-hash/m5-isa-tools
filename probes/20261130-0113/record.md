# 20261130-0113  atomic/xor

- 日時: 2026-11-30T07:01:17
- 系統: memory / 対象: instruction
- 仮説: a device atomic xor
- 変種の作り方: base: plain store; v1: atomic_fetch_xor_explicit relaxed; v2 (other address)
- 環境: {"free_gb": 77.5, "swap": "total = 5120.00M  used = 3493.69M  free = 1626.31M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 18 | None | None |
| v1 | variant | 38 | None | None |
| v2 | variant | 50 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.286、差分 3 箇所）
- replace @0: `1ca0` → `0ca0`
- replace @4: `0401` → `2304 0780 3030 a302 c481 1cff 0200 0200 0000`
- replace @8: `0302 0126 1040` → `0300 200e 0cc0 8002 0010`

### v2（類似度 0.235、差分 3 箇所）
- replace @0: `1ca0` → `0ca0`
- replace @4: `0401` → `2705 0418 2d00 a302 2000 2100 2300 0780 3030 a302 c481 1cff 0200 0200 0000`
- replace @8: `0302 0126 1040` → `0300 200e 0cc0 8002 0010`

## 観測事実

- v1 vs base: body 18 -> 38 bytes, 3 differing spans, regs None -> None, stack None -> None
- v2 vs base: body 18 -> 50 bytes, 3 differing spans, regs None -> None, stack None -> None

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
