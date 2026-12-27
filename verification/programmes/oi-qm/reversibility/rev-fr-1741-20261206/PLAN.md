# L4 unit plan: forward rooted return and the open reversibility rows (#1741)

Planning only. Base read: `origin/main` at `2f8544bbd`. No posit, manuscript, Lean module or registry is changed by this plan.

## 1. Goal link (§A.47)

Serves #1741 (foundational, provisional tier) and §A.29's rule that a substratum posit is kept only where observation forces it or a stated result needs it. The unit decides, at kernel level, the weakest condition from the audit's menu that the rooted periodicity row needs, and makes a recovery or counterexample attempt on one open row. It does not decide whether reversibility is kept: retirement is one possible outcome of the evidence, retention another, and neither is the objective.

**Success criterion** (owner safeguard, quoted): "Establish which results genuinely require reversibility and which survive weaker conditions." Here: kernel promotion of specific audit weakenings, and a decided class for one open (d1)/(d2) row. A row shown to need bijectivity counts on the same footing as one shown not to.

## 2. Question

Setting: finite `V`, `H`, update `F : V × H → V × H`, common hidden prior `p`, rooted maps `Γ_t` as `rootedMap` (`CausalReadback.lean:178` onward) but with `F` a function. Conditions use the audit's menu W1–W7 (`verification/audits/foundations/reversibility-dependency-1741-20261203/RESULT.md` §1.1): G, `F` bijective; W2 on `V × supp p`, every prepared state lies on a cycle of `F`; W4, `Γ_n = 1` for some `n ≥ 1`.

Target (FR family, names chosen to avoid the existing "T1"/"T2" labels of `RootedClassification.lean` and `RootedClassificationT2.lean`):

- **FR-1.** W2 on `V × supp p` implies `Γ_L = 1` and `Γ_{t+L} = Γ_t` for all `t`, `L` the least common multiple of the prepared cycle lengths.
- **FR-2.** Separations: W4 does not imply periodicity (C4); W2 on `V × supp p` is not necessary for periodicity (C2).
- **FR-3.** If `supp p = H`, W2 on `V × supp p` holds iff `F` is bijective.

FR-1 with `pper_has_responseRealization` shows W2-on-support realizations produce exactly the `PPer` families, the same rooted all-time laws as bijective ones.

## 3. Starting point (reused, not repeated)

