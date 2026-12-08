# 20261130-0177  meta/static_threadgroup_memory

- 日時: 2026-11-30T07:47:00
- 系統: metadata / 対象: GPU_METADATA
- 仮説: the property shows up as a metadata word that changes with it
- 変種の作り方: 64 then 256 floats of static threadgroup memory
- 環境: {"free_gb": 77.5, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 88 | None | None |
| v1 | variant | 144 | None | None |
| v2 | variant | 144 | None | None |

## 機械語の差分（16ビット語単位）

### v1（類似度 0.759、差分 1 箇所）
- insert @66: `-` → `1040 2302 0701 3020 a30a c28f 2701 0418 2d00 a30a a000 0100 2300 0700 3060 a30a c48f 0f08 0304 0306 11c0 0020 2751 0006 0000 0f08 0304 1a06`
- 増えた命令（番号）: [454, 454, 466, 11089, 13237, 14209] / 減った命令: -

### v2（類似度 0.759、差分 1 箇所）
- insert @66: `-` → `1040 2302 0701 3020 a30a c2bf 2701 0418 2d00 a30a a000 0100 2300 0700 3060 a30a c4bf 0f08 0304 0306 11c0 0020 2751 0006 0000 0f08 0304 1a06`
- 増えた命令（番号）: [454, 454, 466, 11089, 13237, 14209] / 減った命令: -

## 観測事実

- v1 vs base: body 88 -> 144 bytes, 1 differing spans, regs None -> None, stack None -> None; opcodes added [454, 454, 466, 11089, 13237, 14209] removed []
- v2 vs base: body 88 -> 144 bytes, 1 differing spans, regs None -> None, stack None -> None; opcodes added [454, 454, 466, 11089, 13237, 14209] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
