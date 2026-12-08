import Mathlib

/-!
# COPY-1: lemma C1 (the pairing of jointly determined functionals)

Additive second-order update `(p, c) ↦ (c, A c - p)` over a field, with `A` symmetric.
A functional of the initial state is *determined* by a part `P` at time `t` on the coset
`x₀ + Kf` when some decoder of `P`'s pairs at time `t` returns it on the whole coset.
The fixed functionals are `J = Kf.dualAnnihilator`.

* `pairing_of_mem_sup`: the abstract core.
* `mem_of_determined`: a decoder gives membership in the pulled-back span plus `J`.
* `c1`: two functionals supported on `R`, determined by disjoint parts at one time, with `J`
  vanishing on `R`, have bracket `-br j₁ j₂` for some `j₁, j₂ ∈ J`.
* `c1_isotropic`, `isotropic_of_loc`: under an isotropic `J` (in particular under the per-site
  form, one line per site) such functionals commute.
-/

open Module Matrix

namespace OICopy1

section Core

variable {K V : Type*} [CommRing K] [AddCommGroup V] [Module K V]

theorem pairing_of_mem_sup (β : V →ₗ[K] V →ₗ[K] K) {S₁ S₂ J : Submodule K V} {f g : V}
    (h12 : ∀ a ∈ S₁, ∀ b ∈ S₂, β a b = 0)
    (hfJ : ∀ j ∈ J, β f j = 0) (hJg : ∀ j ∈ J, β j g = 0)
    (hf : f ∈ S₁ ⊔ J) (hg : g ∈ S₂ ⊔ J) :
    ∃ j₁ ∈ J, ∃ j₂ ∈ J, β f g = -β j₁ j₂ := by
  obtain ⟨a₁, ha₁, j₁, hj₁, rfl⟩ := Submodule.mem_sup.mp hf
  obtain ⟨a₂, ha₂, j₂, hj₂, rfl⟩ := Submodule.mem_sup.mp hg
  refine ⟨j₁, hj₁, j₂, hj₂, ?_⟩
  have e1 := hfJ j₂ hj₂
  have e2 := hJg j₁ hj₁
  have e3 := h12 a₁ ha₁ a₂ ha₂
  simp only [map_add, LinearMap.add_apply] at e1 e2 ⊢
  linear_combination e1 + e2 + e3

theorem span_pairing_zero (β : V →ₗ[K] V →ₗ[K] K) {s t : Set V}
    (h : ∀ a ∈ s, ∀ b ∈ t, β a b = 0) :
    ∀ a ∈ Submodule.span K s, ∀ b ∈ Submodule.span K t, β a b = 0 := by
  intro a ha b hb
  induction ha using Submodule.span_induction with
  | mem x hx =>
    induction hb using Submodule.span_induction with
    | mem y hy => exact h x hx y hy
    | zero => simp
    | add y z _ _ hy hz => simp [hy, hz]
    | smul c y _ hy => simp [hy]
  | zero => simp
  | add x y _ _ hx hy => simp [hx, hy]
  | smul c x _ hx => simp [hx]

