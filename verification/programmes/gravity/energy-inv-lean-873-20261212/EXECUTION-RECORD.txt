## #873 | Lean Module 1 (ENERGY-INV algebraic core) · Execution record

Owner `amaybaum`, coordinating session, 12 December 2026, received by 19:15 UTC (items 2 to 4 of the owner's decisions, verbatim):

> 2. G-QL deferral
>
> The previous deferral remains in force for further G-QL consolidation except for the expressly authorized Module 1 below.
>
> Module 2 remains deferred.
>
> 3. Overlap with Codex
>
> The algebraic overlap is acceptable provided the resulting theorem is implemented only once.
>
> Coordinate with Codex before implementation. Prefer a reusable theorem available to both research programmes rather than separate equivalent proofs.
>
> 4. Lean execution
>
> I approve Module 1 alone, subject to recording the exact independently accepted plan digest and confirming its precise hypotheses and overlap boundary.
>
> The three-hour and 1,000-line limits are ceilings, not targets.
>
> Use existing Lean and Mathlib infrastructure. Complete one independent non-author result review.
>
> Do not begin Module 2 without a separate decision.

**Accepted plan.** The plan is reproduced below byte for byte without its final newline.

| Document | SHA-256 | Verdict |
|-|-|-|
| Plan (accepted) | `786029fd13ff9ec8bd1e25b447e820560490ba367e96932cd889cee94f5711c3` | |
| Candidate inventory | `1a6b076ac645526cf8b6bcfd33eebd4b03f4530c2511d06330ab908d67e655a4` | |
| Independent plan review (of the first draft, `59ad8082…0229`) | `12f967246cd8491889b2ad58d356ba3241f6237d14732b98a43f4d2ec6d31b28` | ACCEPT WITH NITS |
| Delta check of the corrections | `c43002dd7fd5b8c4f346f22484350bb619812371a3af81f84f19dce7471cf25f` | ACCEPT WITH NITS; its one nit applied |
| Countercontrol check C-8 | `7fb9366ad645562ffafd8e51bc76bd196440d17634618ccf659f818e48c70832` | exits 0 only if it passes |

**Scope of the approval.** Module 1 only: statements A-1 to A-7 with A-5p, and controls C-1 to C-3 (plan §3, §8). Module 2 (the single-torus conservation theorem), the bridge to the OIBridge definitions that belongs to it, and every optional statement that needs the torus are not started. The G-QL deferral stands for everything else: no G-QL, A3-Q or quasi-local statement is formalized. Ceilings: 3 hours elapsed, 1,000 lines, 30 minutes of cumulative local Lean time; Mathlib at the pinned toolchain (`leanprover/lean4:v4.33.0` and the manifest of `verification/lean-mathlib` at `main`), no upgrade, no `sorry`, no added axioms, no `native_decide`. One independent non-author result review.

**Precise hypotheses (plan §3, Module 1).** Here `R_K := AddMonoidAlgebra K (Fin d → ℤ)` is the Laurent ring, `axisA α := ∑ j, (single (e j) α + single (-e j) α)`, `Fhat α := !![0, -1; 1, axisA α]`, `mono y := single y 1`.

### Module 1: the algebraic core (D2, D4)

```lean
-- K : Type*, [CommRing K]; d n : ℕ; α : K; y : Fin d → ℤ; κ : Fin 2 → R_K
theorem Fhat_det : (Fhat (d := d) α).det = 1                                     -- A-1
theorem Fhat_mulVec_injective : Function.Injective (Fhat (d := d) α).mulVec        -- A-2
theorem coeff_trace_pow_axis (j : Fin d) (hn : 1 ≤ n) :                            -- A-3
    (Fhat α ^ n).trace ((n : ℤ) • e j) = α ^ n ∧
    (Fhat α ^ n).trace (-((n : ℤ) • e j)) = α ^ n
theorem trace_eq_of_eigenpattern [IsDomain K] {M : Matrix (Fin 2) (Fin 2) R_K}     -- A-4
    (hM : M.det = 1) (hκ : κ ≠ 0) (h : M.mulVec κ = mono y • κ) :
    M.trace = mono y + mono (-y)
theorem no_eigenpattern_domain [IsDomain K] (hd : 2 ≤ d) (hα : α ≠ 0)              -- A-5 (D2)
    (hn : 1 ≤ n) (y : Fin d → ℤ) (κ : Fin 2 → R_K)
    (h : (Fhat α ^ n).mulVec κ = mono y • κ) : κ = 0
theorem no_eigenpattern_prime (p : ℕ) [Fact p.Prime] (hd : 2 ≤ d)                  -- A-5p
    (α : ZMod p) (hα : α ≠ 0) (hn : 1 ≤ n) (y : Fin d → ℤ)
    (κ : Fin 2 → AddMonoidAlgebra (ZMod p) (Fin d → ℤ))
    (h : (Fhat α ^ n).mulVec κ = mono y • κ) : κ = 0      -- corollary of A-5, K = ZMod p
theorem no_eigenpattern_zmod (q : ℕ) [NeZero q] (hd : 2 ≤ d)                       -- A-6 (D4)
    (α : ZMod q) (hα : IsUnit α) (hn : 1 ≤ n) (y : Fin d → ℤ)
    (κ : Fin 2 → AddMonoidAlgebra (ZMod q) (Fin d → ℤ))
    (h : (Fhat α ^ n).mulVec κ = mono y • κ) : κ = 0
theorem no_finite_orbit_zmod (q : ℕ) [NeZero q] (hd : 2 ≤ d)                       -- A-7
    (α : ZMod q) (hα : IsUnit α) (m n : ℕ) (hmn : m < n) (y : Fin d → ℤ)
    (κ : Fin 2 → AddMonoidAlgebra (ZMod q) (Fin d → ℤ)) (hκ : κ ≠ 0) :
    (Fhat α ^ n).mulVec κ ≠ mono y • (Fhat α ^ m).mulVec κ
```

A-7 is the orbit form, from A-6 and A-2: every F̂-orbit of a nonzero translation class is infinite.

**A-5 is stated over any integral domain.** The paper states D2 for prime q only. Its Steps 3–4 use only that the Laurent ring is a domain and that αⁿ ≠ 0, so the same proof gives the domain form. Following §A.47 item 5 (general results, weakest sufficient hypotheses), the domain form is the primary theorem and the prime-field statement A-5p is its corollary. The domain form goes beyond the paper's stated hypotheses but not beyond its proof, and it is flagged as such in the result.

**Overlap boundary.** The step shared with C-ENV (#1169, #914) is the unit/monomial-count argument: the coefficient of the axis monomials x_j^{±n} in the trace of F̂ⁿ is αⁿ (A-3), an eigenpattern of a determinant-one matrix forces its trace to be xʸ + x⁻ʸ (A-4), and the two are incompatible for d ≥ 2, n ≥ 1 and αⁿ ≠ 0 over an integral domain (A-5). Module 1 implements this once.
- *Inside Module 1:* A-1 to A-7 and A-5p, stated over the Laurent ring of `Fin d → ℤ`, Mathlib only, with no OI definitions. A-1 to A-5 hold for any commutative ring or integral domain K and are the reusable part.
- *Outside Module 1:* C-ENV's Proposition 4.1, its Corollary 1.2, any rank-one submodule statement, and every C-ENV record, which is not written to. Module 2, the torus statements and the bridge.
- *Reuse.* A-1 to A-5 are general statements about a 2×2 matrix over a Laurent ring, so a second programme can cite them rather than prove an equivalent statement. The module is placed programme-locally as plan §7 states. Moving it to a shared Lean package for import by another programme would bring it under the census (§A.35), and would be a separate owner-approved change.
- *Coordination.* Codex is notified on #914 before implementation begins. If an implementation of the same step already exists or is in progress there, Module 1 reuses it and does not duplicate it (plan §9).

**Writer and publication.** Writer: one implementation agent of the coordinating Claude session, with no delegation of proof work; result review by a separate non-author agent. Work proceeds in an isolated workspace built from `main` at `9cf230447e69eb3ff2b2637cb36ca88ea20ddf32`. No branch is pushed and no pull request is opened under this record; plan §12's guiding draft pull request and the writes it needs wait for the owner's authorization of a branch. No merge, dispatch or census change.

***

<details><summary>Accepted plan</summary>

# #873 Workstream B: kernel certification of the ENERGY-INV conservation obstruction (plan)

**Planning only.** Nothing has been built, formalized or executed. This plan authorizes nothing (§A.45 rule 3). Executing it needs an independent non-author plan review, a separately accepted plan, and the owner's approval to freeze and execute it (§A.50 item 5), with a designated writer. Source: `main` at `9cf230447e69eb3ff2b2637cb36ca88ea20ddf32`. The candidate inventory is in `INVENTORY.md`.

**Goal link (§A.47).** #873, G3-A: the existence of a physically meaningful real conserved energy for the substratum rule. Kernel certification would decide whether one part of ENERGY-INV's T2 label NONE-IN-CLASS (which carries the class-P headline MOD-Q-ONLY) rests on kernel-checked mathematics. That part is the translation-invariant part of T2, in its single-torus constant-total form. D1′ (periodic families) and Lemma C (the coboundary form of triviality) stay on paper. It would also decide whether the algebraic orbit statement (D2 and D4) is kernel-checked. A3-Q's step "every F̂-orbit of nonzero classes is infinite" uses the same statement; see owner question (a) in §12. No physical identification, gravitational coupling or label change follows from either outcome.

**Source record.** `verification/programmes/gravity/energy-inv-873-20261130/`: CHECKPOINT-S2 §3.5 (D2), CHECKPOINT-S4-PART1 §§2, 5, 6 (D1, D3, D4), CHECKPOINT-S3 §1 (Lemma P), and VERDICT-S5 §§2–5 (labels and the single-torus strengthening S2). Standing: model-written paper derivations, with a plan review, an S6 independent result review ("The negative result holds", "D2 is sound") and an accepting diff check. The record is preserved on `main` under §A.46 item 8. Nothing in it is established (§A.46 item 1).

## 1. Why this candidate

| Rank | Candidate | Tier | Why it ranks here |
|---|---|---|---|
| 1 | ENERGY-INV D2 + D4 + single-torus D1 | 1 | It is a general conservation theorem: every d ≥ 2, every q, every unit α, every finite range. The whole implication from conservation of the total to its constancy can be closed in the kernel for one torus, with no paper residue inside the stated theorem. Of the candidates, it has the most review: a plan review, a result review and a diff check. Its algebraic core is also the orbit input of A3-Q, and the same algebraic ingredient appears in C-ENV. |
| 2 | Theorem R (`g3-abc-873-20261205/A2-ii-iii-RESULT.md` §2) | 1 | It covers polynomials of any degree and range, but only for one rule (the integer rounded rule with d = 3, where step (iii) uses three axes). It reaches the substratum's mod-q rule only on windows (Corollary (b)), and A2(iii) stays OPEN whatever its kernel status. It needs a grid-vanishing lemma for multivariate polynomials and floor arithmetic, at a comparable size. |
| 3 | A3-T torsion lemma (`A2v-A3-RESULT.md` §2) | 1 | It is general but elementary, so kernel certification adds little over the paper. Its hypotheses are the energy criteria themselves. |

Deferred candidates (spectral lift, additivity and composition, held for G-LIFT) and excluded candidates (G-QL, Q2R-only, cosmology, closed routes) are listed in `INVENTORY.md`.

## 2. Objects and conventions

- `R_K := AddMonoidAlgebra K (Fin d → ℤ)` is the Laurent ring K[x₁^{±1}, …, x_d^{±1}]. `mono y := single y 1` is xʸ, and `e j := Pi.single j 1`. Multiplication by xʸ is translation of a dual pattern by y.
- `axisA α := ∑ j, (single (e j) α + single (-e j) α)` is A = α Σ_j (x_j + x_j⁻¹). `Fhat α := !![0, -1; 1, axisA α]` is F̂(a, b) = (−b, a + Ab) (CHECKPOINT-S4-PART1 §1).
- A dual pattern is `κ : Fin 2 → R_K`. F̂ⁿ acts on it by `(Fhat α ^ n).mulVec κ`, and translation acts by `mono y • κ`.
- Torus: `Site := Fin d → ZMod L`, `Cfg := Site → ZMod q × ZMod q`. A configuration's first component is the previous slice u, its second the current slice v.
- One step is the kernel's existing rule, `leap (waveF d L q α)`: `fun i => ((s i).2, waveF d L q α (curOf s) i − (s i).1)`, where `waveF d L q α c i = α * ∑ p : Fin d × Bool, c (i + dir d L p)`. This is F(u, v) = (v, Av − u) of ENERGY-INV PLAN §2.1. At the source commit the manuscript states the rule at SM:332; ENERGY-INV cites it as SM:296 at its own base `c862eb5a`.
- Window `Win := Fin d → Fin (r + 1)`, the box {0, …, r}^d. `place x w := x + (fun j => ((w j : ℕ) : ZMod L))`. A density is `ρ : (Win → ZMod q × ZMod q) → ℝ`, and its total is `total ρ s := ∑ x, ρ (fun w => s (place x w))`.
- Torus pairing `pair η s := ∑ x, ((η x).1 * (s x).1 + (η x).2 * (s x).2)` in ZMod q. Torus dual map `dualT α η := fun x => (-(η x).2, (η x).1 + waveF d L q α (fun k => (η k).2) x)`. Characters `χ η s := ZMod.stdAddChar (pair η s)`. Fourier coefficient `coeff Q η := ∑ s, (Q s : ℂ) * conj (χ η s)`.
- `wrap : (Fin 2 → R_{ZMod q}) → (Site → ZMod q × ZMod q)` pushes a pattern forward along ℤ^d → (ZMod L)^d. `liftWin`, `wrapWin` embed a window pattern into the Laurent ring and the torus at the origin.

## 3. Statements (Lean-style; not built)

All theorem names are proposals. Every hypothesis is listed. No displayed statement is an equivalence (§A.34).

### Module 1: the algebraic core (D2, D4)

```lean
-- K : Type*, [CommRing K]; d n : ℕ; α : K; y : Fin d → ℤ; κ : Fin 2 → R_K
theorem Fhat_det : (Fhat (d := d) α).det = 1                                     -- A-1
theorem Fhat_mulVec_injective : Function.Injective (Fhat (d := d) α).mulVec        -- A-2
theorem coeff_trace_pow_axis (j : Fin d) (hn : 1 ≤ n) :                            -- A-3
    (Fhat α ^ n).trace ((n : ℤ) • e j) = α ^ n ∧
    (Fhat α ^ n).trace (-((n : ℤ) • e j)) = α ^ n
theorem trace_eq_of_eigenpattern [IsDomain K] {M : Matrix (Fin 2) (Fin 2) R_K}     -- A-4
    (hM : M.det = 1) (hκ : κ ≠ 0) (h : M.mulVec κ = mono y • κ) :
    M.trace = mono y + mono (-y)
theorem no_eigenpattern_domain [IsDomain K] (hd : 2 ≤ d) (hα : α ≠ 0)              -- A-5 (D2)
    (hn : 1 ≤ n) (y : Fin d → ℤ) (κ : Fin 2 → R_K)
    (h : (Fhat α ^ n).mulVec κ = mono y • κ) : κ = 0
theorem no_eigenpattern_prime (p : ℕ) [Fact p.Prime] (hd : 2 ≤ d)                  -- A-5p
    (α : ZMod p) (hα : α ≠ 0) (hn : 1 ≤ n) (y : Fin d → ℤ)
    (κ : Fin 2 → AddMonoidAlgebra (ZMod p) (Fin d → ℤ))
    (h : (Fhat α ^ n).mulVec κ = mono y • κ) : κ = 0      -- corollary of A-5, K = ZMod p
theorem no_eigenpattern_zmod (q : ℕ) [NeZero q] (hd : 2 ≤ d)                       -- A-6 (D4)
    (α : ZMod q) (hα : IsUnit α) (hn : 1 ≤ n) (y : Fin d → ℤ)
    (κ : Fin 2 → AddMonoidAlgebra (ZMod q) (Fin d → ℤ))
    (h : (Fhat α ^ n).mulVec κ = mono y • κ) : κ = 0
theorem no_finite_orbit_zmod (q : ℕ) [NeZero q] (hd : 2 ≤ d)                       -- A-7
    (α : ZMod q) (hα : IsUnit α) (m n : ℕ) (hmn : m < n) (y : Fin d → ℤ)
    (κ : Fin 2 → AddMonoidAlgebra (ZMod q) (Fin d → ℤ)) (hκ : κ ≠ 0) :
    (Fhat α ^ n).mulVec κ ≠ mono y • (Fhat α ^ m).mulVec κ
```

A-7 is the orbit form, from A-6 and A-2: every F̂-orbit of a nonzero translation class is infinite.

**A-5 is stated over any integral domain.** The paper states D2 for prime q only. Its Steps 3–4 use only that the Laurent ring is a domain and that αⁿ ≠ 0, so the same proof gives the domain form. Following §A.47 item 5 (general results, weakest sufficient hypotheses), the domain form is the primary theorem and the prime-field statement A-5p is its corollary. The domain form goes beyond the paper's stated hypotheses but not beyond its proof, and it is flagged as such in the result.

### Module 2: the single-torus conservation theorem (D1 ⇒ direction, with D2 and D4)

```lean
-- d L q r : ℕ, [NeZero L] [NeZero q]; α : ZMod q
theorem pair_step (η s : Cfg) :                                                     -- B-1
    pair η (leap (waveF d L q α) s) = pair (dualT α η) s
theorem leap_bijective : Function.Bijective (leap (waveF d L q α))                 -- B-2
theorem coeff_dualT_of_conserved {Q : Cfg → ℝ}                                       -- B-3
    (hQ : ∀ s, Q (leap (waveF d L q α) s) = Q s) (η : Cfg) :
    coeff Q (dualT α η) = coeff Q η
theorem coeff_shift_total (ρ) (z : Site) (η : Cfg) :                                 -- B-4
    coeff (total ρ) (fun x => η (x - z)) = coeff (total ρ) η
theorem coeff_total_support (ρ) {η : Cfg} (h : coeff (total ρ) η ≠ 0) :             -- B-5
    ∃ x : Site, ∀ z, η z ≠ 0 → ∃ w : Win, z = place x w
theorem const_of_coeff_eq_zero {Q : Cfg → ℝ} (h : ∀ η ≠ 0, coeff Q η = 0) :         -- B-6
    ∀ s s', Q s = Q s'
theorem wrap_Fhat (κ : Fin 2 → AddMonoidAlgebra (ZMod q) (Fin d → ℤ)) :              -- B-7
    wrap ((Fhat α).mulVec κ) = dualT α (wrap κ)
theorem unwrap_box (hL : 2 * r + 6 ≤ L) {κ} (hsupp : SupportedIn κ (-1) (r + 1))      -- B-8
    (κ' : Win → ZMod q × ZMod q) (x : Site)
    (h : wrap κ = fun z => wrapWin κ' (z - x)) :
    ∃ y : Fin d → ℤ, κ = mono y • liftWin κ'
def NoEigenpattern (d q : ℕ) (α : ZMod q) : Prop :=
  ∀ n, 1 ≤ n → ∀ (y : Fin d → ℤ) (κ : Fin 2 → AddMonoidAlgebra (ZMod q) (Fin d → ℤ)),
    (Fhat α ^ n).mulVec κ = mono y • κ → κ = 0
theorem total_const_of_noEigenpattern (α : ZMod q) (hN : NoEigenpattern d q α)       -- B-9a
    (hL : 2 * r + 6 ≤ L) (ρ : (Win → ZMod q × ZMod q) → ℝ)
    (hcons : ∀ s, total ρ (leap (waveF d L q α) s) = total ρ s) :
    ∀ s s', total ρ s = total ρ s'
theorem total_const_of_conserved (hd : 2 ≤ d) (α : ZMod q) (hα : IsUnit α)           -- B-9
    (hL : 2 * r + 6 ≤ L) (ρ : (Win → ZMod q × ZMod q) → ℝ)
    (hcons : ∀ s, total ρ (leap (waveF d L q α) s) = total ρ s) :
    ∀ s s', total ρ s = total ρ s'      -- B-9a with hN := A-6
```

`SupportedIn κ a b` means that every support point of both components lies in the box [a, b]^d.

B-9a carries the whole torus argument under one abstract hypothesis, NoEigenpattern, and needs neither `hd` nor `hα`. B-9 is its instance, with A-6 supplying the hypothesis. The controls C-4, C-5 and C-8 (§8) are cases where NoEigenpattern fails and the conclusion fails with it.

### Optional statements (each flagged; none gates success)

- **O-1.** Not used: the domain form is now the primary A-5 (see the note after A-7).
- **O-2 (paper-supported, Lemma P).** If the total is conserved on every torus, then it is constant on every torus L ≥ 1. The proof lifts by k with kL ≥ 2r + 6, using CHECKPOINT-S3 §1.
- **O-3 (paper-supported, Lemma B).** The constant is `L^d * (q^(-2 (r+1)^d) * ∑ t, ρ t)`.
- **O-4 (beyond the paper's bound).** B-8 and B-9 with `2 * r + 3 ≤ L`. The planned unwrapping route appears to need only L > 2(r + 1). The paper's Lemma A uses L ≥ 2r + 6, and no claim is made unless the parametric lemma comes at no extra cost.
- **O-5 (paper-supported remark).** A-5 and A-6 with `mono y` replaced by `single y c`, c a unit.

## 4. What the kernel would establish, and what stays premise

**Kernel-checked, if Module 1 succeeds.** Let d ≥ 2. Over any integral domain with α ≠ 0, and over ZMod q (q ≥ 1) with α a unit, no nonzero dual pattern satisfies F̂ⁿκ = xʸκ with n ≥ 1. So every F̂-orbit of a nonzero translation class is infinite. This is a statement about Laurent polynomial matrices, and it does not mention densities or energy.

**Kernel-checked, if Module 2 succeeds.** Take the kernel's own one-step map `leap (waveF d L q α)` on (ZMod L)^d, with d ≥ 2, α a unit and L ≥ 2r + 6. Then every real function of the {0, …, r}^d window whose torus total is invariant under one step has a constant total on that torus. Conservation on one such torus suffices, which is the reviewed strengthening S2. More generally (B-9a), the same conclusion holds for any α satisfying NoEigenpattern. This covers the translation-invariant densities of T2 only. Periodic families (D1′) and the coboundary form of triviality (Lemma C) are not covered.

**Not kernel-checked; these stay paper results, premises or hypotheses.**
- *That the substratum update is this rule.* This is a posit-ledger matter (Main's ledger items (vii), (x), (xiii) and the linearity assumption A5, at their ledger standing). The theorem is conditional on that identification. It says nothing about the rounded rule, Q2R, other couplings or other site identifications (ledger item (viii)).
- *That a physical energy must be a real, additive, finite-range density conserved on the full phase space.* That is the content of criteria E-a to E-g and of GR:58's counting step. These are physical criteria, not theorems, and the kernel takes none of them as input.
- *Paper parts of the ENERGY-INV record not covered here.* These are:
  - Lemma C, the coboundary form of triviality;
  - D1's converse and its dimension corollary;
  - D1′, periodic families;
  - Lemma P, unless O-2 is done;
  - D5 currents and the T1 inventory.
- *Outside the class* (VERDICT-S5 §4): quasi-local densities, sector-only invariants, α not a unit, and d = 1 with α² ≢ 1.
- *No consequence for GRAV-PHYS.* Its consequences (VERDICT-S5 §6) remain conditional inputs. No statement here identifies a quantity with physical energy, and no statement is a gravitational sourcing condition.
- *The consistency axis only (§A.23).* A kernel check moves no correctness band.

## 5. Dependencies

**Existing kernel modules, consumed unmodified.**
- `leap` in `OIBridge/SecondOrderCircuit.lean`.
- `waveF`, `dir` and `dir_flip` in `OIBridge/SubstratumInterfaceAudit.lean`, in the namespaces declared there.

Module 2's core restates `leap`, `waveF`, `dir` and `dir_flip` locally, with literally the same bodies, and re-proves the step's bijectivity (B-2), which the kernel already has as `leapEquiv` (`OIBridge/SecondOrderCircuit.lean`). The restatement keeps Module 2's build Mathlib-only. A bridge file imports `OIBridge.SubstratumInterfaceAudit` and `OIBridge.SecondOrderCircuit`. It identifies the local definitions with the kernel's: the local step equals `leap (waveF d L q α)`, and the local inverse equals `(leapEquiv (waveF d L q α)).symm`, each by `rfl` and `funext`. It then restates B-9 for the kernel map. No existing theorem is strengthened.

**Modules not reused.**
- `GQLCentered` works on the infinite lattice with a Borel probability measure and continuous functions; its character step is an integral test (`orthogonal_local`). Module 2 is a finite-torus statement about finite sums and needs no measure, so nothing in it transfers.
- `HydroSourceAudit` concerns degree-1 totals only.

**For B-6,** the first route is Mathlib's finite Fourier analysis: identify η ↦ χ η with the additive characters of `Cfg`, then use `AddChar` orthogonality or the basis `AddChar.complexBasis`. A direct orthogonality proof is the fallback. These names are unverified, as below.

**Mathlib.** The names below are expected and **unverified until built**. A missing name is replaced by a local lemma, within the caps.
- *Group algebra:* `AddMonoidAlgebra`, `AddMonoidAlgebra.single`, `single_mul_single`, `AddMonoidAlgebra.mul_apply`, `AddMonoidAlgebra.support_mul`, `Finsupp.support_single_subset`, `Finsupp.mapDomain`, `AddMonoidAlgebra.mapRangeRingHom` (coefficient reduction).
- *No zero divisors:* `NoZeroDivisors` or `IsDomain` for `AddMonoidAlgebra K G` under `UniqueSums G`, with a `UniqueSums` instance for `Fin d → ℤ`. The fallback is a lexicographic linear order on `Fin d → ℤ`.
- *Matrices:* `Matrix.det_fin_two`, `Matrix.trace_fin_two`, `Matrix.det_pow`, `Matrix.adjugate_mul`, `Matrix.mulVec_mulVec`, `Matrix.mulVec_smul`, `Matrix.one_mulVec`, `!![a, b; c, d]`.
- *Torsion and casts:* `addOrderOf`, `addOrderOf_nsmul_eq_zero`, `Nat.exists_prime_and_dvd`, `ZMod.castHom`, `ZMod.natCast_self`, `ZMod.intCast_zmod_eq_zero_iff_dvd`, `ZMod.intCast_cast`.
- *Characters:* `ZMod.stdAddChar`, `ZMod.stdAddChar_apply`, injectivity of `ZMod.stdAddChar`, `AddChar.map_add_eq_mul`, `AddChar.sum_eq_zero_of_ne_one`, `AddChar.complexBasis` and the orthogonality lemmas of `Mathlib.Analysis.Fourier.FiniteAbelian`.
- *Sums and pigeonhole:* `Fintype.sum_equiv`, `Equiv.addRight`, `Finset.sum_comm`, `Complex.ofReal_injective`, `Finite.exists_ne_map_eq_of_infinite`.

## 6. Proof outline

**A-1, A-2.** det F̂ = 0·A − (−1)·1 = 1. The two-sided inverse is `!![axisA α, 1; -1, 0]`.

**A-3 (the monomial count, without the D_n recursion).**
- *Predicate.* Let `TopJ k f` mean that every support point m of f has m j ≤ k.
- *Closure.* It is closed under negation and addition, and `TopJ k f`, `TopJ k' g` give `TopJ (k + k') (f * g)` by `support_mul`. The only support point of A with j-coordinate 1 is e j, with coefficient α.
- *Induction on n,* using F̂ⁿ⁺¹ = F̂ⁿF̂ and the entries [[b, −a + bA], [e, −c + eA]] of [[a, b], [c, e]]·F̂. The entries (1,1), (1,2), (2,1) and (2,2) of F̂ⁿ satisfy `TopJ` with bounds n − 2, n − 1, n − 1 and n.
- *Coefficient.* The (2,2) entry has coefficient αⁿ at n·e j. A product's coefficient at (n+1)·e j can only come from n·e j + e j.
- *Trace.* The trace therefore has coefficient αⁿ at n·e j. The −n·e j case is the mirror argument, or the automorphism x ↦ x⁻¹, which fixes A and F̂.

**A-4.**
- Let N = M − xʸ·1. Then `adjugate N * N = det N • 1`, so det N • κ = 0. Since κ ≠ 0 and R is a domain, det N = 0.
- By `det_fin_two`, det N = det M − xʸ tr M + x^{2y}. With det M = 1 this gives xʸ tr M = 1 + x^{2y}. Multiplying by x^{−y} gives tr M = x^{−y} + xʸ.

**A-5 (D2, over a domain) and A-5p.**
- With M = F̂ⁿ, det M = 1 by A-1 and `det_pow`. If κ ≠ 0, A-4 gives tr M = xʸ + x^{−y}, whose support has at most 2 points.
- By A-3, with αⁿ ≠ 0 in a domain, the support of tr M contains n·e₁, −n·e₁ and n·e₂. These three points are distinct for n ≥ 1 and d ≥ 2, a contradiction.
- A-5p is A-5 with K = ZMod p, which is a field.

**A-6 (D4, by an additive-order reduction in place of the paper's CRT split).**
- *A p-torsion multiple.* Let κ ≠ 0 over ZMod q and o = addOrderOf κ (o ∣ q, o ≥ 2). Pick a prime p ∣ o and set κ′ = (o/p)•κ. Then κ′ ≠ 0, p•κ′ = 0, and κ′ satisfies the same relation, because mulVec is additive.
- *Its coefficients.* Each coefficient of κ′ lies in the p-torsion of ZMod q, which is the image of the injective additive map θ(c) = (q/p)·c from ZMod p.
- *The relation over F_p.* Let κ̄ = θ⁻¹ κ′ coefficientwise. Since θ(ā·c) = a·θ(c), with ā the reduction mod p, the relation transfers to F̂ over F_p with ᾱ ≠ 0, because α is a unit.
- *Conclusion.* A-5p gives κ̄ = 0, a contradiction.
- *Fallback.* If this transfer exceeds its share of the cap, Module 1 reports A-5 and A-5p and records D4 as a paper step (§9).

**A-7.** If F̂ⁿκ = xʸF̂ᵐκ with m < n, then by A-2 and since F̂ commutes with `mono y •`, F̂^{n−m}κ = xʸκ. A-6 then gives κ = 0.

**B-1.**
- Expand the pairing. Reindex x ↦ x − dir p in the neighbour sum, and use `dir_flip` to turn Σ_p η(x − dir p) into Σ_p η(x + dir p).
- This is the torus form of A = Aᵀ. The identity holds in ZMod q, with no bound on L.

**B-2.** The inverse is `fun i => (waveF d L q α (prevOf s) i − (s i).2, (s i).1)`.

**B-3.**
- Write coeff Q (dualT η) = Σ_s Q(s)·conj χ(⟨dualT η, s⟩) = Σ_s Q(step s)·conj χ(⟨η, step s⟩), using conservation and then B-1.
- Reindex by the bijection B-2. The result is coeff Q η.

**B-4.** Reindex the window sum x ↦ x + z, then reindex the configuration sum.

**B-5.**
- *Locality.* The total is Σ_x ρ_x, where ρ_x depends only on the sites `place x w`. Suppose η z ≠ 0 at some z outside `place x Win`.
- *A kick.* Pick c ∈ (ZMod q)² with ⟨η z, c⟩ ≠ 0: take c = (1, 0) or (0, 1). Translate the configuration by c at z. Then ρ_x is unchanged and χ η gains the factor stdAddChar ⟨η z, c⟩ ≠ 1. So coeff ρ_x η = 0.
- *Summing.* Sum over x. If no x contains the support of η, every term vanishes.

**B-6.**
- *Orthogonality.* Σ_η χ η t = 0 for t ≠ 0: the map η ↦ ⟨η, t⟩ is onto ZMod q, and stdAddChar is a nontrivial character.
- *Inversion.* This gives Σ_η coeff Q η · χ η s = |Cfg|·Q s. With every η ≠ 0 term zero, Q s = coeff Q 0 / |Cfg|.

**B-7.**
- Multiplication by x_j shifts a pattern by +e j, and `wrap` turns that into the torus shift.
- Hence wrap(A·f) = waveF α (wrap f) by `dir`'s definition, and the 2×2 entries match `dualT`.

**B-8 (Lemma A in box form; only one direction is needed).**
- *The case κ′ = 0.* Then wrap κ = 0. κ is supported in [−1, r+1]^d, a box of side r + 3 ≤ L, and wrap is injective on patterns supported there. So κ = 0 = mono 0 • liftWin 0. Otherwise κ′ ≠ 0 and the steps below apply.
- *The shift y.* Pick m in the support of liftWin κ′ ⊆ [0, r]^d. Wrap equality gives m₀ in the support of κ ⊆ [−1, r+1]^d with m₀ ≡ m + x. Put y = m₀ − m.
- *Every support point lands in the box.* For every support point m′ of liftWin κ′, m′ + y lies coordinatewise in [−r−1, 2r+1] and is congruent mod L to a point of [−1, r+1]. For L > 2r + 2 this forces m′ + y ∈ [−1, r+1]^d.
- *Equality.* κ and xʸ·liftWin κ′ are both supported in a box of side r + 3 ≤ L and have equal wraps, so they are equal.

**B-9a, then B-9.** The argument below uses NoEigenpattern only at the pigeonhole step. B-9 applies B-9a with A-6.
- *First nonzero coefficient.* Complexify. By B-4 the coefficients are translation-invariant. Suppose coeff η₀ ≠ 0 with η₀ ≠ 0. By B-5, η₀ is a translate of `wrapWin κ′₀` with κ′₀ ≠ 0.
- *Inductive step.* Given κ′ ≠ 0 with coeff (wrapWin κ′) ≠ 0, let κ = F̂(liftWin κ′), which is supported in [−1, r+1]^d.
  - B-7 and B-3 give coeff (wrap κ) ≠ 0.
  - B-5 gives κ″ with wrap κ a translate of `wrapWin κ″`, and B-8 gives κ = xʸ·liftWin κ″.
  - κ″ ≠ 0, because A-2 makes κ ≠ 0. By B-4, coeff (wrapWin κ″) ≠ 0.
- *Pigeonhole.* The windows form a finite type, so the sequence κ′_k repeats: κ′_i = κ′_j with i < j. Then F̂^{j−i}(liftWin κ′_i) = x^Y·liftWin κ′_i, contradicting NoEigenpattern (A-6 in B-9).
- *Conclusion.* So every η ≠ 0 has coefficient 0, and B-6 gives constancy.

## 7. Location, files and census

**Directory.** `verification/programmes/gravity/energy-inv-lean-873-<execution date>/`, following the G-QL centered-lemma layout and §A.36. It holds:
- `PLAN.md` and `PLAN-REVIEW.md`;
- `EnergyInvCore.lean` (Module 1, Mathlib only) and `EnergyInvTorus.lean` (Module 2, Mathlib only, importing the core);
- `EnergyInvBridge.lean`, importing `OIBridge.SubstratumInterfaceAudit`, `OIBridge.SecondOrderCircuit` and the torus module;
- `BUILD.md`, `LEAN-CHECK.txt` (`#print axioms` for every public theorem) and `lake-manifest.snapshot.json`;
- `RESULT.md` and `RESULT-REVIEW.md`.

**Toolchain.** The pinned `verification/lean-mathlib` toolchain and manifest at the execution base, with no upgrade.

**Census (§A.35).** The modules are programme-local and not OIBridge modules, so the census registry (`verification/lean-manuscript-census.json`) does not read them and needs no change. No theorem in an existing module is strengthened, so the §A.35 contract is not triggered. A later promotion into OIBridge, or a citation from a manuscript, needs a family entry with a disposition and an anchor where a manuscript carries the statement. That would be a separate owner-approved change. No manuscript, book, ledger, guard or coverage change is part of this plan. The plan does not touch the tension that VERDICT-S5 §7 records at SM:292 at ENERGY-INV's base `c862eb5a`, a sentence that does not appear at the source commit.

## 8. Controls

Every control is a kernel theorem in the same modules. It is reported beside the result and is a precondition of the SUCCESS label.

| ID | Statement | What it shows |
|---|---|---|
| C-1 | d = 1, α = 1, any nontrivial K: κ = (1, −x) ≠ 0 and F̂κ = x·κ | d ≥ 2 is necessary in A-5 and A-6. This is the eigenline of CHECKPOINT-S4-PART1 §3 |
| C-2 | α = 0: F̂⁴ = 1, so every κ satisfies the relation with n = 4, y = 0 | α ≠ 0 is necessary |
| C-3 | q = 6, α = 2, d = 2: κ = (3, 0) ≠ 0 and F̂²κ = κ, since 3A = 0 and −3 = 3 | For composite q, "unit" cannot be weakened to "nonzero" |
| C-4 | d = 1, q = 2, α = 1, r = 1, L = 8 (so L ≥ 2r + 6): ρ(t) = (−1)^{u₀ + v₁} has a conserved total. The total differs between s = 0 and s = δ₀ (8 against 6), where δ₀ is the configuration with (u, v) = (1, 0) at site 0 and (0, 0) at every other site | d ≥ 2 is necessary in B-9. NoEigenpattern fails here (C-1), so B-9a's hypothesis is necessary. This is the a-mover invariant of the d = 1 control class |
| C-5 | α = 0, d = 2, q = 2, r = 0, L = 6: ρ = indicator of (u, v) = (0, 0) has a conserved, nonconstant total | The unit hypothesis is necessary in B-9 (NoEigenpattern fails, C-2) |
| C-8 | q = 4, α = 2 (nonzero, not a unit), d = 2, r = 0, L = 6: ρ(t) = (−1)^{u₀} + (−1)^{v₀}, from κ = (2, 0) with F̂κ = (0, 2) and F̂(0, 2) = (2, 0) since 2A = 0. Its total is conserved, because v′ = Av − u ≡ −u mod 2. It is nonconstant: 72 at s = 0 against 70 at δ₀ | For composite q, "unit" cannot be weakened to "nonzero" in B-9 (NoEigenpattern fails). Checked on paper, and by an exact integer check: 500 seeded random configurations with no violation, while α = 1 violates conservation |
| C-6 | d = 2, q = 2, α = 1, r = 0, L = 1: the step acts as (u, v) ↦ (v, u), and the indicator of {(0, 1), (1, 0)} has a conserved, nonconstant total | Some lower bound on L is necessary for the single-torus statement. It does not show that 2r + 6 is sharp |
| C-7 | Bridge: the local step equals `leap (waveF d L q α)`, and its local inverse equals `(leapEquiv (waveF d L q α)).symm` | The theorem concerns the corpus's construction, not a surrogate (Code Review Rules, claim/evidence boundary) |

C-1 to C-3 belong to Module 1, and C-4 to C-8 to Module 2. Positive conservation cases (C-1, C-4) and the vacuity of B-9's hypothesis are thereby exercised in both directions.

## 9. Stop conditions

Stop, preserve what is checked and report, rather than weaken a statement silently, if any of the following happens.
- A step of the paper proof needs a hypothesis that is not listed. Examples: D2 needs more than αⁿ ≠ 0, B-8 needs a larger L than 2r + 6, or B-1 needs more symmetry than `dir_flip` gives. The missing hypothesis is reported as a finding against the paper record, which stays as it is (§A.46 item 5).
- A control does not check (for example, C-4 is not conserved under the formalized step). That would indicate a definitional mismatch.
- No-zero-divisor infrastructure for the group algebra over ℤ^d is unavailable, and the fallback exceeds 150 lines.
- An existing formalization of A-5, A-6 or B-9 is found. The plan then reuses it and stops duplicating.
- The pinned toolchain, manifest or cache differ from the record, or a resource cap below is reached.
- The owner reads either module as inside the G-QL deferral (owner question (a), §12). That module is then dropped. If only Module 2 is dropped, Module 1 stands alone.
- Any §A.49 or §A.51 stop for a GitHub write or push.

**Outcome labels.**
- **SUCCESS:** A-1 to A-7 (with A-5p), B-1 to B-9 (with B-9a) and C-1 to C-8.
- **PARTIAL-M1:** Module 1 with C-1 to C-3. Module 2 stays paper.
- **PARTIAL-P:** A-5 and A-5p only. D4 stays paper. This matters because the manuscript's alphabets are composite.
- **PARTIAL-L:** the strongest checked lemmas, with each missing bridge named.
- **STOP.**

A budget or tooling stop has no effect on the accepted paper record.

## 10. Resource bound

- **Writer.** One designated writer, with no delegation of proof work.
- **Preflight (§A.40).** At least 3 GiB free on the build volume, at least 500 MB on the transcript filesystem, and 12 GiB peak resident memory monitored over the process group.
- **Module 1.** At most 3 hours elapsed including preflight, at most 1,000 lines (the inventory estimates 500–950), and at most 30 minutes of cumulative local Lean and Lake time, including cache preparation.
- **Module 2.** It starts only if Module 1 is complete within its cap and B-1 to B-9 stand accepted, by the plan review or by the conditional statement review of §11. At most 6 hours elapsed, at most 1,500 lines, and at most 60 minutes of cumulative local Lean time.
- **Bridge.** Checked only if the OIBridge import closure builds from the cache within 15 minutes. Otherwise C-7 is reported NOT RUN, and the definitional agreement is reviewed by text, a weaker check that is stated as such.
- **CI.** No `workflow_dispatch` and no special launch. The automatic draft-PR CI of the guiding pull request is the only CI.
- **Source rules.** No `sorry`, no added axioms, no `native_decide`, no shared-infrastructure change and no Mathlib upgrade. `#print axioms` may report only `propext`, `Classical.choice` and `Quot.sound`.

## 11. Review

**Before proving.** The independent plan review has already checked this plan's signatures against the paper hypotheses. Before any proof, the writer commits a definitions-and-statements header, which is not evidence and is not built for the record, and compares it with the signatures in §3. If the header matches them, no further statement review is held (§A.41: an accepted review is reused where its inputs are unchanged). If the header departs from them in any definition, hypothesis or conclusion, one independent non-author statement review covers the departures before proving begins. That review checks:
- each changed statement against the paper hypotheses, one direction at a time (§A.34);
- the local definitions against `leap`, `waveF` and `dir`;
- that each hypothesis has a countercontrol or is marked as a proof artifact;
- the separation in §4.

**After proving.** One independent non-author result review. It covers the exact source, the build command and output, the axiom reports and the controls, and checks the RESULT text against what the kernel states. The writer reviews none of its own work.

## 12. Authorization

Execution needs all of the following:
- this plan, independently reviewed and accepted;
- the owner's separate approval to freeze and execute it (§A.50 item 5), which may name Module 1 alone or both modules;
- a recorded writer designation;
- a guiding draft pull request linked to #873 (§A.43);
- a work package or grant covering its writes (§A.51).

Integration into `main` needs a further owner decision (§A.50 item 1).

**Owner questions, to be answered with the approval.**
- **(a) G-QL deferral.** For G-QL the owner wrote "Defer additional formalization" (#873 comment 7645498938). Module 1's value includes supplying A3-Q's orbit step, and A3-Q is an input to G-QL, while Module 2 is the finite-range analogue of G-QL's periodic statement. Does the deferral cover Module 1, Module 2, both or neither? Neither module formalizes G-QL, A3-Q or quasi-local densities.
- **(b) C-ENV overlap.** A-3 and A-5 contain the unit/monomial-count step that C-ENV's verification status (REPORT §5 and its PRESERVATION.md) lists as optional Lean remediation under #1169 and #914, which is another writer's area. There is no file conflict: the plan writes nothing to C-ENV's records and formalizes neither Prop. 4.1 nor a rank-one submodule statement. Is the overlap acceptable, and may C-ENV later cite Module 1?

## 13. What this plan does not do

- *G-QL.* It does not formalize G-QL's periodic-constancy theorem, A3-Q, quasi-local densities or Lemma C. It reopens no completed formalization and does not change G-QL's proof-boundary text.
- *Excluded material.* No Theorem R, Q2R, rounded-rule, cosmology, closed-route or spectral-lift (G-LIFT) material.
- *C-ENV.* No C-ENV statement (Prop. 4.1, rank-one submodules); nothing is written to C-ENV's records.
- *Premises.* No new physical premise. No identification of any quantity with physical energy. No gravitational sourcing condition. No change to a posit, criterion, label or headline.
- *Repository changes.* No manuscript, census, guard or frozen-record change, and no correction of the sentence VERDICT-S5 §7 cites as SM:292 at ENERGY-INV's base `c862eb5a`.
- *Other theorem parts.* No claim for L < 2r + 6 (except O-2), for periodic families, or for currents.

</details>

<details><summary>Independent plan review</summary>

# Lean formalization plan (#873, ENERGY-INV core): independent plan review

Reviewed: PLAN.md SHA-256 `59ad8082a0ddd73d6f863816e8473542e4dec91da27eef3c38218678b23a0229`, INVENTORY.md SHA-256 `56062a632980fcf3385eea0a78e23a3783b3243d2a8577b158cef7a4f6256c97`, against `main` at `9cf230447e69eb3ff2b2637cb36ca88ea20ddf32`. Independent non-author model review.

**Verdict: ACCEPT WITH NITS.** No blocking findings.

**1. Status is accurate.**
- Statements and hypotheses match. CHECKPOINT-S4-PART1 §§2, 5 and 6 and CHECKPOINT-S2 §3.5 give D2 for prime q, α a unit and d ≥ 2. D4 covers any q with α a unit mod q. Proposition D1 uses L ≥ 2r+6, and VERDICT-S5 §5 S2 is the single-torus strengthening.
- Review standing matches. S6 found the strengthening sound ("The negative result holds", "D2 is sound"). The diff check was "ACCEPT once that one fix is made", and PRESERVATION.md confirms the record is preserved under §A.46 item 8.
- Nothing is already in the kernel. Across all 333 `.lean` files on `main`, `AddMonoidAlgebra`, `MvPolynomial`, `LaurentPolynomial`, `Fhat` and `dualT` do not occur. `AddChar` appears only in GQLCentered, which is measure-theoretic on the infinite lattice.
- The kernel definitions match the plan. `leap` is at SecondOrderCircuit.lean:67 and is `fun i => ((x i).2, F (curOf x) i - (x i).1)`. `waveF` is `α * ∑ p, c (i + dir d L p)`, and `dir` and `dir_flip` exist (SubstratumInterfaceAudit.lean:142–161). Together this is the rule x′ = αΣ_{j∼i} x_j − p_i mod q. The B-2 inverse equals `leapEquiv`'s inverse.

**2. The mathematics is correct as written.** Every step checked by hand:
- Module 1: the A-3 bound induction and coefficient step; the A-4 adjugate argument; the A-5 count of three distinct support points (this needs d ≥ 2 and n ≥ 1); and the A-6 transfer to F_p. That transfer is valid because θ(ā·c) = a·θ(c), since (q/p)·p ≡ 0.
- Module 2: B-1 (needs only `dir_flip`, for any L), B-3, B-5 (the kick argument), B-7 and B-8. B-8 needs only L > 2r+2, which matches optional statement O-4. B-9's pigeonhole step is also sound.
- Controls: C-1 to C-6 recomputed and all correct. C-3 gives F̂²(3,0) = (3,0) mod 6, and C-4 gives totals 8 against 6.
- No unflagged generality: the unit (not merely nonzero) hypothesis is needed for composite q, as C-3 shows, and every statement beyond the paper is flagged (O-1, O-4).

**3. The ranking is defensible.** The candidate is general over d ≥ 2, any q, unit α and any range, for the corpus's exact rule, and it reuses that rule's kernel definition. Theorem R is tied to the rounded rule at d = 3, and A3-T is elementary. Neither G-QL nor any other module is duplicated. Module 2 adds real kernel value: it checks the S2 strengthening, which the record graded ELABORATING by inspection, and it may sharpen the bound on L.

**4. The kernel/premise split is clean (§4).** The rule identification, criteria E-a to E-g and any physical identification all stay as premises.

**5. Proportionality is acceptable.** Module 2 is already staged behind Module 1, and the owner may approve Module 1 alone.

**6. Overlap claims hold.** #1868 and #1770 are gravity paper records with no Lean. #1793 and #1891 have Lean under `oi-qm/reconstruction/` on unrelated content. #1912 is an Issue (OI-CA-1). The census tool reads only `OIBridge/*.lean`, and GQLCentered is not in the registry, so "programme-local, no census change" is consistent with §A.35.

**7. Register is clean.** PLAN.md and INVENTORY.md contain no local paths, e-mails, model or provider names, invisible characters or carriage returns.

**Nits (minimal corrections)**
1. "Every hypothesis is listed", but A-7 elides its hypotheses (`no_finite_orbit_zmod …`). Spell them out: q, `NeZero q`, `hd`, α, `hα`, y and κ.
2. The Module 1 cap of "at most 900 lines" is below the inventory's own upper estimate of 950. Raise the cap to about 1,000 or reconcile the estimate.
3. §5 says "No existing theorem is re-proved", but Module 2 re-proves leap bijectivity (B-2, already `leapEquiv` on `main`) and `dir_flip` locally. Reword to say local copies of `leap`, `waveF`, `dir`, `dir_flip` and bijectivity are restated, and that the bridge identifies them.
4. The SM line references are stale at the declared source 9cf23044. There, SM:292 is a heading, the rule is at SM:332, and the phrase "conserves E below only modulo q" no longer appears. Either qualify these as "at ENERGY-INV's base c862eb5a" or re-pin them, including in §7 and §13.
5. The Goal link says T2 NONE-IN-CLASS would "rest on kernel-checked mathematics". Narrow this to "the translation-invariant part of T2, in its single-torus constant-total form". D1′ and Lemma C (the coboundary form of "nontrivial") stay on paper, as §4 already says.
6. Under §A.47 item 5 (strongest theorem, weakest hypotheses), state O-1 (any domain K, α ≠ 0) as the primary A-5 theorem, with the `ZMod p` form as a corollary.
7. Factor B-9 through an abstract no-eigenpattern hypothesis and plug in A-6 as the instance. That makes the reduction reusable, and C-4 then shows exactly that hypothesis failing.
8. Add a composite-q control with a nonzero non-unit α at the level of B-9: q = 4, α = 2, density (−1)^{u₀} + (−1)^{v₀}, which comes from κ = (2,0) and has a conserved, nonconstant total. C-5 uses α = 0 only.
9. Define δ₀ in C-4.
10. B-8's proof picks a support point of κ′, so handle the κ′ = 0 case.
11. The owner asked to reuse G-QL modules, so state why GQLCentered is not reused (it is a measure-theoretic module, and Module 2 is finite-torus). Consider Mathlib's finite Fourier results (`AddChar` orthogonality and `complexBasis`) for B-6.
12. The separate pre-proof statement review largely repeats this review of the signatures (§A.41). Require it only if the committed definitions header departs from these signatures.
13. Add two owner questions to §12: (a) Module 1's value cites A3-Q, which is an input to G-QL, while the owner wrote "Defer additional formalization" (#873 comment 7645498938); the stop condition asks this only for Module 2. (b) A-3 and A-5 contain the "unit/monomial-count step" that C-ENV's PRESERVATION.md lists as optional Lean remediation under #1169 and #914; no file conflicts, but the overlap should be confirmed.

**Checked:** both files' hashes; the ENERGY-INV records named above, plus CHECKPOINT-S3 §1 (Lemma P) and REVIEWS.md; the A3-Q text; the G-QL records and the owner's acceptance comment; the C-ENV REPORT and PRESERVATION; the kernel definitions; a search of all Lean files; the census tool; the five open PRs; Main's posit ledger; the SM lines.

**Not checked:** no Lean was run, so the Mathlib names, the `UniqueSums` instance for `Fin d → ℤ` and build costs are unverified. Theorem R's proof and review were not read in depth; the record's scripts were not run; the files of the other 89 open PRs were not inspected.

</details>

<details><summary>Delta check of the corrections</summary>

# Lean formalization plan (#873, ENERGY-INV core): delta check of the corrections

Reviewed: PLAN.md SHA-256 `786029fd13ff9ec8bd1e25b447e820560490ba367e96932cd889cee94f5711c3`, INVENTORY.md SHA-256 `1a6b076ac645526cf8b6bcfd33eebd4b03f4530c2511d06330ab908d67e655a4`, and the countercontrol check `c8_check.py`, against the first review. Same independent non-author reviewer.

**Verdict: ACCEPT WITH NITS.** Nothing blocks.

**Nit 6 (A-5 over any integral domain): correct.** The claim "beyond the paper's stated hypotheses but not beyond its proof" is true of CHECKPOINT-S2 §3.5: Step 2 uses only Cayley–Hamilton and det F̂ = 1, which hold over any commutative ring; Step 3 needs only that the Laurent ring is a domain (the plan avoids even that by using the adjugate in A-4); Step 4 needs only that the coefficient αⁿ of the monomials x_j^{±n} is nonzero, which holds in a domain when α ≠ 0. Primality of q is never used. A-5p as the corollary with K = ZMod p is right.

**Nit 7 (`NoEigenpattern` and B-9a): correct and well posed.** The predicate quantifies over every n ≥ 1, every y and every κ over ZMod q, with the dimension given explicitly; with q = 1 it holds trivially, and so does B-9a. The proof uses the hypothesis only at the pigeonhole step. A-2 (det F̂ = 1) holds for any α, so dropping `hd` and `hα` is sound. C-4, C-5 and C-8 each correctly name the case in which the hypothesis fails.

**Nit 8 (C-8): correct, and the check can fail.** Run read-only: `violations 0 total(0) 72 total(delta0) 70`, then `alpha=1 violations 165`. On paper, v′ = 2Σv − u ≡ u (mod 2) and u′ = v, so the total is conserved exactly; with 36 sites the totals are 72 and 70. The α = 1 run shows the check can detect a violation.

**Nit 10 (κ′ = 0): correct.** wrap κ = 0, and wrap is injective on the box of side r + 3 ≤ L, so κ = 0.

**Others: all applied.** Nits 1–5, 9 and 11–13.

**Remaining nit:** `c8_check.py` exits 0 whatever it finds. It should exit nonzero unless it finds 0 violations, totals of 72 and 70, and at least one violation at α = 1 (§A.44).

Disposition of the remaining nit (coordinating session, not the reviewer): applied; the revised `c8_check.py` (SHA-256 `7fb9366ad645562ffafd8e51bc76bd196440d17634618ccf659f818e48c70832`) prints PASS and exits 0, and exits 1 otherwise.

</details>

---
_Generated by [Claude Code](https://claude.ai/code)_