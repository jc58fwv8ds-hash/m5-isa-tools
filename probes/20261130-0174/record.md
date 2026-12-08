# 20261130-0174  simd/shuffle

- 日時: 2026-11-30T07:46:59
- 系統: control / 対象: instruction
- 仮説: simd_shuffle and simd_sum forms
- 変種の作り方: base: o[t] = x; v1: simd_shuffle(x, t^3); v2: simd_sum(x)
- 環境: {"free_gb": 77.5, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 212 | None | None |
| v2 | variant | 96 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.560、差分 2 箇所）
- insert @74: `-` → `2302 0600 3a28 a312 c080 2300 0700 38a0 a30a 0087 2701 0419 2500 a312 2001 0100 2f80 011a 2800 a80a 0881 3780 011a 2800 a80a 6802 3701 0419 2d00 a31a 6002 1100 3288 2788 8606 0f08 8204 2702 0419 2d00 a312 6002 2100 2780 011a 2800 a80a e803 220e 2f88 8604 0f08 8206 2700 211a 2800 a802 6802 0208 1f08 8600 0f08 8204`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [454, 11089, 11089, 11089, 12340, 12340, 12340, 15078, 15078, 15078, 15078, 17891] / 減った命令: -
- メタデータの変わった語: @180 2→8

### v2（類似度 0.913、差分 2 箇所）
- insert @74: `-` → `2f00 0408 2780 ac02 0802`
- replace @80: `10c0 0020` → `1040`
- 増えた命令（番号）: [16994] / 減った命令: -

## 観測事実

- v1 vs base: body 88 -> 212 bytes, 2 differing spans, regs None -> None, stack None -> None; opcodes added [454, 11089, 11089, 11089, 12340, 12340, 12340, 15078, 15078, 15078, 15078, 17891] removed []
- v2 vs base: body 88 -> 96 bytes, 2 differing spans, regs None -> None, stack None -> None; opcodes added [16994] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
