# REV-FR: forward rooted return and the R29 class (#1741)

**Standing.** A research record on branch `research/rev-fr-1741-20261206`, landed on `main` with its successor records by the REV-INTEG integration (#1741). It executes the unit plan `PLAN.md` (the text of #1741 comment 7461641276 without its preface and attribution footer) under the owner's approval at #914 comment 7461857781 and #1741 comment 7461858109 (owner `amaybaum`, 2026-12-06T17:43:52Z and 17:43:54Z): "Run the plan as posted: one Lean module plus the R29 follow-on, on a research branch, results posted on #1741 with one independent review. No merge, no premise change." No manuscript, posit-ledger entry, `OIBridge` file, census registry or `AGENTS.md` text is changed. One independent non-author review, of head `123b66f9305e4ce3bd79715066295d9a5d69b074`, returned REVISE with four wording fixes and no verdict changed; the fixes are applied at `6944afc7d96158f105254bc2f5eb9b2617385b59`, and the review record is `REVIEW.md` (provenance in `REVIEW-PROVENANCE.md`).

**Goal link (§A.47).** Serves #1741 (foundational, provisional tier) and §A.29's rule that a substratum posit is kept only where observation forces it or a stated result needs it. The unit decides, at kernel level, the weakest condition from the audit's menu that the rooted periodicity row R15→ needs, and decides a class for the (d2) row R29. It does not decide whether reversibility is kept.

**Base.** `origin/main` at `2f8544bbd283031068d58b85402967915ad7ea9e`.

**Files.**

| File | Content |
|-|-|
| `ForwardRootedReturn.lean` | the Lean module: FR-1, FR-2, FR-3, controls C1–C4 |
| `r29_class_enum.py` | exact enumeration for the R29 follow-on |
| `PLAN.md` | the executed plan |
| `RESULT.md` | this record |

## 1. Recipe

Lean, from `verification/lean-mathlib`, with the pinned Mathlib (`v4.33.0`, `db584cd6`) and the imported `OIBridge` modules built (`OIBridge.CausalReadback`, `OIBridge.RecurrenceHorizon`, `OIBridge.RootedRecurrenceBridge`, `OIBridge.RootedClassification`, `OIBridge.RootedClassificationAllTime` and their imports):

```
lake env lean ../programmes/oi-qm/reversibility/rev-fr-1741-20261206/ForwardRootedReturn.lean
```

Prerequisite: `lake build OIBridge.CausalReadback OIBridge.RecurrenceHorizon OIBridge.RootedRecurrenceBridge OIBridge.RootedClassification OIBridge.RootedClassificationAllTime`. The module lies outside the Lake project, so CI does not build it.

Expected: exit status 0; no error and no warning; no `sorry`, `admit` or `native_decide` in the file; every `#print axioms` line lists only `propext`, `Classical.choice` and `Quot.sound`, or a subset.

R29 enumeration, from this directory:

```
python3 -I r29_class_enum.py
```

Expected: exit status 0 and the last line `VERDICT: every check holds on every enumerated member; controls green`.

## 2. Lean results

**Outcome.** Run as the toolchain's `lean` on this file with `LEAN_PATH` set to the pinned Mathlib package builds and to the imported `OIBridge` modules compiled from the base, which is what `lake env lean` supplies: exit status 0, no error, no warning. The file contains no `sorry`, `admit` or `native_decide`. There are 22 `#print axioms` lines: 19 read `[propext, Classical.choice, Quot.sound]`, and `c2Step_iterate_fst`, `c2Step_iterate_succ`, `c4Step_iterate_three` read `[propext, Quot.sound]`. Every line is within the permitted set.

**Setting.** `ForwardRootedRealization V H`: a function `step : V × H → V × H`, a nonnegative normalized prior on `H` common to every root. `forwardRootedMap R t a j = ∑ h, [ (step^[t] (a, h)).1 = j ] prior h`. `RootedRealization.toForward` reads a bijective realization as a forward one, and `forwardRootedMap_toForward : forwardRootedMap R.toForward = rootedMap R` holds by `rfl`. W2 on the prepared support is `ReturnsOnSupport R : ∀ a h, 0 < prior h → ∃ n, 0 < n ∧ step^[n] (a, h) = (a, h)`.

**FR-1** (`fr1_support_return`). Under `ReturnsOnSupport R`, with `L = supportReturnTime R`, the least common multiple of `Function.minimalPeriod step z` over the prepared states `z`: `0 < L`, every prepared state satisfies `step^[L] z = z`, `forwardRootedMap R L = 1`, and `forwardRootedMap R (t + L) = forwardRootedMap R t` for every `t`. Supporting lemmas: `forwardRootedMap_eq_one_of_support_return` (a common return time of the prepared states alone gives `Γ_n = 1`), of which the kernel's `rootedMap_eq_one_of_iterate_return` is recovered as `rootedMap_eq_one_of_iterate_return'`; `forwardRootedMap_add_of_support_return`; `forwardRootedMap_isRowStochastic`; `forwardRootedMap_mem_PPer`.

**FR-1 with `pper_has_responseRealization`** (`forwardReturnRealizable_iff_pper`, `forwardReturnRealizable_iff_finiteRootedRealizable`). A visible family is the rooted family of some finite forward realization satisfying W2 on its prepared support iff it is in `PPer`, iff it is the rooted family of some finite bijective realization. The reverse direction uses `returnsOnSupport_toForward`: a bijective realization returns on every state at `orderOf step`.

**FR-2** (`fr2_separations`). There is a forward realization with `Γ_1 = 1` whose rooted family is not periodic (C4), and one whose rooted family is in `PPer` while W2 on its prepared support fails (C2). `c4_not_returnsOnSupport` records that C4 fails W2 on its support, as FR-1 requires.

**FR-3** (`fr3_full_support`). If `0 < prior h` for every `h`, then `ReturnsOnSupport R ↔ Function.Bijective step`.

## 3. Controls

Hidden labels: the plan's `h₀, h₁` are `0, 1` in `Fin 2`, and its `h1, h2, h3` are `0, 1, 2` in `Fin 3`.

| Control | Plan statement | Kernel theorem | Result |
|-|-|-|-|
| C1 | `Fin 2 × Fin 1`, `F(0,·) = F(1,·) = (1,·)`: `Γ_t ≠ 1` for `t ≥ 1` | `c1_no_return` (also: the family is not periodic) | green |
| C2 | collapse `F(v,h) = (v,h₀)`, prior `δ_{h₁}`: `Γ_t = 1` for all `t`, W2 on support fails | `c2_collapse` (also: the family is in `PPer`) | green |
| C3 | permute `V × {h₀}`, merge `V × {h₁}` into it, prior `δ_{h₀}`: W2 on support holds, G fails | `c3_support_return_not_bijective`, with the swap on `V × {0}` and `F(v,1) = (v,0)` (also: `Γ_1 ≠ 1`, family in `PPer`) | green |
| C4 | the three-state chain with prior `δ_{h1}`: `Γ_1 = Γ_2 = 1`, row 0 of `Γ_t` is `δ_1` for `t ≥ 3`, not periodic | `c4_return_not_periodic` | green |

All-time claims are proved by induction on `t` (`c2Step_iterate_fst`, `c4Step_iterate_three`) or by `Function.iterate_succ_apply'`; `decide` is used only on finite base cases of `Fin 2 × Fin 2` and `Fin 2 × Fin 3`.

## 4. Lean verdict (generated from §2 and §3)

Decision rule (`PLAN.md` §6): the outcome is read from the recipe's exit status, the axiom lines and the controls. Measured: exit status 0; axiom lines within `propext`, `Classical.choice`, `Quot.sound`; C1–C4 proved; FR-1, FR-2, FR-3 proved as stated; no §4 preserved result contradicted (no existing declaration is changed, and `forwardRootedMap_toForward` and `rootedMap_eq_one_of_iterate_return'` agree with the existing bijective layer). The outcome is therefore **positive**, and its preregistered text applies:

> W2 on the prepared support suffices for R15→; W4 does not (C4); W2 on the support is not necessary (C2); with full-support prior W2 on the support is bijectivity (FR-3).

The positive text also carries, unchanged and not re-examined here, the audit's paper classification: P-indivisibility for H12-2 and R28b stays at W4, and only H12-2's bound `s ≤ L−1` needs periodicity. Nothing is established about the six full-carrier rows, infinite carriers, or nature's dynamics. Layer: kernel-checked, for finite carriers and rooted preparations. R15→ moves from "paper derivation (weakening), kernel (bijective form)" to kernel-checked under W2 on the prepared support (this record; the audit's row text is not changed). A kernel theorem certifies the implication, not the physical standing of W2 or W4 (`PLAN.md` §5).

## 5. R29 follow-on

**Statement tested** (`PLAN.md` §6). For `F₂`-linear updates `M = [[A, B], [C, D]]` on the region/complement split (visible `F₂^s`, hidden `F₂^r`), with the hidden sector uncorrelated and uniform, `A` invertible and `C A⁻¹ B = 0`, Lemma 2(ii)–(iv) and Corollary 1's normal form and entanglement-breaking criterion (with `s`, `κ = dim ker C`, `w = rank B` read from the blocks) hold with no condition on `D`.

**Method: exact paper proof, with exhaustive exact enumeration over small cases as control; not Lean.** Reason: plan §9 fixes one Lean module for the unit, and that module is the rooted family. A search of `OIBridge` finds no kernel form of Lemma 2 in the bijective case either (the kernel covers Lemma 1, `BoundaryRank.lean`, and the twirl and separability-threshold layer, `WeylTwirl.lean`, `WeylLift.lean`); a kernel form of the class version would need a new channel layer for a non-unitary `V_F` with partial trace, a second module outside the plan's resource line.

**Paper proof.** Write `z = (i, h)`, `F z = (Ai + Bh, Ci + Dh)`, `V_F|z⟩ = |Fz⟩`, `m = 2^r`, and `Φ(ρ) = Tr_H[V_F(ρ ⊗ I/m)V_F†]`.

1. *Channel.* `Φ(|i⟩⟨i'|) = m⁻¹ ∑_h ⟨Ci'+Dh | Ci+Dh⟩ |Ai+Bh⟩⟨Ai'+Bh| = [C(i−i') = 0] m⁻¹ ∑_h |Ai+Bh⟩⟨Ai'+Bh|`; the `Dh` terms cancel in the inner product, so `D` does not appear. As `h` runs uniformly over `F₂^r`, `Bh` runs uniformly over `im B`, so `Φ(|i⟩⟨i'|) = [C(i−i') = 0] E_{t ∈ im B} |Ai+t⟩⟨Ai'+t|`. `Φ` is completely positive as a composition of `ρ ↦ ρ ⊗ I/m`, conjugation by `V_F` and the partial trace; its trace on `|i⟩⟨i'|` is `[C(i−i') = 0][A(i−i') = 0] = δ_{ii'}` since `A` is invertible, so `Φ` is trace preserving (fibrewise injectivity holds throughout the class).
2. *(ii).* Immediate from step 1.
3. *(iii).* With `X^a Z^b = ∑_i (−1)^{b·i}|i+a⟩⟨i|`, step 1 gives `Φ(X^a Z^b) = [Ca = 0] E_t ∑_i (−1)^{b·i} |Ai+Aa+t⟩⟨Ai+t|`. Substituting `j = Ai + t` (`A` invertible), `b·i = (A^{-T}b)·j + (A^{-T}b)·t`, so the sum is `(−1)^{(A^{-T}b)·t} X^{Aa} Z^{A^{-T}b}`, and `E_{t ∈ im B} (−1)^{(A^{-T}b)·t} = [B^T A^{-T} b = 0]`. Hence `Φ(X^a Z^b) = [Ca = 0][B^T A^{-T} b = 0] X^{Aa} Z^{A^{-T}b}`.
4. *Normal form.* Let `S = im(A⁻¹B) × im Cᵀ ⊆ F₂^{2s}` and `Φ_G = |S|⁻¹ ∑_{(α,β) ∈ S} W ρ W†`, `W = X^α Z^β`. Since `W X^a Z^b W† = (−1)^{α·b + β·a} X^a Z^b`, the character sum over the subspace `S` gives `Φ_G(X^a Z^b) = [(A⁻¹B)ᵀ b = 0][Ca = 0] X^a Z^b`, and `V_A X^a Z^b V_A† = X^{Aa} Z^{A^{-T}b}` for `V_A|i⟩ = |Ai⟩`. Comparing with step 3, `Φ = Ad_{V_A} ∘ Φ_G`. Steps 3 and 4 use `A` invertible and not `C A⁻¹ B = 0`.
5. *(iv).* For `(α, β), (α', β') ∈ S`, `ω = α·β' + β·α'`, and `(A⁻¹Bx)·(Cᵀy) = yᵀ C A⁻¹ B x`. So `S` is isotropic (the Weyl operators of `G` pairwise commute) iff `C A⁻¹ B = 0`, which is the class condition. The Weyl operators `X^α Z^β`, `(α, β) ∈ S`, are pairwise distinct modulo phases, so `|G| = |im(A⁻¹B)| · |im Cᵀ| = 2^{rank B} · 2^{rank C} = 2^{w + s − κ}`.
6. *Corollary 1.* `G` is isotropic of dimension `t = s − κ + w`, so `t ≤ s`, that is `w ≤ κ`, and by the separability-threshold Theorem (kernel: `entanglementBreaking_twirl`, `not_entanglementBreaking_twirl`) `Φ_G` is entanglement-breaking iff `t = s`. Conjugation by the permutation unitary `V_A` preserves the property, so `Φ` is not entanglement-breaking iff `w < κ`.

No step uses `D`, unitarity of `V_F`, or a property of the displayed update beyond `A` invertible and `C A⁻¹ B = 0`. Corollary 2 is outside the tested statement: it uses Lemma 1's boundary bounds, which are specific to the displayed update. Within the class, `M` is singular exactly when `D` is (Schur complement `D − C A⁻¹ B = D`).

**Enumeration.** `r29_class_enum.py` enumerates every member of the class for `(s, r) ∈ {(1,1), (1,2), (2,1), (2,2), (1,3), (3,1)}` and computes `Φ` from its definition (the partial trace summed over hidden basis states; no formula of Lemma 2 enters). For every member it checks in exact rational arithmetic: K0 trace preservation and Choi positivity; P0 the step-1 identity; P2 (ii); P3 (iii) for all `a, b`; PN the normal form on every basis input; P4 (iv): pairwise commutation, distinctness modulo sign, `|G| = 2^{s−κ+w}`, `w ≤ κ`; E1 Corollary 1, independently of the Theorem: for `w = κ` the range of `Φ` is commutative (so `Φ` is diagonal in a fixed output basis, hence measure-and-prepare), for `w < κ` the partial transpose of the Choi matrix is not positive semidefinite; DI the same `Φ` for every `D` at fixed `(A, B, C)`. Countercontrols: X1 a member with `A` invertible and `C A⁻¹ B ≠ 0` must fail commutation; X2 the rule of (iii) with the factor `[Bᵀ A^{-T} b = 0]` dropped must fail on some member; X3 `A` singular with `ker A ∩ ker C ≠ 0` must fail trace preservation; X4 Main's displayed update on a two-site path with `R` one site (bijective) must pass every check.

Output of the recipe (exit status 0, wall time 229 s):

```
R29 class enumeration: A invertible, C A^-1 B = 0, D arbitrary, uniform hidden input
s=1 r=1 members=6 singular_M=3 EB=4 notEB=2 K0=pass P0=pass P2=pass P3=pass PN=pass P4=pass E1=pass DI=pass
s=1 r=2 members=112 singular_M=70 EB=96 notEB=16 K0=pass P0=pass P2=pass P3=pass PN=pass P4=pass E1=pass DI=pass
s=2 r=1 members=120 singular_M=60 EB=36 notEB=84 K0=pass P0=pass P2=pass P3=pass PN=pass P4=pass E1=pass DI=pass
s=2 r=2 members=5568 singular_M=3480 EB=3744 notEB=1824 K0=pass P0=pass P2=pass P3=pass PN=pass P4=pass E1=pass DI=pass
s=1 r=3 members=7680 singular_M=5160 EB=7168 notEB=512 K0=pass P0=pass P2=pass P3=pass PN=pass P4=pass E1=pass DI=pass
s=3 r=1 members=12096 singular_M=6048 EB=0 notEB=12096 K0=pass P0=pass P2=pass P3=pass PN=pass P4=pass E1=pass DI=pass
X1 non-commuting G detected outside the class: pass
X2 mutated rule detected: pass
X3 trace-preservation failure detected (ker A meets ker C): pass
X4 Main's displayed update, two-site path, R one site: pass (kappa=1, w=1, EB=True)
VERDICT: every check holds on every enumerated member; controls green
```

In all, 25,582 members, of which 14,821 have `M` singular.

**Checker defect found and corrected.** The first run of the script reported `P4=FAIL` at `s = 2, 3`. A breakdown of P4's four sub-checks over the `s = 2, r = 1` members showed commutation, order and `w ≤ κ` holding on all 120 and only the fourth failing, on 12. That sub-check compared the translation index set `im(A⁻¹B)` with the phase index set `im Cᵀ` as subsets of one `F₂^s`; but `X^α` and `Z^β` are different operators whenever `(α, β) ≠ 0`, so the comparison tested nothing about `G`, and at `s ≥ 2` the two subspaces can share a nonzero vector. The sub-check was replaced by a direct one, that the Weyl operators indexed by `S` are pairwise distinct modulo sign, and the script was rerun in full; the output above is the rerun. Apart from that sub-check and its line in the module docstring, the script is unchanged. The replaced sub-check was not part of the preregistered decision rule, which fixes Lemma 2(iv) and not its implementation; the property it tested, disjointness of the index sets `im(A⁻¹B)` and `im Cᵀ` in `F₂^s`, is not asserted by Lemma 2(iv), whose count uses only that distinct `(α, β)` give Weyl operators distinct modulo phases. Main's sentence 'The translation and phase families intersect only in the identity' holds for the operator families on every member; the index sets are disjoint for Main's displayed update (X4) but meet nontrivially on 12 of the 120 members at `(s, r) = (2, 1)`. The first run's output was:

```
R29 class enumeration: A invertible, C A^-1 B = 0, D arbitrary, uniform hidden input
s=1 r=1 members=6 singular_M=3 EB=4 notEB=2 K0=pass P0=pass P2=pass P3=pass PN=pass P4=pass E1=pass DI=pass
s=1 r=2 members=112 singular_M=70 EB=96 notEB=16 K0=pass P0=pass P2=pass P3=pass PN=pass P4=pass E1=pass DI=pass
s=2 r=1 members=120 singular_M=60 EB=36 notEB=84 K0=pass P0=pass P2=pass P3=pass PN=pass P4=FAIL E1=pass DI=pass
s=2 r=2 members=5568 singular_M=3480 EB=3744 notEB=1824 K0=pass P0=pass P2=pass P3=pass PN=pass P4=FAIL E1=pass DI=pass
s=1 r=3 members=7680 singular_M=5160 EB=7168 notEB=512 K0=pass P0=pass P2=pass P3=pass PN=pass P4=pass E1=pass DI=pass
s=3 r=1 members=12096 singular_M=6048 EB=0 notEB=12096 K0=pass P0=pass P2=pass P3=pass PN=pass P4=FAIL E1=pass DI=pass
X1 non-commuting G detected outside the class: pass
X2 mutated rule detected: pass
X3 trace-preservation failure detected (ker A meets ker C): pass
X4 Main's displayed update, two-site path, R one site: pass (kappa=1, w=1, EB=True)
VERDICT: a check failed on an enumerated member; controls green
```

Owner approval of the replacement (§A.41): approved by the owner `amaybaum` on 2026-12-06 (option 'Approve replacement (Recommended)'), recorded in #1741 comment 7462387907 and #914 comment 7462387544.

## 6. R29 verdict (generated from §5)

Decision rule (`PLAN.md` §6): (i) the statement holds, (ii) a member of the class with `M` singular breaks a named part, (iii) undecided. Measured: the paper proof closes every named part from the class conditions alone; the exhaustive enumeration found no member breaking any part, across 14,821 singular members; countercontrols X1–X4 green. The outcome is **(i)**, and its preregistered text applies:

> R29 becomes (c) under `A` invertible and `C A⁻¹ B = 0`, an off-menu condition, and within this class global bijectivity of `M` is not needed.

Layer: mathematical derivation on paper for the class, with exhaustive exact finite computation for `s + r ≤ 4` as control; not kernel-checked. Corollary 1's last step uses the kernel's separability-threshold theorems. Only the class's own conditions are claimed; non-linear updates, Corollary 2 and other lattices' updates are not addressed.

## 7. Deviations from the plan

- *Module location.* The plan proposed `OIBridge/ForwardRootedReturn.lean`; the module is in this record directory, as in sibling programme records, and no `OIBridge` file is changed. A later manuscript citation of its identifiers needs §A.35's registry update in the same change and a move into `OIBridge`.
- *One added import.* `OIBridge.RootedClassificationAllTime`, for `pper_has_responseRealization` and `finiteRootedRealizable_iff_pper`, which the plan's §2 names for the identification with `PPer`.
- *Controls strengthened, not changed.* C1 adds non-periodicity; C2 and C3 add membership in `PPer`; C3 adds `Γ_1 ≠ 1`. Each plan statement is proved as written.
- *R29 method.* Paper proof with exact enumeration rather than Lean, for the reason in §5.
- *R29 checker.* One sub-check of P4 was defective and was corrected before the verdict (§5).

## 8. §A.42 item 8 trace

| Reference | Used by | Classification |
|-|-|-|
| #914 comment 7461857781, #1741 comment 7461858109 | authorization | provenance; quoted in Standing |
| #1741 comment 7461641276 | decision rule, controls, R29 statement | support on `main` once this record lands: `PLAN.md` carries the plan's text |
| #914 comments 7461487579, 7369522074 | cited by `PLAN.md` §9 (earlier authority) | provenance |
| `verification/audits/foundations/reversibility-dependency-1741-20261203/RESULT.md` | row classes R15→, R29, H12-2, R28b | support on `main` |
| `papers/Main.md` lines 296–328 (Lemma 2, Corollaries 1–2) | R29 statement | support on `main` |
| `OIBridge` modules imported by `ForwardRootedReturn.lean`, `WeylLift.lean` | kernel dependencies | support on `main` |
| Mathlib `v4.33.0` (`db584cd6`) | proof tools | pinned dependency |
