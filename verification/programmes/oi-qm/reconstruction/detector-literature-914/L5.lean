import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# Two sequential arrivals in one directional memory

The normalized two-port specialization of Michielsen, Jin and De Raedt
(2010), Eqs. 30–33. The overlap is the real part of the inner product of
unit messages. The map to a physical register needs the contacts in L5.md.
-/

noncomputable section
namespace QuietArrival

set_option autoImplicit false

def gap (t : ℝ) : ℝ := 2 * t * (1 - t)

def score (t z : ℝ) : ℝ := 1 - gap t * (1 - z)

theorem expansion (t z : ℝ) :
    t ^ 2 + (1 - t) ^ 2 + 2 * t * (1 - t) * z = score t z := by
  unfold score gap
  linarith

/-- False for click on equality, true for a strict click. -/
def miss (strict : Bool) (x r : ℝ) : Prop :=
  if strict then x ≤ r else x < r

def Draw (r : ℝ) : Prop := 0 ≤ r ∧ r < 1

structure Stock where
  g : ℝ
  b : ℝ
  q : ℝ
  p : ℝ
  memory : Draw g
  weight : 0 ≤ b ∧ b ≤ 1
  old : |q| ≤ 1
  probe : |p| ≤ 1

namespace Stock

variable (x : Stock)

/-- B weight after the first arrival. -/
def d : ℝ := x.g * x.b

/-- A weight after the second arrival. -/
def c : ℝ := x.g * (1 - x.d)

def test (strict : Bool) (r s : ℝ) : Prop :=
  miss strict (score x.d x.q) r ∧ miss strict (score x.d (-x.q)) r ∧
    ¬ (miss strict (score x.c x.p) s ↔ miss strict (score x.c (-x.p)) s)

private theorem range_d : Draw x.d :=
  ⟨mul_nonneg x.memory.1 x.weight.1,
    (mul_le_of_le_one_right x.memory.1 x.weight.2).trans_lt x.memory.2⟩

private theorem range_c : Draw x.c :=
  ⟨mul_nonneg x.memory.1 (sub_nonneg.mpr x.range_d.2.le),
    (mul_le_of_le_one_right x.memory.1 (sub_le_self 1 x.range_d.1)).trans_lt x.memory.2⟩

private theorem nonneg {t : ℝ} (ht : Draw t) : 0 ≤ gap t :=
  mul_nonneg (mul_nonneg (by norm_num) ht.1) (sub_nonneg.mpr ht.2.le)

private theorem pos {t : ℝ} (ht : Draw t) (h : 0 < t) : 0 < gap t :=
  mul_pos (mul_pos (by norm_num) h) (sub_pos.mpr ht.2)

private theorem extrema {t : ℝ} (ht : Draw t) (z : ℝ) :
    max (score t z) (score t (-z)) = score t |z| ∧
    min (score t z) (score t (-z)) = score t (-|z|) := by
  unfold score
  rcases le_total 0 z with hz | hz
  · have h := mul_nonneg (nonneg ht) hz
    rw [abs_of_nonneg hz]
    exact ⟨max_eq_left (by linarith only [h]), min_eq_right (by linarith only [h])⟩
  · have h := mul_nonpos_of_nonneg_of_nonpos (nonneg ht) hz
    rw [abs_of_nonpos hz, neg_neg]
    exact ⟨max_eq_right (by linarith only [h]), min_eq_left (by linarith only [h])⟩

private theorem mismatch (A B : Prop) : (¬(A ↔ B)) ↔ (A ∨ B) ∧ ¬(A ∧ B) := by
  by_cases a : A <;> by_cases b : B <;> simp [a, b]

/-- Exact intervals on a fixed tape. Either phase can have the higher score. -/
theorem intervals (strict : Bool) (r s : ℝ) :
    x.test strict r s ↔
    miss strict (score x.d |x.q|) r ∧ miss strict (score x.c (-|x.p|)) s ∧
      ¬miss strict (score x.c |x.p|) s := by
  unfold test
  rw [mismatch, ← (extrema x.range_d x.q).1, ← (extrema x.range_c x.p).2,
    ← (extrema x.range_c x.p).1]
  cases strict <;> simp [miss, and_assoc]

private theorem middle {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1) :
    ∃ r, Draw r ∧ a < r ∧ r < b := by
  refine ⟨(a+b)/2, ⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith

private theorem bounds {t z : ℝ} (ht : Draw t) (hz : |z| ≤ 1) :
    0 ≤ score t z ∧ score t z ≤ 1 := by
  have h := mul_nonneg (nonneg ht) (show 0 ≤ 1 + z by linarith [(abs_le.mp hz).1])
  unfold score
  constructor
  · unfold gap at h ⊢
    linarith only [h, sq_nonneg (1 - 2 * t)]
  · exact sub_le_self _ (mul_nonneg (nonneg ht) (sub_nonneg.mpr (abs_le.mp hz).2))

