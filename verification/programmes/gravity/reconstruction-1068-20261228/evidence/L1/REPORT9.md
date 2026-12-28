# L1, task 1i: `GravityExactSource.lean`

All three points are proved. rc 0, no warnings, no `sorry`, standard axioms. Used: 526.4 of 560 processor-seconds. C10's Q1 and the formula in Q3 are right.

- `exact_source`: any d, any commutative ring, any a, b, every solution: ρ' − ρ = ΣD_iP_i in every cell; P_i' − P_i = ΣD_jT_ij on every edge; T symmetric. `T_diag`: the diagonal form at the corner.
- `first_law`: with extra terms r the defect is exactly x_{t+1}r_t − x_t r_{t+1}.
- `second_law` (not in C10): the flow's defect is a[x_t(n+i)r_t(n) − x_t(n)r_t(n+i)].
- `OI_unrounded`: a = 1/3, b = 0, d = 3 over ℚ; `exists_solution`: any two starting states give a solution for all ticks.

**Not in Lean:** the size bound for rounding, the sign of ρ, uniqueness, Q2, Q4–Q7.
