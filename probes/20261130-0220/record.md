# 20261130-0220  xop/shl_ushort

- 日時: 2026-11-30T07:47:09
- 系統: operands / 対象: instruction
- 仮説: shl on ushort: the opcode bits stay, the operand fields change with where the second operand lives
- 変種の作り方: same loads in all kernels; v_reg: two registers, v_imm: an immediate, v_uniform: a constant-buffer scalar, v_tgmem: a threadgroup value
- 環境: {"free_gb": 77.4, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 118 | None | None |
| v_reg | variant | 146 | None | None |
| v_imm | variant | 146 | None | None |
| v_uniform | variant | 136 | None | None |
| v_tgmem | variant | 162 | None | None |

## 機械語の差分（16ビット語単位）

### v_reg（類似度 0.818、差分 4 箇所）
- replace @84: `24a7 10e6` → `2483 0118 2801 a00a 2b03 0701 3820 a30a c083 3706 0018 2600 a002 4001 2034 0000`
- replace @92: `0706` → `0746`
- replace @96: `8020` → `8000`
- replace @108: `0126` → `0106`
- 増えた命令（番号）: [454, 15343] / 減った命令: -

### v_imm（類似度 0.727、差分 6 箇所）
- insert @60: `-` → `1704 0300 1822 1080 8000`
- replace @64: `1c22 1080 8000 1704 2300 0002` → `0402`
- replace @84: `24a7 10e6` → `2483 0118 2800 a00a 3f00 0418 2d00 a302 a000 2400 3700 0418 2500 a302 a000 2000`
- replace @92: `0706` → `0726`
- replace @96: `8020` → `8000`
- replace @108: `0126` → `0106`
- 増えた命令（番号）: [11089, 11089] / 減った命令: -

### v_uniform（類似度 0.520、差分 8 箇所）
- insert @0: `-` → `1c8a 0827 0700 0300 8044 00a0 4100 8000 0000 b304 0700 5030 a342 c483`
- delete @28: `0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600` → `-`
- insert @60: `-` → `1704 0300 1822 1080 8000`
- replace @64: `1c22 1080 8000 1704 2300 0002` → `0402`
- replace @84: `24a7 10e6 170c` → `2483 0118 2800 a00a 3f02 0018 2600 a002 9004 0034 0000 1710`
- replace @92: `0706` → `0726`
- replace @96: `8020` → `8000`
- replace @108: `0126` → `0106`
- 増えた命令（番号）: [463, 13525, 14982, 14982, 15343] / 減った命令: [610]

### v_tgmem（類似度 0.700、差分 7 箇所）
- replace @60: `1708 0300 1c22` → `2708 2300 1822`
- delete @78: `c100` → `-`
- delete @82: `0000` → `-`
- replace @86: `10e6 170c` → `1426 3309 0601 3268 a302 4080 270c`
- replace @92: `0706 1080` → `0302 0180`
- insert @104: `-` → `170c 0302 1e02 1180 c100 8000 0000 3b03 0701 3820 a302 c483 3706 0018 2600 a002 c000 2034 0000`
- replace @108: `0126` → `0106`
- 増えた命令（番号）: [454, 13189, 15343, 17891] / 減った命令: -

## 観測事実

- v_reg vs base: body 118 -> 146 bytes, 4 differing spans, regs None -> None, stack None -> None; opcodes added [454, 15343] removed []
- v_imm vs base: body 118 -> 146 bytes, 6 differing spans, regs None -> None, stack None -> None; opcodes added [11089, 11089] removed []
- v_uniform vs base: body 118 -> 136 bytes, 8 differing spans, regs None -> None, stack None -> None; opcodes added [463, 13525, 14982, 14982, 15343] removed [610]
- v_tgmem vs base: body 118 -> 162 bytes, 7 differing spans, regs None -> None, stack None -> None; opcodes added [454, 13189, 15343, 17891] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
