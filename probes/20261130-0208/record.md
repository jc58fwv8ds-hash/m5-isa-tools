# 20261130-0208  xop/fma_half

- 日時: 2026-11-30T07:47:06
- 系統: operands / 対象: instruction
- 仮説: fma on half: the opcode bits stay, the operand fields change with where the second operand lives
- 変種の作り方: same loads in all kernels; v_reg: two registers, v_imm: an immediate, v_uniform: a constant-buffer scalar, v_tgmem: a threadgroup value
- 環境: {"free_gb": 77.4, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 118 | None | None |
| v_reg | variant | 130 | None | None |
| v_imm | variant | 134 | None | None |
| v_uniform | variant | 134 | None | None |
| v_tgmem | variant | 146 | None | None |

## 機械語の差分（16ビット語単位）

### v_reg（類似度 0.790、差分 7 箇所）
- insert @60: `-` → `1704 0300 1822 1080 8000`
- replace @64: `1c22` → `1c02`
- delete @68: `8000 1704 2300 0002 0080` → `-`
- replace @86: `10e6` → `1006 3802 0602 2320 a002 c500 8000`
- replace @92: `0706` → `0726`
- replace @96: `8020` → `8000`
- replace @108: `0126` → `0106`
- 増えた命令（番号）: [820] / 減った命令: -

### v_imm（類似度 0.762、差分 6 箇所）
- insert @60: `-` → `1704 0300 1822 1080 8000`
- replace @64: `1c22 1080 8000 1704 2300 0002` → `0402`
- replace @84: `24a7 10e6` → `2483 0118 2800 a00a 3802 0602 2320 a002 8512 9800`
- replace @92: `0706` → `0726`
- replace @96: `8020` → `8000`
- replace @108: `0126` → `0106`
- 増えた命令（番号）: [822] / 減った命令: -

### v_uniform（類似度 0.746、差分 6 箇所）
- insert @60: `-` → `1704 0300 1822 1080 8000`
- replace @64: `1c22 1080 8000 1704 2300 0002` → `0402`
- replace @84: `24a7 10e6 170c` → `2483 0118 2800 a00a 3802 0602 2320 a002 0505 8800 1710`
- replace @92: `0706` → `0726`
- replace @96: `8020` → `8000`
- replace @108: `0126` → `0106`
- 増えた命令（番号）: [820] / 減った命令: -

### v_tgmem（類似度 0.742、差分 7 箇所）
- replace @60: `1708 0300 1c22` → `2708 2300 1822`
- delete @78: `c100` → `-`
- delete @82: `0000` → `-`
- replace @86: `10e6 170c` → `1426 3309 0601 3268 a302 4080 270c`
- replace @92: `0706 1080` → `0302 0180`
- insert @104: `-` → `170c 0302 0602 0180 c100 8000 0000 1002 1e03 8102 0020`
- replace @108: `0126` → `0106`
- 増えた命令（番号）: [820, 13189, 17891] / 減った命令: -

## 観測事実

- v_reg vs base: body 118 -> 130 bytes, 7 differing spans, regs None -> None, stack None -> None; opcodes added [820] removed []
- v_imm vs base: body 118 -> 134 bytes, 6 differing spans, regs None -> None, stack None -> None; opcodes added [822] removed []
- v_uniform vs base: body 118 -> 134 bytes, 6 differing spans, regs None -> None, stack None -> None; opcodes added [820] removed []
- v_tgmem vs base: body 118 -> 146 bytes, 7 differing spans, regs None -> None, stack None -> None; opcodes added [820, 13189, 17891] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
