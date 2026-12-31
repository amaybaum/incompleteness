import OIBridge.CellsFull

namespace OIBridge.Cells
namespace World
open Module
variable {W : World}
namespace Setting
variable {S : W.Setting}

section
variable {κ : ℝ} (hκ : κ = 1 ∨ κ = -1) {K : W.P ≃ₗ[ℝ] W.P} (hK : ∀ x, K x ∈ W.Ω _ ↔ x ∈ W.Ω _) (h : S.Quarter κ K)
include hκ hK h

theorem Quarter.diag {q y : Fin 4} (hq : q = 2 ∨ q = 3) (hy : y = 1 ∨ y = 2) :
    K (S.d q y) = S.t q y (K (S.d q y)) • S.d q y := by
  have hκ0 : κ ≠ 0 := by rcases hκ with rfl | rfl <;> norm_num
  have key : ∀ {c s c' s' : ℝ}, c ^ 2 + s ^ 2 = 1 → c' ^ 2 + s' ^ 2 = 1 →
      W.prod (c • S.bs 2 + s • S.bs 3) (c' • S.bs 1 + s' • S.bs 2) = S.d q y → ∀ i j, (i, j) ≠ (3, 3) →
      S.E (fr c s i) (gr κ c' s' j) (K (S.d q y)) = 0 := fun hc hc' e i j hij => by
    rw [← e]; exact Quarter.third hκ hK h hc hc' i j hij
  generalize K (S.d q y) = M at key ⊢
  refine S.t_ext fun i j => ?_
  rw [map_smul, t_prod, S.co_bs, S.co_bs]
  rcases hq with rfl | rfl <;> rcases hy with rfl | rfl
  · have k := key (c := 1) (s := 0) (c' := 1) (s' := 0) (by norm_num) (by norm_num) (by simp [d])
    simp only [E_apply, Fin.sum_univ_four] at k
    have a := k 0; have b := k 1; have c := k 2; have d := k 3
    simp [Fin.forall_fin_succ, fr, gr, hκ0] at a b c d
    fin_cases i <;> fin_cases j <;> simp [*]
  · have k := key (c := 1) (s := 0) (c' := 0) (s' := 1) (by norm_num) (by norm_num) (by simp [d])
    simp only [E_apply, Fin.sum_univ_four] at k
    have a := k 0; have b := k 1; have c := k 2; have d := k 3
    simp [Fin.forall_fin_succ, fr, gr, hκ0] at a b c d
    fin_cases i <;> fin_cases j <;> simp [*]
  · have k := key (c := 0) (s := 1) (c' := 1) (s' := 0) (by norm_num) (by norm_num) (by simp [d])
    simp only [E_apply, Fin.sum_univ_four] at k
    have a := k 0; have b := k 1; have c := k 2; have d := k 3
    simp [Fin.forall_fin_succ, fr, gr, hκ0] at a b c d
    fin_cases i <;> fin_cases j <;> simp [*]
  · have k := key (c := 0) (s := 1) (c' := 0) (s' := 1) (by norm_num) (by norm_num) (by simp [d])
    simp only [E_apply, Fin.sum_univ_four] at k
    have a := k 0; have b := k 1; have c := k 2; have d := k 3
    simp [Fin.forall_fin_succ, fr, gr, hκ0] at a b c d
    fin_cases i <;> fin_cases j <;> simp [*]

