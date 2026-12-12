import Mathlib.Algebra.Order.BigOperators.Expect
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Nat.Choose.Central
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Collective readout on a finite product

All expectations are uniform on the indicated finite factors. A repeated
coordinate in an integrand denotes the very same draw. The two calibrations
use one table. The scoring rules and which variables are held are inputs.
-/

noncomputable section
namespace CollectiveReadout

open scoped BigOperators
open Finset

set_option autoImplicit false

/-- The sign convention of JointRealization.Sign. -/
def IsSign (x : ℝ) : Prop := x = 1 ∨ x = -1

variable {U V : Type*} (F : U → V → ℝ)

def SignTable : Prop := ∀ u v, IsSign (F u v)

section Scores

variable [Fintype U] [Fintype V]

def Centered : Prop := (𝔼 u, 𝔼 v, F u v) = 0
def row (u : U) : ℝ := 𝔼 v, F u v
def col (v : V) : ℝ := 𝔼 u, F u v
def gain : ℝ := 𝔼 u, |row F u|

/-- Reread the label after drawing a fresh row at fixed column. -/
def reread : ℝ := 𝔼 u, 𝔼 v, 𝔼 u', F u v * F u' v
def loss : ℝ := 1 - reread F

def score (D : U → ℝ) : ℝ := 𝔼 u, 𝔼 v, D u * F u v
def best (u : U) : ℝ := if 0 ≤ row F u then 1 else -1

theorem score_le_gain (D : U → ℝ) (hD : ∀ u, IsSign (D u)) : score F D ≤ gain F := by
  refine expect_le_expect fun u _ => ?_
  rw [← mul_expect]
  change D u * row F u ≤ |row F u|
  rcases hD u with h | h
  · rw [h, one_mul]
    exact le_abs_self _
  · rw [h, neg_one_mul]
    exact neg_le_abs _

theorem best_attains : (∀ u, IsSign (best F u)) ∧ score F (best F) = gain F := by
  constructor
  · intro u
    unfold best IsSign
    split <;> simp
  · refine expect_congr rfl fun u _ => ?_
    rw [← mul_expect]
    change best F u * row F u = |row F u|
    unfold best
    split
    · rename_i h
      rw [one_mul, abs_of_nonneg h]
    · rename_i h
      rw [neg_one_mul, abs_of_neg (lt_of_not_ge h)]

/-- The conjugate score is the mean square of the column projection. -/
theorem reread_eq : reread F = 𝔼 v, (col F v) ^ 2 := by
  unfold reread
  rw [expect_comm]
  refine expect_congr rfl fun v _ => ?_
  rw [sq, col, Fintype.expect_mul_expect]

variable [Nonempty U] [Nonempty V]

/-- Binary success normalization, the specialization of TheoremG.gain at two. -/
theorem score_eq (hF : SignTable F) (D : U → ℝ) (hD : ∀ u, IsSign (D u)) :
    score F D = 2 * (𝔼 u, 𝔼 v, if D u = F u v then (1 : ℝ) else 0) - 1 := by
  have h (u : U) (v : V) :
      D u * F u v = 2 * (if D u = F u v then (1 : ℝ) else 0) - 1 := by
    rcases hF u v with h₁ | h₁ <;> rcases hD u with h₂ | h₂ <;> rw [h₁, h₂] <;> norm_num
  simp only [score, h, expect_sub_distrib, Fintype.expect_const, ← mul_expect]

omit [Nonempty V] in
/-- The centered real inequality uses the same complement on both rows. -/
theorem gain_le_variation (hc : Centered F) :
    gain F ≤ 𝔼 u, 𝔼 v, 𝔼 u', |F u v - F u' v| := by
  refine expect_le_expect fun u _ => ?_
  have h : (𝔼 v, 𝔼 u', (F u v - F u' v)) = row F u := by
    have hz : (𝔼 v, 𝔼 u', F u' v) = 0 := by
      rw [expect_comm]
      exact hc
    simp only [expect_sub_distrib, Fintype.expect_const, hz, sub_zero, row]
  rw [← h]
  exact (abs_expect_le _ _).trans (expect_le_expect fun _ _ => abs_expect_le _ _)

theorem loss_eq (hF : SignTable F) :
    loss F = (𝔼 u, 𝔼 v, 𝔼 u', |F u v - F u' v|) ∧
    loss F = 2 * (𝔼 u, 𝔼 v, 𝔼 u', if F u v ≠ F u' v then (1 : ℝ) else 0) := by
  have h (u u' : U) (v : V) :
      |F u v - F u' v| = 1 - F u v * F u' v ∧
      1 - F u v * F u' v = 2 * (if F u v ≠ F u' v then (1 : ℝ) else 0) := by
    rcases hF u v with h₁ | h₁ <;> rcases hF u' v with h₂ | h₂ <;> rw [h₁, h₂] <;> norm_num
  constructor
  · simp only [fun u u' v => (h u u' v).1, expect_sub_distrib, Fintype.expect_const,
      loss, reread]
  · calc
      loss F = 𝔼 u, 𝔼 v, 𝔼 u', (1 - F u v * F u' v) := by
        simp only [expect_sub_distrib, Fintype.expect_const, loss, reread]
      _ = _ := by simp only [fun u u' v => (h u u' v).2, ← mul_expect]

