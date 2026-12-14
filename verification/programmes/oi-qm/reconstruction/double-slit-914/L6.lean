import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Two transmission settings on the same detector stock

One isolated pair, fixed delivery times accepted by the gate if both edges fire.
The two threshold gaps may be correlated. Weights are per opportunity.
All comparisons reuse the entire list of starts.
-/

noncomputable section

namespace PlateContact

set_option autoImplicit false

structure Start where
  g : ℝ
  h : ℝ
  w : ℝ
  pos : 0 < w

def edge (z : Start) (a : ℝ) : ℝ := if z.g ≤ a then z.w else 0

def pair (z : Start) (a p : ℝ) : ℝ := if z.h ≤ p then edge z a else 0

def singles (xs : List Start) (a : ℝ) : ℝ := (xs.map fun z => edge z a).sum

def joint (xs : List Start) (a p : ℝ) : ℝ := (xs.map fun z => pair z a p).sum

def strip (xs : List Start) (a b l u : ℝ) : ℝ :=
  (joint xs b u - joint xs b l) - (joint xs a u - joint xs a l)

private theorem split_head (xs : List Start) (z : Start) (a b l u : ℝ) (hp : l ≤ u) :
    strip (z :: xs) a b l u =
      (if l < z.h ∧ z.h ≤ u then edge z b - edge z a else 0) + strip xs a b l u := by
  simp only [strip, joint, List.map_cons, List.sum_cons]
  by_cases hl : z.h ≤ l
  · simp only [pair, hl, hl.trans hp, not_lt.mpr hl, false_and, if_false, if_true]
    ring
  · by_cases hu : z.h ≤ u
    · simp only [pair, hl, hu, lt_of_not_ge hl, true_and, if_false, if_true]
      ring
    · simp only [pair, hl, hu, and_false, if_false]
      ring

/-- Exact threshold endpoints and the support condition for equality. -/
theorem strip_test (xs : List Start) (a b l u : ℝ) (hs : a ≤ b) (hp : l ≤ u) :
    0 ≤ strip xs a b l u ∧ strip xs a b l u ≤ singles xs b - singles xs a ∧
    (strip xs a b l u = singles xs b - singles xs a ↔
      ∀ z ∈ xs, a < z.g → z.g ≤ b → l < z.h ∧ z.h ≤ u) := by
  induction xs with
  | nil => simp [strip, joint, singles]
  | cons z zs ih =>
    obtain ⟨hlo, hhi, heq⟩ := ih
    have step : ∀ t, singles (z :: zs) t = edge z t + singles zs t := by
      intro t
      simp [singles]
    rw [split_head zs z a b l u hp, step, step, List.forall_mem_cons, ← heq]
    by_cases h1 : z.g ≤ a
    · simp only [edge, h1, h1.trans hs, if_true, sub_self, ite_self, not_lt.mpr h1,
        false_implies, true_and]
      refine ⟨by linarith, by linarith, ⟨fun _ => by linarith, fun _ => by linarith⟩⟩
    · by_cases h2 : z.g ≤ b
      · simp only [edge, h1, h2, if_false, if_true, lt_of_not_ge h1, true_implies]
        have hz := z.pos
        split
        · rename_i inside
          refine ⟨by linarith, by linarith, ?_, ?_⟩
          · intro e
            exact ⟨inside, by linarith⟩
          · rintro ⟨_, e⟩
            linarith
        · rename_i outside
          refine ⟨by linarith, by linarith, ?_, ?_⟩
          · intro e
            exfalso
            linarith
          · rintro ⟨inside, _⟩
            exact (outside inside).elim
      · simp only [edge, h1, h2, if_false, sub_self, ite_self, false_implies,
          implies_true, true_and]
        refine ⟨by linarith, by linarith, ⟨fun _ => by linarith, fun _ => by linarith⟩⟩

def lo (t : ℝ) : ℝ := (1 - t) / 2
def hi (t : ℝ) : ℝ := (1 + t) / 2

/-- B ± K t are the two signal doses. Partner doses are (1 ± t)/2. -/
def coeff (xs : List Start) (B K t : ℝ) : ℝ :=
  strip xs (B - K * t) (B + K * t) (lo t) (hi t) / (2 * K)

