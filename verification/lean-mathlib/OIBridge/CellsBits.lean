import OIBridge.CellsGates

/-! # Rows of cells are rows of quantum bits -/

namespace OIBridge.Cells
open Matrix Complex
namespace World
open Module
variable {W : World}
namespace Setting
variable (S : W.Setting)

/-- where the contact sends the letter pair `(k, l)`, and with which sign -/
def cL1 : Fin 4 → Fin 4 → Fin 4 := ![![0, 1, 1, 0], ![1, 0, 0, 1], ![3, 2, 2, 3], ![2, 3, 3, 2]]
def cL2 : Fin 4 → Fin 4 → Fin 4 := ![![0, 2, 1, 3], ![0, 2, 1, 3], ![3, 1, 2, 0], ![3, 1, 2, 0]]
def cS : Fin 4 → Fin 4 → ℝ := ![![1, 1, -1, 1], ![1, 1, -1, 1], ![1, 1, 1, 1], ![-1, 1, 1, -1]]

theorem table_d {K : W.P ≃ₗ[ℝ] W.P} (h : S.Table 1 K) (k l : Fin 4) :
    K (S.d k l) = cS k l • S.d (cL1 k l) (cL2 k l) := by
  fin_cases k <;> fin_cases l <;> simp [cS, cL1, cL2]
  · exact h.h00
  · simpa using h.h01
  · simpa using h.h02
  · exact h.h03
  · exact h.h10
  · simpa using h.h11
  · simpa using h.h12
  · exact h.h13
  · exact h.h20
  · exact h.hqy 2 1 (.inl rfl) (.inl rfl)
  · exact h.hqy 2 2 (.inl rfl) (.inr rfl)
  · exact h.h23
  · exact h.h30
  · exact h.hqy 3 1 (.inr rfl) (.inl rfl)
  · exact h.hqy 3 2 (.inr rfl) (.inr rfl)
  · exact h.h33

/-- the same letters seen from the result: `(i, j)` comes from `(k, l)` with factor `r` -/
theorem table_back {K : W.P ≃ₗ[ℝ] W.P} (h : S.Table 1 K) (i j : Fin 4) (X : Fin 4 → Fin 4 → ℝ) :
    ∑ k, ∑ l, S.t i j (K (S.d k l)) * X k l =
      cS (cL1 i j) (cL2 i j) * X (cL1 i j) (cL2 i j) := by
  have h1 : ∀ k l, S.t i j (K (S.d k l)) = cS k l * ((if i = cL1 k l then 1 else 0) * (if j = cL2 k l then 1 else 0)) := by
    intro k l; rw [S.table_d h, map_smul, d, S.t_prod, S.co_bs, S.co_bs, smul_eq_mul]
  simp only [h1, Fin.sum_univ_four]
  fin_cases i <;> fin_cases j <;> simp [cS, cL1, cL2]

/-- the letters of the contact -/
theorem ph_table (i j : Fin 4) :
    (ph i 1 * ph j 3 = ph 1 i * ph 3 j ∧ cL1 i j = i ∧ cL2 i j = j ∧ cS i j = 1) ∨
    (ph i 1 * ph j 3 = -(ph 1 i * ph 3 j) ∧ cL1 i j = xo 1 i ∧ cL2 i j = xo 3 j ∧
      I * (ph 1 i * ph 3 j) = (cS (cL1 i j) (cL2 i j) : ℂ)) := by
  fin_cases i <;> fin_cases j <;> simp [ph, xo, cL1, cL2, cS]

theorem xo_comm (a b : Fin 4) : xo a b = xo b a := by revert a b; decide

