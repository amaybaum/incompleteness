# D11 independent reviewer step: A1 retirement, Lean component

Reviewer: independent non-author reviewer. Read-only: nothing pushed, committed, commented or dispatched.
Authority: owner decision G3, #1477 comment 7266495982 (amaybaum, 2026-11-30T01:51:14Z). I read it with gh api.
Preregistered scope: route assessment `252e28e4:evidence/reviews-20261128/route-assessment.md`, §4 row D11 and §0 question 4.
The CI part (kernel check, Mathlib bridge build, axiom reports; run 46312192635 on T1″) was already done and is not re-run here.

Objects:
- T1″ = `8c7a5baf8e99126207f3a36c4ba5174dc3cbbcdf`. All signatures below are read from this tree.
- H = `feca0cd4368d8845ea9570f77844df19098b81d8`.
- F = `f0fc684e19319f1ed8a725c84d2d7cc415f97fbd`.

## 1. The J rows

The J rows are the rows with disposition `J` in the A1-EXIT ledger,
`verification/audits/foundations/a1exit-ledger-20261120/rows.json`, rendered in `LEDGER.md` §4 at lines 128–179.
That file is byte-identical at H and T1″. The plan PREREG at F applies those rows through its rewrite rule by
disposition ("J row: the pointer becomes the weaker condition"). Its own `ledger.json` is the edit ledger, not a
classification.

- **Count.** The ledger's summary says J 23, and `rows.json` has 23 J rows: X-13, X-14, X-15, X-17, X-20, X-23,
  X-28, X-30, X-31, X-32, X-33, X-34, X-40, X-41, X-43, X-44, X-50, X-51, X-52, X-53, X-60, X-61 and X-75.
- **Discrepancy.** The route assessment says "20 rows". This is a count discrepancy in the assessment and has no
  effect on this check. All 23 rows were scanned.
- **Lean carrier table.** `rows.json` also has a `lean` key, the ledger's Lean carrier table. Its entries are tied
  to rows; the ones tied to J rows were also read.

Kernel ids cited in J rows:

- **X-14:** `ObservableRigidity.rootedFamily_productLaw`, cited for "any normalized hidden prior … on a measurable
  carrier". The lean table adds `exists_pIndivisibleWithin_of_nonPermutation`, `tv_revives_of_nearReturn` and
  `exists_reviving_return_of_overlap` for X-14 and X-20, with carrier "measurable carrier".
- **X-28:** `CausalReadback.c4r_implies_pIndivisible`, described as "None needed … finite V". The lean table adds
  `RecurrenceHorizon.pIndivisible_of_identity_return_of_overlap`.
- **X-31:** `Equivalence.S_imp_D`, described as "finite hidden spaces are constructed per law". The lean table adds
  `Equivalence.finite_horizon_equivalence`.
- **X-40:** `SubstratumInterfaceAudit.A4`, described as "on an arbitrary additive site group".
  - It also cites LEAN-2(i), "A2–A5 at ZMod 0 = ℤ". These are `waveZ_A2`, `waveZ_A3`, `waveZ_A4Exact`, `waveZ_A4`,
    `waveZ_A5` and `waveZ_A4Exact_int`, through `waveSubstratum_A2/A3/A4Exact/A5`.
  - It also cites `WaveSubstratumUnbounded.waveZ_not_A1` as the infiniteness control.
  - Its "how" column cites `SubstratumInterfaceAudit.a1_of_finite`. That is the source of A1 being removed, and the
    row does not cite it as independent.
- **X-43:** `Staggered.factorization`, described as being on ℤ³, and `ChiralCenterRecovery.scalar_center_chiral_iff`,
  described as "over an arbitrary type".
- **X-44:** "the existing Lean MZ (verification/lean/OI_Structural_Core.lean) covers infinite S". Per Q2's
  RECOVERY.md table, these are `MZ.mz_identity` and `MZ.kernel_equivariant`.
- **X-20 and X-24:** the lean table also ties `RecurrenceHorizon.pIndivisible_of_rooted_identity_return_of_overlap`
  to them, but with carrier "finite V, H (Fintype)". It is not cited as finiteness-independent, because X-20's
  independence rests on (NR). It was read for completeness.

