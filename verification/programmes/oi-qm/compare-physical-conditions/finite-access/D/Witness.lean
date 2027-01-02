import Std

/- Dimension-two binary effects in real Bloch coordinates. We only need
the upper bounds on vector length, and both signs of the first bias. -/
namespace Witness
open Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [OrderedRing R]

structure Vec (R : Type) where
  x : R
  y : R
  z : R

def dot (a b : Vec R) := a.x*b.x+a.y*b.y+a.z*b.z
def norm2 (a : Vec R) := dot a a
def add (a b : Vec R) : Vec R := ⟨a.x+b.x,a.y+b.y,a.z+b.z⟩
def sub (a b : Vec R) : Vec R := ⟨a.x-b.x,a.y-b.y,a.z-b.z⟩
def score (a b c u v : R) := a+b+c-u-v

theorem square (x : R) : 0 ≤ x*x := by
  rcases Std.le_total (a := 0) (b := x) with h|h
  · exact OrderedRing.mul_nonneg h h
  · have hh : 0 ≤ -x := by grind
    have := OrderedRing.mul_nonneg hh hh
    grind

theorem cs (r m : Vec R) (hr : norm2 r ≤ 1) :
    dot r m * dot r m ≤ norm2 m := by
  have hm : 0 ≤ norm2 m := by
    have := square m.x
    have := square m.y
    have := square m.z
    unfold norm2 dot
    grind
  have h := OrderedRing.mul_le_mul_of_nonneg_right hr hm
  have := square (r.x*m.y-r.y*m.x)
  have := square (r.y*m.z-r.z*m.y)
  have := square (r.z*m.x-r.x*m.z)
  unfold norm2 dot at h ⊢
  grind

theorem interval {x r : R} (h : x*x ≤ r*r) (hr : 0 ≤ r) : -r ≤ x ∧ x ≤ r := by
  constructor
  · apply Classical.byContradiction
    intro e
    have := OrderedRing.mul_pos (show 0 < -r-x by grind) (show 0 < r-x by grind)
    grind
  · apply Classical.byContradiction
    intro e
    have := OrderedRing.mul_pos (show 0 < x-r by grind) (show 0 < x+r by grind)
    grind

def mean (m : Vec R) (bias : R) (r : Vec R) := bias + dot r m

theorem qubit (a b c m n : Vec R) (d e t k : R)
    (ha : norm2 a ≤ 1) (hb : norm2 b ≤ 1) (hc : norm2 c ≤ 1)
    (hm : norm2 m ≤ t*t) (hn : norm2 n ≤ 1)
    (ht : 0 ≤ t) (hd : d+t ≤ 1) (hl : -d+t ≤ 1)
    (hk : k*k = 8) (hp : 0 ≤ k) :
    let s := score (mean m d a) (mean n e a) (mean m d b) (mean n e b) (mean m d c);
    -(1+k) ≤ s ∧ s ≤ 1+k := by
  have last := interval (Std.le_trans (cs c m hc) hm) ht
  have h1 := cs a (add m n) ha
  have h2 := cs b (sub m n) hb
  have h3 : t*t ≤ 1 := by
    have := OrderedRing.mul_nonneg (show 0 ≤ 1-t by grind) (show 0 ≤ 1+t by grind)
    grind
  have par : norm2 (add m n) + norm2 (sub m n) = 2*(norm2 m+norm2 n) := by
    simp only [norm2,dot,add,sub]
    grind
  have bound : -(k) ≤ dot a (add m n) + dot b (sub m n) ∧
      dot a (add m n) + dot b (sub m n) ≤ k := by
    apply interval _ hp
    have := square (dot a (add m n) - dot b (sub m n))
    grind
  have plus : dot a (add m n) = dot a m + dot a n := by simp only [dot,add]; grind
  have minus : dot b (sub m n) = dot b m - dot b n := by simp only [dot,sub]; grind
  simp only [score,mean]
  grind

/-- Five binary probabilities with individual error ≤ r. Only the five
directions adverse to a positive violation are needed. -/
theorem gap (a b c d e u v w y z r k : R)
    (ha : a-u ≤ 2*r) (hb : b-v ≤ 2*r) (hc : c-w ≤ 2*r)
    (hd : y-d ≤ 2*r) (he : z-e ≤ 2*r)
    (q : score u v w y z ≤ 1+k) : score a b c d e ≤ 1+k+10*r := by
  unfold score at *
  grind

