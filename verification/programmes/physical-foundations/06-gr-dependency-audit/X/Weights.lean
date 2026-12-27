/- Two ways to weigh the hidden states, one and the same count of transitions.
   nij, nji: numbers of joint states that go i -> j and j -> i. Ni, Nj: numbers of allowed hidden states. -/

/-- Fixed uniform weight: both probabilities have the same denominator, so equal counts give ratio 1. -/
theorem fixed_uniform (nij nji N Tij Tji : Rat) (hN : N ≠ 0) (h : nij = nji)
    (a : Tij * N = nij) (b : Tji * N = nji) : Tij = Tji := by
  have : (Tij - Tji) * N = 0 := by grind
  grind

/-- Shell weight: the denominators differ, and the ratio is Nj/Ni. -/
theorem shell (nij nji Ni Nj Tij Tji : Rat) (h : nij = nji)
    (a : Tij * Ni = nij) (b : Tji * Nj = nji) : Tij * Ni = Tji * Nj := by grind

/-- So one transition that really happens can't obey both, unless Ni = Nj (infinite temperature). -/
theorem not_both (Ni Nj Tij Tji : Rat) (hT : Tij ≠ 0) (s : Tij * Ni = Tji * Nj) (u : Tij = Tji) : Ni = Nj := by
  subst u
  have : Tij * (Ni - Nj) = 0 := by grind
  grind

/-- A fixed weight on hidden states with the right odds repairs it: weights wi, wj of the hidden partners of one move. -/
theorem fixed_with_odds (wi wj r Tij Tji : Rat) (a : Tij = wi) (b : Tji = wj) (odds : wi = r * wj) : Tij = r * Tji := by grind

#print axioms fixed_uniform
#print axioms shell
#print axioms not_both
#print axioms fixed_with_odds
