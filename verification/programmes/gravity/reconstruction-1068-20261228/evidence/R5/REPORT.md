# Statement review 5: `GravityExactSource.lean`
**Verdict: faithful to C10 Q1 and Q3's formula; not vacuous** (every start has a solution). Compiled output present; not rerun.

**Proved** (`exact_source`, `OI_unrounded`): for every solution of OI's unrounded rule (fractions, d = 3), ρ′ − ρ = ΣD_iP_i at every cell and P_i′ − P_i = ΣD_jT_ij on every edge, exactly, with explicit finite-range ρ, P, T and T symmetric.

`first_law`, `second_law`: extra terms, such as rounding errors, give the stated exact defects.

**Places: right.** They are labels in comments; the differences used fit them. T_ii is stored one step off its corner; `T_diag` gives it there.

**Warnings**
- **Not in Lean: Σρ is the known energy**, or that any total is kept. "Energy density" is only a name there.
- ρ reads three ticks. It can be negative (comment only).
- Free waves only. Not covered: values mod q, the bound on rounding defects, coupling to h, gravity.
