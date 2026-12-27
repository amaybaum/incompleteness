import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Each branch is represented in signed coordinates. Thus the physical
   outputs are (x,y) and (-u,-v). The same pair precedes either reader.
   The disk tests compare unsorted probabilities on every input. -/
namespace ReturnStability

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {a b c d e h k m p q r s t u v x y : R}

def disk (x y : R) := x*x+y*y ≤ 1
def band (d x : R) := -d ≤ x ∧ x ≤ d
def linear (k h d : R) := ∀ a b, disk a b → band d (k*a+h*b)
def affine (m k h d : R) := ∀ a b, disk a b → band d (m+k*a+h*b)

theorem sq (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem sqBand (z : 0 ≤ d) : band d x ↔ x*x ≤ d*d := by
  unfold band
  constructor
  · intro j
    have w := mul_nonneg (show 0 ≤ d-x by grind) (show 0 ≤ d+x by grind)
    grind
  · intro j
    constructor
    · by_cases k : 0 < -x-d
      · have f := mul_pos k (show 0 < -x+d by grind)
        grind
      · grind
    · by_cases k : 0 < x-d
      · have f := mul_pos k (show 0 < x+d by grind)
        grind
      · grind

theorem axial (z : disk x y) : band 1 x := by
  have w := sq y
  unfold disk at z
  exact (sqBand (by grind)).mpr (by grind)

/- The test point 2d(k,h)/(d²+k²+h²) avoids any need for roots. -/
theorem polarPoint (p : 0 < d) (w : s=d*d+k*k+h*h)
    (i : s*x=2*d*k) (j : s*y=2*d*h) : disk x y := by
  have t : 0 < s := by
    have z := mul_pos p p
    have f := sq k
    have g := sq h
    grind
  have a : (s*x)*(s*x)+(s*y)*(s*y) ≤ s*s := by
    rw [i,j,w]
    have f := sq (d*d-k*k-h*h)
    grind
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left (mul_pos t t)).mp
  grind

theorem polarLower (p : 0 < d) (j : linear k h d) : k*k+h*h ≤ d*d := by
  let s := d*d+k*k+h*h
  have t : 0 < s := by
    have z := mul_pos p p
    have f := sq k
    have g := sq h
    unfold s
    grind
  let x := 2*d*k/s
  let y := 2*d*h/s
  have a : s*x=2*d*k := by unfold x; grind
  have b : s*y=2*d*h := by unfold y; grind
  have f := mul_le_mul_of_nonneg_left (j x y (polarPoint p rfl a b)).2 (le_of_lt t)
  have g : k*(s*x)+h*(s*y) ≤ s*d := by grind
  rw [a,b] at g
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left p).mp
  unfold s at g
  grind

theorem polar (p : 0 ≤ d) : linear k h d ↔ k*k+h*h ≤ d*d := by
  constructor
  · intro j
    by_cases t : 0 < d
    · exact polarLower t j
    · have f := j 1 0 (by unfold disk; grind)
      have g := j 0 1 (by unfold disk; grind)
      unfold band at f g
      have m : k=0 ∧ h=0 := by constructor <;> exact le_antisymm (by grind) (by grind)
      rw [m.1,m.2]
      have z := sq d
      grind
  · intro j a b u
    have f := mul_le_mul_of_nonneg_left u (sq k)
    have g := mul_le_mul_of_nonneg_left u (sq h)
    have t := sq (k*b-h*a)
    apply (sqBand p).mpr
    grind

theorem branch (p : affine m k h d) : linear (k+m) h d ∧ linear (k-m) h d := by
  have g : ∀ a b, disk a b →
      band d ((k+m)*a+h*b) ∧ band d ((k-m)*a+h*b) := by
    intro a b z
    have f := p a b z
    have n := p (-a) (-b) (by unfold disk at z ⊢; grind)
    have u := axial z
    unfold band at *
    by_cases w : 0 ≤ m
    · have i := mul_le_mul_of_nonneg_left u.1 w
      have j := mul_le_mul_of_nonneg_left u.2 w
      grind
    · have i := mul_le_mul_of_nonneg_left u.1 (show 0 ≤ -m by grind)
      have j := mul_le_mul_of_nonneg_left u.2 (show 0 ≤ -m by grind)
      grind
  exact ⟨fun a b z => (g a b z).1,fun a b z => (g a b z).2⟩

