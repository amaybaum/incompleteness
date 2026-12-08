import Mathlib

/-!
# DIST-1: lemma D0 (the native discrimination region in the additive coset class)

* `fibre_card`: the pushforward of a uniform coset law by an additive map is uniform on its
  image (every fibre has `|K ⊓ ker M|` points).
* `coset_inter_card`: two cosets meet in a coset of the intersection subgroup or not at all.
* `card_ratio_pow`: over `ZMod q`, `|H| = |H ⊓ H'| * q ^ k`, so overlap ratios are `q^(-k)`.
* `np_uniform_bound`, `np_uniform_attain`, `np_disjoint`: for two uniform laws on finite sets
  `C, C'` with overlap `I`, every randomized test has `α / a + β / b ≥ 1`, `a = |I|/|C|`,
  `b = |I|/|C'|`, and every point of that line is attained; disjoint supports give `(0, 0)`.
* `hull_cut`: points above cuts `(aᵢ, bᵢ)` and their convex combinations lie above the cut
  `(a*, b*)` with `a* ≤ aᵢ`, `b* ≤ bᵢ`.
-/

namespace OIDist1

open Finset

section Fibres

variable {G G' : Type*} [AddCommGroup G] [AddCommGroup G'] [Fintype G] [DecidableEq G']

theorem fibre_card (M : G →+ G') (K : AddSubgroup G) [DecidablePred (· ∈ K)] (x₀ : G) (y : G')
    {k₀ : G} (hk₀ : k₀ ∈ K) (hy : M (x₀ + k₀) = y) :
    (univ.filter (fun k => k ∈ K ∧ M (x₀ + k) = y)).card =
      (univ.filter (fun k => k ∈ K ∧ M k = 0)).card := by
  refine Finset.card_nbij' (fun k => k - k₀) (fun k => k + k₀) ?_ ?_ ?_ ?_
  · intro k hk
    simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq] at hk ⊢
    refine ⟨K.sub_mem hk.1 hk₀, ?_⟩
    have : M (k - k₀) = M (x₀ + k) - M (x₀ + k₀) := by
      rw [← map_sub]; congr 1; abel
    rw [this, hk.2, hy, sub_self]
  · intro k hk
    simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq] at hk ⊢
    refine ⟨K.add_mem hk.1 hk₀, ?_⟩
    have : M (x₀ + (k + k₀)) = M k + M (x₀ + k₀) := by
      rw [← map_add]; congr 1; abel
    rw [this, hk.2, zero_add, hy]
  · intro k _; simp
  · intro k _; simp

end Fibres

section Cosets

variable {G : Type*} [AddCommGroup G] [Fintype G] [DecidableEq G]

