import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Two ensembles, a locked prefix, then two diagonal requests.
   All probabilities include the prefix weight. -/
namespace MatchedReaders

variable {R X : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

/-- A residual specified without choosing an order decision procedure. -/
def Price (g d e : R) : Prop :=
  0 ≤ e ∧ g-d ≤ 2*e ∧ (e = 0 ∨ 2*e = g-d)

theorem leastPrice {g d e r : R} (opt : Price g d e) (nr : 0 ≤ r) :
    e ≤ r ↔ g ≤ d+2*r := by
  obtain ⟨a,b,c⟩ := opt
  grind

/-- One event on four rows. The response of the common comparison
    instrument to this event is indexed by a single test k at its input. -/
theorem fourRows {a b c f g d u v w z e : R}
    {x y : X → R} (k : X)
    (gap : g ≤ (a+b-c-f)/2) (matchXY : ∀ t, x t ≤ y t+d)
    (ex : a+b ≤ 2*x k+u+v) (ey : 2*y k ≤ c+f+w+z)
    (nonneg : 0 ≤ e) (avg : u+v+w+z ≤ 4*e) :
    0 ≤ e ∧ g-d ≤ 2*e := by
  have := matchXY k
  grind

/-- Include target degradation and two distinct comparison errors. -/
theorem robust {x y a b g d f k r s e : R}
    (wave : g ≤ x-y+f+k) (aff : a ≤ b+d) (left : x ≤ a+r)
    (right : b ≤ y+s) (sum : r+s ≤ 2*e) (ne : 0 ≤ e) :
    0 ≤ e ∧ g-f-k-d ≤ 2*e := by grind

theorem nominalLower {x y a b e : R} (wx : x = 6/25) (wy : y = 2/25)
    (same : a = b) (left : x ≤ a+e) (right : b ≤ y+e) :
    2/25 ≤ e := by grind

/-- The x and y rows differ by reversing the second answer.
    a is the first answer, b the second, t the hidden sign, i the parity.
    i is +1 for x, -1 for y. -/
def event (p h c t i a b : R) :=
  p*(1+t*h*(a+i*b)+i*c*a*b)/4

theorem split {t : R} (ht : t*t = 1) (p h i a b : R) :
    event p h (h*h) t i a b =
      p*((1+t*h*a)/2)*((1+t*i*h*b)/2) := by
  unfold event
  grind

theorem equalAnswers (p h c t i : R) :
    event p h c t i 1 1 + event p h c t i (-1) (-1) = p*(1+i*c)/2 := by
  unfold event
  grind

theorem marginal (p h c t i a : R) :
    event p h c t i a 1 + event p h c t i a (-1) = p*(1+t*h*a)/2 ∧
    event p h c t i 1 a + event p h c t i (-1) a = p*(1+t*i*h*a)/2 := by
  unfold event
  grind

theorem diagonal {h : R} (sq : h*h = 1/2) (t : R) :
    event (8/25) h (h*h) t 1 1 1 + event (8/25) h (h*h) t 1 (-1) (-1) = 6/25 ∧
    event (8/25) h (h*h) t (-1) 1 1 + event (8/25) h (h*h) t (-1) (-1) (-1) = 2/25 := by
  rw [equalAnswers,equalAnswers,sq]
  grind

/-- Masses in the order both correct, each of the two ways of
    answering one correctly, neither correct, outside. -/
def Row (p a b z : R) : Prop :=
  0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ z ∧ 0 ≤ 1-p ∧ a+b+b+z+(1-p) = 1

def Valid (u v : R) : Prop :=
  0 ≤ u ∧ 2*u ≤ 1 ∧ 0 ≤ v ∧ v ≤ 1 ∧ u ≤ v ∧ 2*(v-u) ≤ 1

/-- d is the *unconditional* mass of a correct axis tag on E.
    A blank uses a uniform axis and sign multiplier 2u.
    A tagged ray uses its own axis with sign multiplier v. -/
def good (p u v d : R) := (p-d)*(1+2*u)/4 + d*(1+v)/2
def single (p d : R) := (p-d)/4
def bad (p u v d : R) := (p-d)*(1-2*u)/4 + d*(1-v)/2

theorem reader {p u v d : R} (ok : Valid u v) (nd : 0 ≤ d)
    (cap : d ≤ p) (one : p ≤ 1) :
    Row p (good p u v d) (single p d) (bad p u v d) := by
  obtain ⟨hu,tu,hv,tv,_,_⟩ := ok
  have b := mul_nonneg (show 0 ≤ p-d by grind) (show 0 ≤ 1-2*u by grind)
  have a := mul_nonneg (show 0 ≤ p-d by grind) (show 0 ≤ 1+2*u by grind)
  have c := mul_nonneg nd (show 0 ≤ 1-v by grind)
  have e := mul_nonneg nd (show 0 ≤ 1+v by grind)
  unfold Row good single bad
  grind

/-- Agreement on x is correct parity, on y it is incorrect parity. -/
theorem parity (p u v d : R) :
    good p u v d + bad p u v d = (p+d)/2 ∧
    single p d + single p d = (p-d)/2 ∧
    good p u v d + bad p u v d - 2*single p d = d := by
  unfold good single bad
  grind

/-- For equal mixtures the untagged parts contribute identically to
    every reachable test. The tagged parts can differ by d at most. -/
theorem sideBudget {d : R} (nd : 0 ≤ d) (common x y : R)
    (nx : 0 ≤ x) (ux : x ≤ 1) (ny : 0 ≤ y) (uy : y ≤ 1) :
    (common+d*x)-(common+d*y) ≤ d ∧ (common+d*y)-(common+d*x) ≤ d := by
  have a := mul_nonneg nd nx
  have b := mul_nonneg nd ny
  have c := mul_le_mul_of_nonneg_left ux nd
  have f := mul_le_mul_of_nonneg_left uy nd
  grind

theorem parameters {h c : R} (nh : 0 ≤ h) (upper : 2*h ≤ 1+c) :
    ∃ u v, Valid u v ∧ h = (1-c)*u+c*v := by
  by_cases low : 2*h ≤ 1
  · refine ⟨h,h,?_⟩
    unfold Valid
    grind
  · have pos : 0 < c := by grind
    let v := (h-(1-c)/2)/c
    have eq : v*c = h-(1-c)/2 := Field.div_mul_cancel (Preorder.ne_of_gt pos)
    have nv : 1/2 ≤ v := by
      apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right pos).mp
      grind
    have uv : v ≤ 1 := by
      apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right pos).mp
      grind
    refine ⟨1/2,v,?_⟩
    unfold Valid
    grind