The other 16 J rows cite no kernel id. They rest on paper proofs (R6 T6/T7/T9, PREP, Q1, O-A4) or are "A1-free as
stated", and are outside the Lean check (route assessment §0 q4, D7).

## 2. Signatures (T1″)

Throughout this table:
- "A1 hyp?" asks whether the declaration takes `Substratum.A1` (`def A1 : Prop := Finite 𝒮.Conf`,
  SubstratumInterfaceAudit.lean:84), or an equivalent finiteness of the total system or substratum carrier, as a
  hypothesis: directly, through a section `variable`, or through a required structure field.
- `A1` is a `def … : Prop`, not a class, so it cannot enter as an instance argument.

| # | Kernel id (full name) | File:line | Signature (exact, with in-scope variables) | Finiteness in binders | A1 hyp? | Verdict |
|---|---|---|---|---|---|---|
| 1 | `OIBridge.ObservableRigidity.rootedFamily_productLaw` | lean-mathlib/OIBridge/ObservableRigidity.lean:388 | `section Product` `variable {V H : Type*} [MeasurableSpace V] [MeasurableSpace H]`; `theorem rootedFamily_productLaw (ν : ProbabilityMeasure V) (ρ : ProbabilityMeasure H) (T : (V × H) ≃ᵐ (V × H)) (hpos : ∀ a, 0 < (ν : Measure V).real {a}) (n : ℕ) (a b : V) : rootedFamily (productLaw ν ρ) Prod.fst T (…) n a b = (ρ : Measure H).real {h \| (((T.toEquiv ^ n) (a, h))).1 = b}` | None. The hidden carrier H is an arbitrary measurable space. (`hpos` forces V to have positive-mass atoms, so V is countable; V is the visible alphabet, not the substratum.) | No | PASS |
| 2 | `OIBridge.ObservableRigidity.exists_pIndivisibleWithin_of_nonPermutation` | ObservableRigidity.lean:358 | `section Measured` `variable {S V : Type*} [MeasurableSpace S] [MeasurableSpace V] [MeasurableSingletonClass V] (μ : ProbabilityMeasure S) (X : S → V) (T : S ≃ᵐ S) (hX : Measurable X) (hT : MeasurePreserving T μ μ) (hpos : ∀ a, 0 < rootMass μ X a) [Fintype V] (hcard : 2 ≤ Fintype.card V) (hcompact : IsCompact (closure (Set.range (jointIndicatorOrbit μ X T hX hT)))) [DecidableEq V]`; `theorem exists_pIndivisibleWithin_of_nonPermutation {s : ℕ} (hnonperm : ¬ ∃ σ : Equiv.Perm V, rootedFamily μ X T hpos s = σ.permMatrix ℝ) : ∃ n, s < n ∧ C4r n (rootedFamily μ X T hpos) ∧ PIndivisibleWithin n (rootedFamily μ X T hpos)` | `[Fintype V]` on the visible alphabet only. The carrier S is arbitrary measurable. `hcompact` is the (RIG)-type orbit-compactness condition, not finiteness. | No | PASS |
| 3 | `…ObservableRigidity.exists_reviving_return_of_overlap` | ObservableRigidity.lean:342 | Same section variables as #2; `{s : ℕ} {a b x : V} (hab : a ≠ b) (ha : 0 < rootedFamily μ X T hpos s a x) (hb : 0 < rootedFamily μ X T hpos s b x) : ∃ n, s < n ∧ tv (…s a) (…s b) < tv (…n a) (…n b)` | As #2 | No | PASS |
| 4 | `…ObservableRigidity.tv_revives_of_nearReturn` | ObservableRigidity.lean:88 | `section Matrix` `variable {V : Type*} [Fintype V] [DecidableEq V]`; `{Γ : ℕ → Matrix V V ℝ} {s n : ℕ} {a b x : V} (hsto_s : IsRowStochastic (Γ s)) (hsto_n : IsRowStochastic (Γ n)) (hab : a ≠ b) (hmargin : (1 - Γ n a a) + (1 - Γ n b b) < min (Γ s a x) (Γ s b x)) : tv (Γ s a) (Γ s b) < tv (Γ n a) (Γ n b)` | `[Fintype V]` on the visible alphabet. No substratum or hidden carrier occurs. | No | PASS |
| 5 | `OIBridge.CausalReadback.c4r_implies_pIndivisible` | lean-mathlib/OIBridge/CausalReadback.lean:134 | `section Abstract` `variable {V : Type*} [Fintype V]`; `theorem c4r_implies_pIndivisible (K : ℕ) (Γ : ℕ → Matrix V V ℝ) (h : C4r K Γ) : PIndivisibleWithin K Γ` | `[Fintype V]` on the visible alphabet only, as the ledger states ("finite visible data only"). No substratum carrier occurs. | No | PASS |
| 6 | `OIBridge.RecurrenceHorizon.pIndivisible_of_identity_return_of_overlap` | lean-mathlib/OIBridge/RecurrenceHorizon.lean:119 | `variable {V : Type*} [Fintype V] [DecidableEq V]`; `{Γ : ℕ → Matrix V V ℝ} {n s : ℕ} (hsn : s < n) (hstoch : IsRowStochastic (Γ s)) (hI : Γ n = 1) {a b : V} (hab : a ≠ b) {x : V} (hax : 0 < Γ s a x) (hbx : 0 < Γ s b x) : PIndivisibleWithin n Γ` | `[Fintype V]` visible only | No | PASS |
| 7 | `OIBridge.Equivalence.S_imp_D` | lean-mathlib/OIBridge/Equivalence.lean:422 | `variable {V : Type u} [Fintype V] [DecidableEq V]`; `theorem S_imp_D {K : ℕ} (P : Traj V K → ℝ) (h : Stochastic P) : RevRealizable P` | `[Fintype V]` on the visible alphabet. The finite hidden type `Hid` with field `fH : Fintype Hid` of `RevReal` appears only in the conclusion: it is a constructed witness (∃ R : RevReal V K), not a hypothesis. This matches the ledger's "constructed finite witness, not an assumption on nature". | No | PASS |
| 8 | `OIBridge.Equivalence.finite_horizon_equivalence` | Equivalence.lean:462 | Same variables; `{K : ℕ} (P : Traj V K → ℝ) : (Stochastic P ↔ RevRealizable P) ∧ (RevRealizable P ↔ QfbRealizable P) ∧ (QfbRealizable P ↔ Stochastic P)` | As #7. The finite carriers occur inside the classes being characterized. | No | PASS |
| 9 | `OIBridge.SubstratumInterfaceAudit.Substratum.A4` (def) | lean-mathlib/OIBridge/SubstratumInterfaceAudit.lean:98 | `variable (𝒮 : Substratum)`; `def A4 (G : Subgroup (Equiv.Perm 𝒮.Conf)) : Prop := ∀ v : 𝒮.ι, ∃ g ∈ G, ∀ x : 𝒮.Conf, 𝒮.φ (shiftBy v x) = g (shiftBy v (𝒮.φ x))`. Structure: `Substratum where ι : Type; V : Type; [decι : DecidableEq ι]; [addι : AddCommGroup ι]; [addV : AddCommGroup V]; R : Rule ι V`. `Rule` (SecondOrderLayer.lean:198) has fields `F`, `N : ι → Finset ι`, `infl : ι → Finset ι`, `dep` and `mem_infl`. | None on ι, V or Conf. The `Finset` read and influence sets are local finiteness (finite read sets, posit (xiii)), not total finiteness. | No | PASS |
| 10 | LEAN-2(i): `OIBridge.SubstratumInterfaceAudit.WaveUnbounded.waveZ_A2`, `waveZ_A3`, `waveZ_A4Exact`, `waveZ_A4`, `waveZ_A5`, `waveZ_A4Exact_int` | lean-mathlib/OIBridge/WaveSubstratumUnbounded.lean:45, 48, 51, 54, 58, 62 | `variable (d q : ℕ) (α : ZMod q)`; e.g. `theorem waveZ_A4 : (waveSubstratum d 0 q α).A4 ⊥`, `theorem waveZ_A5 : (waveSubstratum d 0 q α).A5`, `theorem waveZ_A4Exact_int (v : Fin d → ℤ) (c : (Fin d → ℤ) → ZMod q) : waveF d 0 q α (shiftBy (ι := Fin d → ℤ) v c) = shiftBy (ι := Fin d → ℤ) v (waveF d 0 q α c)`. The underlying `waveSubstratum_A2/A3/A4Exact/A5` (SubstratumInterfaceAudit.lean:190–216) take only `(d L q : ℕ) (α : ZMod q)`, with no `[NeZero L]`. | None: sites `Fin d → ZMod 0 = Fin d → ℤ` | No | PASS |
| 11 | `OIBridge.SubstratumInterfaceAudit.WaveUnbounded.waveZ_not_A1` (ledger spelling: `WaveSubstratumUnbounded.waveZ_not_A1`, by module name) | WaveSubstratumUnbounded.lean:70 | `theorem waveZ_not_A1 (hd : 0 < d) [Nontrivial (ZMod q)] : ¬ (waveSubstratum d 0 q α).A1` | None. A1 occurs only in the negated conclusion: the theorem refutes A1 and does not assume it. | No (refutes A1) | PASS |
| 12 | `OIBridge.ChiralCenterRecovery.scalar_center_chiral_iff` | lean-mathlib/OIBridge/ChiralCenterRecovery.lean:214 | `variable {R : Type u} [Rng R]` (the module-local `Rng` class: ring axioms only); `theorem scalar_center_chiral_iff {X : Type v} [DecidableEq X] (parity : X → Bool) (D : X → X → R) (hD : OddSupported parity D) (hpos : ∃ i, parity i = true) (hneg : ∃ i, parity i = false) (h2 : NoTwoTorsion (R := R)) (m p : R) : ChiralEntries parity (addScalarCenter parity D m p) ↔ m = Rng.zero ∧ p = Rng.zero` | None: X is an arbitrary type with decidable equality | No | PASS |
| 13 | `Staggered.factorization` | lean/OI_Staggered_Relations.lean:458 | `namespace Staggered` `variable {R : Type u} [Rng R] (g : Gens R)`; `theorem factorization (n : Nat) : sumL (axes g n) * sumL (axes g n) = sqS g n`. `Gens` (:124) has only algebraic relation fields: `e t s : Nat → R`, involution, commutation and anticommutation. | None: R is any `Rng`. `n` counts axes (the dimension), not sites. | No | PASS |
| 14 | `MZ.mz_identity` | lean/OI_Structural_Core.lean:276 | `namespace MZ` `variable {R : Type u} [Rng R]`; `theorem mz_identity {U P : R} (hP : P * P = P) (t : Nat) : P * opow U (t + 1) = Am U P * (P * opow U t) + (Bm U P * Kk U P t + Bm U P * (opow (Dm U P) t * Qm P))` | None: any ring | No | PASS |
| 15 | `MZ.kernel_equivariant` | lean/OI_Structural_Core.lean:292 | `theorem kernel_equivariant {U P Rr : R} (hUR : U * Rr = Rr * U) (hPR : P * Rr = Rr * P) (m : Nat) : (Bm U P * (opow (Dm U P) m * Cm U P)) * Rr = Rr * (Bm U P * (opow (Dm U P) m * Cm U P))` | None: any ring | No | PASS |

