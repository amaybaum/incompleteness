import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
/-! Two linked pairs (near 1, far 2) and (near 3, far 4).  Questions: false, true.  Answers: Bool, counted +1 (false) and -1 (true).
Everything is a finite distribution; the hypotheses are equalities of laws.  Independent check of `QX.copies_bound`. -/
open Finset
namespace TwoCopies
def sg (b : Bool) : ℝ := if b then -1 else 1
@[simp] theorem sgt : sg true = -1 := rfl
@[simp] theorem sgf : sg false = 1 := rfl
theorem sg_xor (a b : Bool) : sg (a ^^ b) = sg a * sg b := by cases a <;> cases b <;> simp
structure Dist (A : Type) [Fintype A] where
  p : A → ℝ
  nn : ∀ x, 0 ≤ p x
  one : ∑ x, p x = 1
section
variable {A C : Type} [Fintype A] [Fintype C] [DecidableEq C]
def Dist.mean (d : Dist A) (g : A → ℝ) : ℝ := ∑ x, d.p x * g x
/-- law of the reading f -/
def Dist.law (d : Dist A) (f : A → C) (y : C) : ℝ := ∑ x, if f x = y then d.p x else 0
theorem Dist.mean_law (d : Dist A) (f : A → C) (g : C → ℝ) : d.mean (fun x => g (f x)) = ∑ y, d.law f y * g y := by
  unfold Dist.mean Dist.law
  simp_rw [Finset.sum_mul]; rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun x _ => ?_
  simp [ite_mul]
