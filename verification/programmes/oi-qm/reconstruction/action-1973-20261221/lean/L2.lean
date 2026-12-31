import Std

/-!
Free shear and independent additive noise in a plane.
The covariance law is supplied. No probabilistic construction is used.
-/
open Std Lean.Grind Lean.Grind.OrderedRing

namespace FreeFlight

structure Block (R : Type) where
  q : R
  c : R
  p : R

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def det (x : Block R) := x.q * x.p - x.c ^ 2

def PSD (x : Block R) := 0 ≤ x.q ∧ 0 ≤ x.p ∧ 0 ≤ det x

def shear (x : Block R) (t : R) : Block R :=
  ⟨x.q + 2*t*x.c + t^2*x.p, x.c + t*x.p, x.p⟩

def add (x y : Block R) : Block R := ⟨x.q + y.q, x.c + y.c, x.p + y.p⟩

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem shearDet (x : Block R) (t : R) : det (shear x t) = det x := by
  unfold det shear
  dsimp
  grobner

theorem shearPSD (x : Block R) (t : R) (hx : PSD x) : PSD (shear x t) := by
  refine ⟨?_, hx.2.1, by rw [shearDet]; exact hx.2.2⟩
  obtain ⟨hq,hp,hd⟩ := hx
  by_cases h : x.p = 0
  · have s : 0 ≤ x.c^2 := sq_nonneg
    unfold det at hd
    simp only [h, Semiring.mul_zero] at hd
    have hc : x.c^2 = 0 := by grind
    have z := Field.of_pow_eq_zero x.c 2 hc
    simp only [shear, h, z, Semiring.mul_zero, Semiring.add_zero]
    exact hq
  · have p : 0 < x.p := by grind
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right p).mp
    have eq : (shear x t).q * x.p = det x + (x.c + t*x.p)^2 := by
      simp only [shear, det]
      grobner
    rw [eq, Semiring.zero_mul]
    have s : 0 ≤ (x.c + t*x.p)^2 := sq_nonneg
    grind

/-- A comparison with no restriction on the sign of the smaller term. -/
theorem fromSquares (l r : R) (hr : 0 ≤ r) (h : l^2 ≤ r^2) : l ≤ r := by
  by_cases hle : l ≤ r
  · exact hle
  · have a : 0 < l-r := by grind
    have b : 0 < l+r := by grind
    have hp := mul_pos a b
    have eq : (l-r)*(l+r) = l^2-r^2 := by grobner
    rw [eq] at hp
    grind

/-- The difference of squares controlling the mixed determinant is itself
a sum of squares, also when either covariance is singular. -/
theorem mixedIdentity (x y : Block R) (a b : R) (hx : det x = a^2) (hy : det y = b^2) :
    (x.q*y.p + x.p*y.q)^2 - (2*x.c*y.c + 2*a*b)^2 =
    (x.q*y.p - x.p*y.q)^2 + 4*(x.c*b - y.c*a)^2 := by
  unfold det at *
  grobner

/-- The determinant form does not require an output square root. -/
theorem strengthened (x y : Block R) (a b : R) (hx : PSD x) (hy : PSD y)
    (ax : det x = a^2) (ay : det y = b^2) :
    (a+b)^2 ≤ det (add x y) := by
  have eq := mixedIdentity x y a b ax ay
  have s : 0 ≤ (x.q*y.p - x.p*y.q)^2 := sq_nonneg
  have t : 0 ≤ (x.c*b - y.c*a)^2 := sq_nonneg
  have h : 2*x.c*y.c + 2*a*b ≤ x.q*y.p + x.p*y.q := by
    apply fromSquares
    · have p := mul_nonneg hx.1 hy.2.1
      have q := mul_nonneg hx.2.1 hy.1
      grind
    · grind
  have id : det (add x y) - (a+b)^2 =
      (x.q*y.p + x.p*y.q) - (2*x.c*y.c + 2*a*b) := by
    simp only [det, add] at *
    grobner
  grind

