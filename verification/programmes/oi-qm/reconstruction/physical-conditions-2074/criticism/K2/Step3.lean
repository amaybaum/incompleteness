/- Algebra of the main theorem. A pair state is three vectors of the device space W:
   b (total), bz (weighted with Z), bx (weighted with X). p0,pz,px additive = undoing seen from the device. -/
variable {W R : Type} [Lean.Grind.IntModule W] [Lean.Grind.CommRing R]
def Phi (p0 pz px : W → R) (b bz bx : W) : R := p0 b + pz bz + px bx

/-- If the parts "A found in a1" (b+bz) and "A found in a2" (b-bz) are returned with X=0,
    all of the restored X sits in the X-g correlation. -/
theorem restored_is_correlation (p0 pz px : W → R)
    (a0 : ∀ u v, p0 (u+v) = p0 u + p0 v) (az : ∀ u v, pz (u+v) = pz u + pz v)
    (b bz bx : W)
    (n0 : p0 (-bz) = - p0 bz) (nz : pz (-b) = - pz b)
    (h1 : p0 (b+bz) + pz (b+bz) = 0) (h2 : p0 (b + -bz) + pz (-b + bz) = 0) :
    2 * Phi p0 pz px b bz bx = 2 * px bx := by
  unfold Phi
  rw [a0, az] at h1
  rw [a0, az, n0, nz] at h2
  grind

/-- the two inputs give opposite correlations when the average state has X-part 0 -/
theorem opposite (px : W → R) (ax : ∀ u v, px (u+v) = px u + px v) (z : px 0 = 0)
    (u v : W) (h : u + v = 0) : px u = - px v := by
  have := ax u v
  rw [h, z] at this
  grind

/-- a certain value cannot be an average of uncertain ones; in a disc Z=1 leaves X=0 -/
theorem certain_part (p q z1 z2 x1 : Rat) (hp : 0 < p) (hq : 0 ≤ q) (l1 : z1 ≤ 1) (l2 : z2 ≤ 1)
    (avg : p*z1 + q*z2 = p + q) (disc : z1*z1 + x1*x1 ≤ 1) : z1 = 1 ∧ x1 = 0 := by
  have hz : z1 = 1 := by
    rcases Rat.le_iff_lt_or_eq.mp l1 with h | h
    · have a : 0 < p*(1-z1) := Rat.mul_pos hp (by grind)
      have b : 0 ≤ q*(1-z2) := Rat.mul_nonneg hq (by grind)
      grind
    · exact h
  refine ⟨hz, ?_⟩
  subst hz
  rcases (Rat.le_total : (0:Rat) ≤ x1 ∨ x1 ≤ 0) with h | h
  · rcases Rat.le_iff_lt_or_eq.mp h with h' | h'
    · have := Rat.mul_pos h' h'
      grind
    · exact h'.symm
  · rcases Rat.le_iff_lt_or_eq.mp h with h' | h'
    · have : 0 < (-x1)*(-x1) := Rat.mul_pos (by grind) (by grind)
      grind
    · exact h'

/-- CHSH with X_t, X_-t; e, g. c,s = cos t, sin t with n c = 1, n s = V, n^2 = 1+V^2 -/
theorem chsh_value (c s V n eZe eXe eZg eXg : R) (h1 : eZe = 1) (h2 : eXg = V)
    (hc : n*c = 1) (hs : n*s = V) (hn : n*n = 1 + V*V) :
    (c*eZe + s*eXe) + (c*eZe - s*eXe) + (c*eZg + s*eXg) - (c*eZg - s*eXg) = 2*n := by
  subst h1 h2
  grind
#print axioms restored_is_correlation
#print axioms opposite
#print axioms certain_part
#print axioms chsh_value