theorem Dist.mean_eq {A' : Type} [Fintype A'] (d : Dist A) (d' : Dist A') (f : A → C) (f' : A' → C) (h : ∀ y, d.law f y = d'.law f' y) (g : C → ℝ) :
    d.mean (fun x => g (f x)) = d'.mean (fun x => g (f' x)) := by rw [d.mean_law, d'.mean_law]; simp_rw [h]
theorem Dist.mono (d : Dist A) {g h : A → ℝ} (k : ∀ x, g x ≤ h x) : d.mean g ≤ d.mean h :=
  Finset.sum_le_sum fun x _ => mul_le_mul_of_nonneg_left (k x) (d.nn x)
theorem Dist.lin (d : Dist A) (s t u : ℝ) (g h k : A → ℝ) (m : ∀ x, s * g x + t * h x ≤ 1 + u * k x) :
    s * d.mean g + t * d.mean h ≤ 1 + u * d.mean k := by
  have := d.mono m
  have o := d.one
  have e1 : d.mean (fun x => s * g x + t * h x) = s * d.mean g + t * d.mean h := by
    unfold Dist.mean; rw [Finset.mul_sum, Finset.mul_sum, ← sum_add_distrib]; exact sum_congr rfl fun _ _ => by ring
  have e2 : d.mean (fun x => 1 + u * k x) = 1 + u * d.mean k := by
    unfold Dist.mean; rw [Finset.mul_sum]; conv_rhs => rw [← o]
    rw [← sum_add_distrib]; exact sum_congr rfl fun _ _ => by ring
  rwa [e1, e2] at this
end

/-- The experiments.  `P a b`: pair 1, near asks a, far asks b: (near answer, far answer).  `P'`: pair 2.
`N a b b'`: near asks a SINGLY on both carriers, far asks b on pair 1 and b' on pair 2: ((near, far), (near', far')).
`J b b'`: near asks both comparisons together, far the same as before: (answer to X1X3, answer to Z1Z3, far, far'). -/
structure Exps where
  P : Bool → Bool → Dist (Bool × Bool)
  P' : Bool → Bool → Dist (Bool × Bool)
  N : Bool → Bool → Bool → Dist ((Bool × Bool) × (Bool × Bool))
  J : Bool → Bool → Dist (Bool × Bool × Bool × Bool)
namespace Exps
variable (W : Exps)
/-- the two pairs side by side show each pair's own statistics -/
def Marg : Prop := ∀ a b b' y, (W.N a b b').law Prod.fst y = (W.P a b).p y ∧ (W.N a b b').law Prod.snd y = (W.P' a b').p y
/-- independent pairs -/
def Indep : Prop := ∀ a b b' y y', (W.N a b b').p (y, y') = (W.P a b).p y * (W.P' a b').p y'
/-- each comparison, asked in the joint question, has beside the far answers the law of "sum of the two single answers" of the run where they are asked singly -/
def Sum : Prop := ∀ b b' y, (W.J b b').law (fun x => (x.1, x.2.2)) y = (W.N false b b').law (fun x => (x.1.1 ^^ x.2.1, x.1.2, x.2.2)) y ∧
  (W.J b b').law (fun x => (x.2.1, x.2.2)) y = (W.N true b b').law (fun x => (x.1.1 ^^ x.2.1, x.1.2, x.2.2)) y
/-- no message: the near law of the joint question doesn't change when the far question on pair 1 changes (pair 2's far question fixed) -/
def Silent : Prop := ∀ b b₁ b' y, (W.J b b').law (fun x => (x.1, x.2.1)) y = (W.J b₁ b').law (fun x => (x.1, x.2.1)) y
def c (a b : Bool) : ℝ := (W.P a b).mean fun x => sg x.1 * sg x.2
def c' (a b : Bool) : ℝ := (W.P' a b).mean fun x => sg x.1 * sg x.2
def S : ℝ := W.c false false + W.c false true + W.c true false - W.c true true
def S' : ℝ := W.c' false false + W.c' false true + W.c' true false - W.c' true true
/-- means of (comparison)·(far)·(far') and of the product of the two comparisons -/
def k (a b b' : Bool) : ℝ := (W.J b b').mean fun x => sg (if a then x.2.1 else x.1) * (sg x.2.2.1 * sg x.2.2.2)
def e (b b' : Bool) : ℝ := (W.J b b').mean fun x => sg x.1 * sg x.2.1

theorem split (b b' : Bool) : W.k false b b' + W.k true b b' ≤ 1 + W.e b b' ∧ W.k false b b' - W.k true b b' ≤ 1 - W.e b b' := by
  have o := (W.J b b').one
  constructor
  · have := (W.J b b').mono (g := fun x => sg x.1 * (sg x.2.2.1 * sg x.2.2.2) + sg x.2.1 * (sg x.2.2.1 * sg x.2.2.2)) (h := fun x => 1 + sg x.1 * sg x.2.1)
      (by rintro ⟨x, y, z, w⟩; cases x <;> cases y <;> cases z <;> cases w <;> simp <;> norm_num)
    unfold Dist.mean at this; simp only [mul_add, sum_add_distrib, mul_one, o] at this; exact this
  · have := (W.J b b').mono (g := fun x => sg x.1 * (sg x.2.2.1 * sg x.2.2.2) - sg x.2.1 * (sg x.2.2.1 * sg x.2.2.2)) (h := fun x => 1 - sg x.1 * sg x.2.1)
      (by rintro ⟨x, y, z, w⟩; cases x <;> cases y <;> cases z <;> cases w <;> simp <;> norm_num)
    unfold Dist.mean at this; simp only [mul_sub, sum_sub_distrib, mul_one, o] at this; exact this

/-- **Core.**  Only the two changes of the far question on pair 1 are used; η = visible change, zero if silent. -/
theorem core {η : ℝ} (h0 : |W.e false false - W.e true false| ≤ η) (h1 : |W.e false true - W.e true true| ≤ η) :
    (W.k false false false + W.k false false true + W.k false true false + W.k false true true) +
    (W.k true false false - W.k true false true - W.k true true false + W.k true true true) ≤ 4 + 2 * η := by
  have a := (W.split false false).1; have b := (W.split true true).1
  have c := (W.split false true).2; have d := (W.split true false).2
  have := (abs_le.1 h0).1; have := (abs_le.1 h1).2; have := (abs_le.1 h1).1; have := (abs_le.1 h0).2
  linarith
variable {W}
theorem still (h : W.Silent) (b b₁ b' : Bool) : W.e b b' = W.e b₁ b' :=
  Dist.mean_eq (W.J b b') (W.J b₁ b') (fun x => (x.1, x.2.1)) (fun x => (x.1, x.2.1)) (h b b₁ b') (fun y => sg y.1 * sg y.2)
/-- what the near comparison is worth beside the far answers, in terms of the singly asked run -/
theorem k_eq (h : W.Sum) (a b b' : Bool) : W.k a b b' = (W.N a b b').mean fun x => (sg x.1.1 * sg x.1.2) * (sg x.2.1 * sg x.2.2) := by
  have r : ∀ a, ((W.N a b b').mean fun x => sg (x.1.1 ^^ x.2.1) * (sg x.1.2 * sg x.2.2)) = (W.N a b b').mean fun x => (sg x.1.1 * sg x.1.2) * (sg x.2.1 * sg x.2.2) := fun a => by
    congr 1; funext x; rw [sg_xor]; ring
  cases a
  · exact (Dist.mean_eq _ _ _ _ (fun y => (h b b' y).1) (fun y => sg y.1 * (sg y.2.1 * sg y.2.2))).trans (r false)
  · exact (Dist.mean_eq _ _ _ _ (fun y => (h b b' y).2) (fun y => sg y.1 * (sg y.2.1 * sg y.2.2))).trans (r true)
theorem k_indep (i : W.Indep) (h : W.Sum) (a b b' : Bool) : W.k a b b' = W.c a b * W.c' a b' := by
  rw [k_eq h]; unfold c c' Dist.mean
  rw [Finset.sum_mul_sum, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun y' _ => ?_
  rw [i]; ring

/-- **Two different independent pairs.** -/
theorem bilinear (i : W.Indep) (h : W.Sum) (s : W.Silent) :
    (W.c false false + W.c false true) * (W.c' false false + W.c' false true) + (W.c true false - W.c true true) * (W.c' true false - W.c' true true) ≤ 4 := by
  have := W.core (η := 0) (by rw [still s false true]; simp) (by rw [still s false true]; simp)
  simp only [k_indep i h] at this; linarith
/-- **Equal independent pairs: the quadratic form, and S² ≤ 8.** -/
theorem quadratic (i : W.Indep) (h : W.Sum) (s : W.Silent) (eq : W.P' = W.P) :
    (W.c false false + W.c false true) ^ 2 + (W.c true false - W.c true true) ^ 2 ≤ 4 ∧ W.S ^ 2 ≤ 8 := by
  have b := bilinear i h s
  have cc : W.c' = W.c := by unfold c c'; rw [eq]
  rw [cc] at b
  refine ⟨by nlinarith, ?_⟩
  unfold S; nlinarith [sq_nonneg (W.c false false + W.c false true - (W.c true false - W.c true true))]
/-- **Any dependence between the pairs:** the two Bell values add up to at most 6. -/
theorem dependent (m : W.Marg) (h : W.Sum) (s : W.Silent) : W.S + W.S' ≤ 6 := by
  have co := W.core (η := 0) (by rw [still s false true]; simp) (by rw [still s false true]; simp)
  have m1 : ∀ a b b', W.c a b = (W.N a b b').mean fun x => sg x.1.1 * sg x.1.2 := fun a b b' => by
    have := (W.N a b b').mean_law Prod.fst (fun y => sg y.1 * sg y.2)
    rw [this]; simp_rw [(m a b b' _).1]; rfl
  have m2 : ∀ a b b', W.c' a b' = (W.N a b b').mean fun x => sg x.2.1 * sg x.2.2 := fun a b b' => by
    have := (W.N a b b').mean_law Prod.snd (fun y => sg y.1 * sg y.2)
    rw [this]; simp_rw [(m a b b' _).2]; rfl
  have lo : ∀ a b b' (t t' : Bool), sg t * W.c a b + sg t' * W.c' a b' - 1 ≤ sg t * sg t' * W.k a b b' := by
    intro a b b' t t'
    rw [k_eq h, m1 a b b', m2 a b b']
    have := (W.N a b b').lin (sg t) (sg t') (sg t * sg t') (fun x => sg x.1.1 * sg x.1.2) (fun x => sg x.2.1 * sg x.2.2)
      (fun x => (sg x.1.1 * sg x.1.2) * (sg x.2.1 * sg x.2.2))
      (by rintro ⟨⟨x, y⟩, z, w⟩; cases t <;> cases t' <;> cases x <;> cases y <;> cases z <;> cases w <;> simp <;> norm_num)
    linarith
  have a1 := lo false false false false false; have a2 := lo false false true false false
  have a3 := lo false true false false false; have a4 := lo false true true false false
  have b1 := lo true false false false false; have b2 := lo true false true false true
  have b3 := lo true true false true false; have b4 := lo true true true true true
  simp only [sgt, sgf] at a1 a2 a3 a4 b1 b2 b3 b4
  unfold S S'; linarith
/-- **With errors.**  ε: the comparison's mean beside the far answers misses the product by at most ε.  η: visible change.  Equal pairs. -/
theorem with_errors {ε η : ℝ} (near : ∀ a b b', |W.k a b b' - W.c a b * W.c a b'| ≤ ε)
    (vis : ∀ b', |W.e false b' - W.e true b'| ≤ η) : W.S ^ 2 ≤ 8 + 16 * ε + 4 * η := by
  have co := W.core (vis false) (vis true)
  have n := fun a b b' => abs_le.1 (near a b b')
  have := (n false false false).1; have := (n false false true).1; have := (n false true false).1; have := (n false true true).1
  have := (n true false false).1; have := (n true false true).2; have := (n true true false).2; have := (n true true true).1
  unfold S; nlinarith [sq_nonneg (W.c false false + W.c false true - (W.c true false - W.c true true))]
end Exps

/-! ### Would-be answers -/
/-- `w b`: law of (answer to X, answer to Z, far answer) of one pair when the far side asks b; both near answers exist, and may depend on b. -/
def cw (w : Bool → Dist (Bool × Bool × Bool)) (a b : Bool) : ℝ := (w b).mean fun x => sg (if a then x.2.1 else x.1) * sg x.2.2
def gw (w : Bool → Dist (Bool × Bool × Bool)) (b : Bool) : ℝ := (w b).mean fun x => sg x.1 * sg x.2.1
def Sw (w : Bool → Dist (Bool × Bool × Bool)) : ℝ := cw w false false + cw w false true + cw w true false - cw w true true
theorem pair_bound (w : Bool → Dist (Bool × Bool × Bool)) (h : gw w false = gw w true) : Sw w ≤ 2 := by
  have a : ∀ b, cw w false b + cw w true b ≤ 1 + gw w b ∧ cw w false b - cw w true b ≤ 1 - gw w b := fun b => by
    have o := (w b).one
    constructor
    · have := (w b).mono (g := fun x => sg x.1 * sg x.2.2 + sg x.2.1 * sg x.2.2) (h := fun x => 1 + sg x.1 * sg x.2.1)
        (by rintro ⟨x, y, z⟩; cases x <;> cases y <;> cases z <;> simp <;> norm_num)
      unfold Dist.mean at this; simp only [mul_add, sum_add_distrib, mul_one, o] at this; exact this
    · have := (w b).mono (g := fun x => sg x.1 * sg x.2.2 - sg x.2.1 * sg x.2.2) (h := fun x => 1 - sg x.1 * sg x.2.1)
        (by rintro ⟨x, y, z⟩; cases x <;> cases y <;> cases z <;> simp <;> norm_num)
      unfold Dist.mean at this; simp only [mul_sub, sum_sub_distrib, mul_one, o] at this; exact this
  have := (a false).1; have := (a true).2; unfold Sw; linarith
/-- **Contrast.**  Independent pairs whose near answers exist.  The product of the two comparisons has mean g b · g' b'.
If it doesn't change with the far question on either pair, one of the two Bell values is at most 2; for equal pairs, S ≤ 2. -/
theorem existing (w w' : Bool → Dist (Bool × Bool × Bool)) (s1 : ∀ b', gw w false * gw w' b' = gw w true * gw w' b')
    : Sw w ≤ 2 ∨ Sw w' ≤ 2 := by
  by_cases h : gw w false = gw w true
  · exact .inl (pair_bound w h)
  · refine .inr (pair_bound w' ?_)
    have z : ∀ b', gw w' b' = 0 := fun b' => by
      have := s1 b'; have : (gw w false - gw w true) * gw w' b' = 0 := by linarith
      exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 h)
    rw [z, z]
theorem existing_equal (w : Bool → Dist (Bool × Bool × Bool)) (s1 : ∀ b', gw w false * gw w b' = gw w true * gw w b') : Sw w ≤ 2 :=
  (existing w w s1).elim id id

/-! ### Each premise is used: explicit worlds with fair answers -/
/-- pair means c, c'; singly asked run with mean k of the product of the two pair products; joint run with means l and e -/
noncomputable def mk (c c' : Bool → Bool → ℝ) (k l : Bool → Bool → Bool → ℝ) (e : Bool → Bool → ℝ)
    (hc : ∀ a b, |c a b| ≤ 1) (hc' : ∀ a b, |c' a b| ≤ 1)
    (hN : ∀ a b b' s s', 0 ≤ 1 + sg s * c a b + sg s' * c' a b' + sg s * sg s' * k a b b')
    (hJ : ∀ b b' s s', 0 ≤ 1 + sg s * l false b b' + sg s' * l true b b' + sg s * sg s' * e b b') : Exps where
  P a b := ⟨fun x => (1 + sg (x.1 ^^ x.2) * c a b) / 4, fun ⟨x, y⟩ => by
    have := abs_le.1 (hc a b); cases x <;> cases y <;> simp <;> linarith, by simp [Fintype.sum_prod_type]; ring⟩
  P' a b := ⟨fun x => (1 + sg (x.1 ^^ x.2) * c' a b) / 4, fun ⟨x, y⟩ => by
    have := abs_le.1 (hc' a b); cases x <;> cases y <;> simp <;> linarith, by simp [Fintype.sum_prod_type]; ring⟩
  N a b b' := ⟨fun x => (1 + sg (x.1.1 ^^ x.1.2) * c a b + sg (x.2.1 ^^ x.2.2) * c' a b' + sg (x.1.1 ^^ x.1.2) * sg (x.2.1 ^^ x.2.2) * k a b b') / 16,
    fun _ => div_nonneg (hN ..) (by norm_num), by simp [Fintype.sum_prod_type]; ring⟩
  J b b' := ⟨fun x => (1 + sg (x.1 ^^ x.2.2.1 ^^ x.2.2.2) * l false b b' + sg (x.2.1 ^^ x.2.2.1 ^^ x.2.2.2) * l true b b' +
      sg (x.1 ^^ x.2.2.1 ^^ x.2.2.2) * sg (x.2.1 ^^ x.2.2.1 ^^ x.2.2.2) * e b b') / 16,
    fun _ => div_nonneg (hJ ..) (by norm_num), by simp [Fintype.sum_prod_type]; ring⟩
section
variable {c c' : Bool → Bool → ℝ} {k l : Bool → Bool → Bool → ℝ} {e : Bool → Bool → ℝ} {hc hc' hN hJ}
local notation "M" => mk c c' k l e hc hc' hN hJ
theorem mk_marg : (M).Marg := by
  rintro a b b' ⟨y, z⟩; constructor <;> cases y <;> cases z <;> simp [mk, Dist.law, Fintype.sum_prod_type] <;> ring
theorem mk_indep (h : ∀ a b b', k a b b' = c a b * c' a b') : (M).Indep := by
  rintro a b b' ⟨y, z⟩ ⟨y', z'⟩; simp only [mk, h]; ring
theorem mk_sum (h : ∀ a b b', l a b b' = k a b b') : (M).Sum := by
  rintro b b' ⟨y, z, z'⟩; constructor <;> cases y <;> cases z <;> cases z' <;> simp [mk, Dist.law, Fintype.sum_prod_type, h] <;> ring
theorem mk_silent (h : ∀ b b₁ b', e b b' = e b₁ b') : (M).Silent := by
  rintro b b₁ b' ⟨y, z⟩; cases y <;> cases z <;> simp [mk, Dist.law, Fintype.sum_prod_type, h b b₁ b'] <;> ring
theorem mk_c (a b) : (M).c a b = c a b := by simp [mk, Exps.c, Dist.mean, Fintype.sum_prod_type]; ring
theorem mk_c' (a b) : (M).c' a b = c' a b := by simp [mk, Exps.c', Dist.mean, Fintype.sum_prod_type]; ring
theorem mk_k (a b b') : (M).k a b b' = l a b b' := by cases a <;> simp [mk, Exps.k, Dist.mean, Fintype.sum_prod_type] <;> ring
end
/-- same size t everywhere, minus sign at (Z, b') -/
def box (t : ℝ) (a b : Bool) : ℝ := if a && b then -t else t

/-- **Tight, and every error size too:** for 0 ≤ ε ≤ 1/2 equal independent silent pairs whose comparison is off by exactly ε reach S² = 8 + 16 ε.
ε = 0: all premises hold and S² = 8.  ε = 1/2: S = 4, so errors of 1/2 leave no bound. -/
theorem reached_with_error (ε : ℝ) (h0 : 0 ≤ ε) (h1 : ε ≤ 1/2) : ∃ W : Exps, W.Indep ∧ W.Silent ∧ W.P' = W.P ∧ W.Marg ∧
    (∀ a b b', |W.k a b b' - W.c a b * W.c a b'| ≤ ε) ∧ (ε = 0 → W.Sum) ∧ W.S ^ 2 = 8 + 16 * ε := by
  have q : Real.sqrt (1/2 + ε) * Real.sqrt (1/2 + ε) = 1/2 + ε := Real.mul_self_sqrt (by linarith)
  have p0 := Real.sqrt_nonneg (1/2 + ε)
  have p1 : Real.sqrt (1/2 + ε) ≤ 1 := Real.sqrt_le_one.2 (by linarith)
  generalize Real.sqrt (1/2 + ε) = t at *
  have hc : ∀ a b, |box t a b| ≤ 1 := fun a b => by rw [abs_le]; cases a <;> cases b <;> simp [box] <;> constructor <;> linarith
  let W := mk (box t) (box t) (fun a b b' => box t a b * box t a b') (fun a b b' => if a && (b ^^ b') then -(1/2) else 1/2) (fun _ _ => 0) hc hc
    (by intro a b b' s s'; have := abs_le.1 (hc a b); have := abs_le.1 (hc a b')
        have : 0 ≤ (1 + sg s * box t a b) * (1 + sg s' * box t a b') := mul_nonneg (by cases s <;> simp <;> linarith) (by cases s' <;> simp <;> linarith)
        linarith)
    (by intro b b' s s'; cases b <;> cases b' <;> cases s <;> cases s' <;> norm_num)
  refine ⟨W, mk_indep fun _ _ _ => rfl, mk_silent fun _ _ _ => rfl, rfl, mk_marg, fun a b b' => ?_, fun z => mk_sum fun a b b' => ?_, ?_⟩
  · rw [mk_k, mk_c, mk_c]; cases a <;> cases b <;> cases b' <;> simp [box] <;> rw [abs_le] <;> constructor <;> nlinarith
  · cases a <;> cases b <;> cases b' <;> simp [box] <;> nlinarith
  · simp only [Exps.S, W, mk_c, box]; simp; nlinarith
/-- **Without silence:** S = 4 with everything else. -/
theorem without_silence : ∃ W : Exps, W.Indep ∧ W.Sum ∧ W.P' = W.P ∧ W.S = 4 := by
  let s : Bool → Bool → ℝ := fun b b' => if b ^^ b' then -1 else 1
  refine ⟨mk (box 1) (box 1) (fun a b b' => box 1 a b * box 1 a b') (fun a b b' => box 1 a b * box 1 a b') s
    (by intro a b; cases a <;> cases b <;> simp [box]) (by intro a b; cases a <;> cases b <;> simp [box])
    (by intro a b b' s s'; cases a <;> cases b <;> cases b' <;> cases s <;> cases s' <;> norm_num [box])
    (by intro b b' s' s''; cases b <;> cases b' <;> cases s' <;> cases s'' <;> norm_num [box, s]), mk_indep fun _ _ _ => rfl, mk_sum fun _ _ _ => rfl, rfl, ?_⟩
  simp only [Exps.S, mk_c, box]; norm_num
/-- **Different pairs:** independent, silent, right sums, and both Bell values 3. -/
theorem different_pairs : ∃ W : Exps, W.Indep ∧ W.Sum ∧ W.Silent ∧ W.S = 3 ∧ W.S' = 3 := by
  let c : Bool → Bool → ℝ := fun a b => if a then (if b then -(1/2) else 1/2) else 1
  let c' : Bool → Bool → ℝ := fun a b => if a then (if b then -1 else 1) else 1/2
  refine ⟨mk c c' (fun a b b' => c a b * c' a b') (fun a b b' => c a b * c' a b') (fun _ _ => 0)
    (by intro a b; cases a <;> cases b <;> norm_num [c, abs_le]) (by intro a b; cases a <;> cases b <;> norm_num [c', abs_le])
    (by intro a b b' s s'; cases a <;> cases b <;> cases b' <;> cases s <;> cases s' <;> norm_num [c, c'])
    (by intro b b' s' s''; cases b <;> cases b' <;> cases s' <;> cases s'' <;> norm_num [c, c']), mk_indep fun _ _ _ => rfl, mk_sum fun _ _ _ => rfl, mk_silent fun _ _ _ => rfl, ?_, ?_⟩
  · simp only [Exps.S, mk_c, c]; norm_num
  · simp only [Exps.S', mk_c', c']; norm_num
/-- **Dependent equal pairs:** silent, right sums, S = 3 each; so `dependent` is tight. -/
theorem dependent_pairs : ∃ W : Exps, W.Marg ∧ W.Sum ∧ W.Silent ∧ W.P' = W.P ∧ W.S = 3 := by
  let k : Bool → Bool → Bool → ℝ := fun a b b' => if a && (b ^^ b') then -(1/2) else 1/2
  refine ⟨mk (box (3/4)) (box (3/4)) k k (fun _ _ => 0)
    (by intro a b; cases a <;> cases b <;> norm_num [box, abs_le]) (by intro a b; cases a <;> cases b <;> norm_num [box, abs_le])
    (by intro a b b' s s'; cases a <;> cases b <;> cases b' <;> cases s <;> cases s' <;> norm_num [box, k])
    (by intro b b' s' s''; cases b <;> cases b' <;> cases s' <;> cases s'' <;> norm_num [k]), mk_marg, mk_sum fun _ _ _ => rfl, mk_silent fun _ _ _ => rfl, rfl, ?_⟩
  simp only [Exps.S, mk_c, box]; norm_num
/-- Would-be answers: the bound 2 is reached (all answers +1). -/
theorem two_reached : ∃ w : Bool → Dist (Bool × Bool × Bool), (∀ b', gw w false * gw w b' = gw w true * gw w b') ∧ Sw w = 2 :=
  ⟨fun _ => ⟨fun x => if x = (false, false, false) then 1 else 0, fun x => by split <;> norm_num, by simp⟩, fun _ => rfl, by
    simp [Sw, cw, Dist.mean]; norm_num⟩
end TwoCopies
open TwoCopies
#print axioms Exps.bilinear
#print axioms Exps.quadratic
#print axioms Exps.dependent
#print axioms Exps.with_errors
#print axioms existing
#print axioms existing_equal
#print axioms reached_with_error
#print axioms without_silence
#print axioms different_pairs
#print axioms dependent_pairs
#print axioms two_reached
