import Mathlib

/-! # Products of two-by-two matrices, and the four letters -/

namespace OIBridge.Cells
open Matrix Complex

/-- basis labels of `N` two-valued systems -/
abbrev Ix (N : ℕ) := Fin N → Fin 2
abbrev Mt (N : ℕ) := Matrix (Ix N) (Ix N) ℂ

/-- product matrix -/
def ten {N : ℕ} (A : Fin N → Matrix (Fin 2) (Fin 2) ℂ) : Mt N := fun a b => ∏ i, A i (a i) (b i)

variable {N : ℕ}

theorem ten_mul (A B : Fin N → Matrix (Fin 2) (Fin 2) ℂ) : ten A * ten B = ten fun i => A i * B i := by
  ext a b
  simp only [ten, Matrix.mul_apply, ← Finset.prod_mul_distrib]
  exact (Fintype.prod_sum fun i j => A i (a i) j * B i j (b i)).symm

theorem ten_trace (A : Fin N → Matrix (Fin 2) (Fin 2) ℂ) : (ten A).trace = ∏ i, (A i).trace := by
  simp only [Matrix.trace, Matrix.diag, ten]
  exact (Fintype.prod_sum fun i j => A i j j).symm

theorem ten_star (A : Fin N → Matrix (Fin 2) (Fin 2) ℂ) : (ten A)ᴴ = ten fun i => (A i)ᴴ := by
  ext a b; simp [ten, Matrix.conjTranspose_apply]

theorem ten_one : ten (fun _ : Fin N => (1 : Matrix (Fin 2) (Fin 2) ℂ)) = 1 := by
  ext a b
  simp only [ten, Matrix.one_apply]
  by_cases h : a = b
  · simp [h]
  · obtain ⟨i, hi⟩ := Function.ne_iff.1 h
    rw [if_neg h]; exact Finset.prod_eq_zero (Finset.mem_univ i) (if_neg hi)

theorem ten_smul (c : Fin N → ℂ) (A : Fin N → Matrix (Fin 2) (Fin 2) ℂ) :
    (ten fun i => c i • A i) = (∏ i, c i) • ten A := by
  ext a b; simp [ten, Finset.prod_mul_distrib]

/-- the four letters -/
def sg : Fin 4 → Matrix (Fin 2) (Fin 2) ℂ := ![1, !![0, 1; 1, 0], !![0, -I; I, 0], !![1, 0; 0, -1]]

/-- letter of a product, and its factor -/
def xo : Fin 4 → Fin 4 → Fin 4 := ![![0, 1, 2, 3], ![1, 0, 3, 2], ![2, 3, 0, 1], ![3, 2, 1, 0]]
def ph : Fin 4 → Fin 4 → ℂ := ![![1, 1, 1, 1], ![1, 1, I, -I], ![1, -I, 1, I], ![1, I, -I, 1]]

theorem sg_mul (a b : Fin 4) : sg a * sg b = ph a b • sg (xo a b) := by
  fin_cases a <;> fin_cases b <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [sg, ph, xo, Matrix.mul_apply, Fin.sum_univ_two]

theorem sg_star (a : Fin 4) : (sg a)ᴴ = sg a := by
  fin_cases a <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [sg, Matrix.conjTranspose_apply]

theorem sg_trace (a : Fin 4) : (sg a).trace = if a = 0 then 2 else 0 := by
  fin_cases a <;> simp [sg, Matrix.trace, Fin.sum_univ_two]

/-- word of letters -/
def Pw (f : Fin N → Fin 4) : Mt N := ten fun i => sg (f i)

theorem Pw_mul (f g : Fin N → Fin 4) :
    Pw f * Pw g = (∏ i, ph (f i) (g i)) • Pw fun i => xo (f i) (g i) := by
  simp only [Pw, ten_mul, sg_mul, ten_smul]

theorem Pw_star (f : Fin N → Fin 4) : (Pw f)ᴴ = Pw f := by simp only [Pw, ten_star, sg_star]

theorem Pw_zero : Pw (fun _ : Fin N => 0) = 1 := by
  have : sg 0 = 1 := rfl
  simp only [Pw, this, ten_one]

