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

/-! ## Majority and positive support -/

namespace Majority

/-- A word is the set of its positive coordinates. -/
abbrev W (j : ℕ) := Finset (Fin j)

variable {j m ℓ : ℕ}

def margin (w : W j) : ℤ := 2 * (w.card : ℤ) - j

/-- Majority is used on odd total sizes. -/
def label (u : W m) (v : W ℓ) : ℝ := if 0 < margin u + margin v then 1 else -1

/-- Smallest positive signed sum for a nonempty touched block. -/
def target (m : ℕ) : ℤ := if m % 2 = 1 then 1 else 2

private theorem margin_bounds (w : W j) : -(j : ℤ) ≤ margin w ∧ margin w ≤ j := by
  have := card_finset_fin_le w
  unfold margin
  omega

private theorem margin_compl (w : W j) : margin wᶜ = -margin w := by
  have := card_finset_fin_le w
  rw [margin, card_compl, Fintype.card_fin, margin]
  omega

private theorem average_compl (f : W j → ℝ) : (𝔼 w, f wᶜ) = 𝔼 w, f w := by
  let e : Equiv.Perm (W j) := ⟨compl, compl, compl_compl, compl_compl⟩
  exact Fintype.expect_equiv e _ _ fun _ => rfl

private theorem no_tie (hn : Odd (m + ℓ)) (u : W m) (v : W ℓ) : margin u + margin v ≠ 0 := by
  obtain ⟨i, hi⟩ := hn
  unfold margin
  omega

private theorem row_compl (hn : Odd (m + ℓ)) (u : W m) :
    row (@label m ℓ) uᶜ = -row (@label m ℓ) u := by
  rw [row, ← average_compl, row, ← expect_neg_distrib]
  refine expect_congr rfl fun v _ => ?_
  have := no_tie hn u v
  rw [label, label, margin_compl, margin_compl]
  by_cases h : 0 < margin u + margin v
  · rw [if_pos h, if_neg (by omega)]
  · rw [if_neg h, if_pos (by omega), neg_neg]

theorem signs (m ℓ : ℕ) : SignTable (@label m ℓ) := by
  intro u v
  unfold IsSign label
  split <;> simp

theorem balanced (hn : Odd (m + ℓ)) : Centered (@label m ℓ) := by
  have h := average_compl (row (@label m ℓ))
  simp only [row_compl hn, expect_neg_distrib] at h
  change (𝔼 u, row (@label m ℓ) u) = 0
  linarith only [h]

theorem outside_fixed (h : W ℓ) (hm : (m : ℤ) < |margin h|) :
    FixedColumn (@label m ℓ) h := by
  intro s t
  have hs := margin_bounds s
  have ht := margin_bounds t
  unfold label
  rcases lt_abs.mp hm with hp | hp
  · rw [if_pos (by omega), if_pos (by omega)]
  · rw [if_neg (by omega), if_neg (by omega)]

/-- Probability under the full held pair, before the later reread. -/
def eventMass (m ℓ : ℕ) : ℝ :=
  𝔼 u : W m, 𝔼 z : W m × W ℓ,
    if |margin u| = target m ∧ (m : ℤ) < |margin z.2| then (1 : ℝ) else 0

private theorem target_exists (hm : 1 ≤ m) : ∃ u : W m, |margin u| = target m := by
  have hn : (powersetCard (m / 2 + 1) (univ : W m)).Nonempty :=
    powersetCard_nonempty.mpr (by
      rw [Finset.card_fin]
      omega)
  obtain ⟨u, hu⟩ := hn
  have hu' := mem_powersetCard_univ.mp hu
  have he : margin u = target m := by
    unfold margin target
    split <;> omega
  refine ⟨u, ?_⟩
  rw [he, abs_of_nonneg]
  unfold target
  split <;> norm_num

