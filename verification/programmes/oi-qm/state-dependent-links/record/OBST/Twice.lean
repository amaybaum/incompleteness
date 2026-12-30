import Mathlib.Algebra.CharP.Lemmas
import Mathlib.Algebra.CharP.Two
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
/-! Two statements on asking twice through one link. -/
open Finset
namespace Twice

/-! ## 1. The two-valued additive law of second order looks the same at every scale `2^k`
`A`: any commutative ring of characteristic 2 (the shifts of the lattice), `a i`: the shifts to the neighbours,
`X t`: the whole configuration at tick `t`. -/
section Scale
variable {A ι : Type*} [CommRing A] [CharP A 2]

theorem scale (s : A) (X : ℕ → A) (law : ∀ t, X (t + 2) = s * X (t + 1) + X t) (k t : ℕ) :
    X (t + 2 * 2 ^ k) + X t = s ^ 2 ^ k * X (t + 2 ^ k) := by
  induction k generalizing t with
  | zero =>
    have := law t
    simp only [pow_zero, mul_one, pow_one, this]
    rw [add_assoc, CharTwo.add_self_eq_zero, add_zero]
  | succ k ih =>
    have a := ih t
    have b := ih (t + 2 * 2 ^ k)
    have c := ih (t + 2 ^ k)
    have e1 : t + 2 * 2 ^ (k + 1) = t + 2 * 2 ^ k + 2 * 2 ^ k := by ring
    have e2 : t + 2 ^ (k + 1) = t + 2 * 2 ^ k := by ring
    have e3 : t + 2 ^ k + 2 * 2 ^ k = t + 2 * 2 ^ k + 2 ^ k := by ring
    rw [e3] at c
    rw [e1, e2]
    have z := CharTwo.add_self_eq_zero (X (t + 2 * 2 ^ k))
    calc X (t + 2 * 2 ^ k + 2 * 2 ^ k) + X t
        = (X (t + 2 * 2 ^ k + 2 * 2 ^ k) + X (t + 2 * 2 ^ k)) + (X (t + 2 * 2 ^ k) + X t) := by
          rw [add_assoc (X (t + 2 * 2 ^ k + 2 * 2 ^ k)), ← add_assoc (X (t + 2 * 2 ^ k)), z, zero_add]
      _ = s ^ 2 ^ k * (X (t + 2 * 2 ^ k + 2 ^ k) + X (t + 2 ^ k)) := by rw [a, b]; ring
      _ = _ := by
          have e4 : t + 2 ^ k + 2 ^ k = t + 2 * 2 ^ k := by ring
          have e5 : s ^ 2 ^ (k + 1) = s ^ 2 ^ k * s ^ 2 ^ k := by rw [pow_succ 2 k, mul_two, pow_add]
          rw [c, e4, e5, mul_assoc]

/-- **Six digits and one further question.** The digit at `W` at tick `t` plus the one `2n` ticks later is the sum of the digits at
distance `n` along the axes, half-way in time; for every `n = 2^k`. -/
theorem same_at_every_scale [Fintype ι] (a : ι → A) (X : ℕ → A) (law : ∀ t, X (t + 2) = (∑ i, a i) * X (t + 1) + X t) (k t : ℕ) :
    X (t + 2 * 2 ^ k) + X t = ∑ i, a i ^ 2 ^ k * X (t + 2 ^ k) := by
  have : ExpChar A 2 := ExpChar.prime Nat.prime_two
  rw [scale _ X law, sum_pow_char_pow, sum_mul]
end Scale

/-! ## 2. Repeatable, or free in time, or silent: the strongest link, asked at two ticks -/
section Dilemma
variable {Λ : Type*} [Fintype Λ]
def IsLaw (μ : Λ → ℝ) : Prop := (∀ l, 0 ≤ μ l) ∧ ∑ l, μ l = 1
def sgn (r : Bool) : ℝ := if r then -1 else 1
def mean (μ : Λ → ℝ) (f : Λ → Bool) : ℝ := ∑ l, μ l * sgn (f l)
def pr (μ : Λ → ℝ) (P : Λ → Prop) [DecidablePred P] : ℝ := ∑ l, if P l then μ l else 0
/-- `u l`, `v l`: the hidden digit at the first and at the second tick; answers: A gives the digit, B the digit plus `x·y` -/
def ansB (d : Bool) (x y : Bool) : Bool := xor d (x && y)
/-- Bell value if A asks at the first tick and B at the second -/
def Soff (μ : Λ → ℝ) (u v : Λ → Bool) : ℝ :=
  mean μ (fun l => xor (u l) (ansB (v l) false false)) + mean μ (fun l => xor (u l) (ansB (v l) false true))
   + mean μ (fun l => xor (u l) (ansB (v l) true false)) - mean μ (fun l => xor (u l) (ansB (v l) true true))

