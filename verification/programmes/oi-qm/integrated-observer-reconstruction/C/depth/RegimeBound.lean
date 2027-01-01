import Std

/-!
Four preparations chosen uniformly, with three binary effects. A preparation is represented by
a vector in the unit ball. An effect returns the expectation of the output sign by an affine
functional with slope of norm at most one. This is a conditional obstruction to such a
representation. No scalar completion, division or probability axioms are needed.
-/

namespace RegimeBound

open Lean Grind Std
variable {R : Type} [CommRing R]

structure V (R : Type) where
  x : R
  y : R
  z : R

def len2 (v : V R) := v.x^2 + v.y^2 + v.z^2

def dot (m v : V R) := m.x*v.x + m.y*v.y + m.z*v.z

def plus (u v : V R) : V R := ⟨u.x+v.x,u.y+v.y,u.z+v.z⟩
def minus (u v : V R) : V R := ⟨u.x-v.x,u.y-v.y,u.z-v.z⟩
def scale (a : R) (u : V R) : V R := ⟨a*u.x,a*u.y,a*u.z⟩

structure Effect (R : Type) where
  shift : R
  slope : V R

def value (m : Effect R) (v : V R) := m.shift + dot m.slope v

/-- Four times the accuracy bias, given two inputs with correct sign +1
and the remaining two with correct sign −1. -/
def signed (m : Effect R) (a b c d : V R) :=
  value m a + value m b - value m c - value m d

theorem cancel_shift (m : Effect R) (a b c d : V R) :
    signed m a b c d = dot m.slope (minus (plus a b) (plus c d)) := by
  simp only [signed, value, dot, plus, minus]
  grind

theorem scalar_identity (a b c d : R) :
    ((a+b)+(c+d))^2 + ((a+b)-(c+d))^2 +
    ((a+c)-(b+d))^2 + ((a+d)-(b+c))^2 =
    4*(a^2+b^2+c^2+d^2) := by grind

theorem vector_identity (a b c d : V R) :
    len2 (plus (plus a b) (plus c d)) +
    len2 (minus (plus a b) (plus c d)) +
    len2 (minus (plus a c) (plus b d)) +
    len2 (minus (plus a d) (plus b c)) =
    4*(len2 a+len2 b+len2 c+len2 d) := by
  simp only [len2, plus, minus]
  grind

theorem projection_identity (m v : V R) (q : R) :
    len2 (minus v (scale q m)) =
    len2 v - 2*q*(dot m v) + q^2*len2 m := by
  simp only [len2, minus, scale, dot]
  grind

