import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
/-! THE CROWD TEST: A LINK NEEDS AN ADDRESS.  Written by D2.
n couples (body i, device i) have met and parted.  ALL bodies are asked first, body i the question a i (0/1, fair, independent).  Then one device, chosen at random, is asked b.
Nothing is assumed about distance, speed, loss, reversibility or silence: the answer A a i of body i and the chances of every device may depend on ALL choices a and on
everything that is common knowledge in the world.  One thing is assumed: what sets device i apart from the other devices is its content c i, one of finitely many (C).
Devices of equal contents have equal average answers β (c i) b a. -/
namespace Crowd
open Finset
def sg (b : Bool) : ℝ := if b then -1 else 1
theorem sg_sq (b : Bool) : sg b * sg b = 1 := by cases b <;> norm_num [sg]
variable {n : ℕ} {C : Type} [Fintype C] [DecidableEq C]
/-- average of the product of body i's and device i's answers, given that body i was asked x and the device b -/
noncomputable def E (A : (Fin n → Bool) → Fin n → ℝ) (β : C → Bool → (Fin n → Bool) → ℝ) (c : Fin n → C) (i : Fin n) (x b : Bool) : ℝ :=
  (∑ a : Fin n → Bool, if a i = x then A a i * β (c i) b a else 0) / (2 ^ n / 2)
noncomputable def S (A : (Fin n → Bool) → Fin n → ℝ) (β : C → Bool → (Fin n → Bool) → ℝ) (c : Fin n → C) (i : Fin n) : ℝ :=
  E A β c i false false + E A β c i true false + E A β c i false true - E A β c i true true
theorem S_eq (A : (Fin n → Bool) → Fin n → ℝ) (β : C → Bool → (Fin n → Bool) → ℝ) (c : Fin n → C) (i : Fin n) :
    S A β c i = (∑ a : Fin n → Bool, A a i * (β (c i) false a + sg (a i) * β (c i) true a)) * (2 / 2 ^ n) := by
  have h : ∀ a : Fin n → Bool, A a i * (β (c i) false a + sg (a i) * β (c i) true a) =
      (if a i = false then A a i * β (c i) false a else 0) + (if a i = true then A a i * β (c i) false a else 0)
      + (if a i = false then A a i * β (c i) true a else 0) - (if a i = true then A a i * β (c i) true a else 0) := by
    intro a; cases a i <;> simp [sg] <;> ring
  simp only [h, sum_add_distrib, sum_sub_distrib]
  have p : (2:ℝ) ^ n ≠ 0 := by positivity
  unfold S E; field_simp
/-- fair independent choices: the product of two different ones averages to zero -/
theorem indep (i j : Fin n) : ∑ a : Fin n → Bool, sg (a i) * sg (a j) = if i = j then (2:ℝ) ^ n else 0 := by
  split_ifs with h
  · subst h; simp [sg_sq]
  · let e : (Fin n → Bool) ≃ (Fin n → Bool) := Function.Involutive.toPerm (fun a => Function.update a i (!a i)) (by intro a; simp)
    have t : ∑ a : Fin n → Bool, sg (a i) * sg (a j) = ∑ a : Fin n → Bool, -(sg (a i) * sg (a j)) := by
      rw [← Equiv.sum_comp e]; refine sum_congr rfl fun a _ => ?_
      have u : e a i = !a i := by simp [e, Function.Involutive.toPerm]
      have v : e a j = a j := by simp [e, Function.Involutive.toPerm, Function.update_of_ne (Ne.symm h)]
      rw [u, v]; cases a i <;> cases a j <;> simp [sg]
    rw [sum_neg_distrib] at t; linarith
/-- pointwise: one pair of averages can serve both values of the choice only in part -/
theorem serve {A p q s : ℝ} (hA : |A| ≤ 1) (hp : |p| ≤ 1) (hq : |q| ≤ 1) (hs : s = 1 ∨ s = -1) : A * (p + s * q) ≤ 1 + s * (p * q) := by
  have ⟨p1, p2⟩ := abs_le.1 hp; have ⟨q1, q2⟩ := abs_le.1 hq
  have k : |p + s * q| ≤ 1 + s * (p * q) := by
    rw [abs_le]; rcases hs with rfl | rfl <;> constructor <;> nlinarith [mul_nonneg (sub_nonneg.2 p2) (sub_nonneg.2 q2), mul_nonneg (sub_nonneg.2 p2) (by linarith : (0:ℝ) ≤ 1 + q), mul_nonneg (by linarith : (0:ℝ) ≤ 1 + p) (sub_nonneg.2 q2), mul_nonneg (by linarith : (0:ℝ) ≤ 1 + p) (by linarith : (0:ℝ) ≤ 1 + q)]
  calc A * (p + s * q) ≤ |A * (p + s * q)| := le_abs_self _
    _ = |A| * |p + s * q| := abs_mul _ _
    _ ≤ 1 * |p + s * q| := mul_le_mul_of_nonneg_right hA (abs_nonneg _)
    _ ≤ _ := by rw [one_mul]; exact k