theorem Quarter.scalar : ∃ m : ℝ, (m = 1 ∨ m = -1) ∧
    ∀ q y : Fin 4, (q = 2 ∨ q = 3) → (y = 1 ∨ y = 2) → K (S.d q y) = m • S.d q y := by
  have hκ0 : κ ≠ 0 := by rcases hκ with rfl | rfl <;> norm_num
  have hκ2 : κ * κ = 1 := by rcases hκ with rfl | rfl <;> norm_num
  let m := fun q y => S.t q y (K (S.d q y))
  have D : ∀ {q y : Fin 4}, (q = 2 ∨ q = 3) → (y = 1 ∨ y = 2) → K (S.d q y) = m q y • S.d q y :=
    fun hq hy => Quarter.diag hκ hK h hq hy
  have e1 : ∀ y, (y = 1 ∨ y = 2) → m 2 y = m 3 y := by
    rintro y (rfl | rfl)
    · have := Quarter.third hκ hK h (c := 3/5) (s := 4/5) (c' := 1) (s' := 0) (by norm_num) (by norm_num) 1 3 (by decide)
      have e : W.prod ((3/5 : ℝ) • S.bs 2 + (4/5 : ℝ) • S.bs 3) ((1:ℝ) • S.bs 1 + (0:ℝ) • S.bs 2) =
        (3/5 : ℝ) • S.d 2 1 + (4/5 : ℝ) • S.d 3 1 := by simp [d]
      rw [e, map_add, map_smul, map_smul, D (.inl rfl) (.inl rfl), D (.inr rfl) (.inl rfl)] at this
      simp only [map_add, map_smul, E_d, smul_eq_mul, fr, gr, Matrix.cons_val_one, Matrix.cons_val] at this
      linarith
    · have := Quarter.third hκ hK h (c := 3/5) (s := 4/5) (c' := 0) (s' := 1) (by norm_num) (by norm_num) 1 3 (by decide)
      have e : W.prod ((3/5 : ℝ) • S.bs 2 + (4/5 : ℝ) • S.bs 3) ((0:ℝ) • S.bs 1 + (1:ℝ) • S.bs 2) =
        (3/5 : ℝ) • S.d 2 2 + (4/5 : ℝ) • S.d 3 2 := by simp [d]
      rw [e, map_add, map_smul, map_smul, D (.inl rfl) (.inr rfl), D (.inr rfl) (.inr rfl)] at this
      simp only [map_add, map_smul, E_d, smul_eq_mul, fr, gr, Matrix.cons_val_one, Matrix.cons_val] at this
      linarith
  have e2 : m 2 1 = m 2 2 := by
    have := Quarter.third hκ hK h (c := 1) (s := 0) (c' := 3/5) (s' := 4/5) (by norm_num) (by norm_num) 3 2 (by decide)
    have e : W.prod ((1 : ℝ) • S.bs 2 + (0 : ℝ) • S.bs 3) ((3/5:ℝ) • S.bs 1 + (4/5:ℝ) • S.bs 2) =
      (3/5 : ℝ) • S.d 2 1 + (4/5 : ℝ) • S.d 2 2 := by simp [d]
    rw [e, map_add, map_smul, map_smul, D (.inl rfl) (.inl rfl), D (.inl rfl) (.inr rfl)] at this
    simp only [map_add, map_smul, E_d, smul_eq_mul, fr, gr, Matrix.cons_val_one, Matrix.cons_val] at this
    have h1 : κ * (m 2 2 - m 2 1) = 0 := by linear_combination (25/12) * this
    linarith [(mul_eq_zero.1 h1).resolve_left hκ0]
  have hall : ∀ q y : Fin 4, (q = 2 ∨ q = 3) → (y = 1 ∨ y = 2) → K (S.d q y) = m 2 1 • S.d q y := by
    intro q y hq hy
    rw [D hq hy]
    have : m q y = m 2 1 := by
      have a := e1 1 (.inl rfl); have b := e1 2 (.inr rfl)
      rcases hq with rfl | rfl <;> rcases hy with rfl | rfl <;> linarith
    rw [this]
  refine ⟨m 2 1, ?_, hall⟩
  set μ := m 2 1
  have hd : K (S.d 2 1) = μ • S.d 2 1 := hall 2 1 (.inl rfl) (.inl rfl)
  have hμ : μ ≠ 0 := by
    intro h0
    rw [h0, zero_smul] at hd
    have h1 : S.d 2 1 = 0 := K.injective (by rw [hd, map_zero])
    have := congrArg (S.t 2 1) h1
    rw [t_prod] at this; simp [S.co_bs] at this
  have inp : ∀ r : ℝ, (r = 1 ∨ r = -1) → S.d 0 0 + S.d 2 0 + r • S.d 0 1 + r • S.d 2 1 ∈ W.Ω _ := by
    intro r hr
    have hr2 : r ^ 2 = 1 := by rcases hr with rfl | rfl <;> norm_num
    have := W.prod_mem (S.sharp3 (x := 0) (y := 1) (z := 0) (by norm_num)).1 (S.sharp3 (x := r) (y := 0) (z := 0) (by simpa using hr2)).1
    convert this using 1
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, d]; module
  have p1 : ∀ r : ℝ, (r = 1 ∨ r = -1) → 0 ≤ 1 + r * μ := by
    intro r hr
    have := S.E_pos ((hK _).2 (inp r hr)) ![1, 0, 1, 0] ![1, 1, 0, 0] rfl rfl (by simp) (by simp)
    simp only [map_add, map_smul, h.h00, h.h20, h.h01, hd, E_d, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at this
    linarith
  have p2 : ∀ r : ℝ, (r = 1 ∨ r = -1) → 0 ≤ 1 + r * μ⁻¹ := by
    intro r hr
    have i1 : K (S.d 0 0 - S.d 3 3 + (r * -κ) • S.d 1 2 + (r * μ⁻¹) • S.d 2 1) =
        S.d 0 0 + S.d 2 0 + r • S.d 0 1 + r • S.d 2 1 := by
      simp only [map_add, map_sub, map_smul, h.h00, h.h33, h.h12, hd, smul_smul]
      rw [show r * -κ * -κ = r by linear_combination r * hκ2, show r * μ⁻¹ * μ = r by field_simp]
      module
    have := S.E_pos ((hK _).1 (by rw [i1]; exact inp r hr)) ![1, 0, 1, 0] ![1, 1, 0, 0] rfl rfl (by simp) (by simp)
    simp only [map_add, map_sub, map_smul, E_d, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at this
    linarith
  have a1 := p1 1 (.inl rfl); have a2 := p1 (-1) (.inr rfl)
  have b1 := p2 1 (.inl rfl); have b2 := p2 (-1) (.inr rfl)
  have hm : μ * μ⁻¹ = 1 := mul_inv_cancel₀ hμ
  have h0 : (μ - 1) * (μ + 1) = 0 := by nlinarith [mul_nonneg a1 a2, mul_nonneg b1 b2, sq_nonneg μ, sq_nonneg μ⁻¹]
  exact (mul_eq_zero.1 h0).imp sub_eq_zero.1 eq_neg_of_add_eq_zero_left

end

/-- the complete table -/
structure Table (S : W.Setting) (κ : ℝ) (K : W.P ≃ₗ[ℝ] W.P) : Prop extends S.Quarter κ K where
  hqy : ∀ q y : Fin 4, (q = 2 ∨ q = 3) → (y = 1 ∨ y = 2) → K (S.d q y) = S.d q y

variable (S) in
/-- **The complete two-cell law, up to one sign.** -/
theorem exists_table : ∃ κ : ℝ, (κ = 1 ∨ κ = -1) ∧ ∃ K ∈ S.Law, S.Table κ K := by
  obtain ⟨κ, hκ, K, hK, h⟩ := S.exists_quarter
  obtain ⟨m, hm, hd⟩ := Quarter.scalar hκ hK.1 h
  rcases hm with rfl | rfl
  · exact ⟨κ, hκ, K, hK, h, fun q y hq hy => by rw [hd q y hq hy, one_smul]⟩
  have h3 := S.sharp3 (x := 0) (y := 0) (z := 1) (by norm_num)
  have T0 : ∀ i, S.turn2 h3 (S.d i 0) = S.d i 0 := fun i => by
    rw [turn2_prod, S.co_turn h3]; simp [S.co_bs]
  have T1 : ∀ i, S.turn2 h3 (S.d i 1) = -S.d i 1 := fun i => by
    rw [turn2_prod, S.co_turn h3]; simp [S.co_bs]
  have T2 : ∀ i, S.turn2 h3 (S.d i 2) = -S.d i 2 := fun i => by
    rw [turn2_prod, S.co_turn h3]; simp [S.co_bs]
  have T3 : ∀ i, S.turn2 h3 (S.d i 3) = S.d i 3 := fun i => by
    rw [turn2_prod, S.co_turn h3]; simp [S.co_bs]; norm_num
  refine ⟨-κ, by rcases hκ with rfl | rfl <;> simp, S.turn2 h3 * K, mul_mem (S.turn2_law h3) hK, ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  all_goals try rw [LinearEquiv.mul_apply]
  · rw [h.h00, T0]
  · rw [h.h03, T3]
  · rw [h.h10, T0]
  · rw [h.h13, T3]
  · rw [h.h20, T3]
  · rw [h.h30, map_neg, T3]
  · rw [h.h23, T0]
  · rw [h.h33, map_neg, T0]
  · rw [h.h01, map_smul, T2]; module
  · rw [h.h02, map_smul, T1]; module
  · rw [h.h11, map_smul, T2]; module
  · rw [h.h12, map_smul, T1]; module
  · intro q y hq hy
    rw [LinearEquiv.mul_apply, hd q y hq hy, map_smul]
    rcases hy with rfl | rfl
    · rw [T1]; module
    · rw [T2]; module

end Setting
end World
end OIBridge.Cells
#print axioms OIBridge.Cells.World.Setting.exists_table