Read for completeness; none of these is cited as finiteness-independent:

| Kernel id | File:line | Signature | Note |
|---|---|---|---|
| `SubstratumInterfaceAudit.Substratum.a1_of_finite` | SubstratumInterfaceAudit.lean:109 | `theorem a1_of_finite [Finite 𝒮.ι] [Finite 𝒮.V] : 𝒮.A1` | Cited in X-40's "how" column as the finite clause being removed. It proves A1 and does not assume it. |
| `RecurrenceHorizon.pIndivisible_of_rooted_identity_return_of_overlap` | RecurrenceHorizon.lean:148 | `variable {V H : Type*} [Fintype V] [DecidableEq V] [Fintype H]`; `(R : RootedRealization V H) {n s : ℕ} (hsn : s < n) (hI : rootedMap R n = 1) … : PIndivisibleWithin n (rootedMap R)` | Has `[Fintype H]`, a finite hidden carrier. The ledger lists its carrier as "finite V, H (Fintype); exact return" (X-20/X-24), not as independent. X-20's A1-free form rests on (NR), with #2 as the measurable-carrier kernel form. Consistent. |

## 3. Kernel-wide: theorems that take A1 as a hypothesis

The search covered every `.lean` file under `verification/lean` and `verification/lean-mathlib` at T1″, 252 files.
- It grepped the word `A1` and `A1Realized`/`A1A2Realized`.
- It grepped `Finite …Conf` and `Infinite …Conf`.
- It checked every non-comment hit by hand.

