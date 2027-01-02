import Limit
/-! EX against E1's `Limit.lean`. The exchange of the two sides isn't used by the limit; and it can be replaced by silence for every amount of the pair. -/
namespace E1L
variable {G : Type*} [AddCommGroup G] {w : G → ℝ}
theorem neg1 (h : NoLoss w) (x y : G) : D w (-x) y = - D w x y := by have := smul h (-1) x y; simpa using this
theorem neg2 (h : NoLoss w) (x y : G) : D w x (-y) = - D w x y := by rw [symm, neg1 h, symm]
theorem keepD {A : G →+ G} (hA : Act w A) (x y : G) : D w (A x) (A y) = D w x y := by
  unfold D; rw [← map_add, hA.keeps, hA.keeps, hA.keeps]
/-- E1's `corr_eq` WITHOUT the hypothesis that A and B can be exchanged: first B, then A, on whatever body -/
theorem corr_any (h : NoLoss w) (s : G) (A B : G →+ G) (hA : Act w A) : corr w s A B = D w (A s) (B s) := by
  have e1 : D w s (A (B s)) = D w (A s) (B s) := by rw [← keepD hA, hA.twice]
  have full : ∀ x y z t : G, w (x+y+z+t) = w x + w y + w z + w t
      + 2 * (D w x y + D w x z + D w x t + D w y z + D w y t + D w z t) := by
    intro x y z t
    have p := add h x y z; have q := add h (x+y) z t; have r := add h x y t
    unfold D at *; linarith
  have wn : ∀ x, w (-x) = w x := by intro x; rw [← self h, neg1 h, neg2 h, self h]; ring
  unfold corr port
  simp only [one_smul, neg_smul, mul_one, mul_neg, neg_neg, full, neg1 h, neg2 h, wn]
  rw [e1]; ring
/-- four amounts of count 1: the whole content of the limit -/
theorem gram (h : NoLoss w) (pos : ∀ x, 0 ≤ w x) (a0 a1 b0 b1 : G) (ha0 : w a0 = 1) (ha1 : w a1 = 1) (hb0 : w b0 = 1) (hb1 : w b1 = 1) :
    D w a0 b0 + D w a0 b1 + D w a1 b0 - D w a1 b1 ≤ 2 * √2 := by
  have key : ∀ m n : ℤ, (m*n : ℝ) * (D w a0 b0 + D w a0 b1 + D w a1 b0 - D w a1 b1) ≤ m^2 + 2*n^2 := by
    intro m n
    have p := pos (m • a0 + (-n) • (b0 + b1)); have q := pos (m • a1 + (-n) • (b0 - b1))
    rw [comb h, ha0] at p; rw [comb h, ha1] at q
    have l := h b0 b1; rw [hb0, hb1] at l
    have u : D w a0 (b0 + b1) = D w a0 b0 + D w a0 b1 := by rw [symm, add h, symm b0, symm b1]
    have v : D w a1 (b0 - b1) = D w a1 b0 - D w a1 b1 := by
      rw [symm, sub_eq_add_neg, add h, neg1 h, symm b0, symm b1]; ring
    rw [u] at p; rw [v] at q; push_cast at p q; nlinarith
  by_contra hc
  push Not at hc
  set S := D w a0 b0 + D w a0 b1 + D w a1 b0 - D w a1 b1 with hS
  obtain ⟨t, ht1, ht2⟩ := exists_rat_btwn (show √2 < S - √2 by linarith)
  have r0 : (0:ℝ) < √2 := Real.sqrt_pos.mpr (by norm_num)
  have rr : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  have k := key t.num t.den
  have dpos : (0:ℝ) < t.den := by exact_mod_cast t.den_pos
  have te : (t:ℝ) * t.den = t.num := by exact_mod_cast Rat.mul_den_eq_num t
  push_cast at k
  rw [← te] at k
  have k2 : (t:ℝ) * S ≤ t^2 + 2 := by
    have : (t.den:ℝ)^2 * ((t:ℝ) * S) ≤ (t.den:ℝ)^2 * (t^2 + 2) := by nlinarith
    exact le_of_mul_le_mul_left this (by positivity)
  nlinarith