/-- Single-line reduction (used for H-ISO-glob): if a self-orthogonal functional `ℓ`, orthogonal to
`Joff` on both sides, is in `S₁ ⊔ Joff` and in `S₂ ⊔ Joff` with `S₁ ⟂ S₂` both ways, then it is in
`S₁ ⊔ J` and `S₂ ⊔ J` for an isotropic `J ≤ Joff` spanned by two vectors. -/
theorem line_isotropic_reduction (β : V →ₗ[K] V →ₗ[K] K) (halt : ∀ x, β x x = 0)
    {S₁ S₂ Joff : Submodule K V} {ℓ : V}
    (h12 : ∀ a ∈ S₁, ∀ b ∈ S₂, β a b = 0) (h21 : ∀ a ∈ S₂, ∀ b ∈ S₁, β a b = 0)
    (hlJ : ∀ j ∈ Joff, β ℓ j = 0) (hJl : ∀ j ∈ Joff, β j ℓ = 0)
    (h1 : ℓ ∈ S₁ ⊔ Joff) (h2 : ℓ ∈ S₂ ⊔ Joff) :
    ∃ J : Submodule K V, J ≤ Joff ∧ (∀ a ∈ J, ∀ b ∈ J, β a b = 0) ∧
      ℓ ∈ S₁ ⊔ J ∧ ℓ ∈ S₂ ⊔ J := by
  obtain ⟨a₁, ha₁, j₁, hj₁, e₁⟩ := Submodule.mem_sup.mp h1
  obtain ⟨a₂, ha₂, j₂, hj₂, e₂⟩ := Submodule.mem_sup.mp h2
  have hj₁' : j₁ = ℓ - a₁ := by rw [← e₁]; abel
  have hj₂' : j₂ = ℓ - a₂ := by rw [← e₂]; abel
  have k12 : β j₁ j₂ = 0 := by
    have u1 := hlJ j₂ hj₂
    have u2 := hJl j₁ hj₁
    have u3 := h12 a₁ ha₁ a₂ ha₂
    have u4 := halt ℓ
    rw [hj₂'] at u1
    rw [hj₁'] at u2
    rw [hj₁', hj₂']
    simp only [map_sub, LinearMap.sub_apply] at u1 u2 ⊢
    linear_combination u1 + u2 - u4 + u3
  have k21 : β j₂ j₁ = 0 := by
    have u1 := hlJ j₁ hj₁
    have u2 := hJl j₂ hj₂
    have u3 := h21 a₂ ha₂ a₁ ha₁
    have u4 := halt ℓ
    rw [hj₁'] at u1
    rw [hj₂'] at u2
    rw [hj₁', hj₂']
    simp only [map_sub, LinearMap.sub_apply] at u1 u2 ⊢
    linear_combination u1 + u2 - u4 + u3
  refine ⟨Submodule.span K {j₁, j₂}, ?_, ?_, ?_, ?_⟩
  · rw [Submodule.span_le]
    intro x hx
    rcases hx with rfl | rfl
    · exact hj₁
    · exact hj₂
  · apply span_pairing_zero β
    intro a ha b hb
    rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
    · exact halt _
    · exact k12
    · exact k21
    · exact halt _
  · exact Submodule.mem_sup.mpr ⟨a₁, ha₁, j₁, Submodule.subset_span (by simp), e₁⟩
  · exact Submodule.mem_sup.mpr ⟨a₂, ha₂, j₂, Submodule.subset_span (by simp), e₂⟩

end Core

section Wave

variable {K : Type*} [Field K] {n : ℕ}

/-- State: previous values `p` and current values `c` of every site. -/
abbrev St (K : Type*) (n : ℕ) := (Fin n → K) × (Fin n → K)

/-- One step of the additive update `(p, c) ↦ (c, A c - p)`. -/
def step (A : Matrix (Fin n) (Fin n) K) : St K n →ₗ[K] St K n :=
  LinearMap.prod (LinearMap.snd K _ _)
    (A.mulVecLin ∘ₗ LinearMap.snd K _ _ - LinearMap.fst K _ _)

@[simp] lemma step_apply (A : Matrix (Fin n) (Fin n) K) (x : St K n) :
    step A x = (x.2, A *ᵥ x.2 - x.1) := rfl

/-- Unit vectors of the `p` and `c` slots of site `i`. -/
def ep (i : Fin n) : St K n := (Pi.single i 1, 0)
def ec (i : Fin n) : St K n := (0, Pi.single i 1)

lemma decomp (x : St K n) : x = ∑ i, (x.1 i • ep i + x.2 i • ec i) := by
  ext j
  · simp [ep, ec, Prod.fst_sum, Finset.sum_apply, Pi.single_apply]
  · simp [ep, ec, Prod.snd_sum, Finset.sum_apply, Pi.single_apply]

lemma eval_decomp (φ : Dual K (St K n)) (x : St K n) :
    φ x = ∑ i, (x.1 i * φ (ep i) + x.2 i * φ (ec i)) := by
  conv_lhs => rw [decomp x]
  simp [map_sum, map_add, map_smul, smul_eq_mul]

/-- The site-local bracket of functionals. -/
def br : Dual K (St K n) →ₗ[K] Dual K (St K n) →ₗ[K] K :=
  LinearMap.mk₂ K (fun φ ψ => ∑ i, (φ (ep i) * ψ (ec i) - φ (ec i) * ψ (ep i)))
    (by
      intro a b c
      simp only [LinearMap.add_apply]
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl (fun i _ => by ring))
    (by
      intro r a c
      simp only [LinearMap.smul_apply, smul_eq_mul]
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl (fun i _ => by ring))
    (by
      intro a b c
      simp only [LinearMap.add_apply]
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl (fun i _ => by ring))
    (by
      intro r a c
      simp only [LinearMap.smul_apply, smul_eq_mul]
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl (fun i _ => by ring))

lemma br_apply (φ ψ : Dual K (St K n)) :
    br φ ψ = ∑ i, (φ (ep i) * ψ (ec i) - φ (ec i) * ψ (ep i)) := rfl

lemma br_self (φ : Dual K (St K n)) : br φ φ = 0 := by
  rw [br_apply]
  exact Finset.sum_eq_zero (fun i _ => by ring)

lemma pull_ep (A : Matrix (Fin n) (Fin n) K) (φ : Dual K (St K n)) (i : Fin n) :
    (φ ∘ₗ step A) (ep i) = -φ (ec i) := by
  have : step A (ep i) = -ec i := by
    ext j <;> simp [ep, ec]
  simp [LinearMap.comp_apply, this]

lemma pull_ec (A : Matrix (Fin n) (Fin n) K) (φ : Dual K (St K n)) (i : Fin n) :
    (φ ∘ₗ step A) (ec i) = φ (ep i) + ∑ k, A k i * φ (ec k) := by
  rw [LinearMap.comp_apply, eval_decomp φ (step A (ec i))]
  simp only [step_apply, ec, ep, Matrix.mulVec_single_one, sub_zero, Matrix.col_apply]
  rw [Finset.sum_add_distrib]
  congr 1
  simp [Pi.single_apply]

/-- The step preserves the bracket when `A` is symmetric (symplecticity). -/
theorem br_pull (A : Matrix (Fin n) (Fin n) K) (hA : ∀ i k, A i k = A k i)
    (φ ψ : Dual K (St K n)) : br (φ ∘ₗ step A) (ψ ∘ₗ step A) = br φ ψ := by
  rw [br_apply, br_apply]
  simp only [pull_ep, pull_ec]
  have key : ∑ i, ∑ k, A k i * (φ (ec i) * ψ (ec k)) =
      ∑ i, ∑ k, A k i * (φ (ec k) * ψ (ec i)) := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun k _ => ?_))
    rw [hA i k]
  have expand : ∀ i, -φ (ec i) * (ψ (ep i) + ∑ k, A k i * ψ (ec k)) -
      (φ (ep i) + ∑ k, A k i * φ (ec k)) * -ψ (ec i) =
      (φ (ep i) * ψ (ec i) - φ (ec i) * ψ (ep i)) +
      (∑ k, A k i * (φ (ec k) * ψ (ec i)) - ∑ k, A k i * (φ (ec i) * ψ (ec k))) := by
    intro i
    have h1 : ∑ k, A k i * (φ (ec k) * ψ (ec i)) = (∑ k, A k i * φ (ec k)) * ψ (ec i) := by
      rw [Finset.sum_mul]; exact Finset.sum_congr rfl (fun k _ => by ring)
    have h2 : ∑ k, A k i * (φ (ec i) * ψ (ec k)) = φ (ec i) * ∑ k, A k i * ψ (ec k) := by
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl (fun k _ => by ring)
    rw [h1, h2]; ring
  have hz : ∑ i, (∑ k, A k i * (φ (ec k) * ψ (ec i)) - ∑ k, A k i * (φ (ec i) * ψ (ec k))) = 0 := by
    rw [Finset.sum_sub_distrib, key, sub_self]
  simp only [expand]
  rw [Finset.sum_add_distrib, hz, add_zero]

theorem br_pull_pow (A : Matrix (Fin n) (Fin n) K) (hA : ∀ i k, A i k = A k i)
    (t : ℕ) (φ ψ : Dual K (St K n)) :
    br (φ ∘ₗ (step A ^ t)) (ψ ∘ₗ (step A ^ t)) = br φ ψ := by
  induction t generalizing φ ψ with
  | zero => simp [pow_zero, Module.End.one_eq_id]
  | succ t ih =>
    rw [pow_succ, Module.End.mul_eq_comp, ← LinearMap.comp_assoc, ← LinearMap.comp_assoc,
      br_pull A hA, ih]

/-- Coordinate functionals of site `s`: `b = false` reads `p`, `b = true` reads `c`. -/
def coordF (s : Fin n) (b : Bool) : Dual K (St K n) :=
  if b then LinearMap.proj s ∘ₗ LinearMap.snd K _ _ else LinearMap.proj s ∘ₗ LinearMap.fst K _ _

lemma br_coord_ne {s s' : Fin n} (h : s ≠ s') (b b' : Bool) :
    br (coordF (K := K) s b) (coordF s' b') = 0 := by
  rw [br_apply]
  refine Finset.sum_eq_zero (fun i _ => ?_)
  cases b <;> cases b' <;>
    simp [coordF, ep, ec, Pi.single_apply] <;>
    (by_cases h1 : s = i <;> by_cases h2 : s' = i <;> simp_all)

/-- Generators of the pulled-back span of part `P` at time `t`. -/
def gen (A : Matrix (Fin n) (Fin n) K) (t : ℕ) (P : Finset (Fin n)) :
    {s // s ∈ P} × Bool → Dual K (St K n) :=
  fun x => coordF x.1.1 x.2 ∘ₗ (step A ^ t)

def S (A : Matrix (Fin n) (Fin n) K) (t : ℕ) (P : Finset (Fin n)) : Submodule K (Dual K (St K n)) :=
  Submodule.span K (Set.range (gen A t P))

theorem S_orth (A : Matrix (Fin n) (Fin n) K) (hA : ∀ i k, A i k = A k i) (t : ℕ)
    {P₁ P₂ : Finset (Fin n)} (hd : Disjoint P₁ P₂) :
    ∀ a ∈ S A t P₁, ∀ b ∈ S A t P₂, br a b = 0 := by
  apply span_pairing_zero
  rintro a ⟨⟨⟨s, hs⟩, b⟩, rfl⟩ c ⟨⟨⟨s', hs'⟩, b'⟩, rfl⟩
  simp only [gen]
  rw [br_pull_pow A hA]
  apply br_coord_ne
  intro h
  subst h
  exact Finset.disjoint_left.mp hd hs hs'

/-- The pairs of part `P` in state `x`. -/
def restrictP (P : Finset (Fin n)) (x : St K n) : {s // s ∈ P} → K × K :=
  fun s => (x.1 s.1, x.2 s.1)

/-- `f` is determined by part `P` at time `t` on the coset `x₀ + Kf`. -/
def Determined (A : Matrix (Fin n) (Fin n) K) (P : Finset (Fin n)) (t : ℕ) (x₀ : St K n)
    (Kf : Submodule K (St K n)) (f : Dual K (St K n)) : Prop :=
  ∃ D : ({s // s ∈ P} → K × K) → K,
    ∀ k ∈ Kf, D (restrictP P ((step A ^ t) (x₀ + k))) = f (x₀ + k)

theorem mem_of_determined (A : Matrix (Fin n) (Fin n) K) (P : Finset (Fin n)) (t : ℕ)
    (x₀ : St K n) (Kf : Submodule K (St K n)) (f : Dual K (St K n))
    (h : Determined A P t x₀ Kf f) : f ∈ S A t P ⊔ Kf.dualAnnihilator := by
  obtain ⟨D, hD⟩ := h
  let r : Dual K (St K n) →ₗ[K] Dual K Kf := Kf.subtype.dualMap
  have hker : ⨅ i, LinearMap.ker (r (gen A t P i)) ≤ LinearMap.ker (r f) := by
    intro k hk
    rw [Submodule.mem_iInf] at hk
    have hz : ∀ i, gen A t P i (k : St K n) = 0 := fun i => by
      have := hk i
      simpa [r] using this
    have hres : restrictP P ((step A ^ t) (x₀ + (k : St K n))) =
        restrictP P ((step A ^ t) (x₀ + 0)) := by
      funext s
      have h0 := hz (s, false)
      have h1 := hz (s, true)
      simp only [gen, coordF, LinearMap.comp_apply, LinearMap.coe_proj, Function.eval,
        LinearMap.fst_apply, LinearMap.snd_apply, Bool.false_eq_true, ite_false, ite_true] at h0 h1
      simp only [restrictP, map_add, add_zero, Prod.fst_add, Prod.snd_add, Pi.add_apply, h0, h1]
    have e1 := hD k k.2
    have e0 := hD 0 (Submodule.zero_mem _)
    rw [hres, e0] at e1
    simp only [map_add, add_zero] at e1
    show r f k = 0
    simp only [r, LinearMap.dualMap_apply, Submodule.coe_subtype]
    linear_combination -e1
  have hspan := mem_span_of_iInf_ker_le_ker hker
  have hrange : Set.range (fun i => r (gen A t P i)) = r '' Set.range (gen A t P) := by
    rw [← Set.range_comp]; rfl
  rw [hrange, ← Submodule.map_span] at hspan
  obtain ⟨h₀, hh₀, hr⟩ := hspan
  refine Submodule.mem_sup.mpr ⟨h₀, hh₀, f - h₀, ?_, by abel⟩
  rw [Submodule.mem_dualAnnihilator]
  intro w hw
  have := congrArg (fun φ : Dual K Kf => φ ⟨w, hw⟩) hr
  simp only [r, LinearMap.dualMap_apply, Submodule.coe_subtype] at this
  simp [this]

/-- Supported on `R`: vanishes on every coordinate direction of every site off `R`. -/
def SuppOn (R : Finset (Fin n)) (φ : Dual K (St K n)) : Prop :=
  ∀ i, i ∉ R → φ (ep i) = 0 ∧ φ (ec i) = 0

/-- Supported off `R`. -/
def SuppOff (R : Finset (Fin n)) (φ : Dual K (St K n)) : Prop :=
  ∀ i, i ∈ R → φ (ep i) = 0 ∧ φ (ec i) = 0

lemma br_on_off {R : Finset (Fin n)} {φ ψ : Dual K (St K n)} (h1 : SuppOn R φ)
    (h2 : SuppOff R ψ) : br φ ψ = 0 ∧ br ψ φ = 0 := by
  constructor
  all_goals
    rw [br_apply]
    refine Finset.sum_eq_zero (fun i _ => ?_)
    by_cases hi : i ∈ R
    · obtain ⟨a, b⟩ := h2 i hi
      simp [a, b]
    · obtain ⟨a, b⟩ := h1 i hi
      simp [a, b]

/-- **C1.** Functionals supported on a free region `R`, determined by disjoint parts at one
time, pair to `-br j₁ j₂` for fixed functionals `j₁, j₂`. -/
theorem c1 (A : Matrix (Fin n) (Fin n) K) (hA : ∀ i k, A i k = A k i)
    {P₁ P₂ R : Finset (Fin n)} (hd : Disjoint P₁ P₂) (t : ℕ) (x₀ : St K n)
    (Kf : Submodule K (St K n)) (hfree : ∀ j ∈ Kf.dualAnnihilator, SuppOff R j)
    {f g : Dual K (St K n)} (hf : SuppOn R f) (hg : SuppOn R g)
    (df : Determined A P₁ t x₀ Kf f) (dg : Determined A P₂ t x₀ Kf g) :
    ∃ j₁ ∈ Kf.dualAnnihilator, ∃ j₂ ∈ Kf.dualAnnihilator, br f g = -br j₁ j₂ :=
  pairing_of_mem_sup br (S_orth A hA t hd)
    (fun j hj => (br_on_off hf (hfree j hj)).1)
    (fun j hj => (br_on_off hg (hfree j hj)).2)
    (mem_of_determined A P₁ t x₀ Kf f df) (mem_of_determined A P₂ t x₀ Kf g dg)

/-- **C1 under an isotropic `J` (H-ISO-glob).** -/
theorem c1_isotropic (A : Matrix (Fin n) (Fin n) K) (hA : ∀ i k, A i k = A k i)
    {P₁ P₂ R : Finset (Fin n)} (hd : Disjoint P₁ P₂) (t : ℕ) (x₀ : St K n)
    (Kf : Submodule K (St K n)) (hfree : ∀ j ∈ Kf.dualAnnihilator, SuppOff R j)
    (hiso : ∀ a ∈ Kf.dualAnnihilator, ∀ b ∈ Kf.dualAnnihilator, br a b = 0)
    {f g : Dual K (St K n)} (hf : SuppOn R f) (hg : SuppOn R g)
    (df : Determined A P₁ t x₀ Kf f) (dg : Determined A P₂ t x₀ Kf g) : br f g = 0 := by
  obtain ⟨j₁, h₁, j₂, h₂, e⟩ := c1 A hA hd t x₀ Kf hfree hf hg df dg
  rw [e, hiso j₁ h₁ j₂ h₂, neg_zero]

/-- A copy of `f` by `P₁` forbids any record of a non-commuting `g` by a part disjoint from
`P₁`. -/
theorem c1_no_partner (A : Matrix (Fin n) (Fin n) K) (hA : ∀ i k, A i k = A k i)
    {P₁ P₃ R : Finset (Fin n)} (hd : Disjoint P₁ P₃) (t : ℕ) (x₀ : St K n)
    (Kf : Submodule K (St K n)) (hfree : ∀ j ∈ Kf.dualAnnihilator, SuppOff R j)
    (hiso : ∀ a ∈ Kf.dualAnnihilator, ∀ b ∈ Kf.dualAnnihilator, br a b = 0)
    {f g : Dual K (St K n)} (hf : SuppOn R f) (hg : SuppOn R g)
    (df : Determined A P₁ t x₀ Kf f) (hfg : br f g ≠ 0) : ¬ Determined A P₃ t x₀ Kf g :=
  fun dg => hfg (c1_isotropic A hA hd t x₀ Kf hfree hiso hf hg df dg)

/-- **H-ISO-loc implies H-ISO-glob.** If every fixed functional's component at every site lies
on a fixed line `v i` of that site, the fixed functionals are isotropic. -/
theorem isotropic_of_loc (J : Submodule K (Dual K (St K n))) (v : Fin n → K × K)
    (hloc : ∀ j ∈ J, ∀ i, ∃ s : K, j (ep i) = s * (v i).1 ∧ j (ec i) = s * (v i).2) :
    ∀ a ∈ J, ∀ b ∈ J, br a b = 0 := by
  intro a ha b hb
  rw [br_apply]
  refine Finset.sum_eq_zero (fun i _ => ?_)
  obtain ⟨s, h1, h2⟩ := hloc a ha i
  obtain ⟨s', h3, h4⟩ := hloc b hb i
  rw [h1, h2, h3, h4]; ring


/-! ## Native broadcasts of the current-value and previous-value lines (any symmetric graph)

Site `j`, a neighbour `k` (`A k j ≠ 0`); `S k` is the support of row `k`. -/

/-- Extension of a part's pairs by zero. -/
def ext (P : Finset (Fin n)) (y : {s // s ∈ P} → K × K) (m : Fin n) : K × K :=
  if h : m ∈ P then y ⟨m, h⟩ else 0

lemma ext_restrict (P : Finset (Fin n)) (z : St K n) {m : Fin n} (h : m ∈ P) :
    ext P (restrictP P z) m = (z.1 m, z.2 m) := by
  simp [ext, h, restrictP]

open Classical in
/-- The support of row `k`. -/
noncomputable def rowS (A : Matrix (Fin n) (Fin n) K) (k : Fin n) : Finset (Fin n) :=
  Finset.univ.filter (fun m => A k m ≠ 0)

lemma rowsplit (A : Matrix (Fin n) (Fin n) K) (k j : Fin n) (c : Fin n → K) :
    ∑ m, A k m * c m = A k j * c j + ∑ m ∈ (rowS A k).erase j, A k m * c m := by
  have h1 : ∑ m ∈ rowS A k, A k m * c m = ∑ m, A k m * c m := by
    classical
    unfold rowS
    convert Finset.sum_filter_of_ne (s := Finset.univ) (f := fun m => A k m * c m)
      (p := fun m => A k m ≠ 0) ?_ using 2
    intro x _ hx h0
    exact hx (by rw [h0, zero_mul])
  rw [← h1]
  by_cases hj : j ∈ rowS A k
  · exact (Finset.add_sum_erase _ (fun m => A k m * c m) hj).symm
  · have : A k j = 0 := by
      by_contra h; exact hj (by simp [rowS, h])
    rw [Finset.erase_eq_of_notMem hj, this, zero_mul, zero_add]

/-- The part at the neighbour: `k`, and `k`'s other neighbours. -/
noncomputable def nbrPart (A : Matrix (Fin n) (Fin n) K) (k j : Fin n) : Finset (Fin n) :=
  (rowS A k ∪ {k}).erase j

lemma nbrPart_disjoint (A : Matrix (Fin n) (Fin n) K) (k j : Fin n) :
    Disjoint ({j} : Finset (Fin n)) (nbrPart A k j) := by
  simp [nbrPart]

lemma mem_nbrPart_k (A : Matrix (Fin n) (Fin n) K) {k j : Fin n} (h : j ≠ k) :
    k ∈ nbrPart A k j := by
  simp [nbrPart, Ne.symm h]

lemma mem_nbrPart_of (A : Matrix (Fin n) (Fin n) K) {k j m : Fin n}
    (h : m ∈ (rowS A k).erase j) : m ∈ nbrPart A k j := by
  simp only [nbrPart, Finset.mem_erase, Finset.mem_union] at h ⊢
  exact ⟨h.1, Or.inl h.2⟩

/-- The law fixing only the previous value of site `k`. -/
def fixP (k : Fin n) : Submodule K (St K n) := LinearMap.ker (coordF k false)

/-- **Current-value line.** With only `p_k` fixed, the site `{j}` and the part `nbrPart A k j`
each determine `c_j` after one step. -/
theorem c_line_broadcast (A : Matrix (Fin n) (Fin n) K) {j k : Fin n} (hjk : j ≠ k)
    (hA : A k j ≠ 0) (x₀ : St K n) :
    Determined A {j} 1 x₀ (fixP k) (coordF j true) ∧
      Determined A (nbrPart A k j) 1 x₀ (fixP k) (coordF j true) := by
  constructor
  · refine ⟨fun y => (ext {j} y j).1, fun κ _ => ?_⟩
    dsimp only
    rw [ext_restrict _ _ (Finset.mem_singleton_self j)]
    simp [coordF]
  · refine ⟨fun y => ((ext (nbrPart A k j) y k).2 + x₀.1 k -
        ∑ m ∈ (rowS A k).erase j, A k m * (ext (nbrPart A k j) y m).1) / A k j,
        fun κ hκ => ?_⟩
    have hκ' : κ.1 k = 0 := by simpa [fixP, coordF] using hκ
    dsimp only
    rw [ext_restrict _ _ (mem_nbrPart_k A hjk)]
    have hs : ∑ m ∈ (rowS A k).erase j, A k m *
        (ext (nbrPart A k j) (restrictP (nbrPart A k j) ((step A ^ 1) (x₀ + κ))) m).1 =
        ∑ m ∈ (rowS A k).erase j, A k m * (x₀ + κ).2 m := by
      refine Finset.sum_congr rfl (fun m hm => ?_)
      rw [ext_restrict _ _ (mem_nbrPart_of A hm)]
      simp
    rw [hs]
    simp only [pow_one, step_apply, Prod.snd_add, Prod.fst_add, Pi.sub_apply, Pi.add_apply,
      Matrix.mulVec, dotProduct, hκ', add_zero]
    rw [rowsplit A k j]
    simp [coordF]
    field_simp

/-- The law fixing the current values of every neighbour of `j`. -/
def fixNbrC (A : Matrix (Fin n) (Fin n) K) (j : Fin n) : Submodule K (St K n) where
  carrier := {x | ∀ r, A j r ≠ 0 → x.2 r = 0}
  add_mem' := by
    intro a b ha hb r hr
    simp [ha r hr, hb r hr]
  zero_mem' := by intro r _; simp
  smul_mem' := by
    intro c x hx r hr
    simp [hx r hr]

lemma nbr_sum (A : Matrix (Fin n) (Fin n) K) (j : Fin n) (x₀ κ : St K n)
    (hκ : κ ∈ fixNbrC A j) : ∑ r, A j r * (x₀ + κ).2 r = ∑ r, A j r * x₀.2 r := by
  refine Finset.sum_congr rfl (fun r _ => ?_)
  by_cases h : A j r = 0
  · simp [h]
  · simp [hκ r h]

/-- **Previous-value line.** With the current values of `j`'s neighbours fixed and no
self-coupling at `j`, the site `{j}` and the part `nbrPart A k j` each determine `p_j` after two
steps. -/
theorem p_line_broadcast (A : Matrix (Fin n) (Fin n) K) {j k : Fin n} (hjk : j ≠ k)
    (hA : A k j ≠ 0) (hA' : A j k ≠ 0) (x₀ : St K n) :
    Determined A {j} 2 x₀ (fixNbrC A j) (coordF j false) ∧
      Determined A (nbrPart A k j) 2 x₀ (fixNbrC A j) (coordF j false) := by
  constructor
  · refine ⟨fun y => ∑ r, A j r * x₀.2 r - (ext {j} y j).1, fun κ hκ => ?_⟩
    dsimp only
    rw [ext_restrict _ _ (Finset.mem_singleton_self j)]
    simp only [pow_two, Module.End.mul_apply, step_apply, Pi.sub_apply, Matrix.mulVec,
      dotProduct]
    rw [nbr_sum A j x₀ κ hκ]
    simp [coordF]
  · refine ⟨fun y => ∑ r, A j r * x₀.2 r - ((ext (nbrPart A k j) y k).2 -
        ∑ m ∈ (rowS A k).erase j, A k m * (ext (nbrPart A k j) y m).1 + x₀.2 k) / A k j,
        fun κ hκ => ?_⟩
    have hk : κ.2 k = 0 := hκ k hA'
    dsimp only
    rw [ext_restrict _ _ (mem_nbrPart_k A hjk)]
    set z := step A (x₀ + κ) with hz
    have hs : ∑ m ∈ (rowS A k).erase j, A k m *
        (ext (nbrPart A k j) (restrictP (nbrPart A k j) ((step A ^ 2) (x₀ + κ))) m).1 =
        ∑ m ∈ (rowS A k).erase j, A k m * z.2 m := by
      refine Finset.sum_congr rfl (fun m hm => ?_)
      rw [ext_restrict _ _ (mem_nbrPart_of A hm)]
      simp [pow_two, Module.End.mul_apply, hz]
    rw [hs]
    have h2 : ((step A ^ 2) (x₀ + κ)).2 k = ∑ m, A k m * z.2 m - z.1 k := by
      simp [pow_two, Module.End.mul_apply, hz, Matrix.mulVec, dotProduct]
    rw [h2, rowsplit A k j z.2]
    have hzj : z.2 j = ∑ r, A j r * (x₀ + κ).2 r - (x₀ + κ).1 j := by
      simp [hz, Matrix.mulVec, dotProduct]
    have hzk : z.1 k = x₀.2 k := by simp [hz, hk]
    rw [hzj, hzk, nbr_sum A j x₀ κ hκ]
    simp [coordF]
    field_simp
    ring

/-! ## Converse of C1 (an isotropic family is broadcast by a symplectic map with an
isotropically ready ancilla)

System `W` with a bilinear antisymmetric form `ω`; functionals `f a = ω (v a) ·` with
`ω (v a) (v b) = 0`. Ancilla: `m` sites with coordinates `(q, p)`, ready on `q = 0` (one line per
site). The map `(x, q, p) ↦ (x + Σ p_a v_a, q + f x, p)`. -/

section Converse

variable {W : Type*} [AddCommGroup W] [Module K W] {m : ℕ}

def bmap (v : Fin m → W) (f : Fin m → W →ₗ[K] K) (x : W × (Fin m → K) × (Fin m → K)) :
    W × (Fin m → K) × (Fin m → K) :=
  (x.1 + ∑ a, x.2.2 a • v a, fun a => x.2.1 a + f a x.1, x.2.2)

def bigΩ (ω : W →ₗ[K] W →ₗ[K] K) (x y : W × (Fin m → K) × (Fin m → K)) : K :=
  ω x.1 y.1 + ∑ a, (x.2.1 a * y.2.2 a - x.2.2 a * y.2.1 a)

theorem bmap_symplectic (ω : W →ₗ[K] W →ₗ[K] K) (hanti : ∀ x y, ω x y = -ω y x)
    (v : Fin m → W) (f : Fin m → W →ₗ[K] K) (hf : ∀ a x, f a x = ω (v a) x)
    (hiso : ∀ a b, ω (v a) (v b) = 0) (x y : W × (Fin m → K) × (Fin m → K)) :
    bigΩ ω (bmap v f x) (bmap v f y) = bigΩ ω x y := by
  have hω : ω (x.1 + ∑ a, x.2.2 a • v a) (y.1 + ∑ b, y.2.2 b • v b) =
      ω x.1 y.1 - ∑ a, y.2.2 a * ω (v a) x.1 + ∑ a, x.2.2 a * ω (v a) y.1 := by
    simp only [map_add, map_sum, map_smul, LinearMap.add_apply, LinearMap.sum_apply,
      LinearMap.smul_apply, smul_eq_mul, hiso, mul_zero, Finset.sum_const_zero, add_zero]
    have : ∑ b, y.2.2 b * ω x.1 (v b) = -∑ a, y.2.2 a * ω (v a) x.1 := by
      rw [← Finset.sum_neg_distrib]
      exact Finset.sum_congr rfl (fun b _ => by rw [hanti]; ring)
    rw [this]; ring
  have hs : ∑ a, ((x.2.1 a + f a x.1) * y.2.2 a - x.2.2 a * (y.2.1 a + f a y.1)) =
      ∑ a, (x.2.1 a * y.2.2 a - x.2.2 a * y.2.1 a) + ∑ a, y.2.2 a * ω (v a) x.1 -
        ∑ a, x.2.2 a * ω (v a) y.1 := by
    rw [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl (fun a _ => by rw [hf, hf]; ring)
  simp only [bigΩ, bmap]
  rw [hω, hs]
  ring

theorem bmap_broadcast (ω : W →ₗ[K] W →ₗ[K] K) (v : Fin m → W) (f : Fin m → W →ₗ[K] K)
    (hf : ∀ a x, f a x = ω (v a) x) (hiso : ∀ a b, ω (v a) (v b) = 0)
    (c : Fin m → K) (x : W) (p : Fin m → K) :
    (∑ a, c a * f a (bmap v f (x, 0, p)).1 = ∑ a, c a * f a x) ∧
    (∑ a, c a * (bmap v f (x, 0, p)).2.1 a = ∑ a, c a * f a x) := by
  constructor
  · refine Finset.sum_congr rfl (fun a _ => ?_)
    simp [bmap, hf, hiso]
  · refine Finset.sum_congr rfl (fun a _ => ?_)
    simp [bmap]

end Converse

end Wave

end OICopy1

#print axioms OICopy1.c1
#print axioms OICopy1.c1_isotropic
#print axioms OICopy1.c1_no_partner
#print axioms OICopy1.isotropic_of_loc
#print axioms OICopy1.line_isotropic_reduction
#print axioms OICopy1.br_pull_pow
#print axioms OICopy1.c_line_broadcast
#print axioms OICopy1.p_line_broadcast
#print axioms OICopy1.bmap_symplectic
#print axioms OICopy1.bmap_broadcast
