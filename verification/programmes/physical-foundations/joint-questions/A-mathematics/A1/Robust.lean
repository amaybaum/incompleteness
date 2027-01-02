import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Convert
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
/-! Two linked pairs: weaker premises, errors, a turned second pair, swapping. -/
open Finset
namespace Robust
def sg (b : Bool) : ℝ := if b then -1 else 1
@[simp] theorem sgt : sg true = -1 := rfl
@[simp] theorem sgf : sg false = 1 := rfl
/-- One near question with two answers u0 (the X comparison) and u1 (the Z comparison).  F: the far choices for both pairs together.
J f o w: chance of near record o and product w of the two far answers. -/
structure Run (F : Type) where
  O : Type
  fin : Fintype O
  J : F → O → Bool → ℝ
  nn : ∀ f o w, 0 ≤ J f o w
  one : ∀ f, letI := fin; ∑ o, (J f o false + J f o true) = 1
  u : Bool → O → Bool
namespace Run
variable {F : Type} (R : Run F)
/-- mean of comparison a times the product of the far answers -/
def k (a : Bool) (f : F) : ℝ := letI := R.fin; ∑ o, sg (R.u a o) * (R.J f o false - R.J f o true)
/-- mean of the product of the two comparisons: the only near average whose silence is used -/
def e (f : F) : ℝ := letI := R.fin; ∑ o, sg (R.u false o) * sg (R.u true o) * (R.J f o false + R.J f o true)
theorem facet (f : F) : |R.k false f + R.k true f| ≤ 1 + R.e f ∧ |R.k false f - R.k true f| ≤ 1 - R.e f := by
  let _ := R.fin
  have key : ∀ s t : ℝ, (s = 1 ∨ s = -1) → (t = 1 ∨ t = -1) → s * R.k false f + s * t * R.k true f ≤ 1 + t * R.e f := by
    intro s t hs ht
    rw [← R.one f]; unfold k e; simp only [mul_sum, ← sum_add_distrib]
    refine sum_le_sum fun o _ => ?_
    have := R.nn f o false; have := R.nn f o true
    rcases hs with rfl | rfl <;> rcases ht with rfl | rfl <;> cases R.u false o <;> cases R.u true o <;> simp <;> linarith
  have a := key 1 1 (.inl rfl) (.inl rfl); have b := key (-1) 1 (.inr rfl) (.inl rfl)
  have c := key 1 (-1) (.inl rfl) (.inr rfl); have d := key (-1) (-1) (.inr rfl) (.inr rfl)
  constructor <;> rw [abs_le] <;> constructor <;> linarith
end Run
def S (c : Bool → Bool → ℝ) : ℝ := c false false + c false true + c true false - c true true

