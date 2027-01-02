import Mathlib.Data.Complex.BigOperators
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FinCases
/-! LF, file 1: tables of yes-or-no bodies, the rules, and what one gentle comparison does to a table. Numbers of answers only; no state, wave or matrix is assumed in the rules. -/
open Finset
namespace Tab
/-- What is asked of one body: nothing, or one of three letters. -/
inductive L | no | X | Y | Z deriving DecidableEq
open L
instance : Fintype L := ⟨{no, X, Y, Z}, by intro a; cases a <;> decide⟩
theorem sumL {M} [AddCommMonoid M] (f : L → M) : ∑ l, f l = f no + f X + f Y + f Z := by
  show ∑ l ∈ ({no, X, Y, Z} : Finset L), f l = _
  rw [sum_insert (by decide), sum_insert (by decide), sum_insert (by decide), sum_singleton]; simp only [add_assoc]
abbrev Word (n : ℕ) := Fin n → L
/-- A table with weight: for every word the average of the product of the answers asked, times the share of runs. `W (no,…,no)` is the share of runs. -/
abbrev T (n : ℕ) := Word n → ℝ
/-- A direction, as the coefficients of (1, X, Y, Z). -/
def Dir (d : L → ℝ) : Prop := d no = 1 ∧ d X ^ 2 + d Y ^ 2 + d Z ^ 2 = 1
/-- 2ⁿ times the share of runs in which body k, asked along `d k`, says yes, for all k. -/
def ev {n} (W : T n) (d : Fin n → L → ℝ) : ℝ := ∑ w, W w * ∏ k, d k (w k)
/-- letters multiplied by Z, signs left out -/
def fl : L → L | no => Z | Z => no | X => Y | Y => X
/-- letters that go with Z -/
def ax (a : L) : Prop := a = no ∨ a = Z
instance : DecidablePred ax := fun a => inferInstanceAs (Decidable (a = no ∨ a = Z))
/-- The word fits the comparison ZZ of bodies i and j. -/
def fits {n} (i j : Fin n) (w : Word n) : Prop := ax (w i) ↔ ax (w j)
/-- The word times ZZ on i and j. -/
def tw {n} (i j : Fin n) (w : Word n) : Word n := fun k => if k = i ∨ k = j then fl (w k) else w k
/-- The constant products: XX·YY·ZZ = s, and, with one body's letters turned a quarter about Z, XY·YX·ZZ = -s. -/
def sg (s : ℝ) (a b : L) : ℝ := if ax a then 1 else if a = b then s else -s
/-- answer `false`: equal; `true`: different -/
def sb (b : Bool) : ℝ := if b then -1 else 1
/-- `V false`, `V true`: what is left after a gentle comparison ZZ of i and j, sorted by its answer. -/
structure Gentle {n} (s : ℝ) (i j : Fin n) (W : T n) (V : Bool → T n) : Prop where
  /-- averages of everything that fits stay -/
  keep : ∀ w, fits i j w → V false w + V true w = W w
  /-- the answer repeats, and the constant products hold, beside all other answers -/
  prod : ∀ b w, fits i j w → V b (tw i j w) = sb b * sg s (w i) (w j) * V b w

theorem fl_fl (a : L) : fl (fl a) = a := by cases a <;> rfl
theorem tw_tw {n} (i j : Fin n) (w) : tw i j (tw i j w) = w := by funext k; simp only [tw]; split <;> simp [fl_fl]
theorem tw_i {n} (i j : Fin n) (w : Word n) : tw i j w i = fl (w i) := by simp [tw]
theorem tw_j {n} (i j : Fin n) (w : Word n) : tw i j w j = fl (w j) := by simp [tw]
theorem ax_fl (a : L) : ax (fl a) ↔ ax a := by cases a <;> decide
theorem sum_tw {n} {M} [AddCommMonoid M] (i j : Fin n) (f : Word n → M) : ∑ w, f (tw i j w) = ∑ w, f w :=
  Fintype.sum_bijective (tw i j) ⟨fun a b h => by rw [← tw_tw i j a, h, tw_tw], fun b => ⟨tw i j b, tw_tw i j b⟩⟩ _ _ fun _ => rfl