def projection (h x y : R) := 7*x/25+h*y
def shift (h x y : R) := projection h x y-7/25
def budget (e : R) := 24/25+2*e
def radius (e r : R) := 0 ≤ e ∧ 0 ≤ r ∧ r*r=4*e*(24/25+e)
def passes (h e x y u v : R) :=
  affine ((shift h x y-shift h u v)/2) ((shift h x y+shift h u v)/2) (-h) (budget e)
def pair (e x y u v : R) :=
  disk x y ∧ disk u v ∧ passes (24/25) e x y u v ∧ passes (-24/25) e x y u v
def strip (r x y : R) :=
  disk x y ∧ band r (shift (24/25) x y) ∧ band r (shift (-24/25) x y)

def unsorted (h a x y u v : R) :=
  (1+a)/2*((1+projection h x y)/2)+(1-a)/2*((1-projection h u v)/2)

theorem meaning : passes h e x y u v ↔ ∀ a b, disk a b →
    band (12/25+e) (unsorted h a x y u v-(1+projection h a b)/2) := by
  unfold passes affine
  constructor <;> intro j a b z <;> have f := j a b z <;>
    simp only [band,budget,unsorted,shift,projection] at f ⊢ <;> grind

theorem criterion (z : radius e r) (i : h*h=(24/25)*(24/25)) :
    linear k (-h) (budget e) ↔ band r k := by
  have w := z.1
  rw [polar (by unfold budget; grind),sqBand z.2.1,z.2.2]
  unfold budget
  grind

theorem necessary (z : radius e r) (i : h*h=(24/25)*(24/25))
    (p : passes h e x y u v) : band r (shift h x y) ∧ band r (shift h u v) := by
  obtain ⟨f,g⟩ := branch p
  rw [criterion z i] at f g
  unfold band at *
  grind

theorem antipodal (z : radius e r) (i : h*h=(24/25)*(24/25))
    (p : band r (shift h x y)) : passes h e x y x y := by
  have g := (criterion z i).mpr p
  intro a b w
  have f := g a b w
  unfold band at *
  grind

theorem restrict (z : radius e r) (p : pair e x y u v) :
    strip r x y ∧ strip r u v := by
  have i := necessary z (by grind) p.2.2.1
  have j := necessary z (by grind) p.2.2.2
  exact ⟨⟨p.1,i.1,j.1⟩,⟨p.2.1,i.2,j.2⟩⟩

theorem supply (z : radius e r) (p : strip r x y) : pair e x y x y :=
  ⟨p.1,p.1,antipodal z (by grind) p.2.1,antipodal z (by grind) p.2.2⟩

theorem singleBranch (z : radius e r) :
    (∃ u v, pair e x y u v) ↔ strip r x y := by
  constructor
  · rintro ⟨u,v,j⟩
    exact (restrict z j).1
  · exact fun j => ⟨_,_,supply z j⟩

def cutoff (r t : R) := 0 ≤ t ∧ t ≤ 2 ∧ 7*t ≤ 25*r ∧ (t=2 ∨ 7*t=25*r)
def failure (x : R) := (1-x)/2
def distanceSq (x y : R) := (1-x)*(1-x)+y*y

theorem limit (c : cutoff r t) (p : strip r x y) :
    failure x ≤ t/2 ∧ distanceSq x y ≤ t*t := by
  have f := axial p.1
  unfold failure distanceSq
  obtain ⟨w,i,j⟩ := p
  obtain ⟨a,b,g,k⟩ := c
  unfold shift projection band at i j
  unfold band at f
  rcases k with n|n
  · unfold disk at w
    rw [n]
    grind
  · by_cases l : 0 ≤ y
    · have h := (sqBand (x:=1-x+y) a).mp (by unfold band; grind)
      have m := mul_nonneg (show 0 ≤ 1-x by grind) l
      grind
    · have h := (sqBand (x:=1-x-y) a).mp (by unfold band; grind)
      have m := mul_nonneg (show 0 ≤ 1-x by grind) (show 0 ≤ -y by grind)
      grind

theorem witness (z : radius e r) (c : cutoff r t) :
    pair e (1-t) 0 (1-t) 0 ∧ failure (1-t)=t/2 ∧ distanceSq (1-t) 0=t*t := by
  have w := mul_nonneg c.1 (show 0 ≤ 2-t by have a := c.2.1; grind)
  refine ⟨supply z ?_,by unfold failure; grind,by unfold distanceSq; grind⟩
  unfold cutoff at c
  unfold strip disk band shift projection
  grind

