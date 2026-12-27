/- One relation in three forms. h: action scale, eps2: area per mode, s: entropy per mode, c3 = c^3.
   Planck area l2 = h*G/c3. Products are used, so no division is needed. -/

/-- hbar formula <-> cell-size formula, for given constants. -/
theorem hbar_iff_cell (h eps2 s G c3 : Rat) :
    (4*G*s*h = c3*eps2) ↔ (c3*eps2 = 4*s*(h*G)) := by
  constructor <;> intro H <;> grind

/-- hbar formula <-> "the count sA/eps2 equals A c3/(4 h G)" for every area A. -/
theorem hbar_iff_quarter (h eps2 s G c3 : Rat) :
    (4*G*s*h = c3*eps2) ↔ (∀ A : Rat, (s*A)*(4*h*G) = (A*c3)*eps2) := by
  constructor
  · intro H A; grind
  · intro H; have := H 1; grind

/-- General thermal match f and energy factor j: h*4*G*s*j = f*c3*eps2. The coefficient of the counted
    entropy is then f/j times 1/4: the quarter holds iff f = j, not f = 1 and j = 1 separately. -/
theorem quarter_iff_ratio (h eps2 s G c3 f j : Rat)
    (hc : c3 ≠ 0) (he : eps2 ≠ 0) (H : 4*G*s*h*j = f*c3*eps2) (hj : j ≠ 0) :
    (4*G*s*h = c3*eps2) ↔ f = j := by
  constructor
  · intro Q
    have : (c3*eps2)*(f - j) = 0 := by grind
    have hx : c3*eps2 ≠ 0 := by grind
    grind
  · intro e; subst e
    have : f*(4*G*s*h - c3*eps2) = 0 := by grind
    grind

#print axioms hbar_iff_cell
#print axioms hbar_iff_quarter
#print axioms quarter_iff_ratio