/-- The public service includes all four signs and the outside event.
    Recoding the two answers by their desired signs permutes the cells. -/
theorem target {p h c u v t i : R} (ht : t*t = 1) (hi : i*i = 1)
    (mix : h = (1-c)*u+c*v) :
    event p h c t i t (i*t) = good p u v (p*c) ∧
    event p h c t i t (-(i*t)) = single p (p*c) ∧
    event p h c t i (-t) (i*t) = single p (p*c) ∧
    event p h c t i (-t) (-(i*t)) = bad p u v (p*c) := by
  unfold event good single bad
  grind

/-- All bounded test discrepancies on the five public cells.
    Both rows have the same outside mass 1-p. -/
def Close (p u v g d e : R) : Prop :=
  ∀ x y z w : R, 0 ≤ x → x ≤ 1 → 0 ≤ y → y ≤ 1 → 0 ≤ z → z ≤ 1 → 0 ≤ w → w ≤ 1 →
    let k := (good p u v g-good p u v d)*x +
        (single p g-single p d)*(y+z) + (bad p u v g-bad p u v d)*w
    k ≤ e ∧ -k ≤ e

theorem shift {u v g d : R} (ok : Valid u v) (dg : d ≤ g) (p : R) :
    good p u v d ≤ good p u v g ∧ bad p u v d ≤ bad p u v g := by
  obtain ⟨_,_,_,_,uv,bnd⟩ := ok
  have ng : 0 ≤ g-d := by grind
  have a := mul_nonneg ng (show 0 ≤ 1+2*(v-u) by grind)
  have b := mul_nonneg ng (show 0 ≤ 1-2*(v-u) by grind)
  unfold good bad
  grind

theorem distance {p u v g d e : R} (ok : Valid u v) (dg : d ≤ g) :
    Close p u v g d e ↔ g-d ≤ 2*e := by
  constructor
  · intro h
    have := h 0 1 1 0 (by grind) (by grind) (by grind) (by grind)
      (by grind) (by grind) (by grind) (by grind)
    unfold single at this
    grind
  · intro cost x y z w nx ux ny uy nz uz nw uw
    obtain ⟨a,b⟩ := shift ok dg p
    have na : 0 ≤ good p u v g-good p u v d := by grind
    have nb : 0 ≤ bad p u v g-bad p u v d := by grind
    have nc : 0 ≤ single p d-single p g := by unfold single; grind
    have lo := mul_nonneg na nx
    have hi := mul_le_mul_of_nonneg_left ux na
    have ls := mul_nonneg nb nw
    have hs := mul_le_mul_of_nonneg_left uw nb
    have l := mul_nonneg nc (show 0 ≤ y+z by grind)
    have r := mul_le_mul_of_nonneg_left (show y+z ≤ 2 by grind) nc
    have pg := parity p u v g
    have pd := parity p u v d
    grind

