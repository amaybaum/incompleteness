/- First-order step of the classification theorem, any number of directions (index type I), over the rationals.
   One cell: a linear map X on (1, a) with blocks x00, x0 i, y i, m i j. "Zero of a reading": the reading that excludes
   the state a must have zero rate: x00 + sum x0 a - sum a y - sum a m a = 0. Only vectors a supported on one or two axes are used. -/
def Rate2 {I : Type} (x00 : Rat) (x0 y : I → Rat) (m : I → I → Rat) (i j : I) (c s : Rat) : Rat :=
  x00 + (c * x0 i + s * x0 j) - (c * y i + s * y j)
    - (c * c * m i i + c * s * (m i j + m j i) + s * s * m j j)

theorem one_cell {I : Type} (x00 : Rat) (x0 y : I → Rat) (m : I → I → Rat)
    (h : ∀ i j c s, i ≠ j → c * c + s * s = 1 → Rate2 x00 x0 y m i j c s = 0) :
    ∀ i j, i ≠ j → x0 i = y i ∧ m i i = x00 ∧ m i j = - m j i := by
  intro i j hij
  have h1 := h i j 1 0 hij (by decide +kernel)
  have h2 := h i j (-1) 0 hij (by decide +kernel)
  have h3 := h i j 0 1 hij (by decide +kernel)
  have h4 := h i j 0 (-1) hij (by decide +kernel)
  have h5 := h i j (3/5) (4/5) hij (by decide +kernel)
  have h6 := h i j (-3/5) (-4/5) hij (by decide +kernel)
  simp only [Rate2] at h1 h2 h3 h4 h5 h6
  refine ⟨?_, ?_, ?_⟩ <;> grind

/-- a bilinear quantity n00 + c n0 + b n0' + c n b that vanishes for all pure c = ± axis, b = ± axis has all blocks zero -/
theorem bilinear_zero (n00 p q r : Rat)
    (h : ∀ c b : Rat, c * c = 1 → b * b = 1 → n00 + c * p + b * q + c * b * r = 0) :
    n00 = 0 ∧ p = 0 ∧ q = 0 ∧ r = 0 := by
  have h1 := h 1 1 (by decide +kernel) (by decide +kernel)
  have h2 := h 1 (-1) (by decide +kernel) (by decide +kernel)
  have h3 := h (-1) 1 (by decide +kernel) (by decide +kernel)
  have h4 := h (-1) (-1) (by decide +kernel) (by decide +kernel)
  refine ⟨?_, ?_, ?_, ?_⟩ <;> grind

/-- Pair: for each fixed preparation b and reading c of cell 2 the induced map on cell 1 obeys the one-cell condition,
    so each induced map is (multiple of 1) + turn + boost. K is any type of settings (b,c). -/
theorem pair_first {I K : Type} (x00 : K → Rat) (x0 y : K → I → Rat) (m : K → I → I → Rat)
    (h : ∀ k i j c s, i ≠ j → c * c + s * s = 1 → Rate2 (x00 k) (x0 k) (y k) (m k) i j c s = 0) :
    ∀ k i j, i ≠ j → x0 k i = y k i ∧ m k i i = x00 k ∧ m k i j = - m k j i :=
  fun k => one_cell (x00 k) (x0 k) (y k) (m k) (h k)

/-- Second order, turn of cell 1 driven by a reading of cell 2 with no reaction (J_A x B_w), any dimension:
    v = A a is the velocity (norm square q = |v|^2), b perpendicular to w. The excluded outcome gets rate -q|w|^2/4. -/
theorem one_sided_excluded (q w2 : Rat) (hq : 0 < q) (hw : 0 < w2) : ¬ (0 ≤ -(q * w2) / 4) := by
  have := Rat.mul_pos hq hw
  grind
#print axioms one_cell
#print axioms bilinear_zero
#print axioms pair_first
#print axioms one_sided_excluded
