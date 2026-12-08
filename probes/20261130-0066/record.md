# 20261130-0066  mm/m16_n32_k32_int8

- 日時: 2026-11-30T01:08:16
- 系統: matrix / 対象: instruction
- 仮説: the matmul2d run differs from 16x32x32 half only where m16_n32_k32_int8 differs
- 変種の作り方: base: matmul2d 16x32x32 half->float; v1: 16x32x32 int8_t->int32_t
- 環境: {"free_gb": 76.6, "swap": "total = 6144.00M  used = 4595.75M  free = 1548.25M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 422 | None | None |
| v1 | variant | 582 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.371、差分 26 箇所）
- replace @0: `b482` → `2482`
- replace @6: `a022 9300` → `a03a 6300`
- replace @12: `2786 009a` → `2784 007a`
- replace @26: `3782 009a` → `3780 007a`
- replace @72: `2302 078a 5830` → `2300 0788 58f0`
- replace @130: `4700` → `2700`
- replace @138: `1080 8000 6700` → `10a0 0004 3700`
- replace @150: `1080 8100` → `10a0 0104`
- メタデータの変わった語: @236 96→80, @248 26→23

## 観測事実

- v1 vs base: body 422 -> 582 bytes, 26 differing spans, regs None -> None, stack None -> None

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
