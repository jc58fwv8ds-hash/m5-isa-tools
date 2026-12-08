# 20261130-0219  xop/shl_uint

- 日時: 2026-11-30T07:47:09
- 系統: operands / 対象: instruction
- 仮説: shl on uint: the opcode bits stay, the operand fields change with where the second operand lives
- 変種の作り方: same loads in all kernels; v_reg: two registers, v_imm: an immediate, v_uniform: a constant-buffer scalar, v_tgmem: a threadgroup value
- 環境: {"free_gb": 77.4, "swap": "total = 4096.00M  used = 3232.94M  free = 863.06M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|
| base | base | 114 | None | None |
| v_reg | variant | 136 | None | None |
| v_imm | variant | 136 | None | None |
| v_uniform | variant | 126 | None | None |
| v_tgmem | variant | 156 | None | None |

## 機械語の差分（16ビット語単位）

### v_reg（類似度 0.832、差分 3 箇所）
- replace @84: `10e6` → `1026 2b00 0780 3870 a312 c083 2704 001a 2600 a002 0882 2034 0000`
- replace @90: `0306 10c0 0020` → `0346 1040`
- replace @106: `0126` → `0106`
- 増えた命令（番号）: [442, 15312] / 減った命令: -
- メタデータの変わった語: @184 4→5

### v_imm（類似度 0.800、差分 5 箇所）
- replace @60: `2f08` → `0f04`
- replace @68: `0f04` → `2f08`
- replace @84: `10e6` → `1006 2f00 041a 2d00 a302 2080 2400 2700 041a 2500 a302 2080 2000`
- replace @90: `0306 10c0 0020` → `0326 1040`
- replace @106: `0126` → `0106`
- 増えた命令（番号）: [11079, 11079] / 減った命令: -

### v_uniform（類似度 0.583、差分 7 箇所）
- insert @0: `-` → `1c8a 0827 0f00 0300 8044 00a0 4100 8000 0000 b304 0780 5030 a342 c483`
- delete @28: `0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600 0600` → `-`
- replace @60: `2f08` → `0f04`
- replace @68: `0f04` → `2f08`
- replace @84: `10e6 2f0c` → `1006 2f00 001a 2600 a002 9884 0034 0000 2f10`
- replace @90: `0306 10c0 0020` → `0326 1040`
- replace @106: `0126` → `0106`
- 増えた命令（番号）: [460, 13561, 14982, 14982, 15312] / 減った命令: [610]

### v_tgmem（類似度 0.741、差分 5 箇所）
- replace @74: `00c0 4100 8000 0000` → `0040`
- replace @84: `10e6` → `1426 330b 0600 3268 a30a 4080`
- replace @92: `10c0` → `11c0`
- insert @102: `-` → `2f0c 0306 1a06 10c0 4100 8000 0000 2b00 0780 3870 a30a c483 2704 001a 2600 a002 0881 2034 0000`
- replace @106: `0126` → `0106`
- 増えた命令（番号）: [442, 13237, 15312, 17891] / 減った命令: -

## 観測事実

- v_reg vs base: body 114 -> 136 bytes, 3 differing spans, regs None -> None, stack None -> None; opcodes added [442, 15312] removed []
- v_imm vs base: body 114 -> 136 bytes, 5 differing spans, regs None -> None, stack None -> None; opcodes added [11079, 11079] removed []
- v_uniform vs base: body 114 -> 126 bytes, 7 differing spans, regs None -> None, stack None -> None; opcodes added [460, 13561, 14982, 14982, 15312] removed [610]
- v_tgmem vs base: body 114 -> 156 bytes, 5 differing spans, regs None -> None, stack None -> None; opcodes added [442, 13237, 15312, 17891] removed []

## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
