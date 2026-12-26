import Std
open Lean.Grind Std Lean.Grind.OrderedRing

/- Ordered-field certificate for the two centroid blocks. No sqrt primitive.
   d = three times squared centroid norm,
   z = 3(t+g), w = 3(t-g) with g the within-wing centroid/extra product.
   This is a finite PSD criterion, not a theorem about observables in a physical law. -/
namespace Menu
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def Blocks (t d z w : R) : Prop :=
  t ≤ 1 ∧ 0 ≤ t ∧ t ≤ d ∧ d + 4*t ≤ 3 ∧ z + w = 6*t ∧
  z*z ≤ 3*(d+t)*(1+t) ∧ w*w ≤ 3*(d-t)*(1-t)

theorem upper {t d z w : R} (h : Blocks t d z w) : 10*t*t + 4*t ≤ 5 := by
  obtain ⟨ht, h0, _, hd, hz, hp, hm⟩ := h
  have hμ := mul_nonneg (show 0 ≤ 3 - 4*t - d by grind) (show 0 ≤ 1+t by grind)
  have hν := mul_nonneg (show 0 ≤ 3 - 4*t - d by grind) (show 0 ≤ 1-t by grind)
  by_cases hs : 5*t ≤ 2
  · have := mul_nonneg h0 (show 0 ≤ 2 - 5*t by grind)
    grind
  by_cases hi : 2 + t ≤ z
  · have := mul_nonneg (show 0 ≤ z - (2+t) by grind) (show 0 ≤ z + (2+t) by grind)
    grind
  · have := mul_nonneg (show 0 ≤ w - (5*t-2) by grind) (show 0 ≤ w + (5*t-2) by grind)
    grind

theorem build {t : R} (h0 : 0 ≤ t) (h : 10*t*t + 4*t ≤ 5) :
    Blocks t (3 - 4*t) (2+t) (5*t-2) := by
  have := sq_nonneg (a := 5*t-3)
  unfold Blocks
  grind

theorem criterion {t : R} :
    (∃ d z w, Blocks t d z w) ↔ 0 ≤ t ∧ 10*t*t + 4*t ≤ 5 := by
  constructor
  · rintro ⟨d,z,w,h⟩
    exact ⟨h.2.1, upper h⟩
  · rintro ⟨h0,h⟩
    exact ⟨_,_,_,build h0 h⟩

theorem half_control {t : R} (ht : 2*t = 1) :
    (∃ d z w, Blocks t d z w) ∧ 5 < 11*t := by
  rw [criterion]
  have hh := congrArg (fun x => x*t) ht
  grind

-- Full two-by-two quadratic tests suffice. Scaled h = d ± t, k = 3(1 ± t).
def Form (h k z : R) := ∀ x y : R, 0 ≤ h*x*x + 2*z*x*y + k*y*y

theorem det {h k z : R} (q : Form h k z) (hk : 0 < k) : z*z ≤ h*k := by
  have hh := q k (-z)
  by_cases hn : z*z ≤ h*k
  · exact hn
  have := mul_pos hk (show 0 < z*z - h*k by grind)
  grind

theorem form_of_det {h k z : R} (q : z*z ≤ h*k) (hk : 0 < k) : Form h k z := by
  intro x y
  have ha := sq_nonneg (a := z*x + k*y)
  have hb := mul_nonneg (show 0 ≤ h*k-z*z by grind) (sq_nonneg (a:=x))
  by_cases hn : 0 ≤ h*x*x + 2*z*x*y + k*y*y
  · exact hn
  have := mul_pos hk (show 0 < -(h*x*x + 2*z*x*y + k*y*y) by grind)
  grind

#print axioms upper
#print axioms build
#print axioms criterion
#print axioms half_control
#print axioms det
#print axioms form_of_det
end Menu

namespace Menu
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- In the permutation- and party-averaged Gram, write a for the within-triple
-- off-diagonal and g for a within-wing common/extra entry.
-- The conditions test the sum and difference spaces on the contrast plane
-- and on (common centroid, extra). The extra sign flips in the minus test.
def GramTests (t a g : R) : Prop :=
  0 ≤ t ∧ 0 ≤ 1-a-2*t ∧ 0 ≤ 1-a+2*t ∧
  Form (1+2*a+t) (3*(1+t)) (3*(g+t)) ∧
  Form (1+2*a-t) (3*(1-t)) (3*(t-g))

theorem gram_necessary {t a g : R} (q : GramTests t a g) :
    10*t*t + 4*t ≤ 5 := by
  obtain ⟨ht, hl, _, qp, qm⟩ := q
  have h := qm 1 0
  have x := det qp (show 0 < 3*(1+t) by grind)
  have y := det qm (show 0 < 3*(1-t) by grind)
  apply upper (d:=1+2*a) (z:=3*(g+t)) (w:=3*(t-g))
  unfold Blocks
  grind