/-- A state on a binary carrier is an arbitrary bias; both responses
affinely interpolate between the same two possible messages. -/
theorem bit (p q r u v w z : R)
    (hp : 0 ≤ p ∧ p ≤ 1) (hq : 0 ≤ q ∧ q ≤ 1) (hr : 0 ≤ r ∧ r ≤ 1)
    (hu : -1 ≤ u ∧ u ≤ 1) (hv : -1 ≤ v ∧ v ≤ 1)
    (hw : -1 ≤ w ∧ w ≤ 1) (hz : -1 ≤ z ∧ z ≤ 1) :
    let f := fun s => s*u + (1-s)*v
    let g := fun s => s*w + (1-s)*z
    let t := score (f p) (g p) (f q) (g q) (f r);
    -3 ≤ t ∧ t ≤ 3 := by
  have mul (x a : R) (h : -1 ≤ x ∧ x ≤ 1) (s : 0 ≤ a) : -a ≤ x*a ∧ x*a ≤ a := by
    have := OrderedRing.mul_le_mul_of_nonneg_right h.1 s
    have := OrderedRing.mul_le_mul_of_nonneg_right h.2 s
    grind
  have absMul (x a : R) (h : -1 ≤ x ∧ x ≤ 1) :
      (0 ≤ a ∧ -a ≤ x*a ∧ x*a ≤ a) ∨ (a ≤ 0 ∧ a ≤ x*a ∧ x*a ≤ -a) := by
    rcases Std.le_total (a:=0) (b:=a) with h0|h0
    · exact .inl ⟨h0,mul x a h h0⟩
    · have := mul x (-a) h (by grind)
      exact .inr (by grind)
  have := absMul u (p+q-r) hu
  have := absMul v (1-p-q+r) hv
  have := absMul w (p-q) hw
  have := absMul z (q-p) hz
  simp only [score]
  grind

/-- Stronger bound adapted to the five binary probabilities. m is the
unit direction of the first observable (arbitrary when t=0).
Its expectation on r is d + t * dot r m. -/
theorem weighted (a b c m n : Vec R) (d t k r : R)
    (ha : norm2 a ≤ 1) (hb : norm2 b ≤ 1) (hc : norm2 c ≤ 1)
    (hm : norm2 m ≤ 1) (hn : norm2 n ≤ 1)
    (ht : 0 ≤ t) (hd : d+t ≤ 1) (hl : -d+t ≤ 1)
    (hk : k*k = 8) (lo : 2 ≤ k) (hi : k ≤ 4)
    (prob : 2*r = 1+d+t*dot c m) :
    2*d+t*(dot a m+dot b m)+dot a n-dot b n ≤ k+(4-k)*r := by
  have unit (x y : Vec R) (hx : norm2 x ≤ 1) (hy : norm2 y ≤ 1) :
      -1 ≤ dot x y ∧ dot x y ≤ 1 :=
    interval (r:=1) (by have := cs x y hx; grind) (by grind)
  have c1 := unit c m hc hm
  have a1 := unit a n ha hn
  have b1 := unit b n hb hn
  have e1 := OrderedRing.mul_le_mul_of_nonneg_left c1.1 ht
  have dr : d ≤ r := by grind
  have h1 := cs a (add m n) ha
  have h2 := cs b (sub m n) hb
  have par : norm2 (add m n) + norm2 (sub m n) = 2*(norm2 m+norm2 n) := by
    simp only [norm2,dot,add,sub]
    grind
  have bound : dot a (add m n) + dot b (sub m n) ≤ k := by
    have := square (dot a (add m n) - dot b (sub m n))
    exact (interval (by grind) (show 0 ≤ k by grind)).2
  have plus : dot a (add m n) = dot a m + dot a n := by simp only [dot,add]; grind
  have minus : dot b (sub m n) = dot b m - dot b n := by simp only [dot,sub]; grind
  rw [plus,minus] at bound
  have wt := OrderedRing.mul_le_mul_of_nonneg_left bound ht
  have rem := OrderedRing.mul_nonneg (show 0 ≤ 1-t by grind) (show 0 ≤ 2-dot a n+dot b n by grind)
  have adj := OrderedRing.mul_nonneg (show 0 ≤ k-2 by grind) (show 0 ≤ 1-t-d by grind)
  have last := OrderedRing.mul_nonneg (show 0 ≤ 4-k by grind) (show 0 ≤ r-d by grind)
  grind
end Witness
#print axioms Witness.qubit
#print axioms Witness.bit
#print axioms Witness.gap
#print axioms Witness.weighted
