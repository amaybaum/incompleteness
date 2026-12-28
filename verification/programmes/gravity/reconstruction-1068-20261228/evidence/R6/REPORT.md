# Statement review: `Theorem1AnyWindow.lean`
**Verdict: all three FAITHFUL.** Non-vacuous, no hidden hypothesis.

S = whole-number sum of representatives 0…q−1 at the 2d neighbours. d ≥ 2.

- `any_window_no_conserved_quantity`: for ⌊(S+r)/C⌋ − x_before mod q on ℤ^d, C ≥ 2, any r, q ≥ C+2, finite-window densities whose total change is multiplied by a fixed κ each step have zero total change between states differing at finitely many cells.
- `OI_finite_rule_any_window`: same for C = 3, r = 1, κ = 1, real values, every q ≥ 5; d = 3, q = 65536 is an instance.
- `torus_any_window`: on a torus, real or complex E∘F = kE + b, k ≠ 0, forces E constant on *all* states.

Any finite window; densities may differ by cell, but one R must contain all windows. Sums have finite support: no default value enters. Torus: *every* side ≥ 2w+3 (w = window width there).

**Warnings**
- Say "zero total", not "constant densities".
- Not covered: q-torsion values (parity, for q = 65536), quantities kept only on some states, explicit time dependence, larger torus windows, d = 1, D13's Proposition B.
- Signed representatives (even q): r → r − dq (hand check).
