# 20261130-0126  atomic/tg_add2

- 日時: 2026-11-30T07:02:05
- 系統: memory / 対象: instruction
- 仮説: a threadgroup atomic add (pointer-direct form), and the cost of seq_cst ordering
- 変種の作り方: base: plain load/store; v1: threadgroup atomic add relaxed; v2: seq_cst
- 環境: {"free_gb": 77.5, "swap": "total = 5120.00M  used = 3485.69M  free = 1634.31M  (encrypted)", "therm": "Note: No thermal warning level has been recorded Note: No performance warning level has been recorded"}

## カーネル

| 名前 | 役 | 本体バイト | レジスタ | スタック |
|---|---|---|---|---|

## 機械語の差分（16ビット語単位）

## 観測事実

- compile failed: r to address space 'threadgroup' as a pointer to address space 'device' in 1st argument
atomic_fetch_add_explicit(volatile device coherent(device) _atomic<T> *object, U operand, memory_order order) METAL_CONST_ARG(order) METAL_RELAXED_ORDER(order)
^
/System/Library/PrivateFrameworks/GPUCompiler.framework/Versions/32023/Libraries/lib/clang/32023/include/metal/metal_atomic:2004:1: note: candidate disabled: 'order' argument must be 'metal::memory_order_relaxed' if no 'mem_flags' argument is provided
atomic_fetch_add_explicit(volatile threadgroup _atomic<T> *object, U operand, memory_order order) METAL_CONST_ARG(order) METAL_RELAXED_ORDER(order)
^                                                                                                                        ~~~~~~~~~~~~~~~~~~~~~~~~~~
}


## 推定

- なし（ループは解釈しない）

## 次の候補

- なし

再現: `./repro.sh`