/-- Nonempty tape region. This is an existence statement, without a law on tapes. -/
theorem possible (strict : Bool) :
    (∃ r s, Draw r ∧ Draw s ∧ x.test strict r s) ↔
    0 < x.g ∧ 0 < x.b ∧ |x.q| < 1 ∧ x.p ≠ 0 := by
  constructor
  · rintro ⟨r, s, hr, _, h⟩
    obtain ⟨ha, hl, hu⟩ := (x.intervals strict r s).mp h
    have first : score x.d |x.q| < 1 := by
      cases strict
      · exact lt_trans ha hr.2
      · exact lt_of_le_of_lt ha hr.2
    refine ⟨lt_of_le_of_ne x.memory.1 ?_, lt_of_le_of_ne x.weight.1 ?_,
      lt_of_le_of_ne x.old ?_, ?_⟩
    · intro h0
      simp [score, gap, d, ← h0] at first
    · intro h0
      simp [score, gap, d, ← h0] at first
    · intro h1
      simp [score, h1] at first
    · intro hp
      apply hu
      simpa [hp] using hl
  · rintro ⟨hg, hb, hq, hp⟩
    have hd := pos x.range_d (mul_pos hg hb)
    have hc := pos x.range_c (mul_pos hg (sub_pos.mpr x.range_d.2))
    have ha : score x.d |x.q| < 1 :=
      sub_lt_self _ (mul_pos hd (sub_pos.mpr hq))
    have hsplit : score x.c (-|x.p|) < score x.c |x.p| := by
      unfold score
      linarith only [mul_pos hc (abs_pos.mpr hp)]
    obtain ⟨r, hr, ha', _⟩ := middle
      (bounds x.range_d (by rw [abs_abs]; exact x.old)).1 ha le_rfl
    obtain ⟨s, hs, hl, hu⟩ := middle
      (bounds x.range_c (by rw [abs_neg, abs_abs]; exact x.probe)).1 hsplit
      (bounds x.range_c (by rw [abs_abs]; exact x.probe)).2
    refine ⟨r, s, hr, hs, (x.intervals strict r s).mpr ?_⟩
    cases strict
    · exact ⟨ha', hl, not_lt.mpr hu.le⟩
    · exact ⟨ha'.le, hl.le, not_le.mpr hu⟩

/-- With a successful tape, when does even the earlier scalar score agree? -/
theorem scalar (strict : Bool) (r s : ℝ) (hr : Draw r) (hs : Draw s)
    (h : x.test strict r s) : score x.d x.q = score x.d (-x.q) ↔ x.q = 0 := by
  obtain ⟨hg, hb, _⟩ := (x.possible strict).mp ⟨r, s, hr, hs, h⟩
  have hd := pos x.range_d (mul_pos hg hb)
  unfold score
  constructor
  · intro he
    have hz : gap x.d * x.q = 0 := by linarith only [he]
    exact (mul_eq_zero.mp hz).resolve_left hd.ne'
  · intro hz
    rw [hz, neg_zero]

/-- Exactly when the second interval contains every positive admissible draw. -/
theorem everyPositive (strict : Bool) :
    (∀ s : ℝ, 0 < s → s < 1 →
      miss strict (score x.c (-|x.p|)) s ∧ ¬miss strict (score x.c |x.p|) s) ↔
      2 * x.c = 1 ∧ |x.p| = 1 := by
  have decomp :
      score x.c (-|x.p|) = (1 - 2 * x.c)^2 + gap x.c * (1 - |x.p|) := by
    unfold score gap
    linarith
  constructor
  · intro h
    have low := bounds x.range_c (show |(-|x.p|)| ≤ 1 by
      rw [abs_neg, abs_abs]
      exact x.probe)
    have zero : score x.c (-|x.p|) = 0 := by
      by_contra hn
      have hp := lt_of_le_of_ne low.1 (Ne.symm hn)
      have missHalf := (h (score x.c (-|x.p|) / 2)
        (by linarith only [hp]) (by linarith only [low.2])).1
      cases strict <;> simp [miss] at missHalf <;> linarith only [hp, missHalf]
    have n := mul_nonneg (nonneg x.range_c) (sub_nonneg.mpr x.probe)
    have sq := sq_nonneg (1 - 2 * x.c)
    have heart : (1 - 2 * x.c)^2 = 0 := by linarith only [decomp, zero, n, sq]
    have half : 2 * x.c = 1 := by linarith only [sq_eq_zero_iff.mp heart]
    have hc := pos x.range_c (by linarith only [half])
    have hz : gap x.c * (1 - |x.p|) = 0 := by linarith only [decomp, zero, heart]
    exact ⟨half, by linarith only [(mul_eq_zero.mp hz).resolve_left hc.ne']⟩
  · rintro ⟨half, align⟩ s hs hu
    have low : score x.c (-|x.p|) = 0 := by rw [decomp, half, align]; norm_num
    have high : score x.c |x.p| = 1 := by simp [score, align]
    rw [low, high]
    cases strict
    · exact ⟨hs, not_lt.mpr hu.le⟩
    · exact ⟨hs.le, not_le.mpr hu⟩

end Stock
end QuietArrival

#print axioms QuietArrival.expansion
#print axioms QuietArrival.Stock.intervals
#print axioms QuietArrival.Stock.possible
#print axioms QuietArrival.Stock.scalar
#print axioms QuietArrival.Stock.everyPositive