- The dependency trace is done: the audit above (54 rows; open (d1) rows R16c, R28a; (d2) rows R24-RIGID, R25, R26, R29). Its weakenings are unreviewed paper derivations. R15→ is (c) under W1/W2 with kernel only in bijective form; H12-2 and R28b are (c) under W4, with only H12-2's bound `s ≤ L−1` needing periodicity.
- `verification/programmes/oi-qm/reconstruction/portfolio-followups-914-20261203/03-REVERSIBILITY-ASSESSMENT-RESULT.md`: reviewed forward-map proofs of H6/H7; the six full-carrier rows need bijectivity.
- `verification/programmes/oi-qm/reconstruction/three-plan-reviews-914-20261203/03-REVERSIBILITY-CONSEQUENCES-RESULT.md` (plan accepted, #1741 comment 7392242436); not repeated.
- Kernel, confirmed present: `rootedMap_isRowStochastic`, `PIndivisibleWithin`; `pIndivisible_of_identity_return_of_overlap` (`RecurrenceHorizon.lean:119`, matrix level); `rootedMap_eq_one_of_iterate_return`, `no_stochastic_divisor_of_return_nonperm` (`RootedRecurrenceBridge.lean`, on `RootedRealization` with `step : V × H ≃ V × H`, the latter consuming only `rootedMap R n = 1`); `rootedMap_periodic`, `PPer`, `pper_of_finiteRootedRealizable`; `pper_has_responseRealization`, `finiteRootedRealizable_iff_pper` (Main:664). No kernel declaration takes a non-equivalence rooted step (grep for `RootedRealization` and `step :` under `verification/lean-mathlib`).

## 4. Preserved results (controls)

S ⇒ D, D ⇒ Q_fb, Q_fb ⇒ S and the finite-horizon equivalence of Main §3.4; `finiteRootedRealizable_iff_pper`; `unavoidable_hidden_predictive_memory`, `capacity_floor_of_fun`; the overlap-and-return and routed theorems; the audit's control rows; the audit's §5(iv) finding that no finite-window record separates the finite bijective, finite forward and infinite bijective cases. A contradiction halts the unit.

## 5. Hypotheses and the posit ledger

No premise is added or weakened. W2-on-support and W4 are named theorem conditions. W2-on-support: physical property, every preparable state recurs exactly; mathematical support, consistent; physical, weak (Main:62: Axiom 2 asserts that differentiation recurs, not that every microstate returns); empirical, none. W4: physical property, the visible preparation map returns to the identity; mathematical, consistent; physical, motivated on finite carriers; empirical, testable only at a recurrence time that need not be accessible.

**Two kinds of later revision, kept apart.** (a) *Removal of a redundant premise:* if bijectivity is shown logically unneeded for a stated set of results, dropping it from those results preserves every consequence and has no new prediction to give. Replacing G by W2 on the prepared support is of this kind at rooted level (FR-1, FR-3). (b) *Replacement by a physically different premise*, for example a forward update with transients, whose rooted laws are eventually but not exactly periodic: a different theory. §A.29 asks a Layer-0 revision for at least one independent prediction; whether that clause applies to (a) is the owner's decision at freeze, and (b) is held to it in full. For (b), stated in advance: preserved results are §4; the only candidate prediction identified (a transient prefix before periodicity) cannot be tested by any finite-window record; a variant "bijective wherever a result needs it" is rejected as fit-anything. The unit proposes neither (a) nor (b).

## 6. Decision rule (preregistered)

Verdicts are generated from the build exit status, `#print axioms`, and the controls.

Controls, each a kernel theorem (all-`t` claims over real matrices proved by a short induction on `t`, with `decide`/`norm_num` only for the finite base cases):
- C1: `Fin 2 × Fin 1`, `F(0,·) = (1,·)`, `F(1,·) = (1,·)`: `Γ_t ≠ 1` for all `t ≥ 1`.
- C2: collapse `F(v,h) = (v,h₀)`, prior `δ_{h₁}`: `Γ_t = 1` for all `t`, W2 on support fails.
- C3: a map permuting `V × {h₀}` and merging `V × {h₁}` into it, prior `δ_{h₀}`: W2 on support holds, G fails.
- C4: `V = {0,1}`, `H = {h1,h2,h3}`, prior `δ_{h1}`, `F(a,h1) = (a,h2)`, `F(a,h2) = (a,h3)`, `F(0,h3) = (1,h3)`, `F(1,h3) = (1,h3)`: `Γ_1 = Γ_2 = 1`, and for `t ≥ 3` row 0 of `Γ_t` is `δ_1`, so the family is not periodic.

Outcomes:
- **Positive:** "W2 on the prepared support suffices for R15→; W4 does not (C4); W2 on the support is not necessary (C2); with full-support prior W2 on the support is bijectivity (FR-3)." P-indivisibility for H12-2 and R28b stays at W4; only H12-2's bound needs periodicity. Nothing is established about the six full-carrier rows, infinite carriers, or nature's dynamics.
- **Impossibility:** a model satisfying W2 on the support with a non-periodic family, or a control false as mathematics: the audit's R15→ weakening is refuted.
- **Undecided:** the proofs do not close within the bound; the audit's rows stand.

Follow-on (R29), preregistered. Main:296–328 proves Lemma 2 (channel normal form) and Corollaries 1–2 for one displayed bijective `F₂`-linear update. The tested statement is fixed for a class: *for `F₂`-linear updates `M = [[A, B], [C, D]]` on the region/complement split, with the hidden sector uncorrelated and uniform, `A` invertible and `C A⁻¹ B = 0`, Lemma 2(ii)–(iv) and Corollary 1's normal form and entanglement-breaking criterion (with `s`, `κ`, `w` read from the blocks) hold with no condition on `D`.* Fibrewise injectivity (`ker A ∩ ker C = 0`), the exact condition for `Tr_H[V_F(ρ ⊗ ρ_H)V_F†]` to be trace-preserving with `V_F|z⟩ = |Fz⟩`, is a prerequisite of the channel, not the tested condition. Outcomes: (i) the statement holds: R29 becomes (c) under `A` invertible and `C A⁻¹ B = 0`, an off-menu condition, and within this class global bijectivity of `M` is not needed; (ii) a member of the class with `M` singular breaks one of the named parts: R29 is (d1), recorded with an exact or kernel counterexample; (iii) undecided: (d2) stands. Only the class's own conditions are claimed; non-linear `F` is a separate later question.

## 7. Method

Lean-first, not Lean-only (owner safeguard): kernel work is confined to the rooted family, where it decides a classification. The physical standing of each condition is stated on paper (§5). No new tooling, audit round or cross-lane synchronization.

First cheap decisive check: a module, proposed `OIBridge/ForwardRootedReturn.lean`, importing `CausalReadback`, `RecurrenceHorizon`, `RootedRecurrenceBridge`, `RootedClassification`: `ForwardRootedRealization` (`step : V × H → V × H`, the `RootedRealization` prior fields); `forwardRootedMap`; `RootedRealization.toForward` with `forwardRootedMap R.toForward = rootedMap R`; FR-1 (generalizing `rootedMap_eq_one_of_iterate_return` to returns on the prepared support), FR-2, FR-3 and C1–C4. Settles R15→ at kernel level.

Follow-on 1: R29 as in §6, on paper first, starting from the identity `Φ(|i⟩⟨i'|) = [C(i−i') = 0] E_h |Ai + Bh⟩⟨Ai' + Bh|` for uniform hidden input, in which `D` does not appear (part (i) uses `A` invertible; part (iv) is read as using `C A⁻¹ B = 0`, to be checked), with an exact counterexample over `F₂` if outcome (ii) appears. Chosen over R16c, whose exact one-step condition (IP) the audit already has; over R25 and R24-RIGID, which lie outside Main; and over R26, whose condition (iv) is operational reversibility of the carrier, a different object from bijectivity of the update.

Follow-on 2 (optional, owner's call): recovery attempt on R28a's minimal condition beyond double stochasticity, the audit's swap with prior `δ₀` as standing control.

Stop conditions: a failed control; a §4 result contradicted; a Main root found to need bijectivity beyond the audit's six full-carrier rows (reported to the owner, not acted on); two writer sessions without FR-1 closing; any step outside authorization.

## 8. Scope limits

Finite carriers, rooted preparations, and the one R29 channel. No claim about (REV) carriers, about nature's dynamics, or about finite-window distinguishability. A kernel theorem certifies the implication, not the physical standing of W2 or W4. No manuscript, census anchor or ledger wording changes; a later manuscript citation of new identifiers needs §A.35's registry update in the same change.

## 9. Resources and authority

One writer, one independent non-author reviewer (checks FR statements and C1–C4 against §6, and the R29 verdict). One Lean module of roughly 200–300 lines; ordinary CI only; no dispatch. Current authority is planning only (#914 comment 7461487579); #1741's recorded authorization is paper-only (#914 comment 7369522074), so the Lean execution needs a new owner authorization. §A.50 item 2 does not apply: the plan changes no ledger entry. Item 6 applies only to any later premise change.

## 10. Open risks and the assumption most likely wrong

A consequence of FR-3 rather than a risk: for a non-injective `F`, no full-support rooted experiment satisfies W2 on the prepared support, so Main:62's eventual-image restriction delivers the rooted periodicity results only for priors whose support avoids the transients; C3 exhibits such a prior.

Most likely wrong: that the R29 class is the right one. The conditions `A` invertible and `C A⁻¹ B = 0` are read from Lemma 2's proof, which uses the block structure and the uniform hidden input and does not use unitarity of `U_φ`; so the earlier concern that the coherence conclusion needs full unitarity is closed on that reading. What remains open is whether part (iv)'s group order, or Corollary 1's criterion, uses a further property of the displayed update (for example the form of `L_RR` or the boundary counts behind Corollary 2) that a singular member of the class lacks. If so, outcome (ii) or a narrower class results, and the narrowing is recorded, not fitted.