/-- Additive obstruction for every balanced sign table on a finite product. -/
theorem additive_bound (hc : Centered F) (hF : SignTable F) : gain F ≤ loss F :=
  (gain_le_variation F hc).trans_eq (loss_eq F hF).1.symm

/-! ## Orthogonal projections -/

def mixed (u : U) (v : V) : ℝ := F u v - row F u - col F v

theorem projections (hc : Centered F) :
    (∀ u, (𝔼 v, mixed F u v) = 0) ∧ (∀ v, (𝔼 u, mixed F u v) = 0) ∧
    (𝔼 u, 𝔼 v, row F u * col F v) = 0 := by
  have ha : (𝔼 u, row F u) = 0 := hc
  have hb : (𝔼 v, col F v) = 0 := by
    unfold col
    rw [expect_comm]
    exact hc
  refine ⟨fun u => ?_, fun v => ?_, ?_⟩
  · unfold mixed
    rw [expect_sub_distrib, hb, expect_sub_distrib, Fintype.expect_const, row, sub_self, sub_zero]
  · unfold mixed
    rw [expect_sub_distrib, Fintype.expect_const, expect_sub_distrib, ha, sub_zero, col, sub_self]
  · rw [← Fintype.expect_mul_expect, ha, zero_mul]

/-- The squared norms of the two projections and the orthogonal remainder. -/
theorem projection_identity (hc : Centered F) :
    (𝔼 u, (row F u) ^ 2) + (𝔼 v, (col F v) ^ 2) + (𝔼 u, 𝔼 v, (mixed F u v) ^ 2)
      = 𝔼 u, 𝔼 v, (F u v) ^ 2 := by
  obtain ⟨hu, hv, hab⟩ := projections F hc
  have haw : (𝔼 u, 𝔼 v, row F u * mixed F u v) = 0 := by
    simp only [← mul_expect, hu, mul_zero, Fintype.expect_const]
  have hbw : (𝔼 u, 𝔼 v, col F v * mixed F u v) = 0 := by
    rw [expect_comm]
    simp only [← mul_expect, hv, mul_zero, Fintype.expect_const]
  have expand (u : U) (v : V) : F u v ^ 2 =
      row F u ^ 2 + col F v ^ 2 + mixed F u v ^ 2 +
      2 * (row F u * col F v + row F u * mixed F u v + col F v * mixed F u v) := by
    unfold mixed
    ring
  simp only [expand, expect_add_distrib, Fintype.expect_const, ← mul_expect _ _ (2 : ℝ),
    hab, haw, hbw, add_zero, mul_zero]

omit [Nonempty V] in
theorem gain_sq_le : gain F ^ 2 ≤ 𝔼 u, row F u ^ 2 := by
  simpa only [gain, mul_one, sq_abs, one_pow, Fintype.expect_const] using
    expect_mul_sq_le_sq_mul_sq univ (fun u => |row F u|) (fun _ => (1 : ℝ))

/-- Quadratic bound from the two projections and Cauchy–Schwarz. -/
theorem quadratic_bound (hc : Centered F) (hF : SignTable F) :
    gain F ^ 2 + reread F ≤ 1 := by
  have hf (u : U) (v : V) : F u v ^ 2 = 1 := by
    rcases hF u v with h | h <;> rw [h] <;> norm_num
  have hw : 0 ≤ 𝔼 u, 𝔼 v, mixed F u v ^ 2 :=
    expect_nonneg fun _ _ => expect_nonneg fun _ _ => sq_nonneg _
  have he := projection_identity F hc
  simp only [hf, Fintype.expect_const] at he
  rw [reread_eq]
  linarith only [he, hw, gain_sq_le F]

end Scores

/-! ## Conditioning on the actual holdings -/

section Conditioning

variable {A B : Type*} [Fintype A] [Fintype B]

open Classical in
def atom (a : A) : ℝ := 𝔼 r, if r = a then (1 : ℝ) else 0

open Classical in
/-- The first factor is held. The second contains all unobserved inputs. -/
def conditional (a : A) (Y : A → B → ℝ) : ℝ :=
  (𝔼 r, 𝔼 b, if r = a then Y r b else 0) / atom a

theorem atom_eq (a : A) : atom a = 1 / (Fintype.card A : ℝ) := by
  classical
  rw [atom, Fintype.expect_eq_sum_div_card]
  simp

theorem conditional_eq (a : A) (Y : A → B → ℝ) : conditional a Y = 𝔼 b, Y a b := by
  classical
  let : Nonempty A := ⟨a⟩
  have h (b : B) : (𝔼 r, if r = a then Y r b else 0) = Y a b / (Fintype.card A : ℝ) := by
    rw [Fintype.expect_eq_sum_div_card]
    simp
  rw [conditional, atom_eq, expect_comm]
  simp only [h, ← expect_div]
  field_simp

