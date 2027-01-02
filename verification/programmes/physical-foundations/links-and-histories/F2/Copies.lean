import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Field
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-! Two copies of a joint functional and ONE dark pair: S² ≤ 8 exactly.
`Ω`: finite set of histories, each giving all four answers. The functional is `R + iJ`.
A dark pair: two exclusive histories of some other body with weight `w` each and weight 0 together. -/
open Finset Matrix
namespace Copies
variable {Ω : Type} [Fintype Ω]

def sg (b : Bool) : ℤ := if b then 1 else -1
/-- letters 0,1 = the two questions on the left, 2,3 = on the right -/
def coef (s : ℤ) : Matrix (Fin 4) (Fin 4) ℤ := !![0,0,1,s; 0,0,1,-s; -1,-1,0,0; -s,s,0,0]
/-- CHSH value of (left answers of h, right answers of k) minus that of (k, h) -/
def T (s : ℤ) (L : Fin 4 → Ω → Bool) (h k : Ω) : ℤ := ∑ i, ∑ j, sg (L i h) * coef s i j * sg (L j k)
/-- the event: "way `true` and T = 4, or way `false` and T = -4" -/
def event [DecidableEq Ω] (s : ℤ) (L : Fin 4 → Ω → Bool) : Finset (Bool × Ω × Ω) :=
  univ.filter fun p => T s L p.2.1 p.2.2 = if p.1 then 4 else -4