/-- M k a: surplus of choice 0 over choice 1 among the bodies whose devices have content k -/
def M (c : Fin n → C) (k : C) (a : Fin n → Bool) : ℝ := ∑ i, if c i = k then sg (a i) else 0
theorem second (c : Fin n → C) : ∑ a : Fin n → Bool, ∑ k, M c k a ^ 2 = n * 2 ^ n := by
  have h : ∀ a : Fin n → Bool, ∑ k, M c k a ^ 2 = ∑ i, ∑ j, if c i = c j then sg (a i) * sg (a j) else 0 := by
    intro a; simp only [M, sq, sum_mul_sum]; rw [sum_comm]; refine sum_congr rfl fun i _ => ?_
    rw [sum_comm]; refine sum_congr rfl fun j _ => ?_
    simp only [ite_mul, zero_mul, mul_ite, mul_zero, Finset.sum_ite_eq, mem_univ, if_true]
  simp only [h]; rw [sum_comm]
  have : ∀ i : Fin n, ∑ a : Fin n → Bool, ∑ j, (if c i = c j then sg (a i) * sg (a j) else 0) = 2 ^ n := by
    intro i; rw [sum_comm]
    have : ∀ j : Fin n, ∑ a : Fin n → Bool, (if c i = c j then sg (a i) * sg (a j) else 0) = if i = j then (2:ℝ) ^ n else 0 := by
      intro j; by_cases e : i = j
      · subst e; simp [sg_sq]
      · by_cases q : c i = c j
        · simp only [q, if_true]; rw [indep, if_neg e]
        · simp [q, e]
    simp [this]
  simp [this]