/-- A table is fixed by enough directions: explicit inverse, body by body. -/
theorem inversion {n} {S : Type} [Fintype S] (F : T n) (w₀ : Word n) (c : Fin n → S → ℝ) (e : Fin n → S → L → ℝ)
    (h : ∀ k b, ∑ s, c k s * e k s b = if b = w₀ k then 1 else 0) :
    F w₀ = ∑ s : Fin n → S, (∏ k, c k (s k)) * ev F (fun k => e k (s k)) := by
  simp only [ev, mul_sum]; rw [sum_comm]
  have : ∀ w, ∑ s : Fin n → S, (∏ k, c k (s k)) * (F w * ∏ k, e k (s k) (w k)) = F w * ∏ k, ∑ s, c k s * e k s (w k) := by
    intro w; rw [Fintype.prod_sum, mul_sum]; refine sum_congr rfl fun s _ => ?_; rw [prod_mul_distrib]; ring
  simp only [this, h]
  rw [sum_eq_single w₀]
  · simp
  · intro w _ hw; obtain ⟨k, hk⟩ := Function.ne_iff.1 hw
    rw [prod_eq_zero (mem_univ k) (by simp [hk]), mul_zero]
  · simp

/-- splitting off the letters of two bodies -/
theorem split2 {n} {i j : Fin n} (hij : i ≠ j) (d : Fin n → L → ℝ) (w : Word n) :
    ∏ k, d k (w k) = d i (w i) * (d j (w j) * ∏ k ∈ (univ.erase i).erase j, d k (w k)) := by
  rw [mul_prod_erase _ (fun k => d k (w k)) (mem_erase.2 ⟨hij.symm, mem_univ j⟩), mul_prod_erase _ (fun k => d k (w k)) (mem_univ i)]

/-- a direction that depends linearly on its four numbers -/
theorem ev_lin {n} (W : T n) (d : Fin n → L → ℝ) (i : Fin n) (u : L → ℝ) :
    ev W (Function.update d i u) = ∑ a, u a * ev W (Function.update d i (fun b => if b = a then 1 else 0)) := by
  simp only [ev, mul_sum]; rw [sum_comm]; refine sum_congr rfl fun w _ => ?_
  have : ∀ v : L → ℝ, ∏ k, Function.update d i v k (w k) = v (w i) * ∏ k ∈ univ.erase i, d k (w k) := by
    intro v; rw [← mul_prod_erase _ _ (mem_univ i)]; congr 1
    · simp
    · exact prod_congr rfl fun k hk => by rw [Function.update_of_ne (ne_of_mem_erase hk)]
  simp only [this]
  rw [sum_eq_single (w i)] <;> simp +contextual [eq_comm] ; ring

/-- an average that is 0 at one end of a sphere and nowhere negative has no slope sideways -/
theorem ball {g0 gx gy gz q : ℝ} (hq : q ^ 2 = 1) (h0 : g0 + q * gz = 0)
    (h : ∀ x y z : ℝ, x^2 + y^2 + z^2 = 1 → 0 ≤ g0 + x * gx + y * gy + z * gz) : gx = 0 ∧ gy = 0 := by
  have hz : gz = -q * g0 := by linear_combination (-1 : ℝ) * gz * hq + q * h0
  have pos : 0 ≤ g0 := by have a := h 0 0 1 (by norm_num); have b := h 0 0 (-1) (by norm_num); linarith
  have key : ∀ g r : ℝ, (∀ c t : ℝ, c^2 + t^2 = 1 → 0 ≤ g0 + t * g + q * c * gz) → 0 ≤ r^2 * g0 + r * g := by
    intro g r H
    have hr : 0 < 1 + r^2 := by positivity
    have := H ((1 - r^2)/(1+r^2)) (2*r/(1+r^2)) (by field_simp; ring)
    have e : g0 + 2*r/(1+r^2) * g + q * ((1 - r^2)/(1+r^2)) * gz = 2 * (r^2 * g0 + r * g) / (1+r^2) := by
      rw [hz]; field_simp; linear_combination (-(1 - r^2) * g0) * hq
    rw [e] at this
    have := (div_nonneg_iff.1 this).resolve_right (by rintro ⟨_, h⟩; linarith); linarith [this.1]
  have fin : ∀ g : ℝ, (∀ r : ℝ, 0 ≤ r^2 * g0 + r * g) → g = 0 := by
    intro g H
    have hp : 0 < g0 + 1 := by linarith
    have := H (-g/(g0+1))
    have e : (-g/(g0+1))^2 * g0 + -g/(g0+1) * g = -(g/(g0+1))^2 := by field_simp; ring
    rw [e] at this
    have : g/(g0+1) = 0 := by nlinarith [sq_nonneg (g/(g0+1))]
    rcases div_eq_zero_iff.1 this with h | h
    · exact h
    · linarith
  exact ⟨fin gx fun r => key gx r fun c t ht => by have := h t 0 (q*c) (by rw [mul_pow, hq]; linarith); linarith,
    fin gy fun r => key gy r fun c t ht => by have := h 0 t (q*c) (by rw [mul_pow, hq]; linarith); linarith⟩
end Tab
