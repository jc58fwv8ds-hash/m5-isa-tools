# 20261130-0251  ctl/loop_forms

- 日時: 2026-11-30T07:47:16
- 系統: control / 対象: instruction
- 仮説: constant-trip vs dynamic-trip loop bodies
- 変種の作り方: base: straight line; v1: for loop, constant 4 trips; v2: for loop, trip count from data
- 環境: {"free_gb": 77.4, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 106 | None | None |
| v1 | variant | 100 | None | None |
| v2 | variant | 236 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.854、差分 2 箇所）
- delete @66: `1040 2f08 0302 1802` → `-`
- replace @84: `041a 2220 a002 0408 1200` → `05d0 2280 ac02 0b00 2000 0010`
- 増えた命令（番号）: [3320] / 減った命令: [1020, 13555]

### v2（類似度 0.480、差分 5 箇所）
- replace @56: `1ca0` → `0ca0`
- replace @60: `0f04 0302` → `3f08 0300`
- replace @68: `2f08 0302` → `3f82 0412 2980 a902 0883 0030 3700 003a 2e00 a102 7880 0034 0000 3702 041a 2900 a302 a880 2001 3702 043a 2d00 a202 8880 2100 0a03 2380 0600 0702 0000 2b00 0000 1e00 020e 3e50 190e 0000 0000 0000 3f04 0300`
- replace @82: `2900` → `5b00 0000 9e60 010e 0020 1782 0022 0a80 8f1a 0800 3701`
- replace @86: `2220 a002 0408 1200 0f00 0302` → `2d00 a312 a082 2100 0a0b 2203 0500 2907 120f fe00 000e 5e7f f91e 1f00 ffc7 ff7f be03 400e 3e03 400e 2f00 0300`
- 増えた命令（番号）: [478, 482, 574, 574, 597, 597, 598, 602, 603, 2212, 11079, 11082, 11169, 11170, 11724, 12104, 12592, 17165] / 減った命令: [1020]

## 観測事実

- v1 vs base: body 106 -> 100 bytes, 2 differing spans, regs None -> None, stack None -> None; opcodes added [3320] removed [1020, 13555]
- v2 vs base: body 106 -> 236 bytes, 5 differing spans, regs None -> None, stack None -> None; opcodes added [478, 482, 574, 574, 597, 597, 598, 602, 603, 2212, 11079, 11082, 11169, 11170, 11724, 12104, 12592, 17165] removed [1020]

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
