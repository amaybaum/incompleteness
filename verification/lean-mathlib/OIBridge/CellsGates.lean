import OIBridge.CellsRow

/-! # Turns of one cell and the contact, as unitary matrices -/

namespace OIBridge.Cells
open Matrix Complex

theorem ten_cons_sum {N : ℕ} {ι : Type*} (s : Finset ι) (c : ι → ℂ) (B : ι → Matrix (Fin 2) (Fin 2) ℂ)
    (G : Fin N → Matrix (Fin 2) (Fin 2) ℂ) :
    ten (Fin.cons (∑ k ∈ s, c k • B k) G : Fin (N + 1) → Matrix (Fin 2) (Fin 2) ℂ) =
      ∑ k ∈ s, c k • ten (Fin.cons (B k) G : Fin (N + 1) → Matrix (Fin 2) (Fin 2) ℂ) := by
  ext a b
  simp only [ten, Fin.prod_univ_succ, Fin.cons_zero, Fin.cons_succ, Matrix.sum_apply, Matrix.smul_apply,
    smul_eq_mul, Finset.sum_mul, mul_assoc]

theorem ten_cons_mul {N : ℕ} (a b : Matrix (Fin 2) (Fin 2) ℂ) (G G' : Fin N → Matrix (Fin 2) (Fin 2) ℂ) :
    ten (Fin.cons a G : Fin (N + 1) → Matrix (Fin 2) (Fin 2) ℂ) * ten (Fin.cons b G' : Fin (N + 1) → Matrix (Fin 2) (Fin 2) ℂ) =
      ten (Fin.cons (a * b) (fun i => G i * G' i) : Fin (N + 1) → Matrix (Fin 2) (Fin 2) ℂ) := by
  rw [ten_mul]; congr 1; funext i; refine Fin.cases ?_ (fun i => ?_) i <;> simp

theorem Pw_cons {N : ℕ} (i : Fin 4) (g : Fin N → Fin 4) :
    Pw (Fin.cons i g : Fin (N + 1) → Fin 4) = ten (Fin.cons (sg i) (fun k => sg (g k)) : Fin (N + 1) → Matrix (Fin 2) (Fin 2) ℂ) := by
  rw [Pw]; congr 1; funext k; refine Fin.cases ?_ (fun k => ?_) k <;> simp

/-- the letter of a direction -/
def sv (x y z : ℝ) : Matrix (Fin 2) (Fin 2) ℂ := (x : ℂ) • sg 1 + (y : ℂ) • sg 2 + (z : ℂ) • sg 3

theorem sv_star (x y z) : (sv x y z)ᴴ = sv x y z := by simp [sv, conjTranspose_smul, sg_star]

theorem sv_sq {x y z : ℝ} (h : x ^ 2 + y ^ 2 + z ^ 2 = 1) : sv x y z * sv x y z = 1 := by
  have h' : (x : ℂ) ^ 2 + (y : ℂ) ^ 2 + (z : ℂ) ^ 2 = 1 := by exact_mod_cast h
  have hI : I * I = -1 := I_mul_I
  ext i j; fin_cases i <;> fin_cases j <;> simp [sv, sg, Matrix.mul_apply, Fin.sum_univ_two] <;> ring_nf <;>
    simp only [I_sq] <;> linear_combination h'

/-- a letter seen through a half turn -/
theorem sv_conj {x y z : ℝ} (h : x ^ 2 + y ^ 2 + z ^ 2 = 1) (i : Fin 4) :
    sv x y z * sg i * sv x y z = (![1, 0, 0, 0] i : ℂ) • sg 0 +
      ((2 * (![0, x, y, z] i : ℝ) : ℝ) : ℂ) • sv x y z - (![0, 1, 1, 1] i : ℂ) • sg i := by
  have h2 := sv_sq h
  have a : ∀ i : Fin 4, i ≠ 0 → sv x y z * sg i = ((2 * (![0, x, y, z] i : ℝ) : ℝ) : ℂ) • 1 - sg i * sv x y z := by
    intro i hi
    fin_cases i
    · exact absurd rfl hi
    all_goals ext i j; fin_cases i <;> fin_cases j <;> simp [sv, sg, Matrix.mul_apply, Fin.sum_univ_two] <;> ring_nf <;>
      simp only [I_sq] <;> ring
  by_cases hi : i = 0
  · subst hi
    have : sg 0 = 1 := rfl
    simp [this, h2]
  · rw [a i hi, sub_mul, mul_assoc, h2, Matrix.smul_mul, one_mul, mul_one]
    fin_cases i
    · exact absurd rfl hi
    all_goals simp

namespace World
open Module
variable {W : World}
namespace Setting
variable (S : W.Setting)

/-- the first cell of a row turned -/
theorem F_turn (n) {a : W.V} (ha : W.Sharp a) (φ : Dual ℝ W.V) (ψ : Fin (n + 1) → Dual ℝ W.V)
    (x : W.E (W.comp W.cell (W.chain n))) :
    S.F (n + 1) (Fin.cons φ ψ) (turnL S.Q ha n x) = S.F (n + 1) (Fin.cons (φ ∘ₗ (S.Q.G ha).turn) ψ) x := by
  have key : (LinearMap.applyₗ (M := W.E (W.chain (n + 1))) (M₂ := ℝ) (turnL S.Q ha n x)).compMultilinearMap ((S.F (n + 1)).curryLeft φ) =
      (LinearMap.applyₗ (M := W.E (W.chain (n + 1))) (M₂ := ℝ) x).compMultilinearMap ((S.F (n + 1)).curryLeft (φ ∘ₗ (S.Q.G ha).turn)) := by
    refine S.mult_ext fun r => ?_
    refine (S.F_first n φ r _).trans (Eq.trans ?_ (S.F_first n _ r x).symm)
    rw [LinearMap.comp_apply]; exact congrArg φ (turnL_cond S.Q ha n x (jr_local n r))
  exact congrArg (fun f => f ψ) key

theorem F_cons_sum (n) {ι : Type*} (s : Finset ι) (c : ι → ℝ) (φ : ι → Dual ℝ W.V) (ψ : Fin (n + 1) → Dual ℝ W.V) (x) :
    S.F (n + 1) (Fin.cons (∑ k ∈ s, c k • φ k) ψ) x = ∑ k ∈ s, c k * S.F (n + 1) (Fin.cons (φ k) ψ) x := by
  have h : ∀ φ, S.F (n + 1) (Fin.cons φ ψ) = (S.F (n + 1)).curryLeft φ ψ := fun _ => rfl
  simp only [h, map_sum, map_smul]
  simp only [_root_.sum_apply, _root_.smul_apply, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul]

theorem T_cons (n) (i : Fin 4) (g : Fin (n + 1) → Fin 4) :
    S.T (n + 1) (Fin.cons i g) = S.F (n + 1) (Fin.cons (S.co i) fun k => S.co (g k)) := by
  rw [T]; congr 1; funext k; refine Fin.cases ?_ (fun k => ?_) k <;> simp

/-- The half turn of the first cell is conjugation with the letter of its direction. -/
theorem al_turn (n) {x y z : ℝ} (h : x ^ 2 + y ^ 2 + z ^ 2 = 1) :
    ten (Fin.cons (sv x y z) (fun _ => 1) : Fin (n + 2) → Matrix (Fin 2) (Fin 2) ℂ) ∈ S.Al (n + 1) := by
  have ha := S.sharp3 h
  set U := ten (Fin.cons (sv x y z) (fun _ => 1) : Fin (n + 2) → Matrix (Fin 2) (Fin 2) ℂ) with hU
  have hUs : Uᴴ = U := by
    rw [hU, ten_star]; congr 1; funext i; refine Fin.cases ?_ (fun i => ?_) i
    · simp [sv_star]
    · simp
  have hUU : U * U = 1 := by
    rw [hU, ten_cons_mul, sv_sq h]
    have : (Fin.cons 1 (fun i => 1 * 1) : Fin (n + 2) → Matrix (Fin 2) (Fin 2) ℂ) = fun _ => 1 := by
      funext i; refine Fin.cases ?_ (fun i => ?_) i <;> simp
    rw [this, ten_one]
  -- the same coefficients on both sides
  let c : Fin 4 → Fin 4 → ℝ := fun i k =>
    ![1, 0, 0, 0] i * ![1, 0, 0, 0] k + 2 * ![0, x, y, z] i * ![0, x, y, z] k - ![0, 1, 1, 1] i * (if i = k then 1 else 0)
  have c1 : ∀ i, S.co i ∘ₗ (S.Q.G ha).turn = ∑ k, c i k • S.co k := fun i => LinearMap.ext fun v => by
    rw [LinearMap.comp_apply, S.co_turn ha]
    simp only [map_add, map_smul, S.co_bs, LinearMap.sum_apply, LinearMap.smul_apply, Fin.sum_univ_four, smul_eq_mul, c]
    fin_cases i <;> simp <;> ring
  have c2 : ∀ i, sv x y z * sg i * sv x y z = ∑ k, (c i k : ℂ) • sg k := fun i => by
    rw [sv_conj h, sv]
    simp only [Fin.sum_univ_four, c]
    fin_cases i <;> simp <;> module
  refine S.al_of (by rw [hUs, hUU]) (turnL S.Q ha n) (turnL_mem S.Q ha n) fun f v => ?_
  obtain ⟨i, g, rfl⟩ : ∃ i g, f = Fin.cons i g := ⟨f 0, Fin.tail f, (Fin.cons_self_tail f).symm⟩
  have e1 : (Pw (Fin.cons i g) * (U * S.R (n + 1) v * Uᴴ)).trace = ((U * Pw (Fin.cons i g) * U) * S.R (n + 1) v).trace := by
    rw [hUs, ← mul_assoc, ← mul_assoc, trace_mul_comm, ← mul_assoc, ← mul_assoc]
  have e2 : U * Pw (Fin.cons i g) * U = ∑ k, (c i k : ℂ) • Pw (Fin.cons k g : Fin (n + 2) → Fin 4) := by
    rw [hU, Pw_cons, ten_cons_mul, ten_cons_mul]
    simp only [one_mul, mul_one, c2, ten_cons_sum, Pw_cons]
  rw [e1, e2, Finset.sum_mul, trace_sum]
  simp only [Matrix.smul_mul, trace_smul, R_trace, smul_eq_mul]
  have e3 : S.T (n + 1) (Fin.cons i g) (turnL S.Q ha n v) = ∑ k, c i k * S.T (n + 1) (Fin.cons k g) v := by
    simp only [T_cons]
    refine (S.F_turn n ha (S.co i) (fun k => S.co (g k)) v).trans ?_
    rw [c1]; exact S.F_cons_sum n _ _ _ _ _
  refine Eq.trans ?_ (congrArg (fun r : ℝ => (r : ℂ)) e3).symm
  push_cast; rfl

/-- all turns of the first cell -/
theorem al_first (n) (a : Fin 4) (ha : a ≠ 0) (θ : ℝ) :
    ex θ (Pw (Function.update 0 0 a : Fin (n + 2) → Fin 4)) ∈ S.Al (n + 1) := by
  have e0 : (Function.update 0 0 a : Fin (n + 2) → Fin 4) = Fin.cons a (fun _ => 0) := by
    funext i; refine Fin.cases ?_ (fun i => ?_) i
    · simp
    · rw [Function.update_of_ne (Fin.succ_ne_zero i)]; simp
  have e1 : ex θ (Pw (Function.update 0 0 a : Fin (n + 2) → Fin 4)) =
      ten (Fin.cons ((Real.cos θ : ℂ) • 1 + ((Real.sin θ : ℂ) * I) • sg a) (fun _ => 1) : Fin (n + 2) → Matrix (Fin 2) (Fin 2) ℂ) := by
    have h := ten_cons_sum (N := n + 1) Finset.univ ![(Real.cos θ : ℂ), (Real.sin θ : ℂ) * I] ![1, sg a] (fun _ => 1)
    simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at h
    rw [h, ex, e0, Pw_cons]
    have : (Fin.cons 1 (fun i => 1) : Fin (n + 2) → Matrix (Fin 2) (Fin 2) ℂ) = fun _ => 1 := by
      funext i; refine Fin.cases ?_ (fun i => ?_) i <;> simp
    rw [this, ten_one]; rfl
  have prod : ∀ {x y z x' y' z' : ℝ}, x ^ 2 + y ^ 2 + z ^ 2 = 1 → x' ^ 2 + y' ^ 2 + z' ^ 2 = 1 →
      sv x y z * sv x' y' z' = (Real.cos θ : ℂ) • 1 + ((Real.sin θ : ℂ) * I) • sg a →
      ex θ (Pw (Function.update 0 0 a : Fin (n + 2) → Fin 4)) ∈ S.Al (n + 1) := by
    intro x y z x' y' z' h h' e
    have := (S.al_closed (n + 1)).mul (S.al_turn n h) (S.al_turn n h')
    rw [ten_cons_mul, e] at this
    rw [e1]; simpa using this
  have hcs : Real.cos θ ^ 2 + Real.sin θ ^ 2 = 1 := Real.cos_sq_add_sin_sq θ
  fin_cases a
  · exact absurd rfl ha
  · refine prod (x := 0) (y := 1) (z := 0) (x' := 0) (y' := Real.cos θ) (z' := Real.sin θ) (by norm_num) (by linear_combination hcs) ?_
    ext i j; fin_cases i <;> fin_cases j <;> simp [sv, sg, Matrix.mul_apply, Fin.sum_univ_two] <;> ring_nf <;> simp only [I_sq] <;> ring
  · refine prod (x := 0) (y := 0) (z := 1) (x' := Real.sin θ) (y' := 0) (z' := Real.cos θ) (by norm_num) (by linear_combination hcs) ?_
    ext i j; fin_cases i <;> fin_cases j <;> simp [sv, sg, Matrix.mul_apply, Fin.sum_univ_two] <;> ring_nf <;> simp only [I_sq] <;> ring
  · refine prod (x := 1) (y := 0) (z := 0) (x' := Real.cos θ) (y' := Real.sin θ) (z' := 0) (by norm_num) (by linear_combination hcs) ?_
    ext i j; fin_cases i <;> fin_cases j <;> simp [sv, sg, Matrix.mul_apply, Fin.sum_univ_two] <;> ring_nf

end Setting
end World
end OIBridge.Cells
