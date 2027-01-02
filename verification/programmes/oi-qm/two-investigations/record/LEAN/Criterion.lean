import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
set_option linter.unusedVariables false

/-! # The parity bound for joint readings (inequality of #2117), with its premises. Finite probability spaces, answers are signs. -/
namespace Criterion
open Finset
def Sign (r : ℝ) : Prop := r = 1 ∨ r = -1
theorem Sign.mul {r s : ℝ} (h : Sign r) (h' : Sign s) : Sign (r * s) := by
  rcases h with rfl | rfl <;> rcases h' with rfl | rfl <;> norm_num [Sign]
theorem point {u v : ℝ} (hu : Sign u) (hv : Sign v) : u + v ≤ 1 + u * v := by
  rcases hu with rfl | rfl <;> rcases hv with rfl | rfl <;> norm_num

variable {Ω : Type*} [Fintype Ω] (w : Ω → ℝ) (pos : ∀ o, 0 ≤ w o) (one : ∑ o, w o = 1)
/-- mean -/
def E (f : Ω → ℝ) : ℝ := ∑ o, w o * f o
include pos one

/-- **(i)** labels a, b and guesses G, H made in ONE run -/
theorem parity {a b G H : Ω → ℝ} (ha : ∀ o, Sign (a o)) (hb : ∀ o, Sign (b o)) (hG : ∀ o, Sign (G o)) (hH : ∀ o, Sign (H o)) :
    E w (fun o => a o * G o) + E w (fun o => b o * H o) ≤ 1 + E w (fun o => a o * b o * (G o * H o)) := by
  unfold E
  rw [← one, ← sum_add_distrib, ← sum_add_distrib]
  refine sum_le_sum fun o _ => ?_
  nlinarith [mul_le_mul_of_nonneg_left (point ((ha o).mul (hG o)) ((hb o).mul (hH o))) (pos o)]
/-- (i) with a parity bound: `delta` bounds what the product G H tells about the product a b in this run -/
theorem parity_bound {a b G H : Ω → ℝ} (ha : ∀ o, Sign (a o)) (hb : ∀ o, Sign (b o)) (hG : ∀ o, Sign (G o)) (hH : ∀ o, Sign (H o)) {δ : ℝ}
    (hide : |E w (fun o => a o * b o * (G o * H o))| ≤ δ) : E w (fun o => a o * G o) + E w (fun o => b o * H o) ≤ 1 + δ :=
  (parity w pos one ha hb hG hH).trans (by linarith [le_abs_self (E w (fun o => a o * b o * (G o * H o)))])

/-- **(iii)** The specimen has definite signs X, P in every run. The two readings needn't be possible together; the parity bound is asked of the
VALUES X P, not of a guess. -/
theorem definite {a b X P : Ω → ℝ} (ha : ∀ o, Sign (a o)) (hb : ∀ o, Sign (b o)) (hX : ∀ o, Sign (X o)) (hP : ∀ o, Sign (P o)) {δ : ℝ}
    (hide : |E w (fun o => a o * b o * (X o * P o))| ≤ δ) : E w (fun o => a o * X o) + E w (fun o => b o * P o) ≤ 1 + δ :=
  parity_bound w pos one ha hb hX hP hide
omit pos one

/-! ## (ii) Two independent preparations and the contact -/
/-- One way of preparing: run `l` has chance `w l` and the labels a, b. `x l`, `p l`: the mean sign when X, or P, is read from the specimen of this
run, in SEPARATE experiments. Nothing is assumed about reading both. -/
structure Prep (L : Type*) [Fintype L] where
  w : L → ℝ
  pos : ∀ l, 0 ≤ w l
  one : ∑ l, w l = 1
  a : L → ℝ
  b : L → ℝ
  ha : ∀ l, Sign (a l)
  hb : ∀ l, Sign (b l)
  x : L → ℝ
  p : L → ℝ
/-- the two scores, alpha = E[aX], beta = E[bP] -/
def Prep.α {L : Type*} [Fintype L] (A : Prep L) : ℝ := ∑ l, A.w l * (A.a l * A.x l)
def Prep.β {L : Type*} [Fintype L] (A : Prep L) : ℝ := ∑ l, A.w l * (A.b l * A.p l)
def sg (s : Bool) : ℝ := if s then -1 else 1
theorem sg_sign (s : Bool) : Sign (sg s) := by cases s <;> simp [sg, Sign]
/-- **The contact and the two readings after it, as ONE joint run**, for the pair of runs (l, m) of two independent preparations: `t l m g h` is the chance of the two answers.
`xx`, `pp`: the product conditions, for every pair of runs, i.e. the mean of the X answer is the product of the two X means, and the same for P. -/
structure Contact {L M : Type*} [Fintype L] [Fintype M] (A : Prep L) (B : Prep M) where
  t : L → M → Bool → Bool → ℝ
  pos : ∀ l m g h, 0 ≤ t l m g h
  one : ∀ l m, ∑ g, ∑ h, t l m g h = 1
  xx : ∀ l m, ∑ g, ∑ h, t l m g h * sg g = A.x l * B.x m
  pp : ∀ l m, ∑ g, ∑ h, t l m g h * sg h = A.p l * B.p m
/-- how well the product of the two corrected guesses, (c g)(d h), tells the product a b of the FIRST preparation, in this very run -/
def Contact.leak {L M : Type*} [Fintype L] [Fintype M] {A : Prep L} {B : Prep M} (C : Contact A B) : ℝ :=
  ∑ l, ∑ m, A.w l * B.w m * ∑ g, ∑ h, C.t l m g h * (A.a l * A.b l * ((B.a m * sg g) * (B.b m * sg h)))

/-- **(ii)** alpha gamma + beta eta <= 1 + delta. Used: independence (the weights multiply), the two product conditions, one joint run, and the parity bound for this run. -/
theorem two_preparations {L M : Type*} [Fintype L] [Fintype M] {A : Prep L} {B : Prep M} (C : Contact A B) {δ : ℝ} (hide : |C.leak| ≤ δ) :
    A.α * B.α + A.β * B.β ≤ 1 + δ := by
  have e1 : A.α * B.α = ∑ l, ∑ m, A.w l * B.w m * ∑ g, ∑ h, C.t l m g h * (A.a l * (B.a m * sg g)) := by
    unfold Prep.α; rw [sum_mul_sum]
    refine sum_congr rfl fun l _ => sum_congr rfl fun m _ => ?_
    rw [show A.w l * (A.a l * A.x l) * (B.w m * (B.a m * B.x m)) = A.w l * B.w m * (A.a l * B.a m * (A.x l * B.x m)) by ring, ← C.xx l m, mul_sum]
    congr 1; refine sum_congr rfl fun g _ => ?_
    rw [mul_sum]; exact sum_congr rfl fun h _ => by ring
  have e2 : A.β * B.β = ∑ l, ∑ m, A.w l * B.w m * ∑ g, ∑ h, C.t l m g h * (A.b l * (B.b m * sg h)) := by
    unfold Prep.β; rw [sum_mul_sum]
    refine sum_congr rfl fun l _ => sum_congr rfl fun m _ => ?_
    rw [show A.w l * (A.b l * A.p l) * (B.w m * (B.b m * B.p m)) = A.w l * B.w m * (A.b l * B.b m * (A.p l * B.p m)) by ring, ← C.pp l m, mul_sum]
    congr 1; refine sum_congr rfl fun g _ => ?_
    rw [mul_sum]; exact sum_congr rfl fun h _ => by ring
  have tot : ∑ l, ∑ m, A.w l * B.w m = 1 := by rw [← sum_mul_sum, A.one, B.one, one_mul]
  have key : A.α * B.α + A.β * B.β ≤ 1 + C.leak := by
    rw [e1, e2, ← tot, Contact.leak, ← sum_add_distrib, ← sum_add_distrib]
    refine sum_le_sum fun l _ => ?_
    rw [← sum_add_distrib, ← sum_add_distrib]
    refine sum_le_sum fun m _ => ?_
    rw [← mul_add]
    nth_rw 2 [← mul_one (A.w l * B.w m)]
    rw [← mul_add]
    refine mul_le_mul_of_nonneg_left ?_ (mul_nonneg (A.pos l) (B.pos m))
    rw [← C.one l m, ← sum_add_distrib, ← sum_add_distrib]
    refine sum_le_sum fun g _ => ?_
    rw [← sum_add_distrib, ← sum_add_distrib]
    refine sum_le_sum fun h _ => ?_
    have := mul_le_mul_of_nonneg_left (point ((A.ha l).mul ((B.ha m).mul (sg_sign g))) ((A.hb l).mul ((B.hb m).mul (sg_sign h)))) (C.pos l m g h)
    nlinarith [this]
  exact key.trans (by linarith [le_abs_self C.leak])
/-- two copies of the same preparation: alpha^2 + beta^2 <= 1 + delta -/
theorem two_copies {L : Type*} [Fintype L] {A : Prep L} (C : Contact A A) {δ : ℝ} (hide : |C.leak| ≤ δ) : A.α ^ 2 + A.β ^ 2 ≤ 1 + δ := by
  rw [pow_two, pow_two]; exact two_preparations C hide

/-- control: labels = the digits themselves (alpha = beta = 1) meet all premises of (ii) with a contact that multiplies; then the leak is 1. So
without the parity bound nothing follows, and delta must be measured for the joint run. -/
noncomputable def bits : Prep (Bool × Bool) where
  w _ := 1 / 4
  pos _ := by norm_num
  one := by simp
  a l := sg l.1
  b l := sg l.2
  ha l := sg_sign _
  hb l := sg_sign _
  x l := sg l.1
  p l := sg l.2
noncomputable def times : Contact bits bits where
  t l m g h := if g = xor l.1 m.1 ∧ h = xor l.2 m.2 then 1 else 0
  pos l m g h := by split_ifs <;> norm_num
  one l m := by rcases l with ⟨_ | _, _ | _⟩ <;> rcases m with ⟨_ | _, _ | _⟩ <;> simp only [Fintype.sum_bool] <;> simp
  xx l m := by rcases l with ⟨_ | _, _ | _⟩ <;> rcases m with ⟨_ | _, _ | _⟩ <;> simp only [Fintype.sum_bool] <;> simp [bits, sg]
  pp l m := by rcases l with ⟨_ | _, _ | _⟩ <;> rcases m with ⟨_ | _, _ | _⟩ <;> simp only [Fintype.sum_bool] <;> simp [bits, sg]
theorem control : bits.α = 1 ∧ bits.β = 1 ∧ times.leak = 1 := by
  refine ⟨?_, ?_, ?_⟩
  · simp only [Prep.α, Fintype.sum_prod_type, Fintype.sum_bool]; simp [bits, sg]; norm_num
  · simp only [Prep.β, Fintype.sum_prod_type, Fintype.sum_bool]; simp [bits, sg]; norm_num
  · simp only [Contact.leak, Fintype.sum_prod_type, Fintype.sum_bool]; simp [times, bits, sg]; norm_num
end Criterion
#print axioms Criterion.parity
#print axioms Criterion.definite
#print axioms Criterion.two_preparations
#print axioms Criterion.two_copies
#print axioms Criterion.control
