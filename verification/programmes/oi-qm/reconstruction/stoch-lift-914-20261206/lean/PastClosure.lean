import Mathlib.LinearAlgebra.Charpoly.BaseChange
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Analysis.InnerProductSpace.Projection.Basic

/-!
# Past closure implies two-sided closure (finite free modules)

Abstract form of the closure check for character record algebras.  Labels form a module `M`
over a commutative ring `R` (for the binary cubic rule, by a paper derivation not formalized
here: `M = 𝔽₂[ℤ³]²`, `R = 𝔽₂[Λ']` for a finite-index sublattice `Λ'`, with `M` free of finite
rank over `R`).  The time step acts
on labels by an `R`-linear automorphism `φ` (the label map `A`).  A record label group that is
invariant under `R` (the sublattice translations) and under `φ⁻¹` (past closure) is then also
invariant under `φ`: by Cayley–Hamilton, `φ` is a polynomial in `φ⁻¹`.
-/

open Polynomial

namespace StochLift

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- A submodule closed under an endomorphism `g` is closed under every polynomial in `g`. -/
theorem aeval_mem_of_invariant (g : M →ₗ[R] M) (G : Submodule R M)
    (hg : ∀ x ∈ G, g x ∈ G) (q : R[X]) : ∀ x ∈ G, aeval g q x ∈ G := by
  induction q using Polynomial.induction_on with
  | C a => intro x hx; simpa [Module.algebraMap_end_apply] using G.smul_mem a hx
  | add p q hp hq => intro x hx; simpa using G.add_mem (hp x hx) (hq x hx)
  | monomial n a ih =>
    intro x hx
    have := ih x hx
    simp only [map_mul, map_pow, aeval_X, aeval_C, Module.End.mul_apply] at this ⊢
    simpa [pow_succ', Module.End.mul_apply] using hg _ this

variable [Module.Free R M] [Module.Finite R M]

/-- **Past closure implies two-sided closure.**  If an `R`-submodule `G` of a free module of
finite rank is closed under the inverse `φ⁻¹` of a linear automorphism `φ`, it is closed under
`φ`. -/
theorem mem_of_symm_invariant (φ : M ≃ₗ[R] M) (G : Submodule R M)
    (h : ∀ x ∈ G, φ.symm x ∈ G) : ∀ x ∈ G, φ x ∈ G := by
  set g : M →ₗ[R] M := (φ.symm : M ≃ₗ[R] M).toLinearMap with hgdef
  have hχ : aeval g g.charpoly = 0 := LinearMap.aeval_self_charpoly g
  have hdet : IsUnit (LinearMap.det g) := LinearEquiv.isUnit_det' φ.symm
  rw [LinearMap.det_eq_sign_charpoly_coeff] at hdet
  have hc0 : IsUnit (g.charpoly.coeff 0) := isUnit_of_mul_isUnit_right hdet
  obtain ⟨q, hq⟩ := X_dvd_sub_C (p := g.charpoly)
  have hsplit : g.charpoly = X * q + C (g.charpoly.coeff 0) := by
    rw [← hq]; ring
  set c₀ := g.charpoly.coeff 0 with hc₀
  -- g ∘ q(g) = - c₀
  have key : ∀ y, g (aeval g q y) = - c₀ • y := by
    intro y
    have hχ' := hχ
    rw [hsplit] at hχ'
    have := congrArg (fun T : Module.End R M => T y) hχ'
    simp only [map_add, map_mul, aeval_X, aeval_C, Module.End.mul_apply,
      LinearMap.add_apply, Module.algebraMap_end_apply, LinearMap.zero_apply] at this
    rw [neg_smul]; exact eq_neg_of_add_eq_zero_left this
  intro x hx
  obtain ⟨u, hu⟩ := hc0
  have h2 : aeval g q x = - c₀ • φ x := by
    have := congrArg φ (key x)
    simpa [hgdef] using this
  have hφ : φ x = - ((↑u⁻¹ : R) • aeval g q x) := by
    rw [h2, ← hu, neg_smul, smul_neg, neg_neg, smul_smul, Units.inv_mul, one_smul]
  rw [hφ]
  exact G.neg_mem (G.smul_mem _ (aeval_mem_of_invariant g G h q x hx))

/-- **Testability implies invariance.**  If, for each law term, the record label group is closed
under the term or under its inverse, it is closed under both, for every term.  (Direct assembly
of `mem_of_symm_invariant`.) -/
theorem invariant_of_testable {ι : Type*} (φ : ι → M ≃ₗ[R] M) (G : Submodule R M)
    (htest : ∀ i, (∀ x ∈ G, φ i x ∈ G) ∨ (∀ x ∈ G, (φ i).symm x ∈ G)) :
    ∀ i, (∀ x ∈ G, φ i x ∈ G) ∧ (∀ x ∈ G, (φ i).symm x ∈ G) := by
  intro i
  rcases htest i with h | h
  · exact ⟨h, mem_of_symm_invariant (φ i).symm G (by simpa using h)⟩
  · exact ⟨mem_of_symm_invariant (φ i) G h, h⟩

section Principal

/-! ## The principal one-sided theorem (abstract form)

Model reading (A5-scoped, character record algebras): `M = 𝔽₂[ℤ³]²` is the label module,
`R = 𝔽₂[Λ′]` for a finite-index sublattice `Λ′`, `φ i` the label action of the law's terms,
`G` the record label group, `χ` the characters and `W i` the Koopman operators.  That
`𝔽₂[ℤ³]²` is free of finite rank over `𝔽₂[Λ′]` and that the label actions are `𝔽₂[Λ′]`-linear
is a paper derivation, not formalized; the model reading of the theorem is conditional on it. -/

open scoped InnerProductSpace

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- **P2.** If the label set is closed under every term's label action, the law maps the closed
record subspace into itself. -/
theorem closure_span_law_mem {Λ ι : Type*} [Fintype ι] (χ : Λ → E) (σ : ι → Λ → Λ)
    (W : ι → E →L[ℝ] E) (hW : ∀ i w, W i (χ w) = χ (σ i w)) (G : Set Λ)
    (hG : ∀ i, ∀ x ∈ G, σ i x ∈ G) (a : ι → ℝ) :
    ∀ F ∈ (Submodule.span ℝ (χ '' G)).topologicalClosure,
      ∑ i, a i • W i F ∈ (Submodule.span ℝ (χ '' G)).topologicalClosure := by
  set S := Submodule.span ℝ (χ '' G)
  set K := S.topologicalClosure
  have hWi : ∀ i, ∀ F ∈ K, W i F ∈ K := by
    intro i
    have hle : S ≤ K.comap (W i : E →ₗ[ℝ] E) := by
      rw [Submodule.span_le]
      rintro _ ⟨w, hw, rfl⟩
      show W i (χ w) ∈ K
      rw [hW]
      exact S.le_topologicalClosure (Submodule.subset_span ⟨σ i w, hG i w hw, rfl⟩)
    have hcl : IsClosed ((K.comap (W i : E →ₗ[ℝ] E) : Submodule ℝ E) : Set E) :=
      S.isClosed_topologicalClosure.preimage (W i).continuous
    exact fun F hF => Submodule.topologicalClosure_minimal S hle hcl hF
  intro F hF
  exact K.sum_mem fun i _ => K.smul_mem (a i) (hWi i F hF)

/-- **P4 (M1 core, Part I(b)).**  RB(C) in dual form gives the correlation–defect bound. -/
theorem rb_correlation_bound (L : E →L[ℝ] E) (b : E) (C : ℝ)
    (hRB : ∀ lam : ℝ, 0 < lam → ∀ Z : E,
      ⟪b, Z⟫_ℝ ^ 2 ≤ C / lam * (‖L Z‖ ^ 2 + lam ^ 2 * ‖Z‖ ^ 2)) :
    ∀ Z : E, ⟪b, Z⟫_ℝ ^ 2 ≤ 2 * C * ‖Z‖ * ‖L Z‖ := by
  intro Z
  by_cases hZ : Z = 0
  · simp [hZ]
  have hZpos : 0 < ‖Z‖ := norm_pos_iff.mpr hZ
  by_cases hLZ : ‖L Z‖ = 0
  · -- exact case: the correlation vanishes
    rw [hLZ, mul_zero]
    by_contra hpos
    push Not at hpos
    set x := ⟪b, Z⟫_ℝ ^ 2
    set lam := x / (2 * (|C| * ‖Z‖ ^ 2 + 1))
    have hden : 0 < 2 * (|C| * ‖Z‖ ^ 2 + 1) := by positivity
    have hlam : 0 < lam := div_pos hpos hden
    have h := hRB lam hlam Z
    rw [hLZ] at h
    have h2 : C / lam * (0 ^ 2 + lam ^ 2 * ‖Z‖ ^ 2) = C * lam * ‖Z‖ ^ 2 := by
      field_simp
      ring
    rw [h2] at h
    have h3 : C * lam * ‖Z‖ ^ 2 ≤ |C| * ‖Z‖ ^ 2 * lam := by
      have := mul_nonneg (mul_nonneg (sub_nonneg.2 (le_abs_self C)) hlam.le) (sq_nonneg ‖Z‖)
      nlinarith [this]
    have h4 : |C| * ‖Z‖ ^ 2 * lam < x := by
      have : lam * (2 * (|C| * ‖Z‖ ^ 2 + 1)) = x := div_mul_cancel₀ x hden.ne'
      nlinarith [abs_nonneg C, sq_nonneg ‖Z‖]
    linarith
  · have hLpos : 0 < ‖L Z‖ := lt_of_le_of_ne (norm_nonneg _) (Ne.symm hLZ)
    have h := hRB (‖L Z‖ / ‖Z‖) (div_pos hLpos hZpos) Z
    have h2 : C / (‖L Z‖ / ‖Z‖) * (‖L Z‖ ^ 2 + (‖L Z‖ / ‖Z‖) ^ 2 * ‖Z‖ ^ 2)
        = 2 * C * ‖Z‖ * ‖L Z‖ := by
      field_simp
      ring
    linarith [h, h2.le, h2.ge]

/-- **Principal one-sided theorem (abstract form).**  For a record label group closed in at least
one direction under each law term, inside a label module free of finite rank, the closed record
subspace is invariant under the law, so `δ_O = δ` on it; and under RB(C) every record field
obeys the correlation–defect bound with the record-correlated defect. -/
theorem principal_oneSided
    {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    {ι : Type*} [Fintype ι] (φ : ι → M ≃ₗ[R] M) (a : ι → ℝ) (G : Submodule R M)
    (htest : ∀ i, (∀ x ∈ G, φ i x ∈ G) ∨ (∀ x ∈ G, (φ i).symm x ∈ G))
    [CompleteSpace E]
    (χ : M → E) (W : ι → E →L[ℝ] E) (hW : ∀ i w, W i (χ w) = χ (φ i w))
    (C : ℝ) (b : E)
    (hRB : ∀ lam : ℝ, 0 < lam → ∀ Z : E,
      ⟪b, Z⟫_ℝ ^ 2 ≤ C / lam * (‖∑ i, a i • W i Z‖ ^ 2 + lam ^ 2 * ‖Z‖ ^ 2)) :
    let K := (Submodule.span ℝ (χ '' (G : Set M))).topologicalClosure
    ∀ F ∈ K, K.starProjection (∑ i, a i • W i F) = ∑ i, a i • W i F ∧
      ⟪b, F⟫_ℝ ^ 2 ≤ 2 * C * ‖F‖ * ‖K.starProjection (∑ i, a i • W i F)‖ := by
  intro K F hF
  have hinv := invariant_of_testable φ G htest
  -- P3: the law maps K into K, so the projection fixes `L F`
  have hmem : ∑ i, a i • W i F ∈ K :=
    closure_span_law_mem χ (fun i => φ i) W hW (G : Set M) (fun i x hx => (hinv i).1 x hx) a F hF
  have hP : K.starProjection (∑ i, a i • W i F) = ∑ i, a i • W i F :=
    (Submodule.starProjection_eq_self_iff).mpr hmem
  refine ⟨hP, ?_⟩
  rw [hP]
  have hL : ∀ Z : E, (∑ i, a i • W i) Z = ∑ i, a i • W i Z := by
    intro Z; simp
  have := rb_correlation_bound (∑ i, a i • W i) b C (by
    intro lam hlam Z; rw [hL]; exact hRB lam hlam Z) F
  rwa [hL] at this

end Principal

section FiniteGeneration

/-! ## Finite generation in place of freeness (Q1)

`mem_of_symm_invariant` used freeness and the determinant.  Finite generation alone suffices:
Cayley–Hamilton for finitely generated modules gives a monic `p` with `p(φ) = 0`, and multiplying
by `φ⁻¹^(n−1)` writes `φ` as a polynomial in `φ⁻¹`.  Without finite generation the conclusion
fails (`finiteness_needed`: the shift on `ℤ →₀ ℚ`, which is free of infinite rank over `ℚ`, with
the label group of the nonpositive half-line).  The theorems of this section bind `R` and `M`
themselves, so the section variables `[Module.Free R M] [Module.Finite R M]` above do not enter. -/

open scoped InnerProductSpace

/-- `mem_of_symm_invariant` with `Module.Free` removed. -/
theorem mem_of_symm_invariant_finite {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    [Module.Finite R M] (φ : M ≃ₗ[R] M) (G : Submodule R M) (h : ∀ x ∈ G, φ.symm x ∈ G) :
    ∀ x ∈ G, φ x ∈ G := by
  classical
  set f : Module.End R M := (φ : M →ₗ[R] M)
  set g : Module.End R M := (φ.symm : M →ₗ[R] M)
  obtain ⟨p, hmon, hp⟩ := LinearMap.exists_monic_and_aeval_eq_zero R f
  have hgf : g * f = 1 := by ext y; simp [f, g]
  have hfg : f * g = 1 := by ext y; simp [f, g]
  have hc : Commute g f := by
    show g * f = f * g
    rw [hgf, hfg]
  have hpow : ∀ m : ℕ, g ^ m * f ^ m = 1 := fun m => by rw [← hc.mul_pow, hgf, one_pow]
  have hG : ∀ m : ℕ, ∀ y ∈ G, (g ^ m) y ∈ G := by
    intro m
    induction m with
    | zero => intro y hy; simpa using hy
    | succ m ih =>
      intro y hy
      rw [pow_succ', Module.End.mul_apply]
      exact h _ (ih y hy)
  set n := p.natDegree with hn
  -- `g ^ (n-1) * p(f) = 0` gives `f = -∑ c_k g^(n-1-k)` once `n ≥ 1`
  rcases Nat.eq_zero_or_pos n with h0 | hpos
  · have hp1 : p = 1 := Polynomial.eq_one_of_monic_natDegree_zero hmon h0
    rw [hp1, map_one] at hp
    intro x _
    have hx : x = 0 := by
      have := congrArg (fun T : Module.End R M => T x) hp
      simpa using this
    rw [hx, map_zero]; exact G.zero_mem
  · have hsum : aeval f p = f ^ n + ∑ k ∈ Finset.range n, p.coeff k • f ^ k := by
      conv_lhs => rw [hmon.as_sum]
      simp [map_add, map_sum, Algebra.smul_def]
      rfl
    have hkey : f = -∑ k ∈ Finset.range n, p.coeff k • g ^ (n - 1 - k) := by
      have e := congrArg (fun T => g ^ (n - 1) * T) hp
      simp only [hsum, mul_zero, mul_add, Finset.mul_sum, mul_smul_comm] at e
      have e1 : g ^ (n - 1) * f ^ n = f := by
        have hf : f ^ n = f ^ (n - 1) * f := by
          rw [← pow_succ]; congr 1; omega
        rw [hf, ← mul_assoc, hpow, one_mul]
      have e2 : ∀ k ∈ Finset.range n, g ^ (n - 1) * f ^ k = g ^ (n - 1 - k) := by
        intro k hk
        have hk' : k ≤ n - 1 := by simp at hk; omega
        conv_lhs => rw [show n - 1 = (n - 1 - k) + k by omega, pow_add, mul_assoc, hpow, mul_one]
      rw [e1, Finset.sum_congr rfl (fun k hk => by rw [e2 k hk])] at e
      exact eq_neg_of_add_eq_zero_left e
    intro x hx
    show f x ∈ G
    rw [hkey]
    rw [LinearMap.neg_apply, LinearMap.sum_apply]
    refine G.neg_mem (G.sum_mem fun k _ => ?_)
    rw [LinearMap.smul_apply]
    exact G.smul_mem _ (hG _ x hx)

/-- `invariant_of_testable` under finite generation alone. -/
theorem invariant_of_testable_finite {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    [Module.Finite R M] {ι : Type*} (φ : ι → M ≃ₗ[R] M) (G : Submodule R M)
    (htest : ∀ i, (∀ x ∈ G, φ i x ∈ G) ∨ (∀ x ∈ G, (φ i).symm x ∈ G)) :
    ∀ i, (∀ x ∈ G, φ i x ∈ G) ∧ (∀ x ∈ G, (φ i).symm x ∈ G) := by
  intro i
  rcases htest i with h | h
  · exact ⟨h, mem_of_symm_invariant_finite (φ i).symm G (by simpa using h)⟩
  · exact ⟨mem_of_symm_invariant_finite (φ i) G h, h⟩

/-- **Principal one-sided theorem under finite generation.**  `principal_oneSided` with
`[Module.Free R M]` removed.  For the binary cubic rule the label module is finitely generated
over `𝔽₂[Λ']` for any finite-index `Λ'` [paper derivation, not formalized]; the model reading is
conditional on that and on the law terms acting `𝔽₂[Λ']`-linearly on labels.  The bound is
conditional on RB. -/
theorem principal_oneSided_finite
    {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Module.Finite R M]
    {ι : Type*} [Fintype ι] (φ : ι → M ≃ₗ[R] M) (a : ι → ℝ) (G : Submodule R M)
    (htest : ∀ i, (∀ x ∈ G, φ i x ∈ G) ∨ (∀ x ∈ G, (φ i).symm x ∈ G))
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    (χ : M → E) (W : ι → E →L[ℝ] E) (hW : ∀ i w, W i (χ w) = χ (φ i w))
    (C : ℝ) (b : E)
    (hRB : ∀ lam : ℝ, 0 < lam → ∀ Z : E,
      ⟪b, Z⟫_ℝ ^ 2 ≤ C / lam * (‖∑ i, a i • W i Z‖ ^ 2 + lam ^ 2 * ‖Z‖ ^ 2)) :
    let K := (Submodule.span ℝ (χ '' (G : Set M))).topologicalClosure
    ∀ F ∈ K, K.starProjection (∑ i, a i • W i F) = ∑ i, a i • W i F ∧
      ⟪b, F⟫_ℝ ^ 2 ≤ 2 * C * ‖F‖ * ‖K.starProjection (∑ i, a i • W i F)‖ := by
  intro K F hF
  have hinv := invariant_of_testable_finite φ G htest
  have hmem : ∑ i, a i • W i F ∈ K :=
    closure_span_law_mem χ (fun i => φ i) W hW (G : Set M) (fun i x hx => (hinv i).1 x hx) a F hF
  have hP : K.starProjection (∑ i, a i • W i F) = ∑ i, a i • W i F :=
    (Submodule.starProjection_eq_self_iff).mpr hmem
  refine ⟨hP, ?_⟩
  rw [hP]
  have hL : ∀ Z : E, (∑ i, a i • W i) Z = ∑ i, a i • W i Z := by
    intro Z; simp
  have := rb_correlation_bound (∑ i, a i • W i) b C (by
    intro lam hlam Z; rw [hL]; exact hRB lam hlam Z) F
  rwa [hL] at this

/-- Finite generation cannot be dropped: the shift on `ℤ →₀ ℚ` and the label group supported on
the nonpositive integers. -/
theorem finiteness_needed :
    ∃ (φ : (ℤ →₀ ℚ) ≃ₗ[ℚ] (ℤ →₀ ℚ)) (G : Submodule ℚ (ℤ →₀ ℚ)),
      (∀ x ∈ G, φ.symm x ∈ G) ∧ ¬ ∀ x ∈ G, φ x ∈ G := by
  classical
  let φ : (ℤ →₀ ℚ) ≃ₗ[ℚ] (ℤ →₀ ℚ) := Finsupp.domLCongr (Equiv.addRight (1 : ℤ))
  let G : Submodule ℚ (ℤ →₀ ℚ) :=
    { carrier := {f | ∀ k : ℤ, 0 < k → f k = 0}
      add_mem' := by intro a b ha hb k hk; simp [ha k hk, hb k hk]
      zero_mem' := by intro k _; simp
      smul_mem' := by intro c a ha k hk; simp [ha k hk] }
  refine ⟨φ, G, ?_, ?_⟩
  · intro x hx k hk
    have e : (φ.symm x) k = x (k + 1) := by simp [φ]
    rw [e]; exact hx _ (by omega)
  · intro hall
    have h0 : Finsupp.single (0 : ℤ) (1 : ℚ) ∈ G := by
      intro k hk; simp [Finsupp.single_apply]; omega
    have := hall _ h0 1 one_pos
    simp [φ, Finsupp.domLCongr_apply] at this

end FiniteGeneration

end StochLift