def dark (w : ℝ) (c c' : Bool) : ℝ := if c = c' then w else -w
/-- real part of (dark pair) ⊗ D ⊗ D -/
def comp (w : ℝ) (R J : Ω → Ω → ℝ) (p q : Bool × Ω × Ω) : ℝ :=
  dark w p.1 q.1 * (R p.2.1 q.2.1 * R p.2.2 q.2.2 - J p.2.1 q.2.1 * J p.2.2 q.2.2)
def weight {α : Type} (K : α → α → ℝ) (E : Finset α) : ℝ := ∑ p ∈ E, ∑ q ∈ E, K p q

/-- `D` decoheres in the context (i,j) with chances `P`: real part diagonal, imaginary part zero. -/
def Ctx (R J : Ω → Ω → ℝ) (L : Fin 4 → Ω → Bool) (i j : Fin 4) (P : Bool → Bool → ℝ) : Prop :=
  ∀ x y x' y', (∑ h, ∑ k, if (L i h = x ∧ L j h = y) ∧ (L i k = x' ∧ L j k = y') then R h k else 0)
      = (if x = x' ∧ y = y' then P x y else 0)
    ∧ (∑ h, ∑ k, if (L i h = x ∧ L j h = y) ∧ (L i k = x' ∧ L j k = y') then J h k else 0) = 0

def V (L : Fin 4 → Ω → Bool) : Matrix (Fin 4) Ω ℝ := fun i h => (sg (L i h) : ℝ)
def G (R : Ω → Ω → ℝ) (L : Fin 4 → Ω → Bool) : Matrix (Fin 4) (Fin 4) ℝ := V L * (of R) * (V L)ᵀ

lemma G_apply (R : Ω → Ω → ℝ) (L) (i j) :
    G R L i j = ∑ h, ∑ k, (sg (L i h) : ℝ) * R h k * sg (L j k) := by
  simp only [G, V, mul_apply, transpose_apply, of_apply, sum_mul]
  rw [sum_comm]

/-- moments inside a context, by sorting the double sum after the answers -/
lemma split (K : Ω → Ω → ℝ) (L : Fin 4 → Ω → Bool) (i j : Fin 4) (f g : Bool → Bool → ℝ) :
    ∑ h, ∑ k, f (L i h) (L j h) * K h k * g (L i k) (L j k) =
    ∑ x, ∑ y, ∑ x', ∑ y', f x y * g x' y' *
      ∑ h, ∑ k, if (L i h = x ∧ L j h = y) ∧ (L i k = x' ∧ L j k = y') then K h k else 0 := by
  simp only [Fintype.sum_bool, mul_sum, ← sum_add_distrib]
  refine sum_congr rfl fun h _ => sum_congr rfl fun k _ => ?_
  cases L i h <;> cases L j h <;> cases L i k <;> cases L j k <;> simp <;> ring

def avg (P : Bool → Bool → ℝ) : ℝ := ∑ x, ∑ y, (sg x : ℝ) * sg y * P x y

lemma ctx_moments {R J : Ω → Ω → ℝ} {L : Fin 4 → Ω → Bool} {i j : Fin 4} {P : Bool → Bool → ℝ}
    (c : Ctx R J L i j P) (n : ∑ x, ∑ y, P x y = 1) :
    G R L i i = 1 ∧ G R L j j = 1 ∧ G R L i j = avg P ∧ G R L j i = avg P ∧
    G J L i i = 0 ∧ G J L j j = 0 ∧ G J L i j = 0 ∧ G J L j i = 0 := by
  have key : ∀ (K : Ω → Ω → ℝ) (f g : Bool → Bool → ℝ), _ := fun K f g => split K L i j f g
  simp only [Fintype.sum_bool] at n
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> rw [G_apply]
  · rw [key R (fun x _ => sg x) (fun x _ => sg x)]; simp only [(c _ _ _ _).1]; simp [sg]; linarith
  · rw [key R (fun _ y => sg y) (fun _ y => sg y)]; simp only [(c _ _ _ _).1]; simp [sg]; linarith
  · rw [key R (fun x _ => sg x) (fun _ y => sg y)]; simp only [(c _ _ _ _).1]; simp [sg, avg]
  · rw [key R (fun _ y => sg y) (fun x _ => sg x)]; simp only [(c _ _ _ _).1]; simp [sg, avg]
  · rw [key J (fun x _ => sg x) (fun x _ => sg x)]; simp only [(c _ _ _ _).2]; simp
  · rw [key J (fun _ y => sg y) (fun _ y => sg y)]; simp only [(c _ _ _ _).2]; simp
  · rw [key J (fun x _ => sg x) (fun _ y => sg y)]; simp only [(c _ _ _ _).2]; simp
  · rw [key J (fun _ y => sg y) (fun x _ => sg x)]; simp only [(c _ _ _ _).2]; simp

def quad (K : Ω → Ω → ℝ) (v : Matrix Ω Ω ℝ) : ℝ :=
  ∑ h, ∑ h', ∑ k, ∑ k', v h h' * v k k' * (K h k * K h' k')

omit [Fintype Ω] in
lemma rev3 {α : Type} [Fintype α] (f : α → α → α → ℝ) :
    ∑ a, ∑ b, ∑ c, f a b c = ∑ c, ∑ b, ∑ a, f a b c := by
  rw [sum_comm]; simp_rw [sum_comm (f := fun a c => f a _ c)]; rw [sum_comm]

lemma quad_trace (K : Ω → Ω → ℝ) (v : Matrix Ω Ω ℝ) :
    quad K v = trace (vᵀ * of K * v * (of K)ᵀ) := by
  simp only [quad, trace, Matrix.diag_apply, mul_apply, transpose_apply, of_apply, sum_mul]
  rw [sum_comm]
  refine sum_congr rfl fun h' _ => ?_
  rw [rev3]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

/-- T/4 as a real matrix -/
noncomputable def vT (s : ℤ) (L : Fin 4 → Ω → Bool) : Matrix Ω Ω ℝ := fun h k => (T s L h k : ℝ) / 4

omit [Fintype Ω] in
lemma vT_eq (s : ℤ) (L : Fin 4 → Ω → Bool) :
    vT s L = (V L)ᵀ * ((1/4 : ℝ) • (coef s).map (Int.cast : ℤ → ℝ)) * V L := by
  ext h k
  simp only [vT, T, V, mul_apply, transpose_apply, smul_apply, map_apply, smul_eq_mul]
  push_cast
  rw [sum_comm, sum_div]
  refine sum_congr rfl fun j _ => ?_
  rw [sum_mul, sum_div]
  exact sum_congr rfl fun i _ => by ring

/-- the quadratic form on T/4 needs only the 4 by 4 matrix of moments -/
lemma quad_small (K : Ω → Ω → ℝ) (s : ℤ) (L : Fin 4 → Ω → Bool) :
    quad K (vT s L) = trace (((1/4 : ℝ) • (coef s).map (Int.cast : ℤ → ℝ))ᵀ * G K L *
      ((1/4 : ℝ) • (coef s).map (Int.cast : ℤ → ℝ)) * (G K L)ᵀ) := by
  rw [quad_trace, vT_eq]
  set S := ((1/4 : ℝ) • (coef s).map (Int.cast : ℤ → ℝ))
  simp only [G, transpose_mul, transpose_transpose, Matrix.mul_assoc]
  rw [trace_mul_comm]
  simp only [Matrix.mul_assoc]

omit [Fintype Ω] in
/-- T only takes the values 0, 4, -4 -/
lemma T_cases (s : ℤ) (hs : s = 1 ∨ s = -1) (L : Fin 4 → Ω → Bool) (h k : Ω) :
    T s L h k = 0 ∨ T s L h k = 4 ∨ T s L h k = -4 := by
  simp only [T, Fin.sum_univ_four]
  generalize L 0 h = a; generalize L 1 h = b; generalize L 2 h = c; generalize L 3 h = d
  generalize L 0 k = a'; generalize L 1 k = b'; generalize L 2 k = c'; generalize L 3 k = d'
  rcases hs with rfl | rfl <;> revert a b c d a' b' c' d' <;> decide

variable [DecidableEq Ω]

lemma weight_eq (w : ℝ) (R J : Ω → Ω → ℝ) (s : ℤ) (hs : s = 1 ∨ s = -1) (L : Fin 4 → Ω → Bool) :
    weight (comp w R J) (event s L) = w * (quad R (vT s L) - quad J (vT s L)) := by
  have ind : ∀ (h k : Ω), vT s L h k =
      (if T s L h k = 4 then 1 else 0) - (if T s L h k = -4 then 1 else 0) := by
    intro h k; rcases T_cases s hs L h k with e | e | e <;> simp [vT, e]
  simp only [weight, event, sum_filter, Fintype.sum_prod_type, Fintype.sum_bool, quad, mul_sub, mul_sum,
    ← sum_sub_distrib, ← sum_add_distrib]
  refine sum_congr rfl fun h _ => sum_congr rfl fun h' _ => ?_
  have pull : ∀ (c : Prop) [Decidable c] (f : Ω → Ω → ℝ),
      (if c then ∑ x, ∑ y, f x y else 0) = ∑ x, ∑ y, if c then f x y else 0 := by
    intro c _ f; split_ifs <;> simp
  simp only [pull, ← sum_add_distrib]
  refine sum_congr rfl fun k _ => sum_congr rfl fun k' _ => ?_
  rw [ind, ind]
  rcases T_cases s hs L h h' with e | e | e <;> rcases T_cases s hs L k k' with e' | e' | e' <;>
    simp [e, e', comp, dark] <;> ring

/-- **Exact identity.** The two events together weigh w(4 - p² - p'²)/4, where
p = E₀₂+E₁₂ and p' = E₀₃-E₁₃. All numbers no context fixes drop out. -/
theorem two_weights (w : ℝ) (R J : Ω → Ω → ℝ) (L : Fin 4 → Ω → Bool)
    (hR : ∀ h k, R k h = R h k) (hJ : ∀ h k, J k h = - J h k)
    (P : Fin 4 → Fin 4 → Bool → Bool → ℝ)
    (c02 : Ctx R J L 0 2 (P 0 2)) (c03 : Ctx R J L 0 3 (P 0 3))
    (c12 : Ctx R J L 1 2 (P 1 2)) (c13 : Ctx R J L 1 3 (P 1 3))
    (n : ∀ i j, ∑ x, ∑ y, P i j x y = 1) :
    weight (comp w R J) (event 1 L) + weight (comp w R J) (event (-1) L) =
      w * (4 - (avg (P 0 2) + avg (P 1 2)) ^ 2 - (avg (P 0 3) - avg (P 1 3)) ^ 2) / 4 := by
  obtain ⟨r00, r22, r02, r20, j00, j22, j02, j20⟩ := ctx_moments c02 (n 0 2)
  obtain ⟨-, r33, r03, r30, -, j33, j03, j30⟩ := ctx_moments c03 (n 0 3)
  obtain ⟨r11, -, r12, r21, j11, -, j12, j21⟩ := ctx_moments c12 (n 1 2)
  obtain ⟨-, -, r13, r31, -, -, j13, j31⟩ := ctx_moments c13 (n 1 3)
  have symR : ∀ i j, G R L j i = G R L i j := by
    intro i j; rw [G_apply, G_apply, sum_comm]
    exact sum_congr rfl fun h _ => sum_congr rfl fun k _ => by rw [hR]; ring
  have symJ : ∀ i j, G J L j i = - G J L i j := by
    intro i j; rw [G_apply, G_apply, sum_comm, ← sum_neg_distrib]
    refine sum_congr rfl fun h _ => ?_
    rw [← sum_neg_distrib]
    exact sum_congr rfl fun k _ => by rw [hJ]; ring
  rw [weight_eq w R J 1 (Or.inl rfl), weight_eq w R J (-1) (Or.inr rfl)]
  simp only [quad_small, trace, Matrix.diag_apply, mul_apply, transpose_apply, smul_apply, map_apply,
    smul_eq_mul, Fin.sum_univ_four]
  simp only [coef, of_apply, cons_val', cons_val_zero, cons_val_one, cons_val_two, cons_val_three,
    head_cons, tail_cons, empty_val', cons_val_fin_one, head_fin_const, Matrix.cons_val]
  simp only [r00, r22, r02, r20, j00, j22, j02, j20, r33, r03, r30, j33, j03, j30, r11, r12, r21,
    j11, j12, j21, r13, r31, j13, j31, symR 0 1, symR 2 3, symJ 0 1, symJ 2 3]
  push_cast
  ring

/-- **Two copies and one dark pair give the quantum limit exactly.** If neither of the two events has
negative weight, then S² ≤ 8. -/
theorem quantum_limit (w : ℝ) (hw : 0 < w) (R J : Ω → Ω → ℝ) (L : Fin 4 → Ω → Bool)
    (hR : ∀ h k, R k h = R h k) (hJ : ∀ h k, J k h = - J h k)
    (P : Fin 4 → Fin 4 → Bool → Bool → ℝ)
    (c02 : Ctx R J L 0 2 (P 0 2)) (c03 : Ctx R J L 0 3 (P 0 3))
    (c12 : Ctx R J L 1 2 (P 1 2)) (c13 : Ctx R J L 1 3 (P 1 3))
    (n : ∀ i j, ∑ x, ∑ y, P i j x y = 1)
    (pos1 : 0 ≤ weight (comp w R J) (event 1 L)) (pos2 : 0 ≤ weight (comp w R J) (event (-1) L)) :
    (avg (P 0 2) + avg (P 1 2) + avg (P 0 3) - avg (P 1 3)) ^ 2 ≤ 8 := by
  have h := two_weights w R J L hR hJ P c02 c03 c12 c13 n
  have h2 : 0 ≤ 4 - (avg (P 0 2) + avg (P 1 2)) ^ 2 - (avg (P 0 3) - avg (P 1 3)) ^ 2 := by
    by_contra hc; rw [not_le] at hc; nlinarith [mul_neg_of_pos_of_neg hw hc]
  nlinarith [sq_nonneg (avg (P 0 2) + avg (P 1 2) - (avg (P 0 3) - avg (P 1 3)))]

/-! The hypotheses can be met together, with S = 14/5 > 2: an explicit strongly positive functional
on the 16 histories (a₀,a₁,b₀,b₁), given as a sum of squares (times 25600). -/
abbrev H16 := Bool × Bool × Bool × Bool
def ans : Fin 4 → H16 → Bool := ![fun h => h.1, fun h => h.2.1, fun h => h.2.2.1, fun h => h.2.2.2]
def l (i : Fin 4) (h : H16) : ℤ := sg (ans i h)
def sq1 (f : H16 → ℤ) (h k : H16) : ℤ := f h * f k
def N16 (h k : H16) : ℤ :=
  sq1 (fun h => 10 + 7 * (l 0 h * l 2 h + l 1 h * l 2 h + l 0 h * l 3 h - l 1 h * l 3 h)) h k
  + 51 * (sq1 (fun h => l 0 h * l 2 h) h k + sq1 (fun h => l 1 h * l 2 h) h k
    + sq1 (fun h => l 0 h * l 3 h) h k + sq1 (fun h => l 1 h * l 3 h) h k)
  + sq1 (fun h => 10 * l 0 h + 7 * (l 2 h + l 3 h)) h k + sq1 (fun h => 10 * l 1 h + 7 * (l 2 h - l 3 h)) h k
  + 2 * (sq1 (l 2) h k + sq1 (l 3) h k)
noncomputable def R16 (h k : H16) : ℝ := (N16 h k : ℝ) / 25600
def P16i (i j : Fin 4) (x y : Bool) : ℤ := if (x = y) ↔ ¬ (i = 1 ∧ j = 3) then 10880 else 1920
noncomputable def P16 (i j : Fin 4) (x y : Bool) : ℝ := (P16i i j x y : ℝ) / 25600

lemma ctx16 : ∀ p ∈ [((0 : Fin 4), (2 : Fin 4)), (0,3), (1,2), (1,3)],
    Ctx R16 (fun _ _ => 0) ans p.1 p.2 (P16 p.1 p.2) := by
  have h : ∀ p ∈ [((0 : Fin 4), (2 : Fin 4)), (0,3), (1,2), (1,3)], ∀ x y x' y',
      (∑ h, ∑ k, if (ans p.1 h = x ∧ ans p.2 h = y) ∧ (ans p.1 k = x' ∧ ans p.2 k = y') then N16 h k else 0)
      = if x = x' ∧ y = y' then P16i p.1 p.2 x y else 0 := by decide +kernel
  intro p hp x y x' y'
  refine ⟨?_, by simp⟩
  have h1 := congrArg (fun z : ℤ => (z : ℝ) / 25600) (h p hp x y x' y')
  simp only [Int.cast_sum, sum_div] at h1
  simp only [R16, P16]
  convert h1 using 4 <;> (try split_ifs) <;> simp

theorem met : (avg (P16 0 2) + avg (P16 1 2) + avg (P16 0 3) - avg (P16 1 3) = 14 / 5)
    ∧ (∀ i j, ∑ x, ∑ y, P16 i j x y = 1) := by
  constructor
  · simp [avg, P16, P16i, sg]; norm_num
  · intro i j; simp only [Fintype.sum_bool, P16, P16i]; by_cases h : i = 1 ∧ j = 3 <;> simp [h] <;> norm_num

end Copies
#print axioms Copies.two_weights
#print axioms Copies.quantum_limit
#print axioms Copies.ctx16
#print axioms Copies.met