/-- **Crowd theorem.** n couples, devices with m possible contents: the S values add up to at most 2n + 2√(mn). On average S ≤ 2 + 2√(m/n). -/
theorem crowd (A : (Fin n → Bool) → Fin n → ℝ) (β : C → Bool → (Fin n → Bool) → ℝ) (c : Fin n → C) (hA : ∀ a i, |A a i| ≤ 1) (hβ : ∀ k b a, |β k b a| ≤ 1) :
    ∑ i, S A β c i ≤ 2 * n + 2 * √(Fintype.card C * n) := by
  have p : (0:ℝ) < 2 ^ n := by positivity
  -- for each list of choices
  have one : ∀ a : Fin n → Bool, ∑ i, A a i * (β (c i) false a + sg (a i) * β (c i) true a) ≤ n + ∑ k, |M c k a| := by
    intro a
    have s1 : ∑ i, A a i * (β (c i) false a + sg (a i) * β (c i) true a) ≤ ∑ i : Fin n, (1 + sg (a i) * (β (c i) false a * β (c i) true a)) :=
      sum_le_sum fun i _ => serve (hA a i) (hβ _ _ _) (hβ _ _ _) (by cases a i <;> simp [sg])
    have s2 : ∑ i : Fin n, sg (a i) * (β (c i) false a * β (c i) true a) = ∑ k, M c k a * (β k false a * β k true a) := by
      simp only [M, sum_mul, ite_mul, zero_mul]; rw [sum_comm]; refine sum_congr rfl fun i _ => ?_; simp
    have s3 : ∑ k, M c k a * (β k false a * β k true a) ≤ ∑ k, |M c k a| := sum_le_sum fun k _ => by
      have : |β k false a * β k true a| ≤ 1 := by rw [abs_mul]; exact mul_le_one₀ (hβ _ _ _) (abs_nonneg _) (hβ _ _ _)
      calc _ ≤ |M c k a * (β k false a * β k true a)| := le_abs_self _
        _ = |M c k a| * |β k false a * β k true a| := abs_mul _ _
        _ ≤ |M c k a| * 1 := mul_le_mul_of_nonneg_left this (abs_nonneg _)
        _ = _ := mul_one _
    rw [sum_add_distrib, s2] at s1; simp at s1; linarith
  have tot : ∑ i, S A β c i = (∑ a : Fin n → Bool, ∑ i, A a i * (β (c i) false a + sg (a i) * β (c i) true a)) * (2 / 2 ^ n) := by
    simp only [S_eq]; rw [← sum_mul, sum_comm]
  have all : ∑ a : Fin n → Bool, ∑ i, A a i * (β (c i) false a + sg (a i) * β (c i) true a) ≤ n * 2 ^ n + ∑ a : Fin n → Bool, ∑ k, |M c k a| := by
    refine (sum_le_sum fun a _ => one a).trans (le_of_eq ?_); rw [sum_add_distrib]; simp; ring
  -- Cauchy and Schwarz
  have cs : (∑ a : Fin n → Bool, ∑ k, |M c k a|) ^ 2 ≤ (2 ^ n * √(Fintype.card C * n)) ^ 2 := by
    have r := sq_sum_le_card_mul_sum_sq (s := (univ : Finset ((Fin n → Bool) × C))) (f := fun t => |M c t.2 t.1|)
    rw [Fintype.sum_prod_type, Fintype.sum_prod_type] at r; simp only [sq_abs] at r; rw [second] at r
    refine r.trans (le_of_eq ?_); rw [mul_pow, Real.sq_sqrt (by positivity)]; simp; ring
  have cs' := abs_le_of_sq_le_sq' cs (by positivity)
  rw [tot]
  calc _ ≤ (n * 2 ^ n + 2 ^ n * √(Fintype.card C * n)) * (2 / 2 ^ n) := mul_le_mul_of_nonneg_right (all.trans (by linarith [cs'.2])) (by positivity)
    _ = _ := by field_simp
/-- **17/8 for every couple needs at least n/256 different contents of a device.** -/
theorem address (A : (Fin n → Bool) → Fin n → ℝ) (β : C → Bool → (Fin n → Bool) → ℝ) (c : Fin n → C) (hA : ∀ a i, |A a i| ≤ 1) (hβ : ∀ k b a, |β k b a| ≤ 1)
    (h : ∀ i, 17/8 ≤ S A β c i) : (n : ℝ) ≤ 256 * Fintype.card C := by
  rcases Nat.eq_zero_or_pos n with z | z
  · subst z; simp
  have k := crowd A β c hA hβ
  have l : (n:ℝ) * (17/8) ≤ ∑ i, S A β c i := by simpa using sum_le_sum fun (i : Fin n) (_ : i ∈ univ) => h i
  have q : (n:ℝ) / 16 ≤ √(Fintype.card C * n) := by linarith
  have q2 := pow_le_pow_left₀ (by positivity) q 2
  rw [Real.sq_sqrt (by positivity)] at q2
  have np : (0:ℝ) < n := by exact_mod_cast z
  by_contra g; push Not at g; nlinarith [mul_lt_mul_of_pos_left g np]
/-- **With a name for each device the bound is reached**: contents = names, every couple has S = 4, and 2n + 2√(n·n) = 4n. -/
theorem names (i : Fin n) : S (C := Fin n) (fun _ _ => 1) (fun k b a => if b then sg (a k) else 1) id i = 4 := by
  rw [S_eq]; have p : (2:ℝ) ^ n ≠ 0 := by positivity
  have : ∀ a : Fin n → Bool, (1:ℝ) * ((if false = true then sg (a (id i)) else 1) + sg (a i) * (if true = true then sg (a (id i)) else 1)) = 2 := by
    intro a; simp [sg_sq]; norm_num
  have t : ∑ a : Fin n → Bool, (1:ℝ) * ((if false = true then sg (a (id i)) else 1) + sg (a i) * (if true = true then sg (a (id i)) else 1)) = 2 ^ n * 2 := by
    rw [sum_congr rfl fun a _ => this a]; simp
  rw [t]; field_simp; norm_num
/-- **Places don't help.** Let every device j answer in its own way (own place, own number: β j is any function of everything), but let nothing tell who met whom.
Averaged over all n·n ways to take one body and one device as the couple, S is at most 2 + 2/√n. -/
theorem shuffled {k : ℕ} (A : (Fin n → Bool) → Fin n → ℝ) (β : Fin k → Bool → (Fin n → Bool) → ℝ) (hA : ∀ a i, |A a i| ≤ 1) (hβ : ∀ j b a, |β j b a| ≤ 1) :
    ∑ j : Fin k, ∑ i, S (C := Unit) A (fun _ => β j) (fun _ => ()) i ≤ k * (2 * n + 2 * √n) := by
  have h : ∀ j : Fin k, ∑ i, S (C := Unit) A (fun _ => β j) (fun _ => ()) i ≤ 2 * n + 2 * √n := fun j => by
    have := crowd (C := Unit) A (fun _ => β j) (fun _ => ()) hA (fun _ => hβ j); rw [Fintype.card_unit, Nat.cast_one, one_mul] at this; exact this
  refine (sum_le_sum fun (j : Fin k) (_ : j ∈ univ) => h j).trans (le_of_eq ?_); rw [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
#print axioms crowd
#print axioms address
#print axioms names
#print axioms shuffled
end Crowd
