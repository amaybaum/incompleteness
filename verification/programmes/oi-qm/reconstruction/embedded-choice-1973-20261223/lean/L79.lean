import Std

open Std Lean.Grind Lean.Grind.OrderedRing

namespace SharpEvents

variable {R E : Type} [Field R]

def form (u n v p q : R) := u*p*p+2*n*p*q+v*q*q

theorem frame (p q : R) :
    (p*p-q*q)*(p*p-q*q)+(2*p*q)*(2*p*q)=(p*p+q*q)*(p*p+q*q) := by
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem square (x : R) : 0 ≤ x*x := by
  rcases (le_total : 0 ≤ x ∨ x ≤ 0) with h|h
  · exact mul_nonneg h h
  · have k : 0 ≤ -x := by grind
    have := mul_nonneg k k
    grind

theorem vanish {x : R} (h : x*x ≤ 0) : x = 0 := by
  by_cases u : 0 < x
  · have := mul_pos u u
    grind
  · by_cases v : x < 0
    · have t : 0 < -x := by grind
      have := mul_pos t t
      grind
    · grind

def positive (u n v : R) := ∀ p q, 0 ≤ form u n v p q

/-- Homogeneous evaluation of an affine event at all boundary points.
    The contrast coordinates are p²-q², 2pq divided by p²+q². -/
def event (f : R → R → R) (n : R) :=
  (∀ a b, 2*f a b = (1+a)*f 1 0+(1-a)*f (-1) 0+2*b*n) ∧
  positive (f 1 0) n (f (-1) 0)

theorem normalizedBoundary {u v n : R}
    (h : ∀ a b, a*a+b*b=1 → 0 ≤ (1+a)*u+(1-a)*v+2*b*n) :
    positive u n v := by
  intro p q
  have ps := square p
  have qs := square q
  let d := p*p+q*q
  by_cases z : d=0
  · unfold d at z
    have z₁ := vanish (x:=p) (by grind)
    have z₂ := vanish (x:=q) (by grind)
    rw [z₁,z₂]
    unfold form
    grind
  have inv := Field.mul_inv_cancel z
  let a := (p*p-q*q)*d⁻¹
  let b := (2*p*q)*d⁻¹
  have r : a*a+b*b=1 := by
    calc
      _ = ((p*p-q*q)*(p*p-q*q)+(2*p*q)*(2*p*q))*(d⁻¹*d⁻¹) := by unfold a b; grind
      _ = (d*d⁻¹)*(d*d⁻¹) := by rw [frame]; unfold d; grind
      _ = 1 := by rw [inv]; grind
  have pos := mul_nonneg (show 0 ≤ d by unfold d; grind) (h a b r)
  have e : d*a=p*p-q*q := by
    calc
      _ = (p*p-q*q)*(d*d⁻¹) := by unfold a; grind
      _ = _ := by rw [inv]; grind
  have f : d*b=2*p*q := by
    calc
      _ = (2*p*q)*(d*d⁻¹) := by unfold b; grind
      _ = _ := by rw [inv]; grind
  have y : d*((1+a)*u+(1-a)*v+2*b*n) =
      (d+d*a)*u+(d-d*a)*v+2*(d*b)*n := by grind
  rw [y,e,f] at pos
  unfold d at pos
  unfold form
  grind

theorem fromDisk {f : R → R → R} {n : R}
    (linear : ∀ a b, 2*f a b=(1+a)*f 1 0+(1-a)*f (-1) 0+2*b*n)
    (pos : ∀ a b, a*a+b*b ≤ 1 → 0 ≤ f a b) : event f n := by
  refine ⟨linear,normalizedBoundary ?_⟩
  intro a b unit
  have c := pos a b (le_of_eq unit)
  rw [← linear]
  grind

theorem axis {u n : R} (h : positive u n 0) : n = 0 := by
  have k := h 1 0
  have j := h n (-(u+1))
  unfold form at k j
  have d := mul_nonneg (show 0 ≤ u by grind) (square n)
  exact vanish (by grind)

theorem noLeak {f : R → R → R} {n : R} (h : event f n)
    (zero : f (-1) 0=0) (a b : R) :
    n=0 ∧ 2*f a b=(1+a)*f 1 0 := by
  have p := h.2
  rw [zero] at p
  have z := axis p
  have j := h.1 a b
  rw [zero,z] at j
  exact ⟨z,by grind⟩

