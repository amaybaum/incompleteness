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