/-- Only an upper bound on the signal increment at these two doses is needed. -/
def calibrated (xs : List Start) (B K t : ℝ) : Prop :=
  singles xs (B + K * t) - singles xs (B - K * t) ≤ 2 * K * t

theorem coeff_test (xs : List Start) (B K t : ℝ) (hk : 0 < K) (ht : 0 ≤ t)
    (hcal : calibrated xs B K t) : 0 ≤ coeff xs B K t ∧ coeff xs B K t ≤ t := by
  have hh : 0 < 2 * K := by linarith
  have h := strip_test xs (B - K * t) (B + K * t) (lo t) (hi t)
    (by linarith [mul_nonneg hk.le ht]) (by unfold lo hi; linarith)
  unfold coeff
  refine ⟨div_nonneg h.1 hh.le, (div_le_iff₀ hh).mpr ?_⟩
  rw [mul_comm t]
  exact h.2.1.trans hcal

/-- x and y are the magnitudes of the two real polarization coordinates.
For the isolated-slit check take both the center and scale equal to M. -/
theorem two_contacts (xs : List Start) (B K M x y : ℝ) (hk : 0 < K) (hm : 0 < M)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hxy : x ^ 2 + y ^ 2 = 1)
    (hw : calibrated xs B K x) (hp : calibrated xs M M y) :
    coeff xs B K x ^ 2 + coeff xs M M y ^ 2 ≤ 1 := by
  obtain ⟨ha, hb⟩ := coeff_test xs B K x hk hx hw
  obtain ⟨hc, hd⟩ := coeff_test xs M M y hm hy hp
  rw [← hxy]
  exact add_le_add (pow_le_pow_left₀ ha hb 2) (pow_le_pow_left₀ hc hd 2)

/-- Product response suffices on the tested rectangle alone. -/
theorem product_read (xs : List Start) (B K t : ℝ) (hk : 0 < K)
    (h : ∀ a ∈ [B - K * t, B + K * t], ∀ p ∈ [lo t, hi t], joint xs a p = a * p) :
    coeff xs B K t = t ^ 2 := by
  unfold coeff strip
  rw [h (B + K * t) (by simp) (hi t) (by simp),
      h (B + K * t) (by simp) (lo t) (by simp),
      h (B - K * t) (by simp) (hi t) (by simp),
      h (B - K * t) (by simp) (lo t) (by simp)]
  apply (div_eq_iff (by linarith : 2 * K ≠ 0)).mpr
  unfold lo hi
  ring

/-- A fixed cyclic shift of the signal gap. -/
def shift (g : ℝ) : ℝ := if g ≤ 4 / 5 then g + 1 / 5 else g - 4 / 5

/-- The same gap coupling attains the upper bound throughout this range.
The hypothesis on singles concerns only one increment. -/
theorem shifted_read (xs : List Start) (B K t : ℝ) (hk : 0 < K) (ht : 3 / 5 ≤ t)
    (small : B + K * t ≤ 3 / 5)
    (law : ∀ z ∈ xs, 0 < z.g ∧ z.h = shift z.g)
    (cal : singles xs (B + K * t) - singles xs (B - K * t) = 2 * K * t) :
    coeff xs B K t = t := by
  have h := strip_test xs (B - K * t) (B + K * t) (lo t) (hi t)
    (by linarith [mul_nonneg hk.le (by linarith : 0 ≤ t)]) (by unfold lo hi; linarith)
  have inner : ∀ z ∈ xs, B - K * t < z.g → z.g ≤ B + K * t → lo t < z.h ∧ z.h ≤ hi t := by
    intro z hz _ hg
    obtain ⟨hpos, eq⟩ := law z hz
    rw [eq, shift, if_pos (by linarith : z.g ≤ 4 / 5)]
    unfold lo hi
    constructor <;> linarith
  unfold coeff
  rw [h.2.2.mpr inner, cal]
  apply (div_eq_iff (by linarith : 2 * K ≠ 0)).mpr
  ring

end PlateContact

end

#print axioms PlateContact.strip_test
#print axioms PlateContact.coeff_test
#print axioms PlateContact.two_contacts
#print axioms PlateContact.product_read
#print axioms PlateContact.shifted_read