Every declaration that mentions the predicate either proves it or refutes it:

- **Definitions:** `Substratum.A1` (SubstratumInterfaceAudit:84); `ManuscriptAxioms.A1Realized` (:76), the
  realized-core image, a card statement about `Core`; `A1A2Realized` (:90).
- **Proving A1 (conclusion):**
  - `a1_of_finite` (SubstratumInterfaceAudit:109);
  - `waveSubstratum_A1 [NeZero L] [NeZero q]` (:185);
  - `obs_a1` (:786, section `Observer` with `[Fintype 𝒮.ι] [Fintype 𝒮.V]`);
  - `HexLatticeGas.hexSubstratum_A1` (:312);
  - `A6Instantiation.pk3a_A1 [NeZero L] [NeZero q]` (:276);
  - `ManuscriptAxioms.a1_every_theory` (:94), `substratumTheory_A1` (:98) and `substratumTheory_A1A2` (:107).
- **Refuting A1 (`¬ ….A1` conclusion):** `WaveUnbounded.waveZ_not_A1` (WaveSubstratumUnbounded:70) and
  `A6Instantiation.cx3b_complex_not_A1` (:512).
- **Not the predicate:** `OI_Structural_Core.susskind3 (A0 A1 A2 …)`. Here `A1` is a bound ring element.