/-- **All errors at once.**  ε: comparison beside the far answers, and dependence of the pairs, together; κ: difference of the two pairs;
η: visible change of the product of the comparisons.  The pairs' difference enters only as κ². -/
theorem errors (R : Run (Bool × Bool)) (c c' : Bool → Bool → ℝ) {ε κ η : ℝ}
    (near : ∀ a b b', |R.k a (b, b') - c a b * c' a b'| ≤ ε) (eq : ∀ a b, |c a b - c' a b| ≤ κ)
    (v0 : |R.e (false, false) - R.e (false, true)| ≤ η) (v1 : |R.e (true, true) - R.e (true, false)| ≤ η) :
    ((S c + S c') / 2) ^ 2 ≤ 8 + 4 * κ ^ 2 + 16 * ε + 4 * η := by
  have f1 := abs_le.1 (R.facet (false, false)).1; have f2 := abs_le.1 (R.facet (false, true)).2
  have f3 := abs_le.1 (R.facet (true, true)).1; have f4 := abs_le.1 (R.facet (true, false)).2
  have g0 := abs_le.1 v0; have g1 := abs_le.1 v1
  have n := fun a b b' => abs_le.1 (near a b b')
  have n1 := (n false false false).1; have n2 := (n false false true).1; have n3 := (n false true false).1; have n4 := (n false true true).1
  have n5 := (n true false false).1; have n6 := (n true false true).2; have n7 := (n true true false).2; have n8 := (n true true true).1
  have q := fun a b => abs_le.1 (eq a b)
  have d0 : ((c false false + c false true) - (c' false false + c' false true)) ^ 2 ≤ (2 * κ) ^ 2 :=
    sq_le_sq' (by linarith [(q false false).1, (q false true).1]) (by linarith [(q false false).2, (q false true).2])
  have d1 : ((c true false - c true true) - (c' true false - c' true true)) ^ 2 ≤ (2 * κ) ^ 2 :=
    sq_le_sq' (by linarith [(q true false).1, (q true true).2]) (by linarith [(q true false).2, (q true true).1])
  have bil : (c false false + c false true) * (c' false false + c' false true) + (c true false - c true true) * (c' true false - c' true true) ≤ 4 + 8 * ε + 2 * η := by
    linarith
  unfold S
  nlinarith [sq_nonneg ((c false false + c false true) + (c' false false + c' false true) - (c true false - c true true) - (c' true false - c' true true))]

/-- **Turned second pair, no symmetry assumed.**  The near side holds the near half of pair 1 and the far-type half of pair 2: c'(a,b) = c(b,a). -/
theorem turned (R : Run (Bool × Bool)) (c : Bool → Bool → ℝ) (h1 : ∀ a b, |c a b| ≤ 1)
    (sum : ∀ a b b', R.k a (b, b') = c a b * c b' a) (silent : ∀ f f', R.e f = R.e f') : S c ^ 2 ≤ 8 := by
  have F := fun b b' => R.facet (b, b')
  simp only [sum] at F
  have E := fun f => silent f (false, false)
  simp only [E] at F
  generalize R.e (false, false) = e at F
  have b := fun a b => abs_le.1 (h1 a b)
  have aux : ∀ x y z w : ℝ, |x| ≤ 1 → |y| ≤ 1 → |z| ≤ 1 → |w| ≤ 1 → |x * x + z * y| ≤ 1 + e → |w * w + z * y| ≤ 1 + e → |y * x + w * y| ≤ 1 - e → |z * x + w * z| ≤ 1 - e →
      x + y + z + w ≤ 0 ∨ (x + y + z + w) ^ 2 ≤ 8 := by
    have core : ∀ x y z w : ℝ, |x| ≤ 1 → |y| ≤ 1 → |z| ≤ 1 → |w| ≤ 1 → z ≤ y → |x * x + z * y| ≤ 1 + e → |w * w + z * y| ≤ 1 + e → |y * x + w * y| ≤ 1 - e →
        x + y + z + w ≤ 0 ∨ (x + y + z + w) ^ 2 ≤ 8 := by
      intro x y z w hx hy hz hw zy p q r
      have hx := abs_le.1 hx; have hy := abs_le.1 hy; have hz := abs_le.1 hz; have hw := abs_le.1 hw
      have p := (abs_le.1 p).2; have q := (abs_le.1 q).2; have r := (abs_le.1 r).2
      by_cases m : (y - z) / 2 ≤ x + w
      · right
        nlinarith [mul_nonneg (sub_nonneg.2 zy) (sub_nonneg.2 m), sq_nonneg (x - w)]
      · rcases le_or_gt (x + y + z + w) 0 with h | h
        · exact .inl h
        · right; have : x + y + z + w ≤ 2 := by linarith
          nlinarith
    intro x y z w hx hy hz hw p q r r'
    rcases le_total z y with h | h
    · exact core x y z w hx hy hz hw h p q r
    · have := core x z y w hx hz hy hw h (by rwa [mul_comm y z]) (by rwa [mul_comm y z]) (by convert r' using 2)
      rcases this with t | t
      · left; linarith
      · right; convert t using 2; ring
  have cases' := fun (s : ℝ) (hs : s * s = 1) (ha : ∀ t : ℝ, |s * t| = |t|) => aux (s * c false false) (s * c false true) (s * c true false) (s * -c true true)
    (by rw [ha]; exact h1 _ _) (by rw [ha]; exact h1 _ _) (by rw [ha]; exact h1 _ _) (by rw [ha, abs_neg]; exact h1 _ _)
    (le_of_eq_of_le (congrArg abs (by linear_combination (c false false * c false false + c true false * c false true) * hs)) (F false false).1)
    (le_of_eq_of_le (congrArg abs (by linear_combination (c true true * c true true + c true false * c false true) * hs)) (F true true).1)
    (le_of_eq_of_le (congrArg abs (by linear_combination (c false true * c false false - c true true * c false true) * hs)) (F true false).2)
    (le_of_eq_of_le (congrArg abs (by linear_combination (c true false * c false false - c true true * c true false) * hs)) (F false true).2)
  have P := cases' 1 (by norm_num) (by simp); have N := cases' (-1) (by norm_num) (by simp)
  unfold S
  rcases P with P | P
  · rcases N with N | N
    · have : c false false + c false true + c true false - c true true = 0 := by linarith
      rw [this]; norm_num
    · nlinarith
  · nlinarith

/-- **Independence replaced by number.**  2g equally treated pairs with any dependence.  In the singly asked run the far side asks question 0 on the first g,
question 1 on the other g; D i, E i = near × far on pair i.  Equal treatment: every couple has the same mean q a b b'. -/
theorem many {g : ℕ} (g0 : 0 < g) (Ω : Type) [Fintype Ω] (d : Bool → Ω → ℝ) (dn : ∀ a x, 0 ≤ d a x) (d1 : ∀ a, ∑ x, d a x = 1)
    (D E : Fin g → Ω → ℝ) (D2 : ∀ i x, D i x ^ 2 = 1) (E2 : ∀ i x, E i x ^ 2 = 1) (c q0 q1 m : Bool → ℝ) (c' : Bool → ℝ)
    (mD : ∀ a i, ∑ x, d a x * D i x = c a) (mE : ∀ a i, ∑ x, d a x * E i x = c' a)
    (k0 : ∀ a i j, i ≠ j → ∑ x, d a x * (D i x * D j x) = q0 a) (k1 : ∀ a i j, i ≠ j → ∑ x, d a x * (E i x * E j x) = q1 a)
    (km : ∀ a i j, ∑ x, d a x * (D i x * E j x) = m a)
    (R : Run (Bool × Bool)) (silent : ∀ f f', R.e f = R.e f')
    (s0 : ∀ a, R.k a (false, false) = q0 a) (s1 : ∀ a, R.k a (true, true) = q1 a) (s2 : ∀ a, R.k a (false, true) = m a) (s3 : ∀ a, R.k a (true, false) = m a) :
    (c false + c' false + c true - c' true) ^ 2 ≤ 8 + 16 / g := by
  have G : (0 : ℝ) < g := by exact_mod_cast g0
  have var : ∀ a (t : ℝ), t ^ 2 = 1 → (c a + t * c' a) ^ 2 ≤ q0 a + q1 a + 2 * t * m a + (2 - q0 a - q1 a) / g := by
    intro a t ht
    let V : Ω → ℝ := fun x => ∑ i, D i x + t * ∑ i, E i x
    have mV : ∑ x, d a x * V x = g * (c a + t * c' a) := by
      have h1 : ∑ x, d a x * ∑ i, D i x = g * c a := by simp_rw [mul_sum]; rw [sum_comm]; simp [mD]
      have h2 : ∑ x, d a x * ∑ i, E i x = g * c' a := by simp_rw [mul_sum]; rw [sum_comm]; simp [mE]
      calc _ = ∑ x, d a x * ∑ i, D i x + t * ∑ x, d a x * ∑ i, E i x := by rw [mul_sum, ← sum_add_distrib]; exact sum_congr rfl fun x _ => by simp only [V]; ring
        _ = _ := by rw [h1, h2]; ring
    have pair : ∀ (X Y : Fin g → Ω → ℝ), ∑ x, d a x * ((∑ i, X i x) * ∑ j, Y j x) = ∑ i, ∑ j, ∑ x, d a x * (X i x * Y j x) := fun X Y => by
      simp_rw [sum_mul_sum, mul_sum]; rw [sum_comm]; exact sum_congr rfl fun i _ => sum_comm
    have diag : ∀ (X : Fin g → Ω → ℝ) (q : ℝ), (∀ i x, X i x ^ 2 = 1) → (∀ i j, i ≠ j → ∑ x, d a x * (X i x * X j x) = q) →
        ∑ x, d a x * ((∑ i, X i x) * ∑ j, X j x) = g * (1 - q) + g ^ 2 * q := fun X q h2 h => by
      rw [pair]
      have : ∀ i j, ∑ x, d a x * (X i x * X j x) = (if i = j then 1 - q else 0) + q := fun i j => by
        split_ifs with e
        · subst e; simp_rw [← sq, h2, mul_one]; rw [d1]; ring
        · rw [h i j e]; ring
      simp_rw [this, sum_add_distrib]; simp; ring
    have sV : ∑ x, d a x * V x ^ 2 = g * (1 - q0 a) + g ^ 2 * q0 a + (g * (1 - q1 a) + g ^ 2 * q1 a) + 2 * t * (g ^ 2 * m a) := by
      have hm : ∑ x, d a x * ((∑ i, D i x) * ∑ j, E j x) = g ^ 2 * m a := by rw [pair]; simp [km]; ring
      rw [← diag D _ D2 (k0 a), ← diag E _ E2 (k1 a), ← hm, mul_sum, ← sum_add_distrib, ← sum_add_distrib]
      exact sum_congr rfl fun x _ => by simp only [V]; linear_combination (d a x * (∑ i, E i x) ^ 2) * ht
    have cs : (∑ x, d a x * V x) ^ 2 ≤ ∑ x, d a x * V x ^ 2 := by
      generalize hM : ∑ x, d a x * V x = M
      have : 0 ≤ ∑ x, d a x * (V x - M) ^ 2 := sum_nonneg fun x _ => mul_nonneg (dn a x) (sq_nonneg _)
      have e : ∑ x, d a x * (V x - M) ^ 2 = ∑ x, d a x * V x ^ 2 - 2 * M * ∑ x, d a x * V x + M ^ 2 * ∑ x, d a x := by
        rw [mul_sum, mul_sum, ← sum_sub_distrib, ← sum_add_distrib]; exact sum_congr rfl fun x _ => by ring
      rw [e, hM, d1] at this; linarith
    rw [mV, sV] at cs
    have : (c a + t * c' a) ^ 2 * g ^ 2 ≤ (q0 a + q1 a + 2 * t * m a + (2 - q0 a - q1 a) / g) * g ^ 2 := by
      have e : (q0 a + q1 a + 2 * t * m a + (2 - q0 a - q1 a) / g) * g ^ 2 = (q0 a + q1 a + 2 * t * m a) * g ^ 2 + (2 - q0 a - q1 a) * g := by field_simp
      rw [e]; nlinarith
    exact le_of_mul_le_mul_right this (by positivity)
  have v0 := var false 1 (by norm_num); have v1 := var true (-1) (by norm_num)
  have f1 := abs_le.1 (R.facet (false, false)).1; have f2 := abs_le.1 (R.facet (false, true)).2
  have f3 := abs_le.1 (R.facet (true, true)).1
  have f5 := abs_le.1 (R.facet (false, false)).2; have f6 := abs_le.1 (R.facet (true, true)).2
  rw [silent (false, true) (false, false)] at f2; rw [silent (true, true) (false, false)] at f3 f6
  simp only [s0, s1, s2] at f1 f2 f3 f5 f6
  have t : (2 - q0 false - q1 false) / g + (2 - q0 true - q1 true) / g ≤ 8 / g := by
    rw [← add_div]; refine div_le_div_of_nonneg_right ?_ G.le; linarith
  have : (16 : ℝ) / g = 2 * (8 / g) := by ring
  rw [this]
  nlinarith [sq_nonneg (c false + c' false - (c true - c' true))]

/-- **Swapping is forced.**  Pair 1 agrees perfectly on both questions.  After the near side reads the two comparisons, the far partners, which never met,
show pair 2's whole Bell value, if runs are sorted by the near record: some record o of positive chance has sorted value at least S'. -/
theorem swap (R : Run (Bool × Bool)) (c c' : Bool → Bool → ℝ) (one0 : c false false = 1) (one1 : c true true = 1)
    (sum : ∀ a b b', R.k a (b, b') = c a b * c' a b') (p : R.O → ℝ) (silent : ∀ f o, R.J f o false + R.J f o true = p o) :
    ∃ o, 0 < p o ∧ S c' * p o ≤ sg (R.u false o) * ((R.J (false, false) o false - R.J (false, false) o true) + (R.J (false, true) o false - R.J (false, true) o true))
      + sg (R.u true o) * ((R.J (true, false) o false - R.J (true, false) o true) - (R.J (true, true) o false - R.J (true, true) o true)) := by
  let _ := R.fin
  have p1 : ∑ o, p o = 1 := by have := R.one (false, false); simp_rw [silent] at this; exact this
  by_contra h; push Not at h
  have p0 : ∀ o, 0 ≤ p o := fun o => by rw [← silent (false, false) o]; exact add_nonneg (R.nn ..) (R.nn ..)
  obtain ⟨o₀, h₀⟩ : ∃ o, 0 < p o := by
    by_contra k; push Not at k
    have z : ∑ o, p o = 0 := sum_eq_zero fun o _ => le_antisymm (k o) (p0 o)
    linarith
  have lt : ∑ o, (sg (R.u false o) * ((R.J (false, false) o false - R.J (false, false) o true) + (R.J (false, true) o false - R.J (false, true) o true))
      + sg (R.u true o) * ((R.J (true, false) o false - R.J (true, false) o true) - (R.J (true, true) o false - R.J (true, true) o true))) < ∑ o, S c' * p o := sum_lt_sum (s := univ) (fun o _ => by
    rcases (p0 o).eq_or_lt with z | z
    · have a := fun f => silent f o; have n := fun f w => R.nn f o w
      have z1 : ∀ f w, R.J f o w = 0 := fun f w => by
        have := a f; have := n f false; have := n f true; cases w <;> linarith
      simp only [z1, ← z]; simp
    · exact (h o z).le) ⟨o₀, mem_univ _, h o₀ h₀⟩
  rw [← mul_sum, p1, mul_one] at lt
  have s0 := sum false false false; have s1 := sum false false true; have s2 := sum true true false; have s3 := sum true true true
  rw [one0] at s0 s1; rw [one1] at s2 s3
  simp only [Run.k] at s0 s1 s2 s3
  simp only [mul_add, mul_sub, sum_add_distrib, sum_sub_distrib] at lt s0 s1 s2 s3
  unfold S at lt; linarith

/-- **From local averages to the far answers.**  Preparations are vectors; choosing one by a coin mixes them, so F (mean of the comparison) is linear in each
carrier's preparation.  If the sum rule holds for independently prepared carriers from a set L, it holds for everything in the span of L;
so beside the far answers, if the carrier's states sorted by the far answer lie in that span. -/
theorem steered {V : Type} [AddCommGroup V] [Module ℝ V] (F : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (a : V →ₗ[ℝ] ℝ) (L : Set V)
    (h : ∀ x ∈ L, ∀ y ∈ L, F x y = a x * a y) : ∀ x ∈ Submodule.span ℝ L, ∀ y ∈ Submodule.span ℝ L, F x y = a x * a y := by
  intro x hx y hy
  have h1 : ∀ x ∈ L, F x y = a x * a y := fun x hx => by
    induction hy using Submodule.span_induction with
    | mem y hy => exact h x hx y hy
    | zero => simp
    | add y z _ _ p q => rw [map_add, map_add, p, q]; ring
    | smul r y _ p => rw [map_smul, map_smul, p]; simp only [smul_eq_mul]; ring
  induction hx using Submodule.span_induction with
  | mem x hx => exact h1 x hx
  | zero => simp
  | add x z _ _ p q => rw [map_add, map_add, LinearMap.add_apply, p, q]; ring
  | smul r x _ p => rw [map_smul, map_smul, LinearMap.smul_apply, p]; simp only [smul_eq_mul]; ring

/-! A property no single question sees.  State (x, z, h, l): x, z = means of the answers to X, Z; h, l = marks. -/
abbrev St := ℝ × ℝ × ℝ × ℝ
/-- what can be prepared near: any x, z with |x| + |z| ≤ 1, no marks -/
def Loc (ω : St) : Prop := |ω.1| + |ω.2.1| ≤ 1 ∧ ω.2.2 = (0, 0)
/-- state of a near half whose partner was asked b and answered v -/
def far (b v : Bool) : St := (sg v, sg b * sg v, sg v, sg b * sg v)
/-- chance of the two comparisons (u0, u1) -/
noncomputable def jl (ω ω' : St) (u0 u1 : Bool) : ℝ :=
  (1 + sg u0 * (ω.1 * ω'.1 - ω.2.2.1 * ω'.2.2.1 / 2) + sg u1 * (ω.2.1 * ω'.2.1 - ω.2.2.2 * ω'.2.2.2 / 2)) / 4
/-- **Local agreement isn't enough, up to S = 4.**  All chances are non-negative; the sum rule holds for all independent near preparations;
each far question leaves the same average state (marks included), so nothing is visible; and S = 4. -/
theorem marks : (∀ ω ω' : St, (Loc ω ∨ ∃ b v, ω = far b v) → (Loc ω' ∨ ∃ b v, ω' = far b v) → ∀ u0 u1, 0 ≤ jl ω ω' u0 u1) ∧
    (∀ ω ω', Loc ω → Loc ω' → ∑ u0, ∑ u1, sg u0 * jl ω ω' u0 u1 = ω.1 * ω'.1 ∧ ∑ u0, ∑ u1, sg u1 * jl ω ω' u0 u1 = ω.2.1 * ω'.2.1) ∧
    (∀ b, far b false + far b true = 0) ∧
    S (fun a b => ∑ v, 1/2 * (sg v * (if a then (far b v).2.1 else (far b v).1))) = 4 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · have bd : ∀ x y : ℝ, |x| ≤ 1 → |x * y| ≤ |y| := fun x y h => by rw [abs_mul]; exact mul_le_of_le_one_left (abs_nonneg _) h
    have fin : ∀ p q : ℝ, |p| + |q| ≤ 1 → ∀ u0 u1, 0 ≤ (1 + sg u0 * p + sg u1 * q) / 4 := fun p q h u0 u1 => by
      have := le_abs_self p; have := neg_abs_le p; have := le_abs_self q; have := neg_abs_le q
      cases u0 <;> cases u1 <;> simp <;> linarith
    have sq1 : ∀ v : Bool, |sg v| = 1 := fun v => by cases v <;> simp
    rintro ⟨x, z, h, l⟩ ⟨x', z', h', l'⟩ A B
    refine fin _ _ ?_
    rcases A with ⟨A, A'⟩ | ⟨b, v, A⟩ <;> rcases B with ⟨B, B'⟩ | ⟨b', v', B⟩
    · simp only [Prod.mk.injEq] at A' B'; obtain ⟨rfl, rfl⟩ := A'; simp only [zero_mul, zero_div, sub_zero] at *
      have := bd x x' (by linarith [abs_nonneg z]); have := bd z z' (by linarith [abs_nonneg x]); linarith
    · simp only [Prod.mk.injEq] at A'; obtain ⟨rfl, rfl⟩ := A'; simp only [far, Prod.mk.injEq] at B; obtain ⟨rfl, rfl, -, -⟩ := B
      simp only [zero_mul, zero_div, sub_zero, abs_mul, sq1, mul_one] at *; exact A
    · simp only [Prod.mk.injEq] at B'; obtain ⟨rfl, rfl⟩ := B'; simp only [far, Prod.mk.injEq] at A; obtain ⟨rfl, rfl, -, -⟩ := A
      simp only [mul_zero, zero_div, sub_zero, abs_mul, sq1, one_mul] at *; exact B
    · simp only [far, Prod.mk.injEq] at A B; obtain ⟨rfl, rfl, rfl, rfl⟩ := A; obtain ⟨rfl, rfl, rfl, rfl⟩ := B
      cases b <;> cases v <;> cases b' <;> cases v' <;> norm_num [abs_of_nonneg, abs_of_nonpos]
  · rintro ⟨x, z, h, l⟩ ⟨x', z', h', l'⟩ ⟨-, A⟩ ⟨-, B⟩
    simp only [Prod.mk.injEq] at A; obtain ⟨rfl, rfl⟩ := A
    constructor <;> simp [jl] <;> ring
  · intro b; ext <;> simp [far]
  · simp [S, far]; norm_num
end Robust
open Robust
#print axioms errors
#print axioms turned
#print axioms many
#print axioms swap
#print axioms steered
#print axioms marks