omit [DecidableEq G] in
/-- Two cosets `a + H`, `b + H'` that share a point `z` meet in `z + (H ⊓ H')`. -/
theorem coset_inter_card (H H' : AddSubgroup G) [DecidablePred (· ∈ H)] [DecidablePred (· ∈ H')]
    (a b z : G) (hz : z - a ∈ H) (hz' : z - b ∈ H') :
    (univ.filter (fun w => w - a ∈ H ∧ w - b ∈ H')).card =
      (univ.filter (fun w => w ∈ H ∧ w ∈ H')).card := by
  refine Finset.card_nbij' (fun w => w - z) (fun w => w + z) ?_ ?_ ?_ ?_
  · intro w hw
    simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq] at hw ⊢
    constructor
    · have := H.sub_mem hw.1 hz
      rwa [show w - a - (z - a) = w - z by abel] at this
    · have := H'.sub_mem hw.2 hz'
      rwa [show w - b - (z - b) = w - z by abel] at this
  · intro w hw
    simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq] at hw ⊢
    constructor
    · have := H.add_mem hw.1 hz
      rwa [show w + (z - a) = w + z - a by abel] at this
    · have := H'.add_mem hw.2 hz'
      rwa [show w + (z - b) = w + z - b by abel] at this
  · intro w _; simp
  · intro w _; simp

end Cosets

section Ratio

variable {q : ℕ} [Fact q.Prime] {V : Type*} [AddCommGroup V] [Module (ZMod q) V] [Finite V]

/-- Overlap ratios are powers of `q`: `|H| = |H ⊓ H'| * q ^ (dim H - dim (H ⊓ H'))`. -/
theorem card_ratio_pow (H H' : Submodule (ZMod q) V) :
    Nat.card H = Nat.card (H ⊓ H' : Submodule (ZMod q) V) *
      q ^ (Module.finrank (ZMod q) H - Module.finrank (ZMod q) (H ⊓ H' : Submodule (ZMod q) V)) := by
  have : Module.Finite (ZMod q) V := Module.Finite.of_finite
  have e1 := Module.natCard_eq_pow_finrank (K := ZMod q) (V := H)
  have e2 := Module.natCard_eq_pow_finrank (K := ZMod q) (V := (H ⊓ H' : Submodule (ZMod q) V))
  have hle : Module.finrank (ZMod q) (H ⊓ H' : Submodule (ZMod q) V) ≤ Module.finrank (ZMod q) H :=
    Submodule.finrank_mono inf_le_left
  rw [e1, e2, Nat.card_zmod, ← pow_add, Nat.add_sub_cancel' hle]

end Ratio

section NP

variable {Y : Type*} [DecidableEq Y]

/-- Error probabilities of a randomized test `φ` (probability of deciding the second law). -/
noncomputable def errA (C : Finset Y) (φ : Y → ℝ) : ℝ := (∑ y ∈ C, φ y) / C.card
noncomputable def errB (C' : Finset Y) (φ : Y → ℝ) : ℝ := (∑ y ∈ C', (1 - φ y)) / C'.card

theorem np_uniform_bound (C C' : Finset Y) (hI : (C ∩ C').Nonempty) (φ : Y → ℝ)
    (h0 : ∀ y, 0 ≤ φ y) (h1 : ∀ y, φ y ≤ 1) :
    1 ≤ errA C φ / ((C ∩ C').card / C.card) + errB C' φ / ((C ∩ C').card / C'.card) := by
  have hIc : (0 : ℝ) < (C ∩ C').card := by exact_mod_cast hI.card_pos
  have hC : (0 : ℝ) < C.card := by
    exact_mod_cast (hI.mono inter_subset_left).card_pos
  have hC' : (0 : ℝ) < C'.card := by
    exact_mod_cast (hI.mono inter_subset_right).card_pos
  have s1 : ∑ y ∈ C ∩ C', φ y ≤ ∑ y ∈ C, φ y :=
    sum_le_sum_of_subset_of_nonneg inter_subset_left (fun y _ _ => h0 y)
  have s2 : ∑ y ∈ C ∩ C', (1 - φ y) ≤ ∑ y ∈ C', (1 - φ y) :=
    sum_le_sum_of_subset_of_nonneg inter_subset_right (fun y _ _ => by linarith [h1 y])
  have s3 : ∑ y ∈ C ∩ C', φ y + ∑ y ∈ C ∩ C', (1 - φ y) = (C ∩ C').card := by
    rw [← sum_add_distrib]; simp
  have eA : errA C φ / ((C ∩ C').card / C.card) = (∑ y ∈ C, φ y) / (C ∩ C').card := by
    unfold errA; field_simp
  have eB : errB C' φ / ((C ∩ C').card / C'.card) = (∑ y ∈ C', (1 - φ y)) / (C ∩ C').card := by
    unfold errB; field_simp
  rw [eA, eB, ← add_div, le_div_iff₀ hIc, one_mul]
  linarith

/-- The test that decides the second law with probability `θ` on the overlap, `1` on the rest of
`C'`, and `0` elsewhere. -/
noncomputable def testθ (C C' : Finset Y) (θ : ℝ) (y : Y) : ℝ :=
  if y ∈ C ∩ C' then θ else if y ∈ C' then 1 else 0

theorem np_uniform_attain (C C' : Finset Y) (θ : ℝ) :
    errA C (testθ C C' θ) = θ * (C ∩ C').card / C.card ∧
      errB C' (testθ C C' θ) = (1 - θ) * (C ∩ C').card / C'.card := by
  constructor
  · unfold errA testθ
    congr 1
    have : ∀ y ∈ C, (if y ∈ C ∩ C' then θ else if y ∈ C' then (1 : ℝ) else 0) =
        if y ∈ C' then θ else 0 := by
      intro y hy
      by_cases h : y ∈ C' <;> simp [h, hy]
    rw [sum_congr rfl this, ← sum_filter, sum_const, nsmul_eq_mul, filter_mem_eq_inter]
    ring
  · unfold errB testθ
    congr 1
    have : ∀ y ∈ C', (1 - if y ∈ C ∩ C' then θ else if y ∈ C' then (1 : ℝ) else 0) =
        if y ∈ C then 1 - θ else 0 := by
      intro y hy
      by_cases h : y ∈ C <;> simp [h, hy]
    rw [sum_congr rfl this, ← sum_filter, sum_const, nsmul_eq_mul, filter_mem_eq_inter,
      inter_comm]
    ring

theorem np_disjoint (C C' : Finset Y) (hd : Disjoint C C') :
    errA C (fun y => if y ∈ C' then 1 else 0) = 0 ∧
      errB C' (fun y => if y ∈ C' then 1 else 0) = 0 := by
  constructor
  · unfold errA
    rw [sum_eq_zero (fun y hy => by simp [Finset.disjoint_left.mp hd hy]), zero_div]
  · unfold errB
    rw [sum_eq_zero (fun y hy => by simp [hy]), zero_div]

end NP

section Hull

/-- A point above the cut `(a, b)` is above every cut `(a*, b*)` with `a* ≤ a`, `b* ≤ b`. -/
theorem cut_mono {α β a b a' b' : ℝ} (hα : 0 ≤ α) (hβ : 0 ≤ β) (ha' : 0 < a') (hb' : 0 < b')
    (ha : a' ≤ a) (hb : b' ≤ b) (h : 1 ≤ α / a + β / b) : 1 ≤ α / a' + β / b' := by
  have h1 : α / a ≤ α / a' := div_le_div_of_nonneg_left hα ha' ha
  have h2 : β / b ≤ β / b' := div_le_div_of_nonneg_left hβ hb' hb
  linarith

/-- The half-plane above a cut is convex: mixtures of points above the cut stay above it. -/
theorem hull_cut {ι : Type*} (s : Finset ι) (w : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i)
    (hsum : ∑ i ∈ s, w i = 1) (α β : ι → ℝ) {a b : ℝ}
    (h : ∀ i ∈ s, 1 ≤ α i / a + β i / b) :
    1 ≤ (∑ i ∈ s, w i * α i) / a + (∑ i ∈ s, w i * β i) / b := by
  have : (∑ i ∈ s, w i * α i) / a + (∑ i ∈ s, w i * β i) / b =
      ∑ i ∈ s, w i * (α i / a + β i / b) := by
    rw [Finset.sum_div, Finset.sum_div, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl (fun i _ => by ring)
  rw [this]
  calc (1 : ℝ) = ∑ i ∈ s, w i * 1 := by simp [hsum]
    _ ≤ ∑ i ∈ s, w i * (α i / a + β i / b) :=
      Finset.sum_le_sum (fun i hi => mul_le_mul_of_nonneg_left (h i hi) (hw i hi))

end Hull

section Complement

variable {R V : Type*} [Ring R] [AddCommGroup V] [Module R V]

/-- Lattice core of the D1 complement identity.  With `J ≤ Fh` and `Fh`, `Fre` independent,
`((S ⊓ (J ⊔ Fre)) ⊔ Fh) ⊓ Fre = (S ⊔ J) ⊓ Fre`.  Read with `S` the holder's pulled-back span,
`J` a Lagrangian ready law on the holder sites, `Fh`, `Fre` the functionals of the holder and of
`R ∪ E`: the left side is the symplectic complement within `Fre` of what `R ∪ E` keeps (after the
duality step stated in RESULT.md), the right side is what the holder determines. -/
theorem complement_core (S J Fh Fre : Submodule R V) (hJ : J ≤ Fh) (hd : Disjoint Fh Fre) :
    ((S ⊓ (J ⊔ Fre)) ⊔ Fh) ⊓ Fre = (S ⊔ J) ⊓ Fre := by
  ext x
  simp only [Submodule.mem_inf]
  constructor
  · rintro ⟨hx, hxr⟩
    obtain ⟨s, hs, h, hh, rfl⟩ := Submodule.mem_sup.mp hx
    obtain ⟨j, hj, r, hr, hsjr⟩ := Submodule.mem_sup.mp (Submodule.mem_inf.mp hs).2
    have hjh : j + h = 0 := by
      have h1 : j + h ∈ Fh := Fh.add_mem (hJ hj) hh
      have h2 : j + h ∈ Fre := by
        have : j + h = (s + h) - r := by rw [← hsjr]; abel
        rw [this]
        exact Fre.sub_mem hxr hr
      exact (Submodule.disjoint_def.mp hd) _ h1 h2
    refine ⟨Submodule.mem_sup.mpr ⟨s, (Submodule.mem_inf.mp hs).1, -j, J.neg_mem hj, ?_⟩, hxr⟩
    rw [eq_neg_of_add_eq_zero_right hjh]
  · rintro ⟨hx, hxr⟩
    obtain ⟨s, hs, j, hj, rfl⟩ := Submodule.mem_sup.mp hx
    have hs' : s ∈ J ⊔ Fre := by
      have : s = -j + (s + j) := by abel
      rw [this]
      exact Submodule.add_mem_sup (J.neg_mem hj) hxr
    exact ⟨Submodule.mem_sup.mpr ⟨s, Submodule.mem_inf.mpr ⟨hs, hs'⟩, j, hJ hj, rfl⟩, hxr⟩

end Complement

end OIDist1

#print axioms OIDist1.fibre_card
#print axioms OIDist1.coset_inter_card
#print axioms OIDist1.card_ratio_pow
#print axioms OIDist1.np_uniform_bound
#print axioms OIDist1.np_uniform_attain
#print axioms OIDist1.np_disjoint
#print axioms OIDist1.cut_mono
#print axioms OIDist1.hull_cut
#print axioms OIDist1.complement_core
