import Mathlib

/-!
# JET-T: the oscillation-Lipschitz bound for monotone, translation-covariant rules

A rule reads `n + 1` integer neighbour values. If it is monotone and satisfies
`F (x + c) = F x + k * c` for constants `c` (with `k ≥ 0`), then its defect against the
linear map `k/(n+1) · Σ` changes, between two inputs, by at most `k n/(n+1)` times the
oscillation `max δ - min δ` of their difference `δ`. For the cubic lattice (`n + 1 = 6`,
`k = 2`) this is `|3 (F x - F y) - Σ δ| ≤ 5 (max δ - min δ)`. Only monotonicity and
covariance are used; oddness and the symmetry group are not. A uniform shift of all
neighbour values (oscillation zero) leaves the defect unchanged. The constant is attained
(`osc_lipschitz_sharp`). `sym_bound` is the symbol inequality used for the
trajectory condition R2.
-/

namespace JetT

open Finset

theorem osc_lipschitz {n : ℕ} (k : ℤ) (hk : 0 ≤ k) (F : (Fin (n + 1) → ℤ) → ℤ)
    (hmono : Monotone F) (hcov : ∀ (x : Fin (n + 1) → ℤ) (c : ℤ), F (x + fun _ => c) = F x + k * c)
    (x y : Fin (n + 1) → ℤ) :
    |((n : ℤ) + 1) * (F x - F y) - k * ∑ i, (x i - y i)|
      ≤ k * n * (univ.sup' univ_nonempty (fun i => x i - y i)
                 - univ.inf' univ_nonempty (fun i => x i - y i)) := by
  set δ : Fin (n + 1) → ℤ := fun i => x i - y i with hδ
  set M := univ.sup' univ_nonempty δ with hM
  set m := univ.inf' univ_nonempty δ with hm
  have hle : ∀ i, δ i ≤ M := fun i => le_sup' δ (mem_univ i)
  have hge : ∀ i, m ≤ δ i := fun i => inf'_le δ (mem_univ i)
  -- F x lies between F y + k m and F y + k M
  have hup : F x ≤ F y + k * M := by
    rw [← hcov]
    apply hmono
    intro i
    have := hle i
    simp only [Pi.add_apply, hδ] at this ⊢
    linarith
  have hlo : F y + k * m ≤ F x := by
    rw [← hcov]
    apply hmono
    intro i
    have := hge i
    simp only [Pi.add_apply, hδ] at this ⊢
    linarith
  -- the sum of δ lies between M + n m and m + n M
  have hcard : ∀ j : Fin (n + 1), ((univ : Finset (Fin (n + 1))).erase j).card = n := by
    intro j
    rw [card_erase_of_mem (mem_univ j), card_univ, Fintype.card_fin]
    simp
  have hsum_lo : M + n * m ≤ ∑ i, δ i := by
    obtain ⟨j, -, hj⟩ := exists_mem_eq_sup' univ_nonempty δ
    rw [← add_sum_erase _ _ (mem_univ j)]
    have h1 : ((univ : Finset (Fin (n + 1))).erase j).card • m ≤ ∑ i ∈ univ.erase j, δ i :=
      card_nsmul_le_sum _ _ _ (fun i _ => hge i)
    rw [hcard j, nsmul_eq_mul] at h1
    rw [← hM] at hj
    linarith
  have hsum_hi : ∑ i, δ i ≤ m + n * M := by
    obtain ⟨j, -, hj⟩ := exists_mem_eq_inf' univ_nonempty δ
    rw [← add_sum_erase _ _ (mem_univ j)]
    have h1 : ∑ i ∈ univ.erase j, δ i ≤ ((univ : Finset (Fin (n + 1))).erase j).card • M :=
      sum_le_card_nsmul _ _ _ (fun i _ => hle i)
    rw [hcard j, nsmul_eq_mul] at h1
    rw [← hm] at hj
    linarith
  have hn : (0 : ℤ) ≤ (n : ℤ) + 1 := by positivity
  have a1 : ((n : ℤ) + 1) * (F x - F y) ≤ ((n : ℤ) + 1) * (k * M) :=
    mul_le_mul_of_nonneg_left (by linarith) hn
  have a2 : ((n : ℤ) + 1) * (k * m) ≤ ((n : ℤ) + 1) * (F x - F y) :=
    mul_le_mul_of_nonneg_left (by linarith) hn
  have b1 : k * (M + n * m) ≤ k * ∑ i, δ i := mul_le_mul_of_nonneg_left hsum_lo hk
  have b2 : k * ∑ i, δ i ≤ k * (m + n * M) := mul_le_mul_of_nonneg_left hsum_hi hk
  rw [abs_le]
  constructor <;> nlinarith

/-- The constant is attained: `F = 2 · max` on six values, `x = e₀`, `y = 0`. -/
theorem osc_lipschitz_sharp :
    let F : (Fin 6 → ℤ) → ℤ := fun z => 2 * univ.sup' univ_nonempty z
    let x : Fin 6 → ℤ := Pi.single 0 1
    let y : Fin 6 → ℤ := 0
    |(6 : ℤ) * (F x - F y) - 2 * ∑ i, (x i - y i)|
      = 2 * 5 * (univ.sup' univ_nonempty (fun i => x i - y i)
                 - univ.inf' univ_nonempty (fun i => x i - y i)) := by
  decide

/-- `F = 2 · max` is monotone and covariant with `k = 2`, so the bound applies to it. -/
theorem twoMax_monotone : Monotone (fun z : Fin 6 → ℤ => 2 * univ.sup' univ_nonempty z) := by
  intro a b hab
  have : univ.sup' univ_nonempty a ≤ univ.sup' univ_nonempty b :=
    sup'_le _ _ (fun i _ => (hab i).trans (le_sup' b (mem_univ i)))
  linarith

/-- The symbol bound of Prop. 5: for `x, y, z ∈ [-1, 1]` (the cosines `cos k_m`) and
`c = (x + y + z)/3`, `|e^{i k_1} - c|² = 1 - 2 c x + c² ≤ 6 (1 - c²)`. -/
theorem sym_bound (x y z : ℝ) (hx : -1 ≤ x) (hx' : x ≤ 1) (hy : -1 ≤ y) (hy' : y ≤ 1) (hz : -1 ≤ z) (hz' : z ≤ 1) :
    1 - 2 * ((x + y + z) / 3) * x + ((x + y + z) / 3) ^ 2 ≤ 6 * (1 - ((x + y + z) / 3) ^ 2) := by
  nlinarith [mul_nonneg (sub_nonneg.2 hy') (sub_nonneg.2 hz'), mul_nonneg (sub_nonneg.2 hx') (sub_nonneg.2 hy'), mul_nonneg (sub_nonneg.2 hx') (sub_nonneg.2 hz'), mul_nonneg (neg_le_iff_add_nonneg.1 hy) (neg_le_iff_add_nonneg.1 hz), mul_nonneg (neg_le_iff_add_nonneg.1 hx) (neg_le_iff_add_nonneg.1 hy), mul_nonneg (neg_le_iff_add_nonneg.1 hx) (neg_le_iff_add_nonneg.1 hz), sq_nonneg (x - y), sq_nonneg (x - z), sq_nonneg (y - z)]

end JetT

#print axioms JetT.osc_lipschitz
#print axioms JetT.osc_lipschitz_sharp
#print axioms JetT.twoMax_monotone
#print axioms JetT.sym_bound