theorem sharp (z : radius e r) (c : cutoff r t) :
    (∀ x y u v, pair e x y u v →
      failure x ≤ t/2 ∧ failure u ≤ t/2 ∧
      distanceSq x y ≤ t*t ∧ distanceSq u v ≤ t*t) ∧
    (∃ x y, pair e x y x y ∧ failure x=t/2 ∧ distanceSq x y=t*t) := by
  constructor
  · intro x y u v j
    obtain ⟨i,n⟩ := restrict z j
    exact ⟨(limit c i).1,(limit c n).1,(limit c i).2,(limit c n).2⟩
  · exact ⟨_,_,witness z c⟩

theorem exactExample : pair (0:R) 1 0 1 0 := by
  have p := witness (r:=0) (t:=0) (e:=(0:R)) (by unfold radius; grind)
    (by unfold cutoff; grind)
  rw [show (1:R)-0=1 by grind] at p
  exact p.1

theorem saturated : pair (3/25:R) (-1) 0 (-1) 0 := by
  have p := witness (r:=(18/25:R)) (t:=2) (e:=3/25) (by unfold radius; grind)
    (by unfold cutoff; grind)
  rw [show (1:R)-2= -1 by grind] at p
  exact p.1

theorem chooseCutoff (z : 0 ≤ r) : ∃ t, cutoff r t := by
  by_cases g : 14 ≤ 25*r
  · exact ⟨2, by unfold cutoff; grind⟩
  · exact ⟨25*r/7, by unfold cutoff; grind⟩

theorem uniqueCutoff (f : cutoff r t) (g : cutoff r s) : t=s := by
  unfold cutoff at f g
  exact le_antisymm (by grind) (by grind)

theorem interior : pair (1/25:R) (-3/7) 0 (-3/7) 0 ∧
    failure (-3/7:R)=5/7 ∧ distanceSq (-3/7:R) 0=100/49 := by
  have p := witness (r:=(2/5:R)) (t:=10/7) (e:=1/25) (by unfold radius; grind)
    (by unfold cutoff; grind)
  rw [show (1:R)-10/7= -3/7 by grind] at p
  exact ⟨p.1,by unfold failure; grind,by unfold distanceSq; grind⟩

theorem forward (p : disk x y) (j : failure x ≤ e) :
    distanceSq x y ≤ 4*e := by
  unfold disk at p
  unfold failure at j
  unfold distanceSq
  grind

theorem allLater (p : disk x y) (j : failure x ≤ e)
    (z : 0 ≤ r) (w : r*r=e) (a b : R) (t : disk a b) :
    band r ((1+a*x+b*y)/2-(1+a)/2) := by
  have f := forward p j
  unfold distanceSq at f
  have g : linear (x-1) y (2*r) :=
    (polar (by grind)).mpr (by grind)
  have l := g a b t
  unfold band at *
  grind

#check disk
#print axioms disk
#check band
#print axioms band
#check linear
#print axioms linear
#check affine
#print axioms affine
#check sq
#print axioms sq
#check sqBand
#print axioms sqBand
#check axial
#print axioms axial
#check polarPoint
#print axioms polarPoint
#check polarLower
#print axioms polarLower
#check polar
#print axioms polar
#check branch
#print axioms branch
#check projection
#print axioms projection
#check shift
#print axioms shift
#check budget
#print axioms budget
#check radius
#print axioms radius
#check passes
#print axioms passes
#check pair
#print axioms pair
#check strip
#print axioms strip
#check unsorted
#print axioms unsorted
#check meaning
#print axioms meaning
#check criterion
#print axioms criterion
#check necessary
#print axioms necessary
#check antipodal
#print axioms antipodal
#check restrict
#print axioms restrict
#check supply
#print axioms supply
#check singleBranch
#print axioms singleBranch
#check cutoff
#print axioms cutoff
#check failure
#print axioms failure
#check distanceSq
#print axioms distanceSq
#check limit
#print axioms limit
#check witness
#print axioms witness
#check sharp
#print axioms sharp
#check exactExample
#print axioms exactExample
#check saturated
#print axioms saturated
#check chooseCutoff
#print axioms chooseCutoff
#check uniqueCutoff
#print axioms uniqueCutoff
#check interior
#print axioms interior
#check forward
#print axioms forward
#check allLater
#print axioms allLater

end ReturnStability