/-- **The limit without exchange.** E1's `limit` with its four hypotheses f00 … f11 deleted. So 2√2 also bounds two successive questions to ONE body. -/
theorem limit_in_time (h : NoLoss w) (pos : ∀ x, 0 ≤ w x) (s : G) (one : w s = 1) (A0 A1 B0 B1 : G →+ G)
    (a0 : Act w A0) (a1 : Act w A1) (b0 : Act w B0) (b1 : Act w B1) :
    corr w s A0 B0 + corr w s A0 B1 + corr w s A1 B0 - corr w s A1 B1 ≤ 2 * √2 := by
  rw [corr_any h s _ _ a0, corr_any h s _ _ a0, corr_any h s _ _ a1, corr_any h s _ _ a1]
  exact gram h pos _ _ _ _ (by rw [a0.keeps, one]) (by rw [a1.keeps, one]) (by rw [b0.keeps, one]) (by rw [b1.keeps, one])
/-- an act is fixed, as far as any comparison shows, by its own counts on all amounts -/
theorem fixed_by_counts (h : NoLoss w) {A A' : G →+ G} (hA : Act w A) (hA' : Act w A')
    (same : ∀ s, w (s + A s) = w (s + A' s)) (v z : G) : D w (A v) z = D w (A' v) z := by
  have d : ∀ s, D w s (A s) = D w s (A' s) := by
    intro s; have := same s; unfold D; rw [hA.keeps, hA'.keeps, this]
  have sw : ∀ {C : G →+ G}, Act w C → ∀ x y, D w x (C y) = D w (C x) y := by intro C hC x y; rw [← keepD hC, hC.twice]
  have a := d (z + v)
  have r : ∀ x y t : G, D w x (y+t) = D w x y + D w x t := by intro x y t; rw [symm, add h, symm y, symm t]
  rw [map_add, map_add, add h, add h, r, r, r, r, d z, d v, sw hA z v, sw hA' z v, symm (A z) v, symm (A' z) v,
    sw hA v z, sw hA' v z] at a
  linarith
/-- **Silence in place of exchange.** In each of the four contexts (x,y) there may be an act of its own for either side: A x y, B x y.
If neither side's own counts show the other's choice, FOR EVERY amount of the pair, then S ≤ 2√2. No product form, no exchange, no common act is assumed. -/
theorem silent_limit (h : NoLoss w) (pos : ∀ x, 0 ≤ w x) (s : G) (one : w s = 1) (A B : Bool → Bool → (G →+ G))
    (a : ∀ x y, Act w (A x y)) (b : ∀ x y, Act w (B x y))
    (silentA : ∀ x s, w (s + A x false s) = w (s + A x true s)) (silentB : ∀ y s, w (s + B false y s) = w (s + B true y s)) :
    corr w s (A false false) (B false false) + corr w s (A false true) (B false true) + corr w s (A true false) (B true false)
      - corr w s (A true true) (B true true) ≤ 2 * √2 := by
  have fa : ∀ x v z, D w (A x true v) z = D w (A x false v) z := fun x v z => (fixed_by_counts h (a x false) (a x true) (silentA x) v z).symm
  have fb : ∀ y v z, D w z (B true y v) = D w z (B false y v) := fun y v z => by
    rw [symm z, symm z]; exact (fixed_by_counts h (b false y) (b true y) (silentB y) v z).symm
  rw [corr_any h s _ _ (a _ _), corr_any h s _ _ (a _ _), corr_any h s _ _ (a _ _), corr_any h s _ _ (a _ _), fa, fa, fb, fb]
  exact gram h pos _ _ _ _ (by rw [(a _ _).keeps, one]) (by rw [(a _ _).keeps, one]) (by rw [(b _ _).keeps, one]) (by rw [(b _ _).keeps, one])
end E1L
#print axioms E1L.corr_any
#print axioms E1L.limit_in_time
#print axioms E1L.fixed_by_counts
#print axioms E1L.silent_limit