theorem gram_sufficient {t : R} (h0 : 0 ≤ t) (hp : 10*t*t+4*t ≤ 5)
    (g : R) (hg : 3*g = 2*(1-t)) : GramTests t (1-2*t) g := by
  have h := build h0 hp
  unfold Blocks at h
  unfold GramTests
  refine ⟨h0, ?_, ?_, ?_, ?_⟩
  · grind
  · grind
  · apply form_of_det
    · have h' : 3*(g+t) = 2+t := by grind
      rw [h']
      grind
    · grind
  · apply form_of_det
    · have h' : 3*(t-g) = 5*t-2 := by grind
      rw [h']
      grind
    · grind

theorem gram_iff {t : R} :
    (∃ a g, GramTests t a g) ↔ 0 ≤ t ∧ 10*t*t+4*t ≤ 5 := by
  constructor
  · rintro ⟨a,g,h⟩
    exact ⟨h.1,gram_necessary h⟩
  · rintro ⟨h0,h⟩
    exact ⟨_,_,gram_sufficient h0 h (2*(1-t)/3) (by grind)⟩

theorem threshold {t r : R} (ht : 0 ≤ t) (hr : 0 ≤ r) (hr2 : r*r = 6) :
    (∃ a g, GramTests t a g) ↔ 10*t+2 ≤ 3*r := by
  rw [gram_iff]
  constructor
  · intro h
    by_cases hx : 10*t+2 ≤ 3*r
    · exact hx
    have := mul_pos (show 0 < 10*t+2-3*r by grind) (show 0 < 10*t+2+3*r by grind)
    grind
  · intro hx
    have := mul_nonneg (show 0 ≤ 3*r-(10*t+2) by grind) (show 0 ≤ 10*t+2+3*r by grind)
    grind

theorem witness_half : GramTests (1/2 : Rat) 0 (1/3) := by
  have h := gram_sufficient (t := (1/2 : Rat)) (by grind) (by grind) (1/3) (by grind)
  rw [show (1:Rat)-2*(1/2) = 0 by grind] at h
  exact h

#print axioms gram_necessary
#print axioms gram_sufficient
#print axioms gram_iff
#print axioms threshold
#print axioms witness_half
end Menu

namespace Menu
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def quad (b c e f x y z u : R) :=
    b*(x*x+y*y+z*z) + c*(x+y+z)*(x+y+z) + 2*e*(x+y+z)*u + f*u*u
def Pos (b c e f : R) := ∀ x y z u, 0 ≤ quad b c e f x y z u

theorem split {b c e f : R} :
    Pos b c e f ↔ 0 ≤ b ∧ Form (b+3*c) (3*f) (3*e) := by
  constructor
  · intro h
    constructor
    · have g := h 1 (-1) 0 0
      unfold quad at g
      grind
    · intro r s
      have g := h r r r (3*s)
      unfold quad at g
      grind
  · rintro ⟨hb,h⟩ x y z u
    have g := h (x+y+z) u
    have g1 := mul_nonneg hb (sq_nonneg (a:=x-y))
    have g2 := mul_nonneg hb (sq_nonneg (a:=y-z))
    have g3 := mul_nonneg hb (sq_nonneg (a:=z-x))
    unfold quad
    grind

def PairPSD (t a g : R) := Pos (1-a-2*t) (a+t) (g+t) (1+t) ∧
                           Pos (1-a+2*t) (a-t) (t-g) (1-t)

theorem pair_iff {t a g : R} (h0 : 0 ≤ t) : PairPSD t a g ↔ GramTests t a g := by
  unfold GramTests PairPSD
  rw [split, split, show 1-a-2*t+3*(a+t) = 1+2*a+t by grind,
      show 1-a+2*t+3*(a-t) = 1+2*a-t by grind]
  grind

-- 8 by 8 symmetric Gram quadratic: diagonal 1, within-wing shared
-- off-diagonals a, shared/extra g, and cross signs all + except three -.
def full (t a g x y z u X Y Z U : R) :=
  quad (1-a) a g 1 x y z u + quad (1-a) a g 1 X Y Z U +
    2*t*((x+y+z+u)*(X+Y+Z+U)-2*(x*X+y*Y+z*Z))
def FullPSD (t a g : R) := ∀ x y z u X Y Z U, 0 ≤ full t a g x y z u X Y Z U

set_option maxHeartbeats 1600000 in
theorem exchange {t a g : R} : FullPSD t a g ↔ PairPSD t a g := by
  constructor
  · intro h
    constructor
    · intro x y z u
      have m := h x y z u x y z u
      unfold full quad at m
      unfold quad
      grind
    · intro x y z u
      have m := h x y z (-u) (-x) (-y) (-z) u
      unfold full quad at m
      unfold quad
      grind
  · rintro ⟨h1,h2⟩ x y z u X Y Z U
    have m := h1 (x+X) (y+Y) (z+Z) (u+U)
    have n := h2 (x-X) (y-Y) (z-Z) (U-u)
    unfold quad at m n
    unfold full quad
    grind

theorem full_iff {t : R} (ht : 0 ≤ t) :
    (∃ a g, FullPSD t a g) ↔ 10*t*t+4*t ≤ 5 := by
  simp only [exchange, pair_iff ht, gram_iff, ht, true_and]

theorem full_threshold {t r : R} (ht : 0 ≤ t) (hr : 0 ≤ r) (hr2 : r*r = 6) :
    (∃ a g, FullPSD t a g) ↔ 10*t+2 ≤ 3*r := by
  simp only [exchange, pair_iff ht, threshold ht hr hr2]

theorem full_half : FullPSD (1/2 : Rat) 0 (1/3) :=
  exchange.mpr ((pair_iff (by grind)).mpr witness_half)
#print axioms split
#print axioms pair_iff
#print axioms exchange
#print axioms full_iff
#print axioms full_threshold
#print axioms full_half
end Menu
