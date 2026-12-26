# Lean request from A2 (core Lean 4.33, no Mathlib). Order = priority.
1. **Records price, counting form.** Finite types as `Fin`: E a duplicate-free list in `Fin b × Fin x`; P the duplicate-free list of first components. Show `E.length ≤ P.length * x`. Corollary: if `E.length * K ≥ b * x`, `x > 0`, then `b ≤ P.length * K`. (b = q^N states of the boundary, 1/K the weight of the event: the event leaves at least q^N/K boundary states.) This is the support form, not the Shannon form.
2. **Arithmetic of σ.** Naturals: `N*L ≤ S+R → S*(N*L) ≤ S*(S+R)`; with `R ≤ S`: `N*L ≤ 2*S`. (σ = S/N, L = ln q in any common unit.)
3. **Counterexample to "small σ needs biased cells".** q = 2, N = 4: the two constant configurations; count 2 = 2^1; each cell value occurs equally often. `decide`.
Not requested: P3, P4, P7 (need real analysis).
