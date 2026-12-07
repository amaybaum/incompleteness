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

- Full window run `comp/cc2.py` (52 cases, 25.4 CPU-minutes): output `comp/primary.json`
  (SHA-256 `aaa2b105…7455556`). Controls computed there: K1, K2 (with the planted AGL(3,2)), K5,
  K7 green. K4 green; T-D exact check green; R3 provenance green.
- Two-sublattice check `comp/sublattice_check.py` (exhaustive, R1 and R2 at `N ∈ {4, 6, 8}`,
  with R3 as countercontrol): green (`comp/sublattice_check.json`). For `N` even, `φ` exchanges
  the classes `{p_i : i odd} ∪ {c_i : i even}` and its complement, so for R1 and R2
  `G_n(O₁) ≤ Sym(2^N) ≀ S₂` in product action, which contains no 3-cycle (finding; exact finite
  check plus a paper argument).

**Stopped: computation budget.** K3, the independent replay (`comp/replay.py`, SymPy), reproduced
the cases R1 and R2 at degree ≤ 1024, R3 at window (2, 1) under O₀ and O₁, and R3 at window
(2, 2) under O₀, without reporting a mismatch while running (the summary is written only at the
end, so these are not recorded as matches). It then ran
for about 25 CPU-minutes on R3 window (2, 2) under O₁ (degree 256, a group the primary run
identifies as containing Alt) without finishing; SymPy's order computation for that group is the
step that did not complete. The plan's limit is 2 CPU-hours for all computation, and the total had
reached about 1.7 CPU-hours (estimate; the exploratory construction searches were not separately
timed). The replay was stopped. K3 is therefore incomplete, K6 and the verdict script were not
run, and no verdict is stated. The T-D proofs (paper induction over kernel lemmas, checked exactly
for `k ≤ 8`; witnesses use `φ⁻¹`, recurrence flag set) are unchanged and not yet labelled.

Next, after an owner or coordinator decision on the budget: complete K3, for example with the
Alt-identified cases decided by an order-free certificate in the replay, a control change that
needs approval because it is made after the outcome of the primary run is known; then
`comp/verdict.py` with K6, and the full RESULT text.
