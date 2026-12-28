# Task 2e: the basic rule (factor 1)
**Proved for d >= 2, every q >= 1, any finite window.** `Theorem1Basic.lean` (sha256 3d23816f…), 15 s; imports `Theorem1AnyWindow.lean`. No `sorry`, standard axioms.

Rule: x' = S x - x_before in Z/q.
- `basic_rule_no_conserved_quantity`: infinite net, values without q-torsion. If the total change after a step is κ of the change before, it is 0.
- `torus_basic_rule`: E(Fc) = kE(c) + b for all states, k ≠ 0, gives E constant. Sides at least 2w + 3.
- `one_dimension_gliders`: d = 1, q >= 2: the number of cells with y(n) ≠ p(n-1) is kept and not constant.

**Why it works.** The J steps now go down to J = 0 without conditions: the leading interaction is additive in p, so q times it is 0.

**Not covered:** Z/q-valued energies, larger windows on a torus, non-additive quantities.

Processor time: 51 s (482 of 560).
