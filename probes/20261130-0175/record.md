# 20261130-0175  ctl/branch

- 日時: 2026-11-30T07:46:59
- 系統: control / 対象: instruction
- 仮説: a data-dependent branch and a loop
- 変種の作り方: base: o[t] = x; v1: if (x > y) o[t] = x; else o[t] = y*3; v2: loop of b[t] iterations
- 環境: {"free_gb": 77.5, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 116 | None | None |
| v2 | variant | 236 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.784、差分 4 箇所）
- insert @60: `-` → `2f08 0302 1822 1040`
- replace @64: `1822 10c0` → `0002 00c0`
- insert @74: `-` → `2900 0550 2a80 ac12 0b01 1000 0010 0201 1f05 8008 0220`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [3320, 10605, 13555] / 減った命令: -

### v2（類似度 0.457、差分 5 箇所）
- replace @56: `1ca0` → `0ca0`
- replace @60: `0f04 0302` → `3f08 0300`
- insert @66: `-` → `1040 3f82 0412 2980 a902 0883 0030 3700 003a 2e00 a102 3881 0034 0000 3702 041a 2900 a302 a880 2000 3702 043a 2d00 a202 8880 2100 0a03 2380 0600 0702 0000 2b00 0000 1e00 020e 3e50 190e 0000 0000 0000 3f04 0300 1802`
- replace @74: `0f00 0302` → `5b00 0000 9e60 010e 0020 1782 0022 0a80 8f1a 0800 3701 041a 2d00 a312 a082 2100 0a0b 2203 0500 2907 120f fe00 000e 5e7f f91e 1f00 ffc7 ff7f be03 400e 3e03 400e 2f00 0300`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [478, 482, 574, 574, 597, 597, 598, 602, 603, 2212, 11079, 11082, 11169, 11170, 11724, 12104, 12592, 13555, 17165] / 減った命令: -

## 観測事実

- v1 vs base: body 88 -> 116 bytes, 4 differing spans, regs None -> None, stack None -> None; opcodes added [3320, 10605, 13555] removed []
- v2 vs base: body 88 -> 236 bytes, 5 differing spans, regs None -> None, stack None -> None; opcodes added [478, 482, 574, 574, 597, 597, 598, 602, 603, 2212, 11079, 11082, 11169, 11170, 11724, 12104, 12592, 13555, 17165] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