theorem Pw_cons2_mul {N : ℕ} (i j k l : Fin 4) (g : Fin N → Fin 4) :
    Pw (Fin.cons i (Fin.cons j 0) : Fin (N + 2) → Fin 4) * Pw (Fin.cons k (Fin.cons l g) : Fin (N + 2) → Fin 4) =
      (ph i k * ph j l) • Pw (Fin.cons (xo i k) (Fin.cons (xo j l) g) : Fin (N + 2) → Fin 4) := by
  have h0 : ∀ x, ph 0 x = 1 ∧ xo 0 x = x := fun x => by fin_cases x <;> simp [ph, xo]
  rw [Pw_mul]
  congr 1
  · simp [Fin.prod_univ_succ, (h0 _).1]
  · congr 1; funext m
    refine Fin.cases ?_ (fun m => Fin.cases ?_ (fun m => ?_) m) m <;> simp [(h0 _).2]

theorem Pw_mul_cons2 {N : ℕ} (i j k l : Fin 4) (g : Fin N → Fin 4) :
    Pw (Fin.cons k (Fin.cons l g) : Fin (N + 2) → Fin 4) * Pw (Fin.cons i (Fin.cons j 0) : Fin (N + 2) → Fin 4) =
      (ph k i * ph l j) • Pw (Fin.cons (xo i k) (Fin.cons (xo j l) g) : Fin (N + 2) → Fin 4) := by
  have h0 : ∀ x, ph x 0 = 1 ∧ xo x 0 = x := fun x => by fin_cases x <;> simp [ph, xo]
  rw [Pw_mul]
  congr 1
  · simp [Fin.prod_univ_succ, (h0 _).1]
  · congr 1; funext m
    refine Fin.cases ?_ (fun m => Fin.cases ?_ (fun m => ?_) m) m <;> simp [(h0 _).2, xo_comm]