theorem event_mass (hm : 1 ≤ m) (hl : m < ℓ) :
    eventMass m ℓ =
      (𝔼 u : W m, if |margin u| = target m then (1 : ℝ) else 0) *
      (𝔼 h : W ℓ, if (m : ℤ) < |margin h| then (1 : ℝ) else 0) ∧
    0 < eventMass m ℓ := by
  constructor
  · rw [eventMass, Fintype.expect_mul_expect]
    refine expect_congr rfl fun u _ => ?_
    let e (h : W ℓ) := if |margin u| = target m ∧ (m : ℤ) < |margin h| then (1 : ℝ) else 0
    have hh : (𝔼 z : W m × W ℓ, e z.2) = 𝔼 h, e h :=
      (expect_product' univ univ (fun (_ : W m) h => e h)).trans (Fintype.expect_const _)
    refine hh.trans (expect_congr rfl fun h _ => ?_)
    unfold e
    by_cases hu : |margin u| = target m <;> simp [hu]
  · obtain ⟨u, hu⟩ := target_exists hm
    have hh : (m : ℤ) < |margin (univ : W ℓ)| := by
      apply lt_of_lt_of_le _ (le_abs_self _)
      rw [margin, Finset.card_fin]
      omega
    refine expect_pos' (fun _ _ => expect_nonneg fun _ _ => ?_) ⟨u, mem_univ _, ?_⟩
    · split <;> norm_num
    · refine expect_pos' (fun _ _ => ?_) ⟨(∅, univ), mem_univ _, ?_⟩
      · split <;> norm_num
      · rw [if_pos ⟨hu, hh⟩]
        exact zero_lt_one

/-! ### Gain at the stipulated holdings -/

/-- Probability that a fresh outside sum lies strictly between the margins. -/
def band (ℓ : ℕ) (q : ℤ) : ℝ :=
  𝔼 v : W ℓ, if |margin v| < q then (1 : ℝ) else 0

private theorem band_nonneg (ℓ : ℕ) (q : ℤ) : 0 ≤ band ℓ q := by
  refine expect_nonneg fun _ _ => ?_
  split <;> norm_num

private theorem paired (hn : Odd (m + ℓ)) (u : W m) (hu : 0 ≤ margin u) (v : W ℓ) :
    label u v + label u vᶜ = 2 * (if |margin v| < margin u then (1 : ℝ) else 0) := by
  have hp := no_tie hn u v
  have hm := no_tie hn u vᶜ
  rw [margin_compl] at hm
  rw [label, label, margin_compl]
  by_cases h : |margin v| < margin u
  · rw [if_pos h]
    have := abs_lt.mp h
    rw [if_pos (by omega), if_pos (by omega)]
    norm_num
  · rw [if_neg h]
    rw [abs_lt] at h
    by_cases hs : 0 < margin u + margin v
    · rw [if_pos hs, if_neg (by omega)]
      norm_num
    · rw [if_neg hs, if_pos (by omega)]
      norm_num

private theorem row_nonneg_margin (hn : Odd (m + ℓ)) (u : W m) (hu : 0 ≤ margin u) :
    row (@label m ℓ) u = band ℓ (margin u) := by
  have h : (𝔼 v : W ℓ, (label u v + label u vᶜ)) = 2 * band ℓ (margin u) := by
    simp only [paired hn u hu, ← mul_expect, band]
  rw [expect_add_distrib, average_compl (label u)] at h
  unfold row
  linarith only [h]

theorem abs_row (hn : Odd (m + ℓ)) (u : W m) :
    |row (@label m ℓ) u| = band ℓ |margin u| := by
  by_cases h : 0 ≤ margin u
  · rw [row_nonneg_margin hn u h, abs_of_nonneg h, abs_of_nonneg (band_nonneg _ _)]
  · have hp : 0 ≤ margin uᶜ := by
      rw [margin_compl]
      omega
    rw [← abs_neg, ← row_compl hn, row_nonneg_margin hn uᶜ hp, abs_of_nonneg (band_nonneg _ _),
      margin_compl, abs_of_neg (lt_of_not_ge h)]

/-- The central layer of 2j votes, under independent fair signs. -/
def central (j : ℕ) : ℝ := (Nat.centralBinom j : ℝ) / 4 ^ j

private theorem layer (n r : ℕ) :
    (𝔼 w : W n, if w.card = r then (1 : ℝ) else 0) = (Nat.choose n r : ℝ) / 2 ^ n := by
  simp only [Fintype.expect_eq_sum_div_card, sum_boole, univ_filter_card_eq,
    card_powersetCard, Finset.card_fin, Fintype.card_finset, Fintype.card_fin, Nat.cast_pow,
    Nat.cast_ofNat]

theorem band_even (j : ℕ) : band (2 * j) 1 = central j := by
  have h (v : W (2 * j)) : |margin v| < 1 ↔ v.card = j := by
    rw [abs_lt, margin]
    omega
  simp only [band, h, layer, central, Nat.centralBinom_eq_two_mul_choose, pow_mul]
  norm_num

theorem band_odd (j : ℕ) : band (2 * j + 1) 2 = 2 * central (j + 1) := by
  have h (v : W (2 * j + 1)) : (if |margin v| < 2 then (1 : ℝ) else 0) =
      (if v.card = j then 1 else 0) + (if v.card = j + 1 then 1 else 0) := by
    simp only [abs_lt, margin]
    by_cases hj : v.card = j
    · rw [if_pos (by omega), if_pos hj, if_neg (by omega), add_zero]
    · rw [if_neg hj, zero_add]
      by_cases hs : v.card = j + 1
      · rw [if_pos (by omega), if_pos hs]
      · rw [if_neg (by omega), if_neg hs]
  simp only [band, h, expect_add_distrib, layer, Nat.choose_symm_half]
  rw [central, Nat.centralBinom_eq_two_mul_choose, show 2 * (j + 1) = 2 * j + 1 + 1 by omega,
    Nat.choose_succ_succ', Nat.choose_symm_half, Nat.cast_add, pow_succ, pow_mul,
    show (2 : ℝ) ^ 2 = 4 by norm_num, pow_succ]
  ring

private theorem central_pos (j : ℕ) : 0 < central j := by
  exact div_pos (by exact_mod_cast Nat.centralBinom_pos j) (by positivity)

private theorem central_step (j : ℕ) :
    (2 * (j : ℝ) + 2) * central (j + 1) = (2 * (j : ℝ) + 1) * central j := by
  have h : ((j : ℝ) + 1) * Nat.centralBinom (j + 1) =
      2 * (2 * (j : ℝ) + 1) * Nat.centralBinom j := by
    exact_mod_cast Nat.succ_mul_centralBinom_succ j
  unfold central
  rw [pow_succ]
  field_simp
  linarith only [h]

theorem central_bound (j : ℕ) : (2 * (j : ℝ) + 1) * central j ^ 2 ≤ 1 := by
  induction j with
  | zero => norm_num [central]
  | succ j ih =>
    rw [Nat.cast_succ]
    apply le_of_mul_le_mul_left _ (show 0 < (2 * (j : ℝ) + 2) ^ 2 by positivity)
    calc
      _ = (2 * (j : ℝ) + 3) * ((2 * j + 2) * central (j + 1)) ^ 2 := by ring
      _ = (2 * (j : ℝ) + 3) * (2 * j + 1) * ((2 * j + 1) * central j ^ 2) := by
        rw [central_step]
        ring
      _ ≤ (2 * (j : ℝ) + 3) * (2 * j + 1) * 1 := mul_le_mul_of_nonneg_left ih (by positivity)
      _ ≤ _ := by linarith only

/-- Both parity cases give positive gain with a bound uniform in the touched size. -/
theorem target_bound (hn : Odd (m + ℓ)) :
    0 < band ℓ (target m) ∧ ((ℓ : ℝ) + 1) * band ℓ (target m) ^ 2 ≤ 4 := by
  obtain ⟨k, hk⟩ := hn
  by_cases hm : m % 2 = 1
  · obtain ⟨j, rfl⟩ : ∃ j, ℓ = 2 * j := ⟨ℓ / 2, by omega⟩
    rw [target, if_pos hm, band_even]
    refine ⟨central_pos _, ?_⟩
    rw [Nat.cast_mul, Nat.cast_ofNat]
    exact (central_bound j).trans (by norm_num)
  · obtain ⟨j, rfl⟩ : ∃ j, ℓ = 2 * j + 1 := ⟨ℓ / 2, by omega⟩
    rw [target, if_neg hm, band_odd]
    refine ⟨mul_pos (by norm_num) (central_pos _), ?_⟩
    have hb := central_bound (j + 1)
    rw [Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat, Nat.cast_one]
    rw [Nat.cast_add, Nat.cast_one] at hb
    linarith only [hb, sq_nonneg (central (j + 1))]

/-- On a positive-mass event the full prior and raw read protect the sign against
every confined disturbance. Both gain conventions give the same finite bound. -/
theorem protected_majority (hm : 1 ≤ m) (hl : m < ℓ) (hn : Odd (m + ℓ)) :
    0 < eventMass m ℓ ∧
    ∀ (L : Disturbance (W m) (W ℓ)) (u : W m) (z : W m × W ℓ),
      |margin u| = target m → (m : ℤ) < |margin z.2| →
      keep label L u z = 1 ∧ heldLoss label L u z = 0 ∧
      0 < receiverGain (@label m ℓ) u ∧ receiverGain (@label m ℓ) u = jointGain label u z ∧
      jointGain label u z = band ℓ (target m) ∧
      ((ℓ : ℝ) + 1) * receiverGain (@label m ℓ) u ^ 2 ≤ 4 := by
  refine ⟨(event_mass hm hl).2, fun L u z hu hh => ?_⟩
  obtain ⟨_, hk, hd⟩ := protected_record label (signs m ℓ) L u z (outside_fixed z.2 hh)
  obtain ⟨hg, hg'⟩ := gains_eq label u z
  rw [hg, hg', abs_row hn, hu]
  exact ⟨hk, hd, (target_bound hn).1, rfl, rfl, (target_bound hn).2⟩

end Majority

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
#print axioms CollectiveReadout.Majority.signs
#print axioms CollectiveReadout.Majority.balanced
#print axioms CollectiveReadout.Majority.outside_fixed
#print axioms CollectiveReadout.Majority.event_mass
#print axioms CollectiveReadout.Majority.abs_row
#print axioms CollectiveReadout.Majority.band_even
#print axioms CollectiveReadout.Majority.band_odd
#print axioms CollectiveReadout.Majority.central_bound
#print axioms CollectiveReadout.Majority.target_bound
#print axioms CollectiveReadout.Majority.protected_majority