variable [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

theorem len2_nonneg (v : V R) : 0 ≤ len2 v := by
  have h₁ : 0 ≤ v.x^2 := OrderedRing.sq_nonneg
  have h₂ : 0 ≤ v.y^2 := OrderedRing.sq_nonneg
  have h₃ : 0 ≤ v.z^2 := OrderedRing.sq_nonneg
  unfold len2
  grind

theorem projection_bound {m : V R} (v : V R) (hm : len2 m ≤ 1) :
    (dot m v)^2 ≤ len2 v := by
  have hn := len2_nonneg (minus v (scale (dot m v) m))
  rw [projection_identity] at hn
  have hq : 0 ≤ (dot m v)^2 := OrderedRing.sq_nonneg
  have hh := OrderedRing.mul_le_mul_of_nonneg_left hm hq
  have eq : 2*(dot m v)*(dot m v) = 2*(dot m v)^2 := by grind
  grind

/-- Inputs a,b,c,d are 00,01,10,11. The three questions ask for their
first bit, second bit and XOR. The offsets cancel under this balanced design. -/
theorem three_scores {a b c d : V R} {f g h : Effect R}
    (ha : len2 a ≤ 1) (hb : len2 b ≤ 1) (hc : len2 c ≤ 1) (hd : len2 d ≤ 1)
    (hf : len2 f.slope ≤ 1) (hg : len2 g.slope ≤ 1) (hh : len2 h.slope ≤ 1) :
    (signed f a b c d)^2 + (signed g a c b d)^2 + (signed h a d b c)^2 ≤ 16 := by
  rw [cancel_shift, cancel_shift, cancel_shift]
  have u := projection_bound (minus (plus a b) (plus c d)) hf
  have v := projection_bound (minus (plus a c) (plus b d)) hg
  have w := projection_bound (minus (plus a d) (plus b c)) hh
  have n := len2_nonneg (plus (plus a b) (plus c d))
  have e := vector_identity a b c d
  grind

/-- An elementary tangent certificate, only using positive integer scalars. -/
theorem thresholds {u v w : R} (h : u^2+v^2+w^2 ≤ 16)
    (h₁ : 25*u ≥ 66) (h₂ : 25*v ≥ 66) (h₃ : 25*w ≥ 36) : False := by
  have a : 0 ≤ (25*u-66)^2 := OrderedRing.sq_nonneg
  have b : 0 ≤ (25*v-66)^2 := OrderedRing.sq_nonneg
  have c : 0 ≤ (25*w-36)^2 := OrderedRing.sq_nonneg
  have eu : (25*u-66)^2 = 625*u^2-3300*u+4356 := by grind
  have ev : (25*v-66)^2 = 625*v^2-3300*v+4356 := by grind
  have ew : (25*w-36)^2 = 625*w^2-1800*w+1296 := by grind
  grind

/-- No three affine readings can reach the displayed correct probabilities,
even with a shortfall of 1/50 allowed in each score 17/20, 17/20, 7/10. -/
theorem robust_exclusion {a b c d : V R} {f g h : Effect R}
    (ha : len2 a ≤ 1) (hb : len2 b ≤ 1) (hc : len2 c ≤ 1) (hd : len2 d ≤ 1)
    (hf : len2 f.slope ≤ 1) (hg : len2 g.slope ≤ 1) (hh : len2 h.slope ≤ 1)
    (p q r : R)
    (ep : 8*p = 4 + signed f a b c d)
    (eq : 8*q = 4 + signed g a c b d)
    (er : 8*r = 4 + signed h a d b c)
    (p₀ : 100*p ≥ 83) (q₀ : 100*q ≥ 83) (r₀ : 100*r ≥ 68) : False := by
  apply thresholds (three_scores ha hb hc hd hf hg hh) <;> grind

#print axioms three_scores
#print axioms robust_exclusion
end RegimeBound

namespace RegimeBound
open Lean Grind Std
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R]
  [OrderedRing R]

theorem linear_test {u v w : R} (h : u^2+v^2+w^2 ≤ 16) (k a b c : R) :
    (2*k*a)*u + (2*k*b)*v + (2*k*c)*w ≤ 16*k^2+a^2+b^2+c^2 := by
  have h₁ : 0 ≤ (k*u-a)^2 := OrderedRing.sq_nonneg
  have h₂ : 0 ≤ (k*v-b)^2 := OrderedRing.sq_nonneg
  have h₃ : 0 ≤ (k*w-c)^2 := OrderedRing.sq_nonneg
  have h₄ : 0 ≤ k^2 := OrderedRing.sq_nonneg
  have h₅ := OrderedRing.mul_le_mul_of_nonneg_left h h₄
  have eq : (k*u-a)^2+(k*v-b)^2+(k*w-c)^2 =
      k^2*(u^2+v^2+w^2)+a^2+b^2+c^2 -
      ((2*k*a)*u+(2*k*b)*v+(2*k*c)*w) := by grind
  grind

/-- Here p, q, r are the three correct probabilities. The last sign may be oriented
either way, so that its positive orientation means agreement of the two inputs. -/
def Possible (p q r : R) : Prop :=
  ∃ (a b c d : V R) (f g h : Effect R),
    len2 a ≤ 1 ∧ len2 b ≤ 1 ∧ len2 c ≤ 1 ∧ len2 d ≤ 1 ∧
    len2 f.slope ≤ 1 ∧ len2 g.slope ≤ 1 ∧ len2 h.slope ≤ 1 ∧
    8*p = 4 + signed f a b c d ∧
    8*q = 4 + signed g a c b d ∧
    8*r = 4 + signed h a d b c