/-- Exact realization with arbitrary mismatch allowance D.
    The public comparison gap is d. The cost is attained on every row. -/
theorem attain {p h c D : R} (np : 0 ≤ p) (up : p ≤ 1)
    (nc : 0 ≤ c) (uc : c ≤ 1) (nh : 0 ≤ h) (uh : 2*h ≤ 1+c) (nd : 0 ≤ D) :
    ∃ u v d e, Valid u v ∧ h = (1-c)*u+c*v ∧ 0 ≤ d ∧ d ≤ D ∧ d ≤ p*c ∧
      Row p (good p u v (p*c)) (single p (p*c)) (bad p u v (p*c)) ∧
      Row p (good p u v d) (single p d) (bad p u v d) ∧
      Price (p*c) D e ∧ (∀ r, Close p u v (p*c) d r ↔ e ≤ r) := by
  obtain ⟨u,v,ok,mix⟩ := parameters nh uh
  have ng := mul_nonneg np nc
  have ug : p*c ≤ p := by have := mul_le_mul_of_nonneg_left uc np; grind
  have pick : ∃ d, 0 ≤ d ∧ d ≤ D ∧ d ≤ p*c ∧ (d = D ∨ d = p*c) := by
    by_cases h : D ≤ p*c
    · exact ⟨D,by grind⟩
    · exact ⟨p*c,by grind⟩
  obtain ⟨d,n,cap,t,choice⟩ := pick
  refine ⟨u,v,d,(p*c-d)/2,ok,mix,n,cap,t,reader ok ng ug up,
    reader ok n (by grind) up,?_,?_⟩
  · unfold Price
    grind
  · intro r
    rw [distance ok t]
    grind

theorem waveParameters {h : R} (nh : 0 ≤ h) (sq : h*h = 1/2) :
    Valid (1/2) (2*h-1/2) ∧
    h = (1-1/2)*(1/2)+(1/2)*(2*h-1/2) ∧
    Price ((8/25)*(h*h)) 0 (2/25) := by
  have hi : h ≤ 3/4 := by
    by_cases t : h ≤ 3/4
    · exact t
    · have pr := mul_pos (show 0 < h-3/4 by grind) (show 0 < h+3/4 by grind)
      rw [show (h-3/4)*(h+3/4) = h*h-9/16 by grind, sq] at pr
      grind
  have lo : 1/2 ≤ h := by
    by_cases t : 1/2 ≤ h
    · exact t
    · have pr := mul_pos (show 0 < 1/2-h by grind) (show 0 < 1/2+h by grind)
      rw [show (1/2-h)*(1/2+h) = 1/4-h*h by grind, sq] at pr
      grind
  unfold Valid Price
  grind

theorem idealSharp {h : R} (nh : 0 ≤ h) (sq : h*h = 1/2) (r : R) :
    Close (8/25) (1/2) (2*h-1/2) ((8/25)*(h*h)) 0 r ↔ 2/25 ≤ r := by
  obtain ⟨ok,_,_⟩ := waveParameters nh sq
  rw [sq, distance ok (by grind)]
  grind

/-- A fixed preloaded tag rate a independent of prefix success.
    A restriction to this mechanism changes the comparison gap. -/
theorem preloaded {p u v c a r : R} (ok : Valid u v) (np : 0 ≤ p) (ac : a ≤ c) :
    Close p u v (p*c) (p*a) r ↔ p*(c-a) ≤ 2*r := by
  rw [distance ok (mul_le_mul_of_nonneg_left ac np)]
  grind

#check Price
#print axioms Price
#check leastPrice
#print axioms leastPrice
#check fourRows
#print axioms fourRows
#check robust
#print axioms robust
#check nominalLower
#print axioms nominalLower
#check event
#print axioms event
#check split
#print axioms split
#check equalAnswers
#print axioms equalAnswers
#check marginal
#print axioms marginal
#check diagonal
#print axioms diagonal
#check Row
#print axioms Row
#check Valid
#print axioms Valid
#check good
#print axioms good
#check single
#print axioms single
#check bad
#print axioms bad
#check reader
#print axioms reader
#check parity
#print axioms parity
#check sideBudget
#print axioms sideBudget
#check parameters
#print axioms parameters
#check target
#print axioms target
#check Close
#print axioms Close
#check shift
#print axioms shift
#check distance
#print axioms distance
#check attain
#print axioms attain
#check waveParameters
#print axioms waveParameters
#check idealSharp
#print axioms idealSharp
#check preloaded
#print axioms preloaded

end MatchedReaders
