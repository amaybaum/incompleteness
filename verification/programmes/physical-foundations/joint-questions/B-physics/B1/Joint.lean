import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases

/-! ## 1. Odd sign against ignorance
Contents `L`, `M` of two independently prepared bodies. `K l m (s,t)` is the chance that the contact
answers s = "X answers differ", t = "Z answers differ"; oddness means: "Y answers differ" exactly when s = t. -/
section trade
variable {L M : Type*} [Fintype L] [Fintype M]
def dx (k : Bool × Bool → ℝ) : ℝ := k (true,false) + k (true,true)
def dz (k : Bool × Bool → ℝ) : ℝ := k (false,true) + k (true,true)
def dy (k : Bool × Bool → ℝ) : ℝ := k (false,false) + k (true,true)
def err (p : L → ℝ) (p' : M → ℝ) (d : L → M → ℝ) : ℝ := ∑ l, ∑ m, p l * p' m * d l m

theorem odd_against_overlap (K : L → M → Bool × Bool → ℝ) (h0 : ∀ l m o, 0 ≤ K l m o)
    (h1 : ∀ l m, ∑ o, K l m o = 1)
    (pX pY pZ w : L → ℝ) (pX' pY' pZ' w' : M → ℝ)
    (hw : ∀ l, 0 ≤ w l ∧ w l ≤ pX l ∧ w l ≤ pY l ∧ w l ≤ pZ l)
    (hw' : ∀ m, 0 ≤ w' m ∧ w' m ≤ pX' m ∧ w' m ≤ pY' m ∧ w' m ≤ pZ' m) :
    (∑ l, w l) * (∑ m, w' m) ≤
      err pX pX' (fun l m => dx (K l m)) + err pY pY' (fun l m => dy (K l m))
        + err pZ pZ' (fun l m => dz (K l m)) := by
  unfold err
  rw [Finset.sum_mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun l _ => ?_
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun m _ => ?_
  obtain ⟨a0, a1, a2, a3⟩ := hw l
  obtain ⟨b0, b1, b2, b3⟩ := hw' m
  have H := h1 l m
  rw [Fintype.sum_prod_type] at H
  simp only [Fintype.sum_bool] at H
  have c1 := h0 l m (true,true); have c2 := h0 l m (true,false)
  have c3 := h0 l m (false,true); have c4 := h0 l m (false,false)
  have e1 : w l * w' m ≤ pX l * pX' m := mul_le_mul a1 b1 b0 (a0.trans a1)
  have e2 : w l * w' m ≤ pY l * pY' m := mul_le_mul a2 b2 b0 (a0.trans a2)
  have e3 : w l * w' m ≤ pZ l * pZ' m := mul_le_mul a3 b3 b0 (a0.trans a3)
  have g0 : 0 ≤ w l * w' m := mul_nonneg a0 b0
  have d1 : 0 ≤ dx (K l m) := by unfold dx; linarith
  have d2 : 0 ≤ dy (K l m) := by unfold dy; linarith
  have d3 : 0 ≤ dz (K l m) := by unfold dz; linarith
  have tot : 1 ≤ dx (K l m) + dy (K l m) + dz (K l m) := by unfold dx dy dz; linarith
  have f1 := mul_le_mul_of_nonneg_right e1 d1
  have f2 := mul_le_mul_of_nonneg_right e2 d2
  have f3 := mul_le_mul_of_nonneg_right e3 d3
  have g := mul_le_mul_of_nonneg_left tot g0
  simp only [mul_one, mul_add] at g
  linarith

/-- No errors: no content of a body can follow an X-, a Y- and a Z-preparation (any signs). -/
theorem odd_no_common_content (K : L → L → Bool × Bool → ℝ) (h0 : ∀ l m o, 0 ≤ K l m o)
    (h1 : ∀ l m, ∑ o, K l m o = 1) (pX pY pZ : L → ℝ)
    (nX : ∀ l, 0 ≤ pX l) (nY : ∀ l, 0 ≤ pY l) (nZ : ∀ l, 0 ≤ pZ l)
    (hX : err pX pX (fun l m => dx (K l m)) = 0) (hY : err pY pY (fun l m => dy (K l m)) = 0)
    (hZ : err pZ pZ (fun l m => dz (K l m)) = 0) :
    ∀ l, ¬ (0 < pX l ∧ 0 < pY l ∧ 0 < pZ l) := by
  rintro l ⟨a, b, c⟩
  have W : ∀ l, 0 ≤ min (pX l) (min (pY l) (pZ l)) ∧ min (pX l) (min (pY l) (pZ l)) ≤ pX l ∧
      min (pX l) (min (pY l) (pZ l)) ≤ pY l ∧ min (pX l) (min (pY l) (pZ l)) ≤ pZ l := fun l =>
    ⟨le_min (nX l) (le_min (nY l) (nZ l)), min_le_left _ _, (min_le_right _ _).trans (min_le_left _ _),
      (min_le_right _ _).trans (min_le_right _ _)⟩
  have h := odd_against_overlap K h0 h1 pX pY pZ _ pX pY pZ _ W W
  rw [hX, hY, hZ] at h
  have pos : 0 < ∑ l, min (pX l) (min (pY l) (pZ l)) :=
    Finset.sum_pos' (fun l _ => (W l).1) ⟨l, Finset.mem_univ _, lt_min a (lt_min b c)⟩
  have := mul_pos pos pos
  linarith
end trade

/-! ## 2. Waves: comparisons fit together only if the single reflections commute or anticommute -/
section waves
open Matrix Kronecker
variable {F : Type*} [Field F] {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]

theorem dichotomy (S T : Matrix m m F) (S' T' : Matrix n n F)
    (hS : S * S = 1) (hT : T * T = 1) (hS' : S' * S' = 1) (hT' : T' * T' = 1) [Nonempty m] [Nonempty n]
    (h : (S ⊗ₖ S') * (T ⊗ₖ T') = (T ⊗ₖ T') * (S ⊗ₖ S')) :
    (S * T = T * S ∧ S' * T' = T' * S') ∨ (S * T = -(T * S) ∧ S' * T' = -(T' * S')) := by
  rw [← mul_kronecker_mul, ← mul_kronecker_mul] at h
  have hh : ∀ i j k l, (S*T) i j * (S'*T') k l = (T*S) i j * (T'*S') k l := fun i j k l => by
    have := congrFun (congrFun h (i,k)) (j,l); simpa [kronecker_apply] using this
  have inv : (S*T)*(T*S) = 1 := by rw [Matrix.mul_assoc, ← Matrix.mul_assoc T, hT, Matrix.one_mul, hS]
  have inv' : (S'*T')*(T'*S') = 1 := by rw [Matrix.mul_assoc, ← Matrix.mul_assoc T', hT', Matrix.one_mul, hS']
  have ne' : ∃ k l, (S'*T') k l ≠ 0 := by
    by_contra hc; push Not at hc
    have z : S'*T' = 0 := by ext k l; exact hc k l
    rw [z, Matrix.zero_mul] at inv'; exact zero_ne_one inv'
  have ne : ∃ i j, (T*S) i j ≠ 0 := by
    by_contra hc; push Not at hc
    have z : T*S = 0 := by ext k l; exact hc k l
    rw [z, Matrix.mul_zero] at inv; exact zero_ne_one inv
  obtain ⟨k, l, hkl⟩ := ne'
  obtain ⟨i, j, hij⟩ := ne
  set c := (T'*S') k l / (S'*T') k l with hc
  have e : S*T = c • (T*S) := by
    ext a b; have := hh a b k l
    rw [Matrix.smul_apply, smul_eq_mul, hc]; field_simp; linear_combination this
  have e' : T'*S' = c • (S'*T') := by
    ext a b; have := hh i j a b
    rw [e, Matrix.smul_apply, smul_eq_mul] at this
    rw [Matrix.smul_apply, smul_eq_mul]
    have q : (T*S) i j * ((T'*S') a b - c * (S'*T') a b) = 0 := by linear_combination -this
    rcases mul_eq_zero.mp q with q | q
    · exact absurd q hij
    · linear_combination q
  have st : S * T * S = c • T := by rw [e, Matrix.smul_mul, Matrix.mul_assoc, hS, Matrix.mul_one]
  have sts : T = (c * c) • T := by
    calc T = S * (S * T * S) * S := by
            rw [show S * (S*T*S) * S = (S*S)*T*(S*S) by simp only [Matrix.mul_assoc], hS]; simp
      _ = (c*c) • T := by rw [st, Matrix.mul_smul, Matrix.smul_mul, st, smul_smul]
  have cc : c * c = 1 := by
    have z : (c*c) • (T*T) = T*T := by rw [← Matrix.smul_mul, ← sts]
    rw [hT] at z
    obtain ⟨i⟩ := ‹Nonempty m›
    simpa using congrFun (congrFun z i) i
  have pm : c = 1 ∨ c = -1 := mul_self_eq_one_iff.mp cc
  rcases pm with p | p <;> rw [p] at e e'
  · left; exact ⟨by simpa using e, by simpa using e'.symm⟩
  · right; refine ⟨by simpa using e, ?_⟩; rw [e']; simp

/-- Exclusive reflections: the quarter-turn J = ST squares to -1 (the half-step), and the comparison of the
third answers, each answer being read as i·J, is MINUS the product of the other two comparisons. -/
theorem exclusive_gives_odd (i : F) (hi : i * i = -1) (S T : Matrix m m F) (S' T' : Matrix n n F)
    (hS : S * S = 1) (hT : T * T = 1) (h : S * T = -(T * S)) :
    (S*T)*(S*T) = -1 ∧ (i • (S*T)) * (i • (S*T)) = 1 ∧
    (i • (S*T)) ⊗ₖ (i • (S'*T')) = -((S ⊗ₖ S') * (T ⊗ₖ T')) := by
  have q : (S*T)*(S*T) = -1 := by
    nth_rewrite 1 [h]
    rw [Matrix.neg_mul, Matrix.mul_assoc, ← Matrix.mul_assoc S, hS, Matrix.one_mul, hT]
  refine ⟨q, ?_, ?_⟩
  · rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, hi, q]; simp
  · rw [← mul_kronecker_mul, smul_kronecker, kronecker_smul, smul_smul, hi]; simp

/-- Commuting reflections: the third comparison is PLUS the product (ordinary bits). -/
theorem commuting_gives_even (S T : Matrix m m F) (S' T' : Matrix n n F)
    (hS : S * S = 1) (hT : T * T = 1) (h : S * T = T * S) :
    (S*T)*(S*T) = 1 ∧ (S*T) ⊗ₖ (S'*T') = (S ⊗ₖ S') * (T ⊗ₖ T') := by
  refine ⟨?_, mul_kronecker_mul _ _ _ _⟩
  nth_rewrite 1 [h]
  rw [Matrix.mul_assoc, ← Matrix.mul_assoc S, hS, Matrix.one_mul, hT]
end waves

/-! ## 3. Energy shares of the mixed wave of two two-way oscillators (real and imaginary parts written out) -/
def N (a b c d : ℝ) := a^2+b^2+c^2+d^2           -- energy; first amplitude a+ib, second c+id
def X (a b c d : ℝ) := 2*(a*c+b*d)               -- energy(even) - energy(odd) under exchange of the two ways
def Y (a b c d : ℝ) := 2*(a*d-b*c)               -- left-going minus right-going round motion
def Z (a b c d : ℝ) := a^2+b^2-c^2-d^2

theorem ball (a b c d : ℝ) : (X a b c d)^2 + (Y a b c d)^2 + (Z a b c d)^2 = (N a b c d)^2 := by
  unfold X Y Z N; ring

/-- share of the channel "same way" with exchange parity s = ±1 : |a₁b₁ + s a₂b₂|²/2 -/
theorem share_same (s a b c d e f g h : ℝ) (hs : s^2 = 1) :
    (((a*e-b*f) + s*(c*g-d*h))^2 + ((a*f+b*e) + s*(c*h+d*g))^2)/2 =
    (N a b c d * N e f g h + s * (X a b c d * X e f g h) + Z a b c d * Z e f g h
      - s * (Y a b c d * Y e f g h))/4 := by
  unfold X Y Z N; linear_combination ((c*g-d*h)^2+(c*h+d*g)^2)/2 * hs
/-- share of the channel "different ways" with exchange parity s -/
theorem share_diff (s a b c d e f g h : ℝ) (hs : s^2 = 1) :
    (((a*g-b*h) + s*(c*e-d*f))^2 + ((a*h+b*g) + s*(c*f+d*e))^2)/2 =
    (N a b c d * N e f g h + s * (X a b c d * X e f g h) - Z a b c d * Z e f g h
      + s * (Y a b c d * Y e f g h))/4 := by
  unfold X Y Z N; linear_combination ((c*e-d*f)^2+(c*f+d*e)^2)/2 * hs

/-! ## 4. Reciprocity -/
section kick
variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]
/-- Reading the quantity ω(a,·) moves the body by P·a, P unknown in the reader. Another quantity ω(b,·)
is untouched for every P exactly when the bracket ω(b,a) vanishes. -/
theorem untouched_iff (w : V →ₗ[R] V →ₗ[R] R) (a b v : V) :
    (∀ P : R, w b (v + P • a) = w b v) ↔ w b a = 0 := by
  constructor
  · intro h; simpa using h 1
  · intro h P; simp [h]
/-- bracket of q₁+s·q₂ with p₁+t·p₂ for two bodies with one q and one p each -/
def br (u v : Fin 4 → R) : R := u 0 * v 1 - u 1 * v 0 + u 2 * v 3 - u 3 * v 2
theorem pair_bracket (s t : R) : br ![1,0,s,0] ![0,1,0,t] = 1 + s*t := by simp [br]
/-- Reciprocal linear contacts g keep brackets. If all quantities known at the start have bracket 0 with each other,
two quantities with a bracket other than 0 (q and p of one body) are never both known, for any number of bodies. -/
theorem knowledge_stays (w : V → V → R) (g : V → V) (hg : ∀ u v, w (g u) (g v) = w u v)
    (Kn : Set V) (h : ∀ u ∈ Kn, ∀ v ∈ Kn, w u v = 0) (a b : V) (hab : w a b ≠ 0) :
    ¬ (a ∈ g '' Kn ∧ b ∈ g '' Kn) := by
  rintro ⟨⟨u, hu, rfl⟩, ⟨v, hv, rfl⟩⟩
  exact hab (by rw [hg]; exact h u hu v hv)
end kick

/-! ## 5. Reference body: comparisons with a reference are a joint reading of the singles -/
theorem reference (P : Bool → Bool → ℝ) (x z rx rz : ℝ)
    (hx : P true true + P true false - P false true - P false false = x * rx)
    (hz : P true true + P false true - P true false - P false false = z * rz) (h1 : rx = 1) (h2 : rz = 1) :
    P true true + P true false - P false true - P false false = x ∧
    P true true + P false true - P true false - P false false = z := by
  subst h1 h2; constructor <;> linarith

#print axioms odd_against_overlap
#print axioms odd_no_common_content
#print axioms dichotomy
#print axioms exclusive_gives_odd
#print axioms commuting_gives_even
#print axioms ball
#print axioms share_same
#print axioms share_diff
#print axioms untouched_iff
#print axioms pair_bracket
#print axioms knowledge_stays
#print axioms reference
