# 20261130-0207  xop/fma_float

- 日時: 2026-11-30T07:47:06
- 系統: operands / 対象: instruction
- 仮説: fma on float: the opcode bits stay, the operand fields change with where the second operand lives
- 変種の作り方: same loads in all kernels; v_reg: two registers, v_imm: an immediate, v_uniform: a constant-buffer scalar, v_tgmem: a threadgroup value
- 環境: {"free_gb": 77.5, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 114 | None | None |
| v_reg | variant | 128 | None | None |
| v_imm | variant | 128 | None | None |
| v_uniform | variant | 128 | None | None |
| v_tgmem | variant | 140 | None | None |

## 機械語の差分（16ビット語単位）

### v_reg（類似度 0.793、差分 6 箇所）
- replace @60: `2f08` → `0f04`
- replace @68: `0f04` → `2f08`
- replace @72: `0002 00c0` → `1802 10c0`
- replace @84: `10e6` → `1006 2900 070a 2020 a302 3801 8000 0008 0080`
- replace @90: `0306 10c0 0020` → `0326 1040`
- replace @106: `0126` → `0106`
- 増えた命令（番号）: [2212] / 減った命令: -

### v_imm（類似度 0.826、差分 5 箇所）
- replace @60: `2f08` → `0f04`
- replace @68: `0f04` → `2f08`
- replace @84: `10e6` → `1006 2900 070a 2020 a302 b092 9800 0008 0080`
- replace @90: `0306 10c0 0020` → `0326 1040`
- replace @106: `0126` → `0106`
- 増えた命令（番号）: [2220] / 減った命令: -

### v_uniform（類似度 0.810、差分 5 箇所）
- replace @60: `2f08` → `0f04`
- replace @68: `0f04` → `2f08`
- replace @84: `10e6 2f0c` → `1006 2900 070a 2020 a302 3805 8800 0008 0080 2f10`
- replace @90: `0306 10c0 0020` → `0326 1040`
- replace @106: `0126` → `0106`
- 増えた命令（番号）: [2212] / 減った命令: -

### v_tgmem（類似度 0.724、差分 3 箇所）
- insert @74: `-` → `0040 34a7 1426 330b 0600 3268 a30a 4080 2f0c 0306 0306 11c0 0020 2751 0006 0000 2f0c 0306 0206`
- replace @82: `34a7 10e6 2f0c 0306 0306 10c0 0020 2751 0006 0000` → `0901 1e05 8100 0220`
- replace @106: `0126` → `0106`
- 増えた命令（番号）: [2212, 13237, 17891] / 減った命令: -

## 観測事実

- v_reg vs base: body 114 -> 128 bytes, 6 differing spans, regs None -> None, stack None -> None; opcodes added [2212] removed []
- v_imm vs base: body 114 -> 128 bytes, 5 differing spans, regs None -> None, stack None -> None; opcodes added [2220] removed []
- v_uniform vs base: body 114 -> 128 bytes, 5 differing spans, regs None -> None, stack None -> None; opcodes added [2212] removed []
- v_tgmem vs base: body 114 -> 140 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [2212, 13237, 17891] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