def reversed (f : R → R → R) (a b : R) := f (-a) b

theorem reverseLaw {f : R → R → R} {n : R} (h : event f n) :
    event (reversed f) n := by
  have flip : -(-1:R)=1 := by grind
  constructor
  · intro a b
    unfold reversed
    rw [flip]
    have := h.1 (-a) b
    grind
  · intro p q
    have j := h.2 q p
    unfold reversed
    rw [flip]
    unfold form at *
    grind

def side (s : Bool) : R := if s then 1 else -1
def hit (F : Bool → E → R → R → R) (s : Bool) (e : E) := F s e (side s) 0
def law (F : Bool → E → R → R → R) (e : E) (a b : R) := F true e a b + F false e a b

def sharp (F : Bool → E → R → R → R) :=
  ∀ s e, (∃ n, event (F s e) n) ∧ F s e (-(side s)) 0=0

variable {F : Bool → E → R → R → R}

theorem refined (h : sharp F) (s : Bool) (e : E) (a b : R) :
    2*F s e a b = (1+side s*a)*hit F s e := by
  obtain ⟨⟨n,v⟩,z⟩ := h s e
  unfold hit
  cases s with
  | true =>
    have j := (noLeak v z a b).2
    simp only [side,if_true]
    grind
  | false =>
    have w := (noLeak (reverseLaw v) z (-a) b).2
    unfold reversed at w
    rw [show -(-a)=a by grind] at w
    simp only [side,Bool.false_eq_true,if_false]
    grind

theorem pole (h : sharp F) (s : Bool) (e : E) : law F e (side s) 0=hit F s e := by
  have z := (h true e).2
  have w := (h false e).2
  cases s <;> simp [law,side,hit] at * <;> grind

theorem factor (h : sharp F) (e : E) (a b : R) :
    2*law F e a b=(1+a)*law F e 1 0+(1-a)*law F e (-1) 0 := by
  have x := refined h true e a b
  have y := refined h false e a b
  have p := pole h true e
  have q := pole h false e
  simp [side] at x y p q
  unfold law at *
  grind

theorem opposite (h : sharp F) (e : E) : law F e 0 1=law F e 0 (-1) := by
  have x := factor h e 0 1
  have y := factor h e 0 (-1)
  grind

theorem joint (h : sharp F) {top : E} (full : ∀ s, hit F s top=1)
    (s : Bool) (e : E) (a b : R) :
    F s e a b = F s top a b * law F e (side s) 0 := by
  have g := refined h s top a b
  rw [full] at g
  have v := refined h s e a b
  have j := congrArg (fun t => t * hit F s e) g
  rw [pole h]
  grind

theorem occupied (h : sharp F) {top : E} (full : ∀ s, hit F s top=1)
    {s : Bool} {e : E} {a b z : R} (pos : 0 < F s top a b)
    (obs : F s e a b=F s top a b*z) : z=law F e (side s) 0 := by
  have j := joint h full s e a b
  by_cases u : 0 < z-law F e (side s) 0
  · have := mul_pos pos u
    grind
  · by_cases v : 0 < law F e (side s) 0-z
    · have := mul_pos pos v
      grind
    · grind

theorem transfer (h : sharp F) {top : E} (full : ∀ s, hit F s top=1)
    (s : Bool) (bad : E) (stable : law F bad (side s) 0=0) (a b : R) :
    F s bad a b=0 := by
  rw [joint h full,stable]
  grind

#check form
#print axioms form
#check frame
#print axioms frame
#check square
#print axioms square
#check vanish
#print axioms vanish
#check positive
#print axioms positive
#check event
#print axioms event
#check normalizedBoundary
#print axioms normalizedBoundary
#check fromDisk
#print axioms fromDisk
#check axis
#print axioms axis
#check noLeak
#print axioms noLeak
#check reversed
#print axioms reversed
#check reverseLaw
#print axioms reverseLaw
#check side
#print axioms side
#check hit
#print axioms hit
#check law
#print axioms law
#check sharp
#print axioms sharp
#check refined
#print axioms refined
#check pole
#print axioms pole
#check factor
#print axioms factor
#check opposite
#print axioms opposite
#check joint
#print axioms joint
#check occupied
#print axioms occupied
#check transfer
#print axioms transfer

end SharpEvents