end Conditioning

/-- A disturbance may use both complete inputs and the hidden kick.
It replaces the touched part of the conjugate input, leaving the rest fixed. -/
abbrev Disturbance (U V : Type*) := U → V → (U × V) → U → U

def after (L : Disturbance U V) (u : U) (v : V) (z : U × V) (k : U) : ℝ :=
  F (L u v z k) z.2

def FixedColumn (h : V) : Prop := ∀ s t, F s h = F t h

/-- Constancy characterizes retention on every completion for all confined changes. -/
theorem retention_iff (u : U) (z : U × V) :
    FixedColumn F z.2 ↔ ∀ L v k, after F L u v z k = F z.1 z.2 := by
  constructor
  · exact fun h L v k => h (L u v z k) z.1
  · intro h s t
    have hs := h (fun _ _ _ _ => s) z.2 u
    have ht := h (fun _ _ _ _ => t) z.2 u
    exact hs.trans ht.symm

section Records

variable [Fintype U] [Fintype V]

/-- Receiver holds only the corrected pointer. Unobserved inputs are v, z, k. -/
def receiverGain (u : U) : ℝ :=
  |conditional u (fun r (p : V × (U × V) × U) => F r p.1)|

/-- With the prior z also held, the unobserved inputs are v and k. -/
def heldMean (Y : U → V → (U × V) → U → ℝ) (u : U) (z : U × V) : ℝ :=
  conditional (u, z) (fun r (p : V × U) => Y r.1 p.1 r.2 p.2)

def jointGain (u : U) (z : U × V) : ℝ := |heldMean (fun r v _ _ => F r v) u z|
def heldLoss (L : Disturbance U V) (u : U) (z : U × V) : ℝ :=
  1 - |heldMean (after F L) u z|
def keep (L : Disturbance U V) (u : U) (z : U × V) : ℝ :=
  heldMean (fun r v w k => if after F L r v w k = F w.1 w.2 then 1 else 0) u z

theorem heldMean_eq (Y : U → V → (U × V) → U → ℝ) (u : U) (z : U × V) :
    heldMean Y u z = 𝔼 v, 𝔼 k, Y u v z k := by
  rw [heldMean, conditional_eq]
  exact expect_product univ univ _

theorem record_mass (u : U) (z : U × V) :
    atom (u, z) = 1 / ((Fintype.card U : ℝ) ^ 2 * Fintype.card V) ∧ 0 < atom (u, z) := by
  let : Nonempty U := ⟨u⟩
  let : Nonempty V := ⟨z.2⟩
  rw [atom_eq, Fintype.card_prod, Fintype.card_prod, Nat.cast_mul, Nat.cast_mul,
    ← mul_assoc, ← sq]
  exact ⟨rfl, by positivity⟩

theorem gains_eq (u : U) (z : U × V) :
    receiverGain F u = |row F u| ∧ jointGain F u z = |row F u| := by
  let : Nonempty U := ⟨u⟩
  let : Nonempty V := ⟨z.2⟩
  constructor
  · rw [receiverGain, conditional_eq, ← univ_product_univ, expect_product]
    simp only [Fintype.expect_const, row]
  · simp only [jointGain, heldMean_eq, Fintype.expect_const, row]

theorem protected_record (hF : SignTable F) (L : Disturbance U V) (u : U) (z : U × V)
    (h : FixedColumn F z.2) :
    heldMean (after F L) u z = F z.1 z.2 ∧ keep F L u z = 1 ∧ heldLoss F L u z = 0 := by
  let : Nonempty U := ⟨u⟩
  let : Nonempty V := ⟨z.2⟩
  have hk := (retention_iff F u z).mp h L
  have ha : |F z.1 z.2| = 1 := by
    rcases hF z.1 z.2 with e | e <;> rw [e] <;> norm_num
  simp only [keep, heldLoss, heldMean_eq, hk, Fintype.expect_const, ha, if_true, sub_self,
    and_self]

end Records

end CollectiveReadout

#print axioms CollectiveReadout.score_le_gain
#print axioms CollectiveReadout.best_attains
#print axioms CollectiveReadout.reread_eq
#print axioms CollectiveReadout.score_eq
#print axioms CollectiveReadout.gain_le_variation
#print axioms CollectiveReadout.loss_eq
#print axioms CollectiveReadout.additive_bound
#print axioms CollectiveReadout.projections
#print axioms CollectiveReadout.projection_identity
#print axioms CollectiveReadout.gain_sq_le
#print axioms CollectiveReadout.quadratic_bound
#print axioms CollectiveReadout.atom_eq
#print axioms CollectiveReadout.conditional_eq
#print axioms CollectiveReadout.retention_iff
#print axioms CollectiveReadout.heldMean_eq
#print axioms CollectiveReadout.record_mass
#print axioms CollectiveReadout.gains_eq
#print axioms CollectiveReadout.protected_record
