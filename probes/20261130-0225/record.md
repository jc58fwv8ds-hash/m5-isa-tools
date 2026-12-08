# 20261130-0225  xop/cmp_select_half

- 日時: 2026-11-30T07:47:10
- 系統: operands / 対象: instruction
- 仮説: cmp_select on half: the opcode bits stay, the operand fields change with where the second operand lives
- 変種の作り方: same loads in all kernels; v_reg: two registers, v_imm: an immediate, v_uniform: a constant-buffer scalar, v_tgmem: a threadgroup value
- 環境: {"free_gb": 77.4, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 118 | None | None |
| v_reg | variant | 134 | None | None |
| v_imm | variant | 138 | None | None |
| v_uniform | variant | 138 | None | None |
| v_tgmem | variant | 144 | None | None |

## 機械語の差分（16ビット語単位）

### v_reg（類似度 0.778、差分 7 箇所）
- insert @60: `-` → `1704 0300 1822 1080 8000`
- replace @64: `1c22` → `1c02`
- delete @68: `8000 1704 2300 0002 0080` → `-`
- replace @86: `10e6` → `1006 3202 450a 2300 a002 cc80 8040 2600 8000`
- replace @92: `0706` → `0726`
- replace @96: `8020` → `8000`
- replace @108: `0126` → `0106`
- 増えた命令（番号）: [10737] / 減った命令: -

### v_imm（類似度 0.750、差分 6 箇所）
- insert @60: `-` → `1704 0300 1822 1080 8000`
- replace @64: `1c22 1080 8000 1704 2300 0002` → `0402`
- replace @84: `24a7 10e6` → `2483 0118 2800 a00a 3202 010a 2300 a002 8c92 8a18 0208 ea00`
- replace @92: `0706` → `0726`
- replace @96: `8020` → `8000`
- replace @108: `0126` → `0106`
- 増えた命令（番号）: [10748] / 減った命令: -

### v_uniform（類似度 0.734、差分 6 箇所）
- insert @60: `-` → `1704 0300 1822 1080 8000`
- replace @64: `1c22 1080 8000 1704 2300 0002` → `0402`
- replace @84: `24a7 10e6 170c` → `2483 0118 2800 a00a 3202 450a 2300 a002 0c85 8248 020a 8000 1710`
- replace @92: `0706` → `0726`
- replace @96: `8020` → `8000`
- replace @108: `0126` → `0106`
- 増えた命令（番号）: [10737] / 減った命令: -

### v_tgmem（類似度 0.748、差分 7 箇所）
- replace @60: `1708 0300 1c22` → `2708 2300 1822`
- delete @78: `c100` → `-`
- delete @82: `0000` → `-`
- replace @86: `10e6 170c` → `1426 3309 0601 3268 a302 4080 270c`
- replace @92: `0706 1080` → `0302 0180`
- insert @104: `-` → `170c 0302 0602 0180 c100 8000 0000 1202 1c02 1120`
- replace @108: `0126` → `0106`
- 増えた命令（番号）: [10737, 13189, 17891] / 減った命令: -

## 観測事実

- v_reg vs base: body 118 -> 134 bytes, 7 differing spans, regs None -> None, stack None -> None; opcodes added [10737] removed []
- v_imm vs base: body 118 -> 138 bytes, 6 differing spans, regs None -> None, stack None -> None; opcodes added [10748] removed []
- v_uniform vs base: body 118 -> 138 bytes, 6 differing spans, regs None -> None, stack None -> None; opcodes added [10737] removed []
- v_tgmem vs base: body 118 -> 144 bytes, 7 differing spans, regs None -> None, stack None -> None; opcodes added [10737, 13189, 17891] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
