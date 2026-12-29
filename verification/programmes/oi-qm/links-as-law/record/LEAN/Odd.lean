import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! # Odd number of values: every question has a definite result, no reversal.
Questions `u : ι → R × R`, `(u i).1` times x plus `(u i).2` times p of cell `i`; `R = ZMod d`. Heisenberg rule for the products:
result(u) + result(v) = result(u+v) + `heis u v` for jointly askable `u, v`. -/
namespace Odd'
open Finset
variable {ι R : Type*} [Fintype ι] [CommRing R]
def heis (u v : ι → R × R) : R := ∑ i, (u i).2 * (v i).1
def ask (u v : ι → R × R) : R := ∑ i, ((u i).1 * (v i).2 - (u i).2 * (v i).1)
/-- results `r` fit the products of all jointly askable questions -/
def Fits (r : (ι → R × R) → R) : Prop := ∀ u v, ask u v = 0 → r u + r v = heis u v + r (u + v)
def half (h : R) (u : ι → R × R) : R := h * ∑ i, (u i).1 * (u i).2

/-- the phase is half the "spoiling" plus a mere renaming -/
theorem phase (h : R) (h2 : h * 2 = 1) (u v : ι → R × R) :
    heis u v = -h * ask u v + (half h (u + v) - half h u - half h v) := by
  simp only [heis, ask, half, mul_sum, ← sum_sub_distrib, ← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  simp only [Pi.add_apply, Prod.fst_add, Prod.snd_add]
  linear_combination (-(u i).2 * (v i).1) * h2

/-- **If 2 can be divided by, any digits x, p give definite results for all questions**: `a·x + b·p` minus half of `a·b` -/
theorem definite (h : R) (h2 : h * 2 = 1) (x p : ι → R) :
    Fits fun u : ι → R × R => (∑ i, ((u i).1 * x i + (u i).2 * p i)) - half h u := by
  intro u v a
  have e := phase h h2 u v
  rw [a, mul_zero, zero_add] at e
  have s : ∑ i, (((u + v) i).1 * x i + ((u + v) i).2 * p i) = (∑ i, ((u i).1 * x i + (u i).2 * p i)) + ∑ i, ((v i).1 * x i + (v i).2 * p i) := by
    rw [← sum_add_distrib]; refine sum_congr rfl fun i _ => ?_
    simp only [Pi.add_apply, Prod.fst_add, Prod.snd_add]; ring
  simp only [s]; linear_combination -e

/-- every odd `d`, any number of cells, any digits -/
theorem odd_definite (d : ℕ) (hd : Odd d) (x p : ι → ZMod d) : ∃ r : (ι → ZMod d × ZMod d) → ZMod d, Fits r ∧
    ∀ [DecidableEq ι] (i : ι), r (Pi.single i (1, 0)) = x i ∧ r (Pi.single i (0, 1)) = p i := by
  obtain ⟨k, hk⟩ := hd
  have h2 : ((k + 1 : ℕ) : ZMod d) * 2 = 1 := by
    have : ((d : ℕ) : ZMod d) = 0 := ZMod.natCast_self d
    rw [hk] at this
    subst hk; push_cast at this ⊢; linear_combination this
  refine ⟨_, definite _ h2 x p, fun i => ?_⟩
  constructor
  · simp only [half]
    rw [sum_eq_single i (by intro j _ hj; simp [Pi.single_eq_of_ne hj]) (by simp), sum_eq_single i (by intro j _ hj; simp [Pi.single_eq_of_ne hj]) (by simp)]
    simp
  · simp only [half]
    rw [sum_eq_single i (by intro j _ hj; simp [Pi.single_eq_of_ne hj]) (by simp), sum_eq_single i (by intro j _ hj; simp [Pi.single_eq_of_ne hj]) (by simp)]
    simp

/-- control: with two values and two cells it is impossible (square x1,x2,xx; p1,p2,pp; xp,px,yy) -/
theorem two_values_impossible : ¬ ∃ r : (Fin 2 → ZMod 2 × ZMod 2) → ZMod 2, Fits r := by
  rintro ⟨r, h⟩
  let q : ZMod 2 × ZMod 2 → ZMod 2 × ZMod 2 → Fin 2 → ZMod 2 × ZMod 2 := fun a b i => if i = 0 then a else b
  have k : ∀ a b c d : ZMod 2 × ZMod 2, ask (q a b) (q c d) = 0 → r (q a b) + r (q c d) = heis (q a b) (q c d) + r (q (a + c) (b + d)) := by
    intro a b c d e
    rw [h _ _ e]; congr 2; funext i; simp only [q, Pi.add_apply]; split_ifs <;> rfl
  have k1 := k (1, 0) (0, 0) (0, 0) (1, 0) (by decide)
  have k2 := k (0, 1) (0, 0) (0, 0) (0, 1) (by decide)
  have k3 := k (1, 0) (0, 0) (0, 0) (0, 1) (by decide)
  have k4 := k (0, 1) (0, 0) (0, 0) (1, 0) (by decide)
  have k5 := k (1, 0) (1, 0) (0, 1) (0, 1) (by decide)
  have k6 := k (1, 0) (0, 1) (0, 1) (1, 0) (by decide)
  have t : (2 : ZMod 2) = 0 := by decide
  have c1 : heis (q (1, 0) (0, 0)) (q (0, 0) (1, 0)) = 0 := by decide
  have c2 : heis (q (0, 1) (0, 0)) (q (0, 0) (0, 1)) = 0 := by decide
  have c3 : heis (q (1, 0) (0, 0)) (q (0, 0) (0, 1)) = 0 := by decide
  have c4 : heis (q (0, 1) (0, 0)) (q (0, 0) (1, 0)) = 0 := by decide
  have c5 : heis (q (1, 0) (1, 0)) (q (0, 1) (0, 1)) = 0 := by decide
  have c6 : heis (q (1, 0) (0, 1)) (q (0, 1) (1, 0)) = 1 := by decide
  rw [c1] at k1; rw [c2] at k2; rw [c3] at k3; rw [c4] at k4; rw [c5] at k5; rw [c6] at k6
  simp only [Prod.mk_add_mk, add_zero, zero_add] at k1 k2 k3 k4 k5 k6
  have : (1 : ZMod 2) = 0 := by linear_combination k5 - k6 + k1 + k2 - k3 - k4
  exact absurd this (by decide)
end Odd'
#print axioms Odd'.phase
#print axioms Odd'.odd_definite
#print axioms Odd'.two_values_impossible
