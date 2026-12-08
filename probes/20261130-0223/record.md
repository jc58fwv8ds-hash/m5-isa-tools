# 20261130-0223  xop/sub_uint

- 日時: 2026-11-30T07:47:10
- 系統: operands / 対象: instruction
- 仮説: sub on uint: the opcode bits stay, the operand fields change with where the second operand lives
- 変種の作り方: same loads in all kernels; v_reg: two registers, v_imm: an immediate, v_uniform: a constant-buffer scalar, v_tgmem: a threadgroup value
- 環境: {"free_gb": 77.4, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 114 | None | None |
| v_reg | variant | 124 | None | None |
| v_imm | variant | 124 | None | None |
| v_uniform | variant | 124 | None | None |
| v_tgmem | variant | 144 | None | None |

## 機械語の差分（16ビット語単位）

### v_reg（類似度 0.807、差分 6 箇所）
- replace @60: `2f08` → `0f04`
- replace @68: `0f04` → `2f08`
- replace @72: `0002 00c0` → `1802 10c0`
- replace @84: `10e6` → `1006 2f00 041a 2500 a202 0881 0100`
- replace @90: `0306 10c0 0020` → `0326 1040`
- replace @106: `0126` → `0106`
- 増えた命令（番号）: [12592] / 減った命令: -

### v_imm（類似度 0.840、差分 5 箇所）
- replace @60: `2f08` → `0f04`
- replace @68: `0f04` → `2f08`
- replace @84: `10e6` → `1006 2f00 041a 2500 a202 4809 0b00`
- replace @90: `0306 10c0 0020` → `0326 1040`
- replace @106: `0126` → `0106`
- 増えた命令（番号）: [12591] / 減った命令: -

### v_uniform（類似度 0.824、差分 5 箇所）
- replace @60: `2f08` → `0f04`
- replace @68: `0f04` → `2f08`
- replace @84: `10e6 2f0c` → `1006 2f00 041a 2500 a202 0885 0300 2f10`
- replace @90: `0306 10c0 0020` → `0326 1040`
- replace @106: `0126` → `0106`
- 増えた命令（番号）: [12592] / 減った命令: -

### v_tgmem（類似度 0.713、差分 3 箇所）
- insert @74: `-` → `0040 34a7 1426 330b 0600 3268 a30a 4080 2f0c 0306 0306 11c0 0020 2751 0006 0000 2f0c 0306 0206`
- replace @82: `34a7 10e6 2f0c 0306 0306 10c0 0020 2751 0006 0000` → `2704 041a 2500 a202 0881 2100`
- replace @106: `0126` → `0106`
- 増えた命令（番号）: [12592, 13237, 17891] / 減った命令: -

## 観測事実

- v_reg vs base: body 114 -> 124 bytes, 6 differing spans, regs None -> None, stack None -> None; opcodes added [12592] removed []
- v_imm vs base: body 114 -> 124 bytes, 5 differing spans, regs None -> None, stack None -> None; opcodes added [12591] removed []
- v_uniform vs base: body 114 -> 124 bytes, 5 differing spans, regs None -> None, stack None -> None; opcodes added [12592] removed []
- v_tgmem vs base: body 114 -> 144 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [12592, 13237, 17891] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
