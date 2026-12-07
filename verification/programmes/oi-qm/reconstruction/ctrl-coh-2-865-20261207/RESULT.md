# CTRL-COH-2: non-affine native rules and approximate continuity (result, in progress)

**Standing.** WIP / UNVERIFIED execution record of `PLAN.md`. Not reviewed, not merged. No
verdict is stated yet: the verdict script has not run over the full set of controls.

## STATUS

Done:
- Provenance (plan §1): the CTRL-COH §3.2 pipeline at `4361bbee` was rerun; its `s32` digest
  equals `digests.s32` of that record's `comp/summary.json`
  (`81974f02…edd1c17`). R3 is `so2-43`, the table `F(l, c, r) = c·(l ∨ r)` (two rules attain
  `1/16`; `so2-43` has the lower index). `comp/cc2.py` recomputes that value (`1/16`) with its own
  implementation.
- T-D (Branch 1) for R1 (`F = l ∨ r`) and R2 (`F = l·r`), operation class O₁: a word family
  realizing the controlled flip `c_0 ↦ c_0 + p_{-5} p_{-9} ⋯ p_{-1-4k}` on every ring with
  `N ≥ 4k + 12` (construction in `comp/td/build2.py`). Proof route: base gates from the
  conjugation identities, the controlled-flip commutator lemma, induction on `k` (paper, to be
  written out); exact ANF verification of the words for `k ≤ 8` on rings up to `N = 50`, and of
  every buildable set of size at most 3 with offsets at most 13 (`comp/td/td_check.py`, green).
  Such a flip moves a fraction `2^{-k}` (H-res) or `w^k` (product prior, `P(1) = w`) of every
  fibre out of it under block sum and block occupation, and its coarse operation is not the
  identity. The witnesses use `φ⁻¹`: recurrence flag set.
- T-D for R3 (`so2-43`, `F = c(l ∨ r)`), O₁: family `c_0 ↦ c_0 + p_{-3} ⋯ p_{-2-k}` on rings
  with `N ≥ k + 12` (`comp/td/build3.py`), exactly verified for `k ≤ 8` (`comp/td_check.json`).
- Lean: `lean/CtrlCoh2.lean` (391 lines) compiles; K4 (C0-C3) green (`comp/lean_controls.json`);
  every audited theorem uses only `propext`, `Classical.choice`, `Quot.sound`.
- Computation `comp/cc2.py`, `comp/groups.py` (§3 groups, δ, controls K1, K2, K5, K7) written and
  smoke-tested on small windows; full run pending.

Next: full `cc2.py` run; independent
replay (K3); verdict script with K6; RESULT text (verdicts, paper proofs of T-D, finding that for
R1/R2 on even rings the group preserves the two-sublattice product decomposition, so T-C's
3-cycle hypothesis fails there); R3 and O₀ remain to be attempted.
