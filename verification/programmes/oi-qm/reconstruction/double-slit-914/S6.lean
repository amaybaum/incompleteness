import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# Two contacts on angle-dependent threshold stock

One row fixes the magnitudes x and y of the polarization coordinates and
the signal gap g. The two partner factors may be conditional fractions.
For a fixed partner gap they are the indicators of the two acceptance bands.
The two signs of X are balanced conditional on the remaining stock.
-/

noncomputable section

namespace AngleStock

set_option autoImplicit false

structure Row where
  g : ℝ
  x : ℝ
  y : ℝ
  e : ℝ
  t : ℝ
  w : ℝ
  pos : 0 < w
  hx : 0 ≤ x ∧ x ≤ 1
  hy : 0 ≤ y ∧ y ≤ 1
  circle : x ^ 2 + y ^ 2 = 1
  he : e ≤ 1
  ht : t ≤ 1

def edge (z : Row) (d : ℝ) : ℝ := if z.g ≤ d then 1 else 0

def low (z : Row) (L K : ℝ) : ℝ := edge z (2 * L - K * z.x)
def high (z : Row) (L K : ℝ) : ℝ := edge z (2 * L + K * z.x)

def contrast (z : Row) (L K : ℝ) : ℝ := z.e * (high z L K - low z L K)

def active (z : Row) (L : ℝ) : Prop :=
  L * (1 - z.y) / 2 < z.g ∧ z.g ≤ L * (1 + z.y) / 2

def path (z : Row) (L : ℝ) : ℝ :=
  if L * (1 - z.y) / 2 < z.g ∧ z.g ≤ L * (1 + z.y) / 2 then z.t else 0

def loss (z : Row) (L K : ℝ) : ℝ :=
  if 2 * L - K < z.g ∧ z.g ≤ L ∧ (z.g ≤ L / 4 ∨ 15 * L / 16 < z.g) then 1 else 0

private theorem monotone_edge (z : Row) {a b : ℝ} (hab : a ≤ b) : edge z a ≤ edge z b := by
  unfold edge
  split
  · rename_i ha
    rw [if_pos (ha.trans hab)]
  · split <;> linarith

private theorem path_le (z : Row) (L : ℝ) (hl : 0 < L) : path z L ≤ edge z L := by
  unfold path edge
  split
  · rename_i h
    have hg : z.g ≤ L := by linarith [h.2, mul_le_mul_of_nonneg_left z.hy.2 hl.le]
    rw [if_pos hg]
    exact z.ht
  · split <;> linarith