theorem score_constraint {p q r : R} (h : Possible p q r) :
    (8*p-4)^2+(8*q-4)^2+(8*r-4)^2 ≤ 16 := by
  obtain ⟨a,b,c,d,f,g,m,ha,hb,hc,hd,hf,hg,hm,hp,hq,hr⟩ := h
  have bound := three_scores ha hb hc hd hf hg hm
  rw [hp,hq,hr]
  grind

/-- Biases (7/10,7/10,1/5), allowing a loss of 1/320 on each accuracy. -/
theorem one_contact {p q r : R}
    (hp : 320*p ≥ 271) (hq : 320*q ≥ 271) (hr : 320*r ≥ 191) :
    ¬ Possible p q r := by
  intro h
  have t := linear_test (score_constraint h) 40 111 111 31
  grind

/-- Biases (7/10,7/10,1/2), allowing a loss of 1/32 on each accuracy. -/
theorem one_contact_common {p q r : R}
    (hp : 160*p ≥ 131) (hq : 160*q ≥ 131) (hr : 160*r ≥ 115) :
    ¬ Possible p q r := by
  intro h
  have t := linear_test (score_constraint h) 20 51 51 35
  grind

/-- Biases (7/10,7/10,2/5), allowing a loss of 1/50 on each accuracy. -/
theorem parity {p q r : R}
    (hp : 100*p ≥ 83) (hq : 100*q ≥ 83) (hr : 100*r ≥ 68) :
    ¬ Possible p q r := by
  intro h
  have t := linear_test (score_constraint h) 25 66 66 36
  grind

/-- Biases (7/10,7/10,1), allowing a loss of 3/25 on each accuracy. -/
theorem parity_common {p q r : R}
    (hp : 100*p ≥ 73) (hq : 100*q ≥ 73) (hr : 100*r ≥ 88) :
    ¬ Possible p q r := by
  intro h
  have t := linear_test (score_constraint h) 25 46 46 76
  grind

#print axioms score_constraint
#print axioms one_contact
#print axioms one_contact_common
#print axioms parity
#print axioms parity_common
end RegimeBound

namespace RegimeBound
open Lean Grind Std
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R]
  [OrderedRing R]

/-- The two diagonal entries and real and imaginary parts of the upper off-diagonal.
The lower off-diagonal is determined by conjugation. -/
structure H2 (R : Type) where
  left : R
  right : R
  re : R
  im : R

def State2 (s : H2 R) :=
  0 ≤ s.left ∧ 0 ≤ s.right ∧ s.left+s.right = 1 ∧
  s.re^2+s.im^2 ≤ s.left*s.right

def Binary2 (m : H2 R) :=
  0 ≤ m.left ∧ 0 ≤ m.right ∧ m.left ≤ 1 ∧ m.right ≤ 1 ∧
  m.re^2+m.im^2 ≤ m.left*m.right ∧
  m.re^2+m.im^2 ≤ (1-m.left)*(1-m.right)

def toV (s : H2 R) : V R := ⟨s.left-s.right, 2*s.re, 2*s.im⟩

def toEffect (m : H2 R) : Effect R := ⟨m.left+m.right-1,toV m⟩

def trProduct (m s : H2 R) :=
  m.left*s.left+m.right*s.right+2*(m.re*s.re+m.im*s.im)

theorem state_vector {s : H2 R} (hs : State2 s) : len2 (toV s) ≤ 1 := by
  obtain ⟨_,_,h,d⟩ := hs
  have eq : len2 (toV s) =
      (s.left+s.right)^2+4*(s.re^2+s.im^2-s.left*s.right) := by
    simp only [len2,toV]
    grind
  rw [h] at eq
  grind

