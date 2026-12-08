# 20261130-0224  xop/cmp_select_float

- 日時: 2026-11-30T07:47:10
- 系統: operands / 対象: instruction
- 仮説: cmp_select on float: the opcode bits stay, the operand fields change with where the second operand lives
- 変種の作り方: same loads in all kernels; v_reg: two registers, v_imm: an immediate, v_uniform: a constant-buffer scalar, v_tgmem: a threadgroup value
- 環境: {"free_gb": 77.4, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 114 | None | None |
| v_reg | variant | 126 | None | None |
| v_imm | variant | 128 | None | None |
| v_uniform | variant | 126 | None | None |
| v_tgmem | variant | 138 | None | None |

## 機械語の差分（16ビット語単位）

### v_reg（類似度 0.717、差分 6 箇所）
- replace @56: `1ca0` → `0ca0`
- replace @60: `2f08 0302` → `1f04 0300`
- replace @68: `0f04 0302 0002 00c0` → `2f08 0300 1802 10c0`
- replace @84: `10e6` → `1006 3202 470a 2300 a002 1401 8140 2240`
- replace @90: `0306 10c0 0020` → `0326 1040`
- replace @102: `0f00 0302 0126` → `1f00 0300 0106`
- 増えた命令（番号）: [10605] / 減った命令: -

### v_imm（類似度 0.744、差分 6 箇所）
- replace @56: `1ca0` → `0ca0`
- replace @60: `2f08 0302` → `1f04 0300`
- replace @68: `0f04 0302` → `2f08 0300`
- replace @84: `10e6` → `1006 3202 430b 2300 a002 9492 8a08 0209 c000`
- replace @90: `0306 10c0 0020` → `0326 1040`
- replace @102: `0f00 0302 0126` → `1f00 0300 0106`
- 増えた命令（番号）: [10626] / 減った命令: -

### v_uniform（類似度 0.733、差分 6 箇所）
- replace @56: `1ca0` → `0ca0`
- replace @60: `2f08 0302` → `1f04 0300`
- replace @68: `0f04 0302` → `2f08 0300`
- replace @84: `10e6 2f0c` → `1006 3202 470a 2300 a002 1405 8358 2241 2f10`
- replace @90: `0306 10c0 0020` → `0326 1040`
- replace @102: `0f00 0302 0126` → `1f00 0300 0106`
- 増えた命令（番号）: [10605] / 減った命令: -

### v_tgmem（類似度 0.635、差分 5 箇所）
- replace @56: `1ca0` → `0ca0`
- replace @62: `0302` → `0300`
- replace @68: `0f04 0302` → `1f04 0300`
- insert @74: `-` → `0040 34a7 1426 330b 0600 3268 a30a 4080 2f0c 0306 0306 11c0 0020 2751 0006 0000 2f0c 0306 0206`
- replace @82: `34a7 10e6 2f0c 0306 0306 10c0 0020 2751 0006 0000 0f00 0302 0126` → `1203 1e05 0120 1f00 0300 0106`
- 増えた命令（番号）: [10605, 13237, 17891] / 減った命令: -

## 観測事実

- v_reg vs base: body 114 -> 126 bytes, 6 differing spans, regs None -> None, stack None -> None; opcodes added [10605] removed []
- v_imm vs base: body 114 -> 128 bytes, 6 differing spans, regs None -> None, stack None -> None; opcodes added [10626] removed []
- v_uniform vs base: body 114 -> 126 bytes, 6 differing spans, regs None -> None, stack None -> None; opcodes added [10605] removed []
- v_tgmem vs base: body 114 -> 138 bytes, 5 differing spans, regs None -> None, stack None -> None; opcodes added [10605, 13237, 17891] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
