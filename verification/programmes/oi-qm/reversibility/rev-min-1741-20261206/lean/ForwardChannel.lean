import ForwardRootedReturn
import OIBridge.EquivalenceChain

/-!
# Forward channel family (#1741, REV-MIN)

Setting: finite `V`, `H`, a function `F : V × H → V × H`, not assumed injective, and a hidden prior.
`pushMat f` is the 0/1 matrix of `|z⟩ ↦ |f z⟩`; for `F` it is `V_F`. The channel family of Main §3.2,
read for a function, is `Φ^F_t(ρ) = Tr_H[V_{F^t}(ρ ⊗ μ_H)V_{F^t}†]` (`PhiF`). The second family
`Φ̃^{F,j}_t` adds a register carrying a label `j` of each fibre of `F^t` (`PhiReg`).

Both families are instances of `chan out μ`, the trace-out over `K` of the push of `ρ ⊗ μ_H` along
a map `out : V × H → V × K`; `chan_apply` gives its entries.

Contents (statement labels of the unit plan):
* C1, `PhiF_isDiag`: diagonal preservation for every `F`.
* C2, `PhiF_traceToPreservingAt_iff`: `Φ^F_t` is trace preserving on all of `Matrix V V ℂ` iff
  `x ↦ F^t (x, h)` is injective for every `h` of positive prior (FI_t on the support).
* C3, `fiInfty_iff_injOn_orbits`: FI∞ on the support iff `F` is injective on `F^t (V × {h})` for
  every `t` and every `h` of positive prior.
* C4, `PhiF_cpIndivisible`: if the rooted family is not P-divisible on `{0, …, r}`, there are
  `0 < t₁ < t₂ ≤ r` with no positive trace-preserving linear `Λ` such that
  `Φ^F_{t₂} = Λ ∘ Φ^F_{t₁}`. No condition on `F`. The generic form is
  `no_positive_tp_divisor`, which reads the family only on the inputs `|i⟩⟨i|`.
* C5, `pushMat_mem_unitaryGroup_iff`: `V_F` is unitary iff `F` is bijective.
* C̃1, C̃2, C̃4 for `Φ̃^{F,j}`: `PhiReg_isDiag`, `PhiReg_traceToPreserving`, `PhiReg_cpIndivisible`;
  `PhiReg_eq_PhiF_of_injective`: under bijectivity every fibre labelling is constant and the two
  families agree; `exists_fibreLabelling`: a labelling exists for every function.
* Specializations to the existing bijective layer: `PhiF_inv_eq_Phi` (the kernel's `Phi φ` is the
  push-forward family of `φ⁻¹`, since `φ.permMatrix` sends `|z⟩` to `|φ⁻¹ z⟩`), `isDiag_Phi'`,
  `permMatrix_mem_unitaryGroup'`, `Phi_cpIndivisible` (Main §3.2's Theorem for a bijective
  realization, `U|z⟩ = |step z⟩`).

Scope: finite carriers. Positivity of `Λ` is asked on all of `Matrix V V ℂ`; complete positivity
implies it, so the conclusions hold a fortiori for completely positive `Λ`.
-/

namespace OIBridge
namespace ForwardChannel

open Finset Matrix CausalReadback ForwardRootedReturn EquivalenceChain
open scoped ComplexOrder

/-! ### Push matrices -/

section Push

variable {α P : Type*} [Fintype α] [DecidableEq P]

/-- The 0/1 matrix of `|a⟩ ↦ |f a⟩`. -/
def pushMat (f : α → P) : Matrix P α ℂ := fun p a => if p = f a then 1 else 0

