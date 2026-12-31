import Std
theorem sqpos (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total (a:=0) (b:=x)) with h|h
  · exact Rat.mul_nonneg h h
  · have : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg this this
    have he : -x * -x = x*x := by grind
    rw [he] at hp
    exact hp

theorem unitDot (x y r s: Rat) (h : r*r+s*s ≤ 1) :
    (x*r+y*s)*(x*r+y*s) ≤ x*x+y*y := by
  have hp := Rat.mul_le_mul_of_nonneg_left h (Rat.add_nonneg (sqpos x) (sqpos y))
  have he : (x*r+y*s)*(x*r+y*s) + (x*s-y*r)*(x*s-y*r) =
      (r*r+s*s)*(x*x+y*y) := by grind
  have hs := sqpos (x*s-y*r)
  grind only

/-- Four terms of the fair-query advantage. Centering the responses removes
    both query-dependent biases. The vectors are arbitrary disk points. -/
theorem fourTerms (x y z w a b c d : Rat)
    (hx : x*x ≤ a) (hy : y*y ≤ b) (hz : z*z ≤ b) (hw : w*w ≤ a)
    (ha : a+b = 2*(c+d)) (hc : c ≤ 1) (hd : d ≤ 1) :
    (x+y+z+w)*(x+y+z+w) ≤ 32 := by
  have hs : 0 ≤ (x-y)*(x-y) + (x-z)*(x-z) + (x-w)*(x-w) +
      (y-z)*(y-z) + (y-w)*(y-w) + (z-w)*(z-w) := by
    have h1 := sqpos (x-y)
    have h2 := sqpos (x-z)
    have h3 := sqpos (x-w)
    have h4 := sqpos (y-z)
    have h5 := sqpos (y-w)
    have h6 := sqpos (z-w)
    grind only
  have he : (x+y+z+w)*(x+y+z+w) + ((x-y)*(x-y) + (x-z)*(x-z) + (x-w)*(x-w) +
      (y-z)*(y-z) + (y-w)*(y-w) + (z-w)*(z-w)) = 4*(x*x+y*y+z*z+w*w) := by grind
  grind only

/-- The score is 1/2 + S/16. The ceiling is S² ≤ 32. Input signs in order
    ++, +-, -+, --. A and B are the two read vectors. -/
theorem diskCeiling (u v r s a b c d e f g h S : Rat)
    (ha : u*u+v*v ≤ 1) (hb : r*r+s*s ≤ 1)
    (h1 : a*a+b*b ≤ 1) (h2 : c*c+d*d ≤ 1) (h3 : e*e+f*f ≤ 1) (h4 : g*g+h*h ≤ 1)
    (hs : S = ((u+r)*a+(v+s)*b)+((u-r)*c+(v-s)*d)+
      ((r-u)*e+(s-v)*f)+((-u-r)*g+(-v-s)*h)) : S*S ≤ 32 := by
  rw [hs]
  have m1 := unitDot (u+r) (v+s) a b h1
  have m2 := unitDot (u-r) (v-s) c d h2
  have m3 := unitDot (r-u) (s-v) e f h3
  have m4 := unitDot (-u-r) (-v-s) g h h4
  have e3 : (r-u)*(r-u)+(s-v)*(s-v) = (u-r)*(u-r)+(v-s)*(v-s) := by grind
  have e4 : (-u-r)*(-u-r)+(-v-s)*(-v-s) = (u+r)*(u+r)+(v+s)*(v+s) := by grind
  rw [e3] at m3
  rw [e4] at m4
  exact fourTerms _ _ _ _ _ _ _ _ m1 m2 m3 m4 (by grind) ha hb

#print axioms sqpos
#print axioms unitDot
#print axioms fourTerms
#print axioms diskCeiling