/-- The contact of the first two cells is a quarter law of the word `1 3`. -/
theorem al_contact (n) : ex (-1 * (Real.pi / 4)) (Pw (Fin.cons 1 (Fin.cons 3 0) : Fin (n + 3) → Fin 4)) ∈ S.Al (n + 2) := by
  obtain ⟨K, hK, h⟩ := S.exists_final
  obtain ⟨Ψ, hm, ha⟩ := S.exists_row hK n
  set H := Pw (Fin.cons 1 (Fin.cons 3 0) : Fin (n + 3) → Fin 4) with hH
  have hs : Hᴴ = H := Pw_star _
  have h2 : H * H = 1 := Pw_sq _
  refine S.al_of (ex_unitary hs h2 _) Ψ hm fun f x => ?_
  obtain ⟨i, g', rfl⟩ : ∃ i g, f = Fin.cons i g := ⟨f 0, Fin.tail f, (Fin.cons_self_tail f).symm⟩
  obtain ⟨j, g, rfl⟩ : ∃ i g, g' = Fin.cons i g := ⟨g' 0, Fin.tail g', (Fin.cons_self_tail g').symm⟩
  rw [ha, S.table_back h i j fun k l => S.T (n + 2) (Fin.cons k (Fin.cons l g)) x]
  set P := Pw (Fin.cons i (Fin.cons j g) : Fin (n + 3) → Fin 4) with hP
  set U := ex (-1 * (Real.pi / 4)) H with hU
  have eU : Uᴴ = ex (1 * (Real.pi / 4)) H := by rw [hU, ex_star hs]; congr 1; ring
  have eU' : U = (Uᴴ)ᴴ := (conjTranspose_conjTranspose U).symm
  have e1 : (P * (U * S.R (n + 2) x * Uᴴ)).trace = ((Uᴴ * P * (Uᴴ)ᴴ) * S.R (n + 2) x).trace := by
    rw [← eU', ← mul_assoc, trace_mul_comm, ← mul_assoc, ← mul_assoc]
  have hl : H * P = (ph 1 i * ph 3 j) • Pw (Fin.cons (xo 1 i) (Fin.cons (xo 3 j) g) : Fin (n + 3) → Fin 4) := Pw_cons2_mul _ _ _ _ _
  have hr : P * H = (ph i 1 * ph j 3) • Pw (Fin.cons (xo 1 i) (Fin.cons (xo 3 j) g) : Fin (n + 3) → Fin 4) := Pw_mul_cons2 _ _ _ _ _
  rw [e1]
  rcases ph_table i j with ⟨q, q1, q2, q3⟩ | ⟨q, q1, q2, q3⟩
  · have hc : P * H = H * P := by rw [hl, hr, q]
    have e2 : Uᴴ * P * (Uᴴ)ᴴ = P := by
      have : Uᴴ * P = P * Uᴴ := by
        rw [eU]; simp only [ex, add_mul, mul_add, Matrix.smul_mul, Matrix.mul_smul, one_mul, mul_one, hc]
      rw [this, mul_assoc, conjTranspose_conjTranspose, ex_unitary hs h2, mul_one]
    rw [e2, R_trace, q1, q2, q3, one_mul]
  · have hc : P * H = -(H * P) := by rw [hl, hr, q, neg_smul]
    have e2 : Uᴴ * P * (Uᴴ)ᴴ = (cS (cL1 i j) (cL2 i j) : ℂ) • Pw (Fin.cons (xo 1 i) (Fin.cons (xo 3 j) g) : Fin (n + 3) → Fin 4) := by
      rw [eU, quarter_conj hs h2 hc (.inl rfl), hl, smul_smul, ← q3]; simp
    rw [e2, Matrix.smul_mul, trace_smul, R_trace, ← q1, ← q2]; simp

theorem exists_perm {N : ℕ} {i j : Fin (N + 2)} (h : i ≠ j) : ∃ σ : Equiv.Perm (Fin (N + 2)), σ 0 = i ∧ σ 1 = j := by
  refine ⟨Equiv.swap (Equiv.swap 0 i 1) j * Equiv.swap 0 i, ?_, by simp⟩
  have h1 : i ≠ Equiv.swap 0 i 1 := fun e => by
    have := (Equiv.swap 0 i).injective (a₁ := 0) (a₂ := 1) (by rw [Equiv.swap_apply_left]; exact e)
    simp at this
  rw [Equiv.Perm.mul_apply, Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne h1 h]

/-- **All words generate laws of the row.** -/
theorem al_all (n) (f : Fin (n + 3) → Fin 4) (hf : f ≠ 0) (θ : ℝ) : ex θ (Pw f) ∈ S.Al (n + 2) := by
  refine gen_all (S.al_closed _) (fun i a ha θ => ?_) (t := -1) (.inr rfl) (fun i j hij => ?_) f hf θ
  · have h := S.al_perm (Equiv.swap 0 i) (S.al_first (n + 1) a ha θ)
    rw [ex_submatrix] at h
    convert h using 3
    funext k
    by_cases hk : k = i
    · subst hk; simp
    · rw [Function.update_of_ne hk, Function.update_of_ne]
      · rfl
      · intro e
        have := congrArg (Equiv.swap 0 i) e
        simp at this; exact hk this
  · obtain ⟨σ, h0, h1⟩ := exists_perm hij
    have h := S.al_perm σ (S.al_contact n)
    rw [ex_submatrix] at h
    convert h using 3
    funext k
    obtain ⟨m, rfl⟩ := σ.surjective k
    rw [Equiv.symm_apply_apply]
    refine Fin.cases ?_ (fun m => Fin.cases ?_ (fun m => ?_) m) m
    · rw [h0]; simp [two, Function.update_of_ne hij]
    · rw [show (Fin.succ 0 : Fin (n + 3)) = 1 from rfl, h1]; simp [two]
    · have a : σ m.succ.succ ≠ i := fun e => by
        rw [← h0] at e; exact absurd (σ.injective e) (Fin.succ_ne_zero _)
      have b : σ m.succ.succ ≠ j := fun e => by
        rw [← h1] at e; exact absurd (Fin.succ_injective _ (σ.injective e)) (Fin.succ_ne_zero _)
      simp [two, Function.update_of_ne a, Function.update_of_ne b]

end Setting
end World
end OIBridge.Cells