theorem flip (μ : Λ → ℝ) (f : Λ → Bool) : mean μ (fun l => !f l) = - mean μ f := by
  unfold mean; rw [← sum_neg_distrib]; refine sum_congr rfl fun l _ => ?_
  cases h : f l <;> simp [sgn, h]

/-- **One number for three things.** Let `m` be how strongly the two digits agree. Then: the same question asked twice (far setting fixed)
gives the same answer with chance `(1+m)/2`; the sum of B's answers to questions 0 and 1 changes its mean by `2m` when A changes the
setting; and the Bell value for A and B asking at DIFFERENT ticks is `4m`. -/
theorem one_number (μ : Λ → ℝ) (law : IsLaw μ) (u v : Λ → Bool) :
    (∀ x y, pr μ (fun l => ansB (u l) x y = ansB (v l) x y) = (1 + mean μ fun l => xor (u l) (v l)) / 2) ∧
    (mean μ (fun l => xor (ansB (u l) false false) (ansB (v l) false true)) - mean μ (fun l => xor (ansB (u l) true false) (ansB (v l) true true))
      = 2 * mean μ fun l => xor (u l) (v l)) ∧
    Soff μ u v = 4 * mean μ fun l => xor (u l) (v l) := by
  have n : mean μ (fun l => xor (u l) (!v l)) = - mean μ (fun l => xor (u l) (v l)) := by
    rw [← flip]; congr 1; funext l; cases u l <;> cases v l <;> rfl
  refine ⟨fun x y => ?_, ?_, ?_⟩
  · have : 1 + mean μ (fun l => xor (u l) (v l)) = ∑ l, (μ l + μ l * sgn (xor (u l) (v l))) := by rw [sum_add_distrib, law.2]; rfl
    rw [this, pr, sum_div]; refine sum_congr rfl fun l _ => ?_
    cases hu : u l <;> cases hv : v l <;> cases x <;> cases y <;> simp [ansB, sgn]
  · simp only [ansB, Bool.and_false, Bool.and_true, Bool.false_and, Bool.true_and, Bool.xor_false, Bool.xor_true, Bool.and_self]
    rw [n]; ring
  · simp only [Soff, ansB, Bool.and_false, Bool.and_true, Bool.false_and, Bool.true_and, Bool.xor_false, Bool.xor_true, Bool.and_self]
    rw [n]; ring

/-- **No signal: then a coin toss.** The same question gives the same answer only with chance 1/2, and Bell's value is 0 unless
both sides ask at the same tick. -/
theorem silent_then_not_repeatable (μ : Λ → ℝ) (law : IsLaw μ) (u v : Λ → Bool)
    (ns : mean μ (fun l => xor (ansB (u l) false false) (ansB (v l) false true)) = mean μ (fun l => xor (ansB (u l) true false) (ansB (v l) true true))) :
    (∀ x y, pr μ (fun l => ansB (u l) x y = ansB (v l) x y) = 1 / 2) ∧ Soff μ u v = 0 := by
  obtain ⟨a, b, c⟩ := one_number μ law u v
  have z : mean μ (fun l => xor (u l) (v l)) = 0 := by linarith
  exact ⟨fun x y => by rw [a, z]; norm_num, by rw [c, z]; norm_num⟩

/-- controls: a renewed digit is silent, a lasting one repeats, has value 4 and signals -/
theorem controls : (IsLaw fun _ : Bool × Bool => (1:ℝ) / 4) ∧ mean (fun _ : Bool × Bool => (1:ℝ) / 4) (fun l => xor l.1 l.2) = 0 ∧
    Soff (fun _ : Bool × Bool => (1:ℝ) / 4) Prod.fst Prod.fst = 4 := by
  refine ⟨⟨fun _ => by norm_num, by norm_num [Fintype.sum_prod_type]⟩, ?_, ?_⟩ <;>
    norm_num [Soff, mean, ansB, sgn, Fintype.sum_prod_type]
end Dilemma
end Twice
#print axioms Twice.scale
#print axioms Twice.same_at_every_scale
#print axioms Twice.one_number
#print axioms Twice.silent_then_not_repeatable
#print axioms Twice.controls
