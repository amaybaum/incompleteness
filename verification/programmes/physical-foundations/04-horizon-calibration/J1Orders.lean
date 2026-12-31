/-! J1 at first and second order, and exactly. Algebra only, over the integers, cleared of denominators. Core Lean, no Mathlib.
    Units c = G = 1, empty horizon radius R (so E = R), beta = 2 pi R / hbar. -/

/-- Horizon equation r(R^2 - r^2) = 2 R^2 m, with the trial radius r = R - m - 3m^2/(2R), written 2R r = 2R^2 - 2Rm - 3m^2.
    Cleared of denominators, the two sides differ only by terms of order m^3 and higher. -/
theorem radius_second_order (R m p : Int) (hp : p = 2*R*R - 2*R*m - 3*m*m) :
    p*(4*R*R*(R*R) - p*p) - 8*R*R*R*(2*R*R*m) =
      m*m*m*(-(64*(R*R*R)) - 18*(R*R)*m + 54*R*(m*m) + 27*(m*m*m)) := by
  subst hp; grind

/-- The area: (2Rr)^2 = 4R^2 (R^2 - 2mR - 2m^2) + O(m^3). -/
theorem area_second_order (R m p : Int) (hp : p = 2*R*R - 2*R*m - 3*m*m) :
    p*p = 4*R*R*(R*R - 2*m*R - 2*m*m) + m*m*m*(12*R + 9*m) := by
  subst hp; grind

/-- Entropy drop times E over beta is E m + m^2. With m = a e + b e^2 its e and e^2 coefficients are E a and E b + a^2. -/
theorem compose (E a b e m : Int) (hm : m = a*e + b*(e*e)) :
    E*m + m*m = (E*a)*e + (E*b + a*a)*(e*e) + e*e*e*(2*a*b + b*b*e) := by
  subst hm; grind

/-- a = 1, b = 0: slope 1 and quadratic coefficient 1/E, so S'' = -2 beta/E. -/
theorem second_order_form (E e m : Int) (hm : m = 1*e + 0*(e*e)) : E*m + m*m = E*e + e*e := by
  subst hm; grind

/-- First but not second order: E m = E e + e^2 doubles the quadratic term. -/
theorem first_not_second (E e m : Int) (hm : E*m = E*e + e*e) :
    E*(E*m) + (E*m)*m = E*(E*e) + 2*(E*(e*e)) + e*e*e + e*(e*m) := by
  have h : (E*m)*m = E*(e*m) + e*(e*m) := by rw [hm]; grind
  have h2 : E*(e*m) = E*(e*e) + e*e*e := by
    have : E*(e*m) = e*(E*m) := by grind
    rw [this, hm]; grind
  rw [h, h2, hm]; grind

/-- First and second order but not exact: E^2 m = E^2 e + e^3 differs from e at every nonzero e. -/
theorem second_not_exact (E e m : Int) (he : e ≠ 0) (hm : E*E*m = E*E*e + e*e*e) : m ≠ e := by
  intro h; rw [h] at hm
  have h3 : e*e*e = 0 := by omega
  rcases Int.mul_eq_zero.mp h3 with h2 | h2
  · rcases Int.mul_eq_zero.mp h2 with h1 | h1 <;> exact he h1
  · exact he h2

#print axioms radius_second_order
#print axioms area_second_order
#print axioms compose
#print axioms second_order_form
#print axioms first_not_second
#print axioms second_not_exact
