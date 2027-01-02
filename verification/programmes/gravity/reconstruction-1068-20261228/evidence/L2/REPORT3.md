# Task 2c: values mod q

**Proved in full: (a), (b), (c), the bijection lemma, and also a finite torus version.** No `sorry`, no own axioms. Axioms: propext, Classical.choice, Quot.sound (`AXIOMS-MOD.txt`). No gap was found in the paper proof; section 4 (going round the wraps) is right.

## Files (compile in this order, 80 s together)
- `Theorem1ModCore.lean` (sha256 e51c1039…): one-step transport, short windows, Lemma N.
- `Theorem1ModWraps.lean` (5371799e…): mirror image, going round the wraps, induction.
- `Theorem1Mod.lean` (51ae7844…): statements on Z^d, bijection lemma.
- `Theorem1ModTorus.lean` (1816ae4b…): torus.

## Statements
Rule: x' = floor((S x + r)/C) - x_before mod q; S is the whole-number sum of the representatives 0..q-1 at the 2d neighbours. C >= 2, any r, any d. Densities may differ from cell to cell. The window covers at most 2j+3 cells along one axis and is finite but free along the others. Condition: **q >= (j+1) C^j + C + 1**.

For C = 3: w <= 3 needs q >= 5; w <= 5 needs q >= 10; w <= 19 needs q >= 59053. For w >= 4 this is Q(w) of D5; for w <= 3 it is K2's sharper bound.

1. `rounded_rule_mod_no_conserved_quantity`: infinite net Z^d, total changes between states that differ at finitely many cells. If the change after a step is κ of the change before it (κ any automorphism of the value group, which must have no q-torsion), the change is always 0.
2. `rounded_rule_mod_no_eigenquantity`: the same for real or complex values and E∘F = kE + const, any k ≠ 0, not only |k| = 1.
3. `window_three_mod` (C = 3, q >= 5) and `window_nineteen_16bit` (C = 3, q = 65536, w <= 19).
4. `torus_no_conserved_quantity`: torus with sides L_i. If E(Fc) = kE(c) + b for **all** states c, then E is the same on all states. Condition on every axis: L_i >= 2 w_i + 3, where w_i is the window size there. K2's paper condition (2w+1) is slightly less strict; not formalised.
5. `bijection_lemma`: as in K2/REPORT-D6.

## Not proved
- Wider windows for fixed q; windows that go round the torus; smaller q.
- Time-dependent quantities mod q (D5, line 48). Only on paper.
- Values in groups with q-torsion, such as Z/q itself.

## Check outside Lean
`sanity.py`: small rings (w = 1, 2), floating-point rank on random states. The conservation equations have rank 75, 120, 175, 504, 1680. This is the full number of independent non-constant totals (counted by hand), as the theorem says. The computer's own comparison rank was one too low in two cases (119, 1679), probably too few random states. The case q = 3, C = 2 lies below the proved bound.

## Docstrings
`Theorem1.lean` now points to the later files and to `linear_rule_conserves_energy`. Proofs unchanged, recompiled; new sha256 is in `REPORT.md`. The torus file was rerun afterwards; the other new files were not.

Processor time for this task: 252 s (402 of 420 in total).