/-- Equality for positive definite noise is exactly proportionality,
expressed without division. -/
theorem proportional (x y : Block R) (a b : R)
    (ax : det x = a^2) (ay : det y = b^2) (hb : 0 < b) :
    det (add x y) = (a+b)^2 ↔
      b*x.q = a*y.q ∧ b*x.c = a*y.c ∧ b*x.p = a*y.p := by
  constructor
  · intro h
    have eq := mixedIdentity x y a b ax ay
    have m : x.q*y.p + x.p*y.q = 2*x.c*y.c + 2*a*b := by
      simp only [det, add] at *
      grobner
    rw [m] at eq
    have s : 0 ≤ (x.q*y.p - x.p*y.q)^2 := sq_nonneg
    have t : 0 ≤ (x.c*b - y.c*a)^2 := sq_nonneg
    have s0 : (x.q*y.p - x.p*y.q)^2 = 0 := by grind
    have t0 : (x.c*b - y.c*a)^2 = 0 := by grind
    have z := Field.of_pow_eq_zero _ _ s0
    have w := Field.of_pow_eq_zero _ _ t0
    have pn : y.p ≠ 0 := by
      intro hp
      have pos := mul_pos hb hb
      have sq : 0 ≤ y.c^2 := sq_nonneg
      have bb : b*b = b^2 := by grobner
      unfold det at ay
      rw [hp, Semiring.mul_zero] at ay
      grind
    have qn : y.q ≠ 0 := by
      intro hq
      have pos := mul_pos hb hb
      have sq : 0 ≤ y.c^2 := sq_nonneg
      have bb : b*b = b^2 := by grobner
      unfold det at ay
      rw [hq, Semiring.zero_mul] at ay
      grind
    unfold det at ay
    clear h eq s t s0 t0 ax
    exact ⟨by grind, by grobner, by grind⟩
  · rintro ⟨h₁,h₂,h₃⟩
    have bn : b ≠ 0 := by grind
    simp only [det, add] at *
    grind

/-- Put t = T/m and n = D*T/3. This is the stipulated covariance of
the integrated momentum forcing. -/
def noise (n t : R) : Block R := ⟨2*n*t^2, 3*n*t, 6*n⟩

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem noiseDet (n t : R) : det (noise n t) = 3*n^2*t^2 := by
  simp only [noise, det]
  grobner

theorem noisePSD (n t : R) (hn : 0 ≤ n) : PSD (noise n t) := by
  unfold PSD
  rw [noiseDet]
  have pp : 0 ≤ t^2 := sq_nonneg
  have a := mul_nonneg hn pp
  have b := mul_nonneg (sq_nonneg (a := n)) pp
  simp only [noise]
  have e : 2*n*t^2 = 2*(n*t^2) := by grobner
  have f : 3*n^2*t^2 = 3*(n^2*t^2) := by grobner
  rw [e, f]
  grind

/-- If z is the nonnegative area at the output cut, z is at least
the sum of entrance area a and noise area b. -/
theorem endpoint (x : Block R) (n t a b z : R) (hx : PSD x) (hn : 0 ≤ n)
    (ax : det x = a^2) (an : 3*n^2*t^2 = b^2)
    (hz : 0 ≤ z) (az : det (add (shear x t) (noise n t)) = z^2) :
    a+b ≤ z := by
  apply fromSquares _ _ hz
  rw [← az]
  exact strengthened _ _ _ _ (shearPSD x t hx) (noisePSD n t hn)
    ((shearDet x t).trans ax) ((noiseDet n t).trans an)

/-- Every nonnegative multiple of a noise block can be attained at the
sum cut by inverse shearing. The input is PSD even for zero multiplier. -/
theorem sharp (y : Block R) (b k t : R) (hy : PSD y) (ay : det y = b^2) (hk : 0 ≤ k) :
    ∃ x, PSD x ∧ det x = (k*b)^2 ∧ det (add (shear x t) y) = (k*b+b)^2 := by
  let w : Block R := ⟨k*y.q, k*y.c, k*y.p⟩
  have hw : det w = (k*b)^2 := by
    simp only [det, w] at *
    grobner
  have ps : PSD w := by
    refine ⟨mul_nonneg hk hy.1, mul_nonneg hk hy.2.1, ?_⟩
    rw [hw]
    exact sq_nonneg
  refine ⟨shear w (-t), shearPSD w _ ps, (shearDet _ _).trans hw, ?_⟩
  simp only [det, add, shear, w] at *
  grobner

#check shearDet
#print axioms shearDet
#check shearPSD
#print axioms shearPSD
#check fromSquares
#print axioms fromSquares
#check mixedIdentity
#print axioms mixedIdentity
#check strengthened
#print axioms strengthened
#check proportional
#print axioms proportional
#check noiseDet
#print axioms noiseDet
#check noisePSD
#print axioms noisePSD
#check endpoint
#print axioms endpoint
#check sharp
#print axioms sharp

end FreeFlight