theorem Pw_trace (f : Fin N → Fin 4) : (Pw f).trace = if f = 0 then 2 ^ N else 0 := by
  rw [Pw, ten_trace]
  simp only [sg_trace]
  split_ifs with h
  · simp [h]
  · obtain ⟨i, hi⟩ := Function.ne_iff.1 h
    exact Finset.prod_eq_zero (Finset.mem_univ i) (if_neg hi)

theorem xo_self (a : Fin 4) : xo a a = 0 ∧ ph a a = 1 := by fin_cases a <;> simp [xo, ph]
theorem xo_eq_zero (a b : Fin 4) : xo a b = 0 ↔ a = b := by revert a b; decide

theorem Pw_sq (f : Fin N → Fin 4) : Pw f * Pw f = 1 := by
  rw [Pw_mul]; simp only [(xo_self _).1, (xo_self _).2, Finset.prod_const_one, one_smul]; exact Pw_zero

theorem Pw_orth (f g : Fin N → Fin 4) : (Pw f * Pw g).trace = if f = g then 2 ^ N else 0 := by
  rw [Pw_mul, Matrix.trace_smul, Pw_trace]
  by_cases h : f = g
  · subst h
    simp only [(xo_self _).1, (xo_self _).2]
    rw [if_pos (by rfl)]; simp
  · rw [if_neg h, if_neg, smul_zero]
    intro h0; exact h (funext fun i => (xo_eq_zero _ _).1 (congrFun h0 i))

/-- every matrix is a combination of words -/
theorem Pw_complete (X : Mt N) : X = (2 ^ N : ℂ)⁻¹ • ∑ f, (Pw f * X).trace • Pw f := by
  have hN : (2 ^ N : ℂ) ≠ 0 := pow_ne_zero _ two_ne_zero
  have li : LinearIndependent ℂ (Pw (N := N)) := by
    rw [Fintype.linearIndependent_iff]
    intro c hc f
    have := congrArg (fun Y => (Pw f * Y).trace) hc
    simp only [Matrix.mul_sum, Matrix.trace_sum, Matrix.mul_smul, Matrix.trace_smul, Pw_orth,
      Matrix.trace_zero, smul_eq_mul, mul_ite, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true] at this
    exact (mul_eq_zero.1 this).resolve_right hN
  have card : Fintype.card (Fin N → Fin 4) = Module.finrank ℂ (Mt N) := by
    rw [Module.finrank_matrix]
    simp only [Fintype.card_pi, Fintype.card_fin, Finset.prod_const, Finset.card_univ, Module.finrank_self, mul_one]
    rw [← mul_pow]; norm_num
  let b := basisOfLinearIndependentOfCardEqFinrank li card
  have hb : ∀ f, b f = Pw f := fun f => by simp [b]
  have h1 := b.sum_repr X
  simp only [hb] at h1
  have h2 : ∀ f, (Pw f * X).trace = b.repr X f * 2 ^ N := fun f => by
    conv_lhs => rw [← h1]
    simp only [Matrix.mul_sum, Matrix.trace_sum, Matrix.mul_smul, Matrix.trace_smul, Pw_orth,
      smul_eq_mul, mul_ite, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  simp only [h2, mul_smul, Finset.smul_sum]
  conv_lhs => rw [← h1]
  refine Finset.sum_congr rfl fun f _ => ?_
  rw [smul_smul, smul_smul]; congr 1; field_simp

/-- a letter changed at one place -/
theorem Pw_single (f : Fin N → Fin 4) (i : Fin N) (a : Fin 4) :
    Pw (Function.update 0 i a) * Pw f = ph a (f i) • Pw (Function.update f i (xo a (f i))) := by
  rw [Pw_mul]
  have h0 : ∀ x, ph 0 x = 1 ∧ xo 0 x = x := fun x => by fin_cases x <;> simp [ph, xo]
  congr 1
  · rw [Finset.prod_eq_single i]
    · simp
    · intro j _ hj; rw [Function.update_of_ne hj]; exact (h0 _).1
    · simp
  · congr 1; funext j
    by_cases hj : j = i
    · subst hj; simp
    · rw [Function.update_of_ne hj, Function.update_of_ne hj]; exact (h0 _).2

end OIBridge.Cells
