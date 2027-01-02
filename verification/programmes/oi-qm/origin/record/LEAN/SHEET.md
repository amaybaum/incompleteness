# LEAN, N10: expectations (written before any run)
World: KICK's `real`, `tick`, `Move`, `Insiders`, `begin_`, `out` from N9/LEAN/Ratio.lean, unchanged. Store law `mix : N -> K x R -> K x R`: any maps.
E1. Plan: idle ticks: turn reader, shift its known half to 0, show it (feeds 0, reads the last window digit). At one tick i: do not read, gate with the record, show the reader; then turn and show the record. For EVERY start the final memory names both digits exactly when the forecast of window digit i was right. No exception.
E2. Memory: one start of the store that fits what was seen (N digits) + 2 digits. With reader 2, record 2, window 1: N + 7 digits outside. Expect that no third extra cell is needed.
E3. Chance at the best tick >= 1 - log2(number of store states)/T, and it stays for all later times.
E4. One theorem with both sides: k >= m+3tau+2e+l+5 protects (tables exist), s <= m-7 is open for every law.
E5. Linear law, the same at every tick: chance 1 after N+3 ticks with 3 digits of memory.
Controls: a law with chance exactly 1/q when the plan is not allowed to foretell (T=1); all-0 tables; a false variant must fail.
Would count against: any start where E1 fails; a law needing a premise not listed.