/-- Conjugation by a push matrix. -/
theorem pushConj_apply [Fintype P] (f : α → P) (M : Matrix α α ℂ) (p q : P) :
    (pushMat f * M * (pushMat f)ᴴ) p q =
      ∑ a, ∑ b, if p = f a ∧ q = f b then M a b else 0 := by
  simp only [Matrix.mul_apply, Matrix.conjTranspose_apply, pushMat, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  by_cases h1 : p = f a <;> by_cases h2 : q = f b <;> simp [h1, h2]

/-- `V_F† V_F` has entry `[F p = F q]`. -/
theorem pushMat_conjTranspose_mul [DecidableEq α] (F : α → α) (p q : α) :
    ((pushMat F)ᴴ * pushMat F) p q = if F p = F q then 1 else 0 := by
  simp only [Matrix.mul_apply, Matrix.conjTranspose_apply, pushMat]
  rw [Finset.sum_eq_single (F p)]
  · by_cases h : F p = F q <;> simp [h]
  · intro r _ hr
    simp [hr]
  · intro h
    exact absurd (Finset.mem_univ _) h

/-- **C5.** `V_F` is unitary iff `F` is bijective. -/
theorem pushMat_mem_unitaryGroup_iff [DecidableEq α] (F : α → α) :
    pushMat F ∈ Matrix.unitaryGroup α ℂ ↔ Function.Bijective F := by
  rw [Matrix.mem_unitaryGroup_iff', ← Finite.injective_iff_bijective, star_eq_conjTranspose]
  constructor
  · intro h p q hpq
    by_contra hne
    have := congrFun (congrFun h p) q
    rw [pushMat_conjTranspose_mul, if_pos hpq, Matrix.one_apply_ne hne] at this
    exact one_ne_zero this
  · intro hinj
    ext p q
    rw [pushMat_conjTranspose_mul]
    by_cases h : p = q
    · subst h
      simp
    · simp [hinj.ne h, Matrix.one_apply_ne h]

omit [Fintype α] in
/-- The kernel's permutation matrix of `ψ` is the push matrix of `ψ⁻¹`. -/
theorem pushMat_perm_inv [DecidableEq α] (ψ : Equiv.Perm α) :
    pushMat (⇑ψ⁻¹) = ψ.permMatrix ℂ := by
  ext p a
  simp only [pushMat, Equiv.Perm.permMatrix, PEquiv.toMatrix_apply, Equiv.toPEquiv_apply,
    Option.mem_def, Option.some.injEq]
  congr 1
  exact propext ⟨fun h => by rw [h]; simp, fun h => by rw [← h]; simp⟩

/-- Specialization of C5 recovers `permMatrix_mem_unitaryGroup`. -/
theorem permMatrix_mem_unitaryGroup' [DecidableEq α] (ψ : Equiv.Perm α) :
    ψ.permMatrix ℂ ∈ Matrix.unitaryGroup α ℂ := by
  rw [← pushMat_perm_inv, pushMat_mem_unitaryGroup_iff]
  exact (ψ⁻¹).bijective

end Push

/-! ### The trace-out of a push -/

section Chan

variable {V K H : Type*} [Fintype V] [DecidableEq V] [Fintype K] [DecidableEq K]
  [Fintype H] [DecidableEq H]

/-- `Tr_K[W_out (ρ ⊗ μ_H) W_out†]` for `out : V × H → V × K`. -/
def chan (out : V × H → V × K) (μ : H → ℂ) (ρ : Matrix V V ℂ) : Matrix V V ℂ :=
  fun i k => ∑ κ : K, (pushMat out * tensorH ρ (priorState μ) * (pushMat out)ᴴ) (i, κ) (k, κ)

theorem chan_apply (out : V × H → V × K) (μ : H → ℂ) (ρ : Matrix V V ℂ) (i k : V) :
    chan out μ ρ i k = ∑ g : H, ∑ x : V, ∑ y : V,
      if (out (x, g)).1 = i ∧ (out (y, g)).1 = k ∧ (out (x, g)).2 = (out (y, g)).2
      then μ g * ρ x y else 0 := by
  have hκ : ∀ a b : V × H, ∀ X : ℂ,
      (∑ κ : K, if (i, κ) = out a ∧ (k, κ) = out b then X else 0) =
        if (out a).1 = i ∧ (out b).1 = k ∧ (out a).2 = (out b).2 then X else 0 := by
    intro a b X
    rw [Finset.sum_eq_single (out a).2]
    · apply if_congr _ rfl rfl
      rw [Prod.ext_iff, Prod.ext_iff]
      constructor
      · rintro ⟨⟨h1, -⟩, h3, h4⟩
        exact ⟨h1.symm, h3.symm, h4⟩
      · rintro ⟨h1, h3, h4⟩
        exact ⟨⟨h1.symm, rfl⟩, h3.symm, h4⟩
    · intro κ _ hκ
      rw [if_neg]
      rintro ⟨h1, -⟩
      exact hκ (congrArg Prod.snd h1)
    · intro h
      exact absurd (Finset.mem_univ _) h
  have hb : ∀ x : V, ∀ g : H, (∑ b : V × H,
        if (out (x, g)).1 = i ∧ (out b).1 = k ∧ (out (x, g)).2 = (out b).2
        then tensorH ρ (priorState μ) (x, g) b else 0) =
      ∑ y : V, if (out (x, g)).1 = i ∧ (out (y, g)).1 = k ∧ (out (x, g)).2 = (out (y, g)).2
        then μ g * ρ x y else 0 := by
    intro x g
    rw [Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun y _ => ?_
    rw [Finset.sum_eq_single g]
    · simp only [tensorH, priorState, Matrix.diagonal_apply_eq]
      split_ifs <;> ring
    · intro g' _ hg'
      simp [tensorH, priorState, Matrix.diagonal_apply_ne _ (Ne.symm hg')]
    · intro h
      exact absurd (Finset.mem_univ _) h
  unfold chan
  simp only [pushConj_apply]
  rw [Finset.sum_comm]
  refine (Finset.sum_congr rfl fun a _ => Finset.sum_comm).trans ?_
  simp only [hκ]
  rw [Fintype.sum_prod_type, Finset.sum_comm]
  exact Finset.sum_congr rfl fun g _ => Finset.sum_congr rfl fun x _ => hb x g

/-- **Diagonal preservation for every `out`** (C1, C̃1). -/
theorem chan_isDiag (out : V × H → V × K) (μ : H → ℂ) (ρ : Matrix V V ℂ) (hρ : IsDiag ρ) :
    IsDiag (chan out μ ρ) := by
  intro i k hik
  rw [chan_apply]
  refine Finset.sum_eq_zero fun g _ => Finset.sum_eq_zero fun x _ =>
    Finset.sum_eq_zero fun y _ => ?_
  split_ifs with h
  · by_cases hxy : x = y
    · subst hxy
      exact absurd (h.1.symm.trans h.2.1) hik
    · rw [hρ x y hxy, mul_zero]
  · rfl

/-- **Populations.** On `|i⟩⟨i|` the channel is diagonal, with the rooted weights of `out`. -/
theorem chan_single (out : V × H → V × K) (μ : H → ℂ) (i : V) :
    chan out μ (Matrix.single i i 1) =
      Matrix.diagonal (fun k => ∑ g : H, if (out (i, g)).1 = k then μ g else 0) := by
  ext a b
  rw [chan_apply, Matrix.diagonal_apply]
  have hterm : ∀ g : H, (∑ x : V, ∑ y : V,
      if (out (x, g)).1 = a ∧ (out (y, g)).1 = b ∧ (out (x, g)).2 = (out (y, g)).2
      then μ g * Matrix.single i i (1 : ℂ) x y else 0) =
        if (out (i, g)).1 = a ∧ (out (i, g)).1 = b then μ g else 0 := by
    intro g
    rw [Finset.sum_eq_single i, Finset.sum_eq_single i]
    · simp only [Matrix.single_apply, and_self, if_true, mul_one, and_true]
    · intro y _ hy
      simp [Ne.symm hy]
    · intro h
      exact absurd (Finset.mem_univ _) h
    · intro x _ hx
      refine Finset.sum_eq_zero fun y _ => ?_
      simp [Ne.symm hx]
    · intro h
      exact absurd (Finset.mem_univ _) h
  rw [Finset.sum_congr rfl fun g _ => hterm g]
  by_cases hab : a = b
  · subst hab
    simp
  · rw [if_neg hab]
    refine Finset.sum_eq_zero fun g _ => ?_
    rw [if_neg]
    rintro ⟨h1, h2⟩
    exact hab (h1.symm.trans h2)

/-- The trace of the channel output. -/
theorem chan_trace (out : V × H → V × K) (μ : H → ℂ) (ρ : Matrix V V ℂ) :
    (chan out μ ρ).trace = ∑ g : H, ∑ x : V, ∑ y : V,
      if out (x, g) = out (y, g) then μ g * ρ x y else 0 := by
  unfold Matrix.trace
  simp only [Matrix.diag, chan_apply]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun g _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun y _ => ?_
  rw [Finset.sum_eq_single (out (x, g)).1]
  · apply if_congr _ rfl rfl
    rw [Prod.ext_iff]
    constructor
    · rintro ⟨-, h2, h3⟩
      exact ⟨h2.symm, h3⟩
    · rintro ⟨h2, h3⟩
      exact ⟨rfl, h2.symm, h3⟩
  · intro i _ hi
    rw [if_neg]
    rintro ⟨h1, -⟩
    exact hi h1.symm
  · intro h
    exact absurd (Finset.mem_univ _) h

/-- Trace preservation on all of `Matrix V V ℂ`. -/
def TracePreserving (Φ : Matrix V V ℂ → Matrix V V ℂ) : Prop :=
  ∀ ρ : Matrix V V ℂ, (Φ ρ).trace = ρ.trace

/-- **Trace preservation iff fibrewise injectivity on the support** (generic C2). -/
theorem chan_traceToPreserving_iff (out : V × H → V × K) (p : H → ℝ) (hp : ∀ h, 0 ≤ p h)
    (hsum : ∑ h, p h = 1) :
    TracePreserving (chan out (fun h => (p h : ℂ))) ↔
      ∀ g : H, 0 < p g → Function.Injective (fun x : V => out (x, g)) := by
  constructor
  · intro htp g hg x y hxy
    by_contra hne
    have h := htp (Matrix.single x y 1)
    rw [chan_trace, Matrix.trace_single_eq_of_ne _ _ _ hne] at h
    have hcoll : ∀ g' : H, (∑ x' : V, ∑ y' : V,
        if out (x', g') = out (y', g') then (p g' : ℂ) * Matrix.single x y (1 : ℂ) x' y' else 0) =
          ((if out (x, g') = out (y, g') then p g' else 0 : ℝ) : ℂ) := by
      intro g'
      rw [Finset.sum_eq_single x, Finset.sum_eq_single y]
      · by_cases hc : out (x, g') = out (y, g') <;> simp [hc]
      · intro y' _ hy'
        simp [Ne.symm hy']
      · intro h'
        exact absurd (Finset.mem_univ _) h'
      · intro x' _ hx'
        refine Finset.sum_eq_zero fun y' _ => ?_
        simp [Ne.symm hx']
      · intro h'
        exact absurd (Finset.mem_univ _) h'
    rw [Finset.sum_congr rfl fun g' _ => hcoll g', ← Complex.ofReal_sum,
      Complex.ofReal_eq_zero] at h
    have hnn : ∀ g' ∈ (Finset.univ : Finset H),
        0 ≤ (if out (x, g') = out (y, g') then p g' else 0) := by
      intro g' _
      split_ifs
      · exact hp g'
      · exact le_refl 0
    have := (Finset.sum_eq_zero_iff_of_nonneg hnn).1 h g (Finset.mem_univ g)
    rw [if_pos hxy] at this
    exact (ne_of_gt hg) this
  · intro hinj ρ
    rw [chan_trace]
    have hg : ∀ g : H, (∑ x : V, ∑ y : V,
        if out (x, g) = out (y, g) then (p g : ℂ) * ρ x y else 0) = (p g : ℂ) * ρ.trace := by
      intro g
      rcases (hp g).lt_or_eq with hpos | hzero
      · unfold Matrix.trace
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun x _ => ?_
        rw [Finset.sum_eq_single x]
        · simp [Matrix.diag]
        · intro y _ hy
          rw [if_neg]
          intro hc
          exact hy (hinj g hpos hc).symm
        · intro h
          exact absurd (Finset.mem_univ _) h
      · rw [← hzero]
        simp
    rw [Finset.sum_congr rfl fun g _ => hg g, ← Finset.sum_mul, ← Complex.ofReal_sum, hsum,
      Complex.ofReal_one, one_mul]

end Chan

/-! ### The generic CP-indivisibility step -/

section Divisor

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- A positive, trace-preserving, linear map factoring `Φ₂` through `Φ₁`. -/
def PositiveTPDivisor (Φ₁ Φ₂ : Matrix V V ℂ → Matrix V V ℂ) : Prop :=
  ∃ Λ : Matrix V V ℂ →ₗ[ℂ] Matrix V V ℂ,
    (∀ ρ : Matrix V V ℂ, ρ.PosSemidef → (Λ ρ).PosSemidef) ∧
      (∀ ρ : Matrix V V ℂ, (Λ ρ).trace = ρ.trace) ∧ ∀ ρ, Φ₂ ρ = Λ (Φ₁ ρ)

omit [Fintype V] in
theorem single_posSemidef (k : V) : (Matrix.single k k (1 : ℂ)).PosSemidef := by
  rw [← Matrix.diagonal_single, Matrix.posSemidef_diagonal_iff]
  intro i
  by_cases h : i = k
  · subst h
    simp
  · simp [h]

theorem diagonal_eq_sum_single (d : V → ℂ) :
    Matrix.diagonal d = ∑ k : V, d k • Matrix.single k k (1 : ℂ) := by
  ext a b
  rw [Matrix.sum_apply, Matrix.diagonal_apply]
  simp only [Matrix.smul_apply, Matrix.single_apply, smul_eq_mul]
  by_cases hab : a = b
  · subst hab
    rw [Finset.sum_eq_single a]
    · simp
    · intro k _ hk
      simp [hk]
    · intro h
      exact absurd (Finset.mem_univ _) h
  · rw [if_neg hab]
    refine (Finset.sum_eq_zero fun k _ => ?_).symm
    by_cases hk : k = a
    · subst hk
      simp [hab]
    · simp [hk]

/-- **A positive TP divisor of two families with given populations is a stochastic divisor of
the populations.** Only the action on the inputs `|i⟩⟨i|` is used. -/
theorem stochastic_of_positiveTPDivisor {Φ₁ Φ₂ : Matrix V V ℂ → Matrix V V ℂ}
    {Γ₁ Γ₂ : Matrix V V ℝ}
    (h₁ : ∀ i, Φ₁ (Matrix.single i i 1) = Matrix.diagonal (fun k => (Γ₁ i k : ℂ)))
    (h₂ : ∀ i, Φ₂ (Matrix.single i i 1) = Matrix.diagonal (fun k => (Γ₂ i k : ℂ)))
    (hΛ : PositiveTPDivisor Φ₁ Φ₂) :
    ∃ M : Matrix V V ℝ, IsRowStochastic M ∧ Γ₂ = Γ₁ * M := by
  obtain ⟨Λ, hpos, htp, hfac⟩ := hΛ
  refine ⟨Matrix.of fun k j => (Λ (Matrix.single k k 1) j j).re, ⟨fun k j => ?_, fun k => ?_⟩, ?_⟩
  · have := (hpos _ (single_posSemidef k)).diag_nonneg (i := j)
    exact (Complex.le_def.1 this).1
  · have h := htp (Matrix.single k k 1)
    rw [Matrix.trace_single_eq_same] at h
    unfold Matrix.trace at h
    simp only [Matrix.diag] at h
    show ∑ j, (Λ (Matrix.single k k 1) j j).re = 1
    rw [← Complex.re_sum, h, Complex.one_re]
  · ext i j
    have hdiag := congrFun (congrFun (h₂ i) j) j
    rw [Matrix.diagonal_apply_eq] at hdiag
    rw [Matrix.mul_apply]
    have key : (Γ₂ i j : ℂ) = ∑ k : V, (Γ₁ i k : ℂ) * Λ (Matrix.single k k 1) j j := by
      rw [← hdiag, hfac, h₁, diagonal_eq_sum_single, map_sum]
      simp only [map_smul, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
    have := congrArg Complex.re key
    rw [Complex.ofReal_re, Complex.re_sum] at this
    rw [this]
    simp only [Complex.re_ofReal_mul, Matrix.of_apply]

/-- **C4, generic form.** A family whose action on the inputs `|i⟩⟨i|` is a rooted family
`Γ` with `Γ 0 = 1` and row-stochastic maps inherits P-indivisibility of `Γ` as the absence of
positive trace-preserving divisors at positive times. -/
theorem no_positive_tp_divisor {Φ : ℕ → Matrix V V ℂ → Matrix V V ℂ} {Γ : ℕ → Matrix V V ℝ}
    (hpop : ∀ t i, Φ t (Matrix.single i i 1) = Matrix.diagonal (fun k => (Γ t i k : ℂ)))
    (h0 : Γ 0 = 1) (hstoch : ∀ t, IsRowStochastic (Γ t)) {r : ℕ} (hnd : ¬ PDivisible r Γ) :
    ∃ t₁ t₂ : ℕ, 0 < t₁ ∧ t₁ < t₂ ∧ t₂ ≤ r ∧ ¬ PositiveTPDivisor (Φ t₁) (Φ t₂) := by
  unfold PDivisible at hnd
  push Not at hnd
  obtain ⟨s, t, hst, htr, hno⟩ := hnd
  have hs : 0 < s := by
    rcases Nat.eq_zero_or_pos s with h | h
    · subst h
      exact absurd (by rw [h0, one_mul]) (hno (Γ t) (hstoch t))
    · exact h
  refine ⟨s, t, hs, hst, htr, fun hΛ => ?_⟩
  obtain ⟨M, hM, hfac⟩ := stochastic_of_positiveTPDivisor (hpop s) (hpop t) hΛ
  exact hno M hM hfac

end Divisor

/-! ### The family `Φ^F` -/

section PhiF

variable {V H : Type*} [Fintype V] [DecidableEq V] [Fintype H] [DecidableEq H]

/-- `Φ^F_t(ρ) = Tr_H[V_{F^t}(ρ ⊗ μ_H)V_{F^t}†]`. -/
def PhiF (F : V × H → V × H) (μ : H → ℂ) (t : ℕ) : Matrix V V ℂ → Matrix V V ℂ :=
  chan (F^[t]) μ

/-- The prior of a forward realization, as a state. -/
def priorC (R : ForwardRootedRealization V H) : H → ℂ := fun h => (R.prior h : ℂ)

/-- **C1.** -/
theorem PhiF_isDiag (F : V × H → V × H) (μ : H → ℂ) (t : ℕ) (ρ : Matrix V V ℂ)
    (hρ : IsDiag ρ) : IsDiag (PhiF F μ t ρ) :=
  chan_isDiag _ μ ρ hρ

/-- The populations of `Φ^F_t` are the forward rooted maps. -/
theorem PhiF_single (R : ForwardRootedRealization V H) (t : ℕ) (i : V) :
    PhiF R.step (priorC R) t (Matrix.single i i 1) =
      Matrix.diagonal (fun k => (forwardRootedMap R t i k : ℂ)) := by
  rw [PhiF, chan_single]
  congr 1
  funext k
  simp only [forwardRootedMap, priorC, Complex.ofReal_sum]
  refine Finset.sum_congr rfl fun g _ => ?_
  split_ifs <;> simp

/-- FI_t on the support. -/
def FIAt (R : ForwardRootedRealization V H) (t : ℕ) : Prop :=
  ∀ g : H, 0 < R.prior g → Function.Injective (fun x : V => R.step^[t] (x, g))

/-- FI∞ on the support. -/
def FIInfty (R : ForwardRootedRealization V H) : Prop := ∀ t : ℕ, 1 ≤ t → FIAt R t

/-- **C2.** `Φ^F_t` is trace preserving iff FI_t holds on the support. -/
theorem PhiF_traceToPreservingAt_iff (R : ForwardRootedRealization V H) (t : ℕ) :
    TracePreserving (PhiF R.step (priorC R) t) ↔ FIAt R t :=
  chan_traceToPreserving_iff _ R.prior R.prior_nonneg R.prior_sum

/-- C2 for the whole family: trace preservation at every positive time iff FI∞. -/
theorem PhiF_traceToPreserving_iff (R : ForwardRootedRealization V H) :
    (∀ t : ℕ, 1 ≤ t → TracePreserving (PhiF R.step (priorC R) t)) ↔ FIInfty R := by
  simp only [PhiF_traceToPreservingAt_iff, FIInfty]

omit [Fintype V] [DecidableEq V] [DecidableEq H] in
/-- **C3.** FI∞ on the support iff `F` is injective on `F^t (V × {h})` for every `t` and every
`h` of positive prior. -/
theorem fiInfty_iff_injOn_orbits (R : ForwardRootedRealization V H) :
    FIInfty R ↔ ∀ t : ℕ, ∀ g : H, 0 < R.prior g →
      Set.InjOn R.step (Set.range (fun x : V => R.step^[t] (x, g))) := by
  constructor
  · rintro hfi t g hg _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hxy
    have hx := hfi (t + 1) (Nat.le_add_left 1 t) g hg
    have : x = y := hx (by
      simp only [Function.iterate_succ_apply']
      exact hxy)
    rw [this]
  · intro hinj t ht g hg
    induction t with
    | zero => exact absurd ht (by norm_num)
    | succ n ih =>
        intro x y hxy
        simp only [Function.iterate_succ_apply'] at hxy
        have hn : R.step^[n] (x, g) = R.step^[n] (y, g) :=
          hinj n g hg ⟨x, rfl⟩ ⟨y, rfl⟩ hxy
        rcases Nat.eq_zero_or_pos n with h0 | hpos
        · subst h0
          simpa using hn
        · exact ih hpos hn

/-- **C4.** If the rooted family is not P-divisible on `{0, …, r}`, there are `0 < t₁ < t₂ ≤ r`
with no positive trace-preserving `Λ` such that `Φ^F_{t₂} = Λ ∘ Φ^F_{t₁}`. No condition on the
update. -/
theorem PhiF_cpIndivisible (R : ForwardRootedRealization V H) {r : ℕ}
    (hnd : ¬ PDivisible r (forwardRootedMap R)) :
    ∃ t₁ t₂ : ℕ, 0 < t₁ ∧ t₁ < t₂ ∧ t₂ ≤ r ∧
      ¬ PositiveTPDivisor (PhiF R.step (priorC R) t₁) (PhiF R.step (priorC R) t₂) :=
  no_positive_tp_divisor (Φ := fun t => PhiF R.step (priorC R) t) (fun t i => PhiF_single R t i)
    (forwardRootedMap_zero R) (forwardRootedMap_isRowStochastic R) hnd

/-- **Specialization.** The kernel's `Phi φ` is the family `Φ^{φ⁻¹}`. -/
theorem PhiF_inv_eq_Phi (φ : Equiv.Perm (V × H)) (μ : H → ℂ) (t : ℕ) :
    PhiF (⇑φ⁻¹) μ t = Phi φ μ t := by
  funext ρ
  have hit : (⇑φ⁻¹)^[t] = ⇑((φ ^ t)⁻¹) := by
    rw [← Equiv.Perm.coe_pow, inv_pow]
  rw [PhiF, hit]
  unfold chan Phi ptraceH
  rw [pushMat_perm_inv, Matrix.conjTranspose_permMatrix]

/-- `isDiag_Phi` as a specialization of C1. -/
theorem isDiag_Phi' (φ : Equiv.Perm (V × H)) (μ : H → ℂ) (t : ℕ) (ρ : Matrix V V ℂ)
    (hρ : IsDiag ρ) : IsDiag (Phi φ μ t ρ) := by
  rw [← PhiF_inv_eq_Phi]
  exact PhiF_isDiag _ μ t ρ hρ

/-- **Main §3.2's Theorem (CP-indivisibility) as a specialization of C4.** For a bijective
realization, the family of Main with `U|z⟩ = |step z⟩` is the kernel's `Phi step⁻¹`. -/
theorem Phi_cpIndivisible (R : RootedRealization V H) {r : ℕ}
    (hnd : ¬ PDivisible r (rootedMap R)) :
    ∃ t₁ t₂ : ℕ, 0 < t₁ ∧ t₁ < t₂ ∧ t₂ ≤ r ∧
      ¬ PositiveTPDivisor (Phi R.step⁻¹ (priorC R.toForward) t₁)
        (Phi R.step⁻¹ (priorC R.toForward) t₂) := by
  rw [← forwardRootedMap_toForward] at hnd
  obtain ⟨t₁, t₂, h1, h2, h3, h4⟩ := PhiF_cpIndivisible R.toForward hnd
  refine ⟨t₁, t₂, h1, h2, h3, ?_⟩
  rw [← PhiF_inv_eq_Phi, ← PhiF_inv_eq_Phi, inv_inv]
  exact h4

end PhiF

/-! ### The register family `Φ̃^{F,j}` -/

section PhiReg

variable {V H : Type*} [Fintype V] [DecidableEq V] [Fintype H] [DecidableEq H]

/-- A labelling of the fibres of `G` by `0, …, (fibre size) − 1`, valued in `Fin N`. -/
def IsFibreLabelling {N : ℕ} (G : V × H → V × H) (j : V × H → Fin N) : Prop :=
  (∀ z w, G z = G w → j z = j w → z = w) ∧
    ∀ z, (j z : ℕ) < (Finset.univ.filter fun w => G w = G z).card

/-- `W|z⟩ = |(G z).1⟩ ⊗ |(G z).2⟩ ⊗ |j z⟩`, read as a push into `V × (H × R)`. -/
def regOut {R : Type*} (G : V × H → V × H) (j : V × H → R) : V × H → V × (H × R) :=
  fun z => ((G z).1, ((G z).2, j z))

/-- `Φ̃^{G,j}(ρ) = Tr_{H,R}[W(ρ ⊗ μ_H)W†]`. -/
def PhiReg {R : Type*} [Fintype R] [DecidableEq R] (G : V × H → V × H) (j : V × H → R)
    (μ : H → ℂ) : Matrix V V ℂ → Matrix V V ℂ :=
  chan (regOut G j) μ

/-- A labelling exists for every map. -/
theorem exists_fibreLabelling (G : V × H → V × H) :
    ∃ j : V × H → Fin (Fintype.card (V × H)), IsFibreLabelling G j := by
  classical
  let fib : V × H → Finset (V × H) := fun p => Finset.univ.filter fun w => G w = p
  let lab : V × H → V × H → ℕ := fun p z =>
    if hz : z ∈ fib p then (((fib p).equivFin ⟨z, hz⟩ : Fin _) : ℕ) else 0
  have hmem : ∀ z, z ∈ fib (G z) := fun z => by simp [fib]
  have hlt : ∀ z, lab (G z) z < (fib (G z)).card := by
    intro z
    simp only [lab, dif_pos (hmem z)]
    exact Fin.is_lt _
  refine ⟨fun z => ⟨lab (G z) z, lt_of_lt_of_le (hlt z) (Finset.card_le_univ _)⟩, ?_, ?_⟩
  · intro z w hG hj
    have hj' := congrArg Fin.val hj
    simp only at hj'
    rw [← hG] at hj'
    have hw : w ∈ fib (G z) := by simp [fib, hG]
    simp only [lab, dif_pos (hmem z), dif_pos hw] at hj'
    exact congrArg Subtype.val ((fib (G z)).equivFin.injective (Fin.ext hj'))
  · intro z
    exact hlt z

/-- **C̃1.** -/
theorem PhiReg_isDiag {N : ℕ} (G : V × H → V × H) (j : V × H → Fin N) (μ : H → ℂ)
    (ρ : Matrix V V ℂ) (hρ : IsDiag ρ) : IsDiag (PhiReg G j μ ρ) :=
  chan_isDiag _ μ ρ hρ

/-- **C̃2.** For every update and every labelling, `Φ̃` is trace preserving. -/
theorem PhiReg_traceToPreserving {N : ℕ} (R : ForwardRootedRealization V H) (t : ℕ)
    (j : V × H → Fin N) (hj : IsFibreLabelling (R.step^[t]) j) :
    TracePreserving (PhiReg (R.step^[t]) j (priorC R)) := by
  refine (chan_traceToPreserving_iff _ R.prior R.prior_nonneg R.prior_sum).2 ?_
  intro g _ x y hxy
  simp only [regOut, Prod.ext_iff] at hxy
  have hG : R.step^[t] (x, g) = R.step^[t] (y, g) := Prod.ext hxy.1 hxy.2.1
  exact congrArg Prod.fst (hj.1 _ _ hG hxy.2.2)

/-- The populations of `Φ̃` are the forward rooted maps, whatever the labelling. -/
theorem PhiReg_single {N : ℕ} (R : ForwardRootedRealization V H) (t : ℕ)
    (j : V × H → Fin N) (i : V) :
    PhiReg (R.step^[t]) j (priorC R) (Matrix.single i i 1) =
      Matrix.diagonal (fun k => (forwardRootedMap R t i k : ℂ)) := by
  rw [PhiReg, chan_single]
  congr 1
  funext k
  simp only [forwardRootedMap, priorC, Complex.ofReal_sum]
  refine Finset.sum_congr rfl fun g _ => ?_
  by_cases hc : (R.step^[t] (i, g)).1 = k
  · rw [if_pos (show (regOut (R.step^[t]) j (i, g)).1 = k from hc), if_pos hc]
  · rw [if_neg (show ¬ (regOut (R.step^[t]) j (i, g)).1 = k from hc), if_neg hc,
      Complex.ofReal_zero]

/-- **C̃4.** C4 for `Φ̃^{F,j}`, for every choice of labellings `j t` of the fibres of `F^t`. -/
theorem PhiReg_cpIndivisible {N : ℕ} (R : ForwardRootedRealization V H)
    (j : ℕ → V × H → Fin N) {r : ℕ} (hnd : ¬ PDivisible r (forwardRootedMap R)) :
    ∃ t₁ t₂ : ℕ, 0 < t₁ ∧ t₁ < t₂ ∧ t₂ ≤ r ∧
      ¬ PositiveTPDivisor (PhiReg (R.step^[t₁]) (j t₁) (priorC R))
        (PhiReg (R.step^[t₂]) (j t₂) (priorC R)) :=
  no_positive_tp_divisor (Φ := fun t => PhiReg (R.step^[t]) (j t) (priorC R))
    (fun t i => PhiReg_single R t (j t) i) (forwardRootedMap_zero R)
    (forwardRootedMap_isRowStochastic R) hnd

/-- Under injectivity every fibre labelling is constant, and `Φ̃ = Φ^F`. -/
theorem PhiReg_eq_PhiF_of_injective {N : ℕ} (F : V × H → V × H) (μ : H → ℂ) (t : ℕ)
    (hinj : Function.Injective (F^[t])) (j : V × H → Fin N)
    (hj : IsFibreLabelling (F^[t]) j) : PhiReg (F^[t]) j μ = PhiF F μ t := by
  have hzero : ∀ z, (j z : ℕ) = 0 := by
    intro z
    have hcard : (Finset.univ.filter fun w => F^[t] w = F^[t] z).card = 1 := by
      rw [Finset.card_eq_one]
      exact ⟨z, by ext w; simp [hinj.eq_iff]⟩
    have := hj.2 z
    omega
  have hconst : ∀ z w, j z = j w := fun z w => Fin.ext ((hzero z).trans (hzero w).symm)
  funext ρ
  ext i k
  rw [PhiReg, PhiF, chan_apply, chan_apply]
  refine Finset.sum_congr rfl fun g _ => Finset.sum_congr rfl fun x _ =>
    Finset.sum_congr rfl fun y _ => ?_
  apply if_congr _ rfl rfl
  simp only [regOut, Prod.ext_iff, hconst (x, g) (y, g), and_true]

end PhiReg

#print axioms pushConj_apply
#print axioms pushMat_mem_unitaryGroup_iff
#print axioms pushMat_perm_inv
#print axioms permMatrix_mem_unitaryGroup'
#print axioms chan_apply
#print axioms chan_isDiag
#print axioms chan_single
#print axioms chan_trace
#print axioms chan_traceToPreserving_iff
#print axioms stochastic_of_positiveTPDivisor
#print axioms no_positive_tp_divisor
#print axioms PhiF_isDiag
#print axioms PhiF_single
#print axioms PhiF_traceToPreservingAt_iff
#print axioms PhiF_traceToPreserving_iff
#print axioms fiInfty_iff_injOn_orbits
#print axioms PhiF_cpIndivisible
#print axioms PhiF_inv_eq_Phi
#print axioms isDiag_Phi'
#print axioms Phi_cpIndivisible
#print axioms exists_fibreLabelling
#print axioms PhiReg_isDiag
#print axioms PhiReg_traceToPreserving
#print axioms PhiReg_single
#print axioms PhiReg_cpIndivisible
#print axioms PhiReg_eq_PhiF_of_injective

end ForwardChannel
end OIBridge