/-- Near either end of the path interval an active path response forces
the lower of the two marked signal doses to cross threshold. -/
theorem forced_lower (z : Row) (L K : ℝ) (hl : 0 < L) (hk : K ≤ 2 * L)
    (hg : z.g ≤ L) (ext : z.g ≤ L / 4 ∨ 15 * L / 16 < z.g) (p : active z L) :
    z.g ≤ 2 * L - K * z.x := by
  by_contra h
  have notLow := lt_of_not_ge h
  have hxk := mul_le_mul_of_nonneg_right hk z.hx.1
  rcases ext with small | large
  · have hx : 7 / 8 < z.x := by
      by_contra h'
      linarith [mul_le_mul_of_nonneg_left (le_of_not_gt h') hl.le]
    have hy : 1 / 2 < z.y := by
      by_contra h'
      linarith [p.1, mul_le_mul_of_nonneg_left (le_of_not_gt h') hl.le]
    nlinarith only [z.circle, hx, hy]
  · have hx : 1 / 2 < z.x := by
      by_contra h'
      linarith [mul_le_mul_of_nonneg_left (le_of_not_gt h') hl.le]
    have hy : 7 / 8 < z.y := by
      by_contra h'
      linarith [p.2, mul_le_mul_of_nonneg_left (le_of_not_gt h') hl.le]
    nlinarith only [z.circle, hx, hy]

private theorem charge (z : Row) (L K : ℝ) (hl : 0 < L) (hk : 0 ≤ K) (hk' : K ≤ 2 * L) :
    edge z (2 * L - K) + loss z L K + path z L ≤ low z L K + edge z L := by
  have pm := path_le z L hl
  have em : edge z (2 * L - K) ≤ low z L K :=
    monotone_edge z (by linarith [mul_le_mul_of_nonneg_left z.hx.2 hk])
  unfold loss
  split
  · rename_i h
    obtain ⟨hs, hg, ext⟩ := h
    have a : edge z (2 * L - K) = 0 := if_neg (not_le.mpr hs)
    have b : edge z L = 1 := if_pos hg
    by_cases p : active z L
    · have l : low z L K = 1 := if_pos (forced_lower z L K hl hk' hg ext p)
      linarith
    · have q : path z L = 0 := if_neg p
      linarith
  · linarith

def mass (xs : List Row) (f : Row → ℝ) : ℝ := (xs.map fun z => z.w * f z).sum

private theorem budget (xs : List Row) (L K : ℝ) (hl : 0 < L) (hk : 0 ≤ K) (hk' : K ≤ 2 * L) :
    mass xs (fun z => contrast z L K) + 2 * (mass xs (fun z => edge z (2 * L - K)) +
      mass xs (fun z => loss z L K) + mass xs (fun z => path z L)) ≤
      mass xs (fun z => high z L K + low z L K) + 2 * mass xs (fun z => edge z L) := by
  induction xs with
  | nil => simp [mass]
  | cons z zs ih =>
    have hm : low z L K ≤ high z L K :=
      monotone_edge z (by linarith [mul_nonneg hk z.hx.1])
    have hc : contrast z L K ≤ high z L K - low z L K := by
      unfold contrast
      simpa only [one_mul] using mul_le_mul_of_nonneg_right z.he (sub_nonneg.mpr hm)
    simp only [mass, List.map_cons, List.sum_cons] at ih ⊢
    linarith only [ih, mul_le_mul_of_nonneg_left hc z.pos.le,
      mul_le_mul_of_nonneg_left (charge z L K hl hk hk') z.pos.le]

/-- Only two marginal signal calibrations and the measured-form marked total
are used. A and T denote normalized model responses. -/
theorem overlap_bound (xs : List Row) (L K A T : ℝ) (hl : 0 < L) (hk : 0 ≤ K) (hk' : K ≤ 2 * L)
    (first : mass xs (fun z => edge z (2 * L - K)) = 2 * L - K)
    (second : mass xs (fun z => edge z L) = L)
    (marked : mass xs (fun z => high z L K + low z L K) = 4 * L)
    (ha : mass xs (fun z => contrast z L K) = 2 * K * A)
    (ht : mass xs (fun z => path z L) = L * T) :
    mass xs (fun z => loss z L K) ≤ K * (1 - A) + L * (1 - T) := by
  linarith only [budget xs L K hl hk hk', first, second, marked, ha, ht]

/-- A product partner read on the path band alone makes full path response
force y = 1 on every row seen at dose L. -/
theorem full_path (xs : List Row) (L : ℝ) (hl : 0 < L)
    (prod : ∀ z ∈ xs, z.t = z.y)
    (full : mass xs (fun z => path z L) = mass xs (fun z => edge z L)) :
    ∀ z ∈ xs, z.g ≤ L → z.x = 0 := by
  have bound (ys : List Row) : mass ys (fun z => path z L) ≤ mass ys (fun z => edge z L) := by
    induction ys with
    | nil => simp [mass]
    | cons z zs ih =>
      simp only [mass, List.map_cons, List.sum_cons] at ih ⊢
      exact add_le_add (mul_le_mul_of_nonneg_left (path_le z L hl) z.pos.le) ih
  induction xs with
  | nil => simp
  | cons z zs ih =>
    rw [List.forall_mem_cons] at prod ⊢
    have hi := bound zs
    simp only [mass, List.map_cons, List.sum_cons] at full hi
    have he : z.w * path z L = z.w * edge z L := by
      linarith only [hi, full, mul_le_mul_of_nonneg_left (path_le z L hl) z.pos.le]
    constructor
    · intro hg
      have h := mul_left_cancel₀ z.pos.ne' he
      rw [show edge z L = 1 from if_pos hg] at h
      unfold path at h
      split at h
      · nlinarith [prod.1, z.circle]
      · linarith
    · apply ih prod.2
      simp only [mass]
      linarith only [he, full]

end AngleStock

end

#print axioms AngleStock.forced_lower
#print axioms AngleStock.overlap_bound
#print axioms AngleStock.full_path
