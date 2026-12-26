# J1 at first order, at second order and exactly

26 December 2026. Written after the report, at the owner's request. It refines the condition J1 of report section 5 and uses only results already in this record. No premise is adopted.

**Setting.** One system at fixed Λ, spherically symmetric, with vacuum at the horizon. *e* is the energy that a visible mode takes, in the lattice law's conserved energy. *m(e)* is the change of the mass seen at the horizon, with m(0) = 0. This mass is the mass parameter of the Schwarzschild–de Sitter solution outside the matter, and its clock is the static time of that solution. With matter present, the clock of the central worldline runs differently at first order in *m*. That leaves the slope alone but changes the quadratic term. *S* is the entropy of the hidden count, and E = c⁴R/G for the empty reference state. β = 8πGσR/(c⁴ε²) is the slope of the boundary count at the empty horizon. The calibration sets it equal to the horizon's thermal slope 2πR/(ħc), which is the relation σ/ε² = c³/(4ħG).

**Horizon side** *(proved from Einstein's equations, as in A/PROOFS.md)*. In units with c = G = 1 the horizon radius obeys r(1 − r²/R²) = 2m. To second order r = R − m − 3m²/(2R), so the area is 4π(R² − 2mR − 2m²). With one entropy σ per area ε², so that β = 8πσR/ε² in those units:

> S(m) = S(0) − βm − βm²/E + O(m³).

**Exchange side.** Write m(e) = a·e + b·e² + O(e³). Then

> S(e) = S(0) − aβ·e − β(b + a²/E)·e² + O(e³).

| Form of J1 | Condition | What it gives | What it leaves open |
|---|---|---|---|
| **First order** | a = 1 | the slope β. Of the three forms of J1, this one suffices for the relation between ħ, ε and σ, for one common ħ (given the same conditions, ε and entropy slope per mode at every horizon) and for the coefficient 1/4. *GR*'s other conditions and J2 to J4 are still needed | the curvature |
| **Second order** | a = 1, b = 0 | also the finite-bath correction exp(−βe²/E) for e much smaller than E | higher orders |
| **Exact** | m(e) = e for every exchange | the whole curve S(e) at fixed Λ | nothing within this setting |

**What follows**
1. The calibration of ħ needs only the first-order form. A failure at second order would not change it.
2. The sign of the finite-bath correction needs the second-order form. If b is of size 1/E, the correction changes by its own size. It vanishes at b = −1/E and has the opposite sign below that. So −2β/E is the curvature of the entropy as a function of the mass seen at the horizon. It is the curvature for the exchanged energy only if b = 0.
3. For a discrete register, exact J1 is the same as equal steps: two energies agree up to one constant exactly when every single step agrees (`same_iff` in X/X.lean, both directions).
4. Every exact form implies the second-order form, and that implies the first-order form. The converses fail: m = e + e²/E meets the first and not the second, and m = e + e³/E² meets the first two and not the exact form.

**Lean.** `J1Orders.lean` checks the algebra: that the trial radius solves the horizon equation up to terms of order m³, the area that follows, the composition of the two expansions, that the first example doubles the quadratic term, and that the second differs from e at every nonzero e, each cleared of denominators. That the second example meets the first two forms, the step from the expansion to a derivative, and the physical setting are on paper.

**Status.** None of the three forms is derived in OI. *GR* §2.3 assumes the identification inside H-count. Its calibration uses only the first-order form.