No theorem in the kernel takes `A1`, `A1Realized`, `A1A2Realized` or `Finite 𝒮.Conf` as a hypothesis. This agrees
with the route assessment's lexical finding, now checked at T1″. `A1` is a `Prop`-valued def and not a class, so it
cannot enter implicitly as an instance.

## 4. The kernel is unchanged between H and T1″ outside comments

`git diff --name-only H T1″ -- verification/lean verification/lean-mathlib` lists 12 `.lean` files, all in
`lean-mathlib/OIBridge/` (raw diff +50/−50 lines), and two probe `.py` files that are not kernel sources. No
lakefile, toolchain or manifest changed.

I compared the files directly. The script, `SP/rv-d11/tools/strip_cmp.py`, does this:
- It removes Lean comments: nested `/- … -/` (doc and module docs included) and `--` line comments.
- It respects string literals.
- It compares the remaining text at H and T1″.

Result (`SP/rv-d11/cmp/strip_cmp.out`): all 12 files are EXACT, meaning byte-identical outside comments, not merely
equal after whitespace normalization. Output: `ALL_COMMENT_ONLY`.

Controls, on SubstratumInterfaceAudit.lean (`SP/rv-d11/tools/ctrl.py`):
- a code mutation (`Finite` → `Infinite` in `def A1`) is detected;
- a docstring rewrite containing `--` and quotes is ignored;
- an inserted line comment is ignored after normalization.

All three behaved as required. Every signature in §2 is therefore identical at H.

## 5. Observations (not D11 failures)

- **Route-assessment count.** It says "20" J rows; the ledger has 23. This is an editorial discrepancy in the
  assessment.
- **Ledger spellings.** The ledger writes `WaveSubstratumUnbounded.waveZ_not_A1` and `Staggered.factorization`
  without full namespaces. They resolve to `OIBridge.SubstratumInterfaceAudit.WaveUnbounded.waveZ_not_A1` and to
  `Staggered.factorization` in the plain-core file.
- **What the kernel statements are.** X-43's "Staggered.factorization on functions ℤ³ → ℤ" and X-44's "covers
  infinite S" rest on abstract ring statements.
  - That the concrete ℤ³ operators satisfy `Gens` is certified by the companion probe, not by the kernel.
  - D11 asks only that the cited signatures carry no finiteness hypothesis, and they carry none.

## Overall verdict

**PASS.**
- Every kernel id that a J row cites as finiteness-independent (§2, #1–#15) has no `A1` hypothesis and no
  finiteness hypothesis on the substratum or total-system carrier. The finiteness binders that do occur are on the
  visible alphabet (#2–#8) or are local read sets (#9).
- No theorem in the kernel takes `A1` as a hypothesis.
- The Lean sources at T1″ equal H outside comments.
