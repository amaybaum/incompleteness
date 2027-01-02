# Task 1k: the basic rule over Z/q
`GravityBasicRule.lean` (Mathlib only) compiles: 15.5 s, no `sorry`, standard axioms. Any commutative ring; ℤ^d or tori.

1. `first_law`, `second_law`, `T_symm`, `exists_solution`; `OI_basic_rule` is d = 3, q = 65536: ρ' − ρ = D·P, P' − P = D·T exactly, T symmetric, every start has a solution.
2. `constraints_with_source`: with T added, D·p = P and s(h) = 2ρ, once true, stay true exactly, for any f. `emb_basic` puts cell states on the half-cell net.
3. `total_rho_kept`: total ρ is kept on tori, with the stated formula.

**Limits.** ρ in ZMod q has no sign or size. For even q, s = 2ρ fixes ρ only mod q/2, and f = h/6 doesn't exist. Not proved: that each x has a constraint-satisfying start; back-reaction on x.
