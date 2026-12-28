# Task 2d: any finite window in two or more dimensions

**Proved.** The 19-cell limit remains only for d = 1. `Theorem1AnyWindow.lean` (sha256 4d78dcec…) imports `Theorem1ModTorus.lean`; 19 s. No `sorry`; axioms propext, Classical.choice, Quot.sound.

Rule x' = floor((S x + r)/C) - x_before mod q, whole-number sum of representatives. Conditions: **d >= 2, C >= 2, any r, q >= C + 2, any finite window**.

- `any_window_no_conserved_quantity`: infinite net; if the total change after a step is κ of the change before (κ any automorphism; values without q-torsion), it is 0.
- `torus_any_window`: E(Fc) = kE(c) + b for all states, k ≠ 0, gives E constant. Sides at least 2w + 3, w the window size along that axis.
- `OI_finite_rule_any_window`: C = 3, r = 1, q >= 5, real values, infinite net.

**Route.** The idea is that of D13 section 2 (second forward neighbour, then the steps J >= 1 and J = 0). I ordered cells by x0 + x1 first and x0 second. Then a reach below three steps is enough for my earlier short-window proof. Proposition B itself (only nearest neighbours) is **not formalised**.

**On D13.** I found no error in sections 2 and 3. Lean confirms the method only for the rounding rule: Proposition A for general G, and sections 4 to 6, are not checked.

**Not covered:** d = 1 beyond the old limit, q < C + 2, windows larger than about half the torus, time-dependent quantities mod q.

Processor time: 29 s (431 of 510).
