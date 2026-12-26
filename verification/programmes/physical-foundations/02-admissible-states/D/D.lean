/-! D1: a symmetry that turns the photon into a wave carrying the photon's charge forces a non-commuting pair of charges.
    D2: exchange of time with one space axis is no symmetry of a cone when a second space axis exists. -/
theorem exchange_needs_noncommuting {G V : Type} [Zero G] [Zero V]
    (br : G → G → G) (act : G → V → V) (A : G → V) (T : V → V) (Q P : G)
    (hA0 : A 0 = 0) (hT0 : T 0 = 0)
    (link : ∀ Y X, act Y (A X) = A (br Y X))
    (conj : ∀ v, act Q (T v) = T (act P v))
    (charged : act Q (T (A Q)) ≠ 0) : br P Q ≠ 0 := by
  intro h
  apply charged
  rw [conj, link, h, hA0, hT0]

theorem no_time_space_swap (a b l : Int) (ha : 0 < a) (hb : 0 < b)
    (h : ∀ t x y : Int, a*(x*x) - b*(t*t) - b*(y*y) = l*(a*(t*t) - b*(x*x) - b*(y*y))) : False := by
  have h1 : l * b = b := by have h0 := h 0 0 1; simp [Int.mul_neg] at h0; omega
  have h2 : l * a = -b := by have h0 := h 1 0 0; simp at h0; omega
  have h3 : l * b = 1 * b := by omega
  have h4 : l = 1 := Int.eq_of_mul_eq_mul_right (by omega) h3
  subst h4
  omega

/-- control: with one space axis and equal steps the swap is a symmetry (up to sign) -/
theorem swap_ok_in_one_dim (t x : Int) : x*x - t*t = (-1)*(t*t - x*x) := by omega

#print axioms exchange_needs_noncommuting
#print axioms no_time_space_swap
#print axioms swap_ok_in_one_dim