private theorem norm_of_minor {x y u v : R}
    (h : 0 ≤ x+y) (h' : x+y ≤ 1) (d : u^2+v^2 ≤ x*y) :
    (x-y)^2+(2*u)^2+(2*v)^2 ≤ 1 := by
  have b := OrderedRing.mul_le_mul_of_nonneg_left h' h
  have eq : (x-y)^2+(2*u)^2+(2*v)^2 =
      (x+y)*(x+y)+4*(u^2+v^2-x*y) := by grind
  grind

theorem effect_vector {m : H2 R} (hm : Binary2 m) : len2 (toEffect m).slope ≤ 1 := by
  obtain ⟨a,b,c,d,p,q⟩ := hm
  simp only [len2,toEffect,toV]
  by_cases h : m.left+m.right ≤ 1
  · exact norm_of_minor (by grind) h p
  · have h' : (1-m.left)+(1-m.right) ≤ 1 := by grind
    have aux := norm_of_minor (by grind) h' q
    have eq : ((1-m.left)-(1-m.right))^2 = (m.left-m.right)^2 := by grind
    rw [eq] at aux
    exact aux

omit [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem trace_identity {s : H2 R} (m : H2 R) (hs : State2 s) :
    value (toEffect m) (toV s) = 2*trProduct m s-1 := by
  have h := hs.2.2.1
  have aux : (m.left+m.right)*(s.left+s.right) = m.left+m.right := by rw [h]; grind
  simp only [value,toEffect,toV,dot,trProduct]
  grind

/-- Unnormalized sum of the four hit probabilities for a binary measurement.
The first two states require the positive outcome. -/
def hits (m a b c d : H2 R) :=
  trProduct m a + trProduct m b + (1-trProduct m c) + (1-trProduct m d)

omit [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem signed_hits (m : H2 R) {a b c d : H2 R}
    (ha : State2 a) (hb : State2 b) (hc : State2 c) (hd : State2 d) :
    2*hits m a b c d =
      4+signed (toEffect m) (toV a) (toV b) (toV c) (toV d) := by
  unfold signed hits
  rw [trace_identity m ha, trace_identity m hb, trace_identity m hc, trace_identity m hd]
  grind

theorem matrix_possible {a b c d f g h : H2 R} {p q r : R}
    (ha : State2 a) (hb : State2 b) (hc : State2 c) (hd : State2 d)
    (hf : Binary2 f) (hg : Binary2 g) (hh : Binary2 h)
    (ep : 4*p = hits f a b c d) (eq : 4*q = hits g a c b d) (er : 4*r = hits h a d b c) :
    Possible p q r := by
  refine ⟨toV a,toV b,toV c,toV d,toEffect f,toEffect g,toEffect h,
    state_vector ha,state_vector hb,state_vector hc,state_vector hd,
    effect_vector hf,effect_vector hg,effect_vector hh,?_,?_,?_⟩
  · have aux := signed_hits f ha hb hc hd
    grind
  · have aux := signed_hits g ha hc hb hd
    grind
  · have aux := signed_hits h ha hd hb hc
    grind

theorem ball_iff {p q r : R} :
    Possible p q r ↔ (2*p-1)^2+(2*q-1)^2+(2*r-1)^2 ≤ 1 := by
  constructor
  · intro h
    have aux := score_constraint h
    have eq : (8*p-4)^2+(8*q-4)^2+(8*r-4)^2 =
        16*((2*p-1)^2+(2*q-1)^2+(2*r-1)^2) := by grind
    grind
  · intro h
    let x := 2*p-1
    let y := 2*q-1
    let z := 2*r-1
    refine ⟨⟨x,y,z⟩,⟨x,-y,-z⟩,⟨-x,y,-z⟩,⟨-x,-y,z⟩,
      ⟨0,⟨1,0,0⟩⟩,⟨0,⟨0,1,0⟩⟩,⟨0,⟨0,0,1⟩⟩,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;>
      simp only [len2,x,y,z,signed,value,dot] <;> grind

#print axioms matrix_possible
#print axioms ball_iff
end RegimeBound

namespace RegimeBound
open Lean Grind Std
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R]
  [OrderedRing R]

private theorem cross_term (a b c d x y u v : R)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hm : c^2+d^2 ≤ a*b) (hs : u^2+v^2 ≤ x*y) :
    2*(c*u+d*v) ≤ a*y+b*x := by
  have s₁ : 0 ≤ (a*y-b*x)^2 := OrderedRing.sq_nonneg
  have s₂ : 0 ≤ (c*v-d*u)^2 := OrderedRing.sq_nonneg
  have a₁ := OrderedRing.mul_nonneg ha hy
  have a₂ := OrderedRing.mul_nonneg hb hx
  have a₃ := OrderedRing.mul_nonneg ha hb
  have s₃ : 0 ≤ u^2 := OrderedRing.sq_nonneg
  have s₄ : 0 ≤ v^2 := OrderedRing.sq_nonneg
  have p₁ := OrderedRing.mul_le_mul_of_nonneg_right hm (show 0 ≤ u^2+v^2 by grind)
  have p₂ := OrderedRing.mul_le_mul_of_nonneg_left hs a₃
  have e₁ : (a*y+b*x)^2 = (a*y-b*x)^2+4*(a*b*(x*y)) := by grind
  have e₂ : (2*(c*u+d*v))^2 + 4*(c*v-d*u)^2 = 4*((c^2+d^2)*(u^2+v^2)) := by grind
  have e : (2*(c*u+d*v))^2 ≤ (a*y+b*x)^2 := by grind
  apply Classical.byContradiction
  intro h
  have g : 0 < 2*(c*u+d*v)-(a*y+b*x) := by grind
  have f : 0 < 2*(c*u+d*v)+(a*y+b*x) := by grind
  have big := OrderedRing.mul_lt_mul_of_pos_left g f
  have eq : (2*(c*u+d*v)+(a*y+b*x))*(2*(c*u+d*v)-(a*y+b*x)) =
      (2*(c*u+d*v))^2 - (a*y+b*x)^2 := by grind
  grind

theorem hit_trace {m s : H2 R} (hm : Binary2 m) (hs : State2 s) :
    trProduct m s ≤ m.left+m.right := by
  obtain ⟨a,b,_,_,p,_⟩ := hm
  obtain ⟨u,v,w,q⟩ := hs
  have r := cross_term _ _ _ _ _ _ _ _ a b u v p q
  have e₁ : m.left*(s.left+s.right)=m.left := by rw [w]; grind
  have e₂ : m.right*(s.left+s.right)=m.right := by rw [w]; grind
  unfold trProduct
  grind

/-- Sum of three disjoint hits for three distinct preparations. The three
effects may be a subset of the full outcome menu, including failure flags. -/
theorem trit_budget {a b c m n p : H2 R}
    (ha : State2 a) (hb : State2 b) (hc : State2 c)
    (hm : Binary2 m) (hn : Binary2 n) (hp : Binary2 p)
    (h₁ : m.left+n.left+p.left ≤ 1) (h₂ : m.right+n.right+p.right ≤ 1) :
    trProduct m a + trProduct n b + trProduct p c ≤ 2 := by
  have x := hit_trace hm ha
  have y := hit_trace hn hb
  have z := hit_trace hp hc
  grind

/-- Each hit has an additive shortfall at most e from the assigned law. -/
theorem trit_separation {x y z e : R} (cap : x+y+z ≤ 2)
    (ha : 10*(x+e) ≥ 7) (hb : 10*(y+e) ≥ 7) (hc : 10*(z+e) ≥ 7) :
    30*e ≥ 1 := by grind

theorem trit_common_separation {x y z e : R} (cap : x+y+z ≤ 2)
    (ha : 20*(x+e) ≥ 17) (hb : y+e ≥ 1) (hc : 20*(z+e) ≥ 17) :
    30*e ≥ 7 := by grind

#print axioms trit_budget
#print axioms trit_separation
#print axioms trit_common_separation
end RegimeBound
