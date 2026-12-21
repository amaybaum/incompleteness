import Std

/-!
The classical three-particle ideal map. The spectator (z,w) is √2 times
the unit-variance center mode. This removes radicals from every polynomial
moment. The common output factor α has 6 α² = 1.
-/
open Std Lean.Grind
attribute [local instance] Lean.Grind.Ring.intCast

namespace Momentum

structure Active (R : Type) where
  x : R
  u : R
  y : R
  v : R

structure Input (R : Type) extends Active R where
  z : R
  w : R

/-- Integer coefficient and the six nonnegative exponents. -/
structure Mon where
  k : Int
  x : Nat
  u : Nat
  y : Nat
  v : Nat
  z : Nat
  w : Nat

def times (a b : Mon) : Mon :=
  ⟨a.k*b.k,a.x+b.x,a.u+b.u,a.y+b.y,a.v+b.v,a.z+b.z,a.w+b.w⟩

abbrev Poly := List Mon

def multiple (a : Mon) : Poly → Poly
  | [] => []
  | b :: bs => times a b :: multiple a bs

def product : Poly → Poly → Poly
  | [], _ => []
  | a :: as, b => multiple a b ++ product as b

/-- Centered Gaussian moment recurrence at variance s. -/
def moment (s : Int) : Nat → Int
  | 0 => 1
  | 1 => 0
  | n+2 => (n+1:Int)*s*moment s n

def monMean (a : Mon) :=
  a.k * moment 1 a.x * moment 1 a.u * moment 1 a.y * moment 1 a.v *
    moment 2 a.z * moment 2 a.w

def mean : Poly → Int
  | [] => 0
  | a :: as => monMean a + mean as

def centered (a b : Poly) := mean (product a b) - mean a * mean b

/-- The first particle before the drive, without α. -/
def initialQ : Poly := [⟨2,1,0,0,0,0,0⟩, ⟨1,0,0,0,0,1,0⟩]
def initialP : Poly := [⟨2,0,1,0,0,0,0⟩, ⟨1,0,0,0,0,0,1⟩]

/-- The first particle after the drive, without α and with denominators
85 and 28730 cleared respectively. -/
def finalQ : Poly := [
  ⟨150,1,0,0,0,0,0⟩, ⟨-80,0,1,0,0,0,0⟩, ⟨8,0,0,2,0,0,0⟩, ⟨85,0,0,0,0,1,0⟩]

def finalP : Poly := [
  ⟨27040,1,0,0,0,0,0⟩, ⟨50700,0,1,0,0,0,0⟩, ⟨-174,0,0,2,0,0,0⟩,
  ⟨850,0,0,0,2,0,0⟩, ⟨34,2,0,2,0,0,0⟩, ⟨4080,0,0,1,1,0,0⟩,
  ⟨-816,1,0,2,0,0,0⟩, ⟨-340,1,0,1,1,0,0⟩, ⟨28730,0,0,0,0,0,1⟩]

theorem entranceMoments :
    mean initialQ = 0 ∧ mean initialP = 0 ∧
    centered initialQ initialQ = 6 ∧ centered initialQ initialP = 0 ∧
    centered initialP initialP = 6 := by decide +kernel

theorem positionMoments :
    mean finalQ = 8 ∧ mean finalP = 710 ∧ centered finalQ finalQ = 43478 ∧
    centered finalQ finalP = -124640 := by decide +kernel

theorem momentumMoment :
    centered finalP finalP = 4928598824 := by decide +kernel

variable {R : Type} [Field R]

def evalMon (a : Mon) (t : Input R) :=
  (a.k:R) * t.x^a.x * t.u^a.u * t.y^a.y * t.v^a.v * t.z^a.z * t.w^a.w

def eval : Poly → Input R → R
  | [], _ => 0
  | a :: as, t => evalMon a t + eval as t

theorem evalTimes (a b : Mon) (t : Input R) :
    evalMon (times a b) t = evalMon a t * evalMon b t := by
  simp only [evalMon, times, Ring.intCast_mul, Semiring.pow_add]
  grobner

theorem evalAppend (a b : Poly) (t : Input R) :
    eval (a ++ b) t = eval a t + eval b t := by
  induction a with
  | nil => simp only [List.nil_append, eval, AddCommMonoid.zero_add]
  | cons h a ih =>
    simp only [List.cons_append, eval, ih, Semiring.add_assoc]

theorem evalMultiple (a : Mon) (b : Poly) (t : Input R) :
    eval (multiple a b) t = evalMon a t * eval b t := by
  induction b with
  | nil => simp only [multiple, eval, Semiring.mul_zero]
  | cons h b ih => simp only [multiple, eval, evalTimes, ih, Semiring.left_distrib]

theorem evalProduct (a b : Poly) (t : Input R) :
    eval (product a b) t = eval a t * eval b t := by
  induction a with
  | nil => simp only [product, eval, Semiring.zero_mul]
  | cons h a ih =>
    simp only [product, evalAppend, evalMultiple, eval, ih, Semiring.right_distrib]

/-- The statistical input is linear expectation on an integrable domain
with the indicated independent Gaussian monomial moments. -/
structure Law (R : Type) [Field R] where
  ok : (Input R → R) → Prop
  E : (Input R → R) → R
  zero : ok (fun _ => 0) ∧ E (fun _ => 0) = 0
  add : ∀ {f g}, ok f → ok g →
    ok (fun t => f t + g t) ∧ E (fun t => f t + g t) = E f + E g
  scale : ∀ c : R, ∀ {f}, ok f →
    ok (fun t => c*f t) ∧ E (fun t => c*f t) = c*E f
  moments : ∀ a, ok (evalMon a) ∧ E (evalMon a) = (monMean a:R)

def cov (l : Law R) (f g : Input R → R) :=
  l.E (fun t => f t*g t) - l.E f * l.E g

theorem polynomial (l : Law R) (a : Poly) :
    l.ok (eval a) ∧ l.E (eval a) = (mean a:R) := by
  induction a with
  | nil =>
    rw [mean, Ring.intCast_zero]
    exact l.zero
  | cons h a ih =>
    have s := l.add (l.moments h).1 ih.1
    rw [mean, Ring.intCast_add, ← (l.moments h).2, ← ih.2]
    exact s

theorem covariance (l : Law R) (a b : Poly) (c d : R) :
    cov l (fun t => c*eval a t) (fun t => d*eval b t) =
      c*d*(centered a b:R) := by
  have f := polynomial l a
  have g := polynomial l b
  have h := polynomial l (product a b)
  have eq : (fun t : Input R => c*eval a t*(d*eval b t)) =
      (fun t => c*d*eval (product a b) t) := by
    funext t
    rw [evalProduct]
    grobner
  unfold cov
  rw [eq, (l.scale (c*d) h.1).2, (l.scale c f.1).2, (l.scale d g.1).2,
    h.2, f.2, g.2, centered, Ring.intCast_sub, Ring.intCast_mul]
  grobner

def kick (g : R) (a : Active R) : Active R :=
  ⟨a.x, a.u-g*a.y^2, a.y, a.v-2*g*a.x*a.y⟩

def turn (c s d t : R) (a : Active R) : Active R :=
  ⟨c*a.x+s*a.u, -s*a.x+c*a.u, d*a.y+t*a.v, -t*a.y+d*a.v⟩

/-- The final kick acts on the current positions. -/
def drive (g c s d t : R) (a : Active R) := kick (-g) (turn c s d t (kick g a))

def settings (g c s d t : R) :=
  10*g = 1 ∧ 17*c = 15 ∧ 17*s = -8 ∧ 13*d = 12 ∧ 13*t = 5

theorem reverseKick (g : R) (a : Active R) : kick (-g) (kick g a) = a := by
  cases a
  simp only [kick, Active.mk.injEq]
  exact ⟨trivial,by grobner,trivial,by grobner⟩

/-- Particle components reconstructed from relative components u,v
and the scaled spectator w. The same formula applies to positions. -/
def one (α u w : R) := α*(2*u+w)
def two (α β u v w : R) := α*(-u+β*v+w)
def three (α β u v w : R) := α*(-u-β*v+w)

theorem isometry (α β u v w : R) (ha : 6*α^2 = 1) (hb : β^2 = 3) :
    2*((one α u w)^2 + (two α β u v w)^2 + (three α β u v w)^2) =
      2*(u^2+v^2) + w^2 := by
  unfold one two three
  grobner

def total (α β w : R) (a : Active R) :=
  one α a.u w + two α β a.u a.v w + three α β a.u a.v w

/-- Thus any intermediate and final active configurations have identical
total momentum when the spectator momentum is fixed. -/
theorem conservation (α β w : R) (a b : Active R) :
    total α β w a = 3*α*w ∧ total α β w a = total α β w b := by
  simp only [total, one, two, three]
  constructor <;> grobner

theorem exchange (α g w : R) (a : Active R) (ha : 6*α^2 = 1)
    (hg : 10*g = 1) (hy : a.y ≠ 0) :
    one α (kick g a).u w ≠ one α a.u w := by
  have n := Field.zero_ne_one (α := R)
  simp only [one, kick]
  grind

/-- Kernel-checked expansion in the six initial coordinates. -/
theorem expansion (g c s d t : R) (h : settings g c s d t) (i : Input R) :
    eval finalQ i = 85*(2*(drive g c s d t i.toActive).x + i.z) ∧
    eval finalP i = 28730*(2*(drive g c s d t i.toActive).u + i.w) := by
  obtain ⟨hg,hc,hs,hd,ht⟩ := h
  simp only [finalQ, finalP, eval, evalMon, drive, kick, turn,
    Semiring.pow_zero, Semiring.pow_one, Ring.intCast_neg]
  constructor <;> grobner

/-- Symplectic form on the two active pairs. -/
def form (a b : Active R) := a.x*b.u-a.u*b.x + a.y*b.v-a.v*b.y

def along (a : Active R) (h : R) (v : Active R) : Active R :=
  ⟨a.x+h*v.x,a.u+h*v.u,a.y+h*v.y,a.v+h*v.v⟩

def linearKick (g : R) (a v : Active R) : Active R :=
  ⟨v.x, v.u-2*g*a.y*v.y, v.y, v.v-2*g*(a.x*v.y+a.y*v.x)⟩

/-- The linear term of the kick is exact up to the displayed quadratic
remainder. Only polynomial identities enter this first-order calculation. -/
theorem kickExpansion (g : R) (a v : Active R) (h : R) :
    kick g (along a h v) =
      along (along (kick g a) h (linearKick g a v)) (h^2)
        ⟨0,-g*v.y^2,0,-2*g*v.x*v.y⟩ := by
  simp only [linearKick, along, kick, Active.mk.injEq]
  exact ⟨by grobner,by grobner,by grobner,by grobner⟩

theorem kickForm (g : R) (a v w : Active R) :
    form (linearKick g a v) (linearKick g a w) = form v w := by
  simp only [form, linearKick]
  grobner

section Rotation
variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem turnForm (g c s d t : R) (h : settings g c s d t) (v w : Active R) :
    form (turn c s d t v) (turn c s d t w) = form v w := by
  obtain ⟨_,hc,hs,hd,ht⟩ := h
  have x : 289*(c^2+s^2) = 289 := by grobner
  have y : 169*(d^2+t^2) = 169 := by grobner
  have p : c^2+s^2 = 1 := by grind
  have q : d^2+t^2 = 1 := by grind
  have eq : form (turn c s d t v) (turn c s d t w) =
      (c^2+s^2)*(v.x*w.u-v.u*w.x) + (d^2+t^2)*(v.y*w.v-v.v*w.y) := by
    simp only [form, turn]
    grobner
  rw [eq, p, q, Semiring.one_mul, Semiring.one_mul]
  unfold form
  grobner

def linearDrive (g c s d t : R) (a v : Active R) :=
  linearKick (-g) (turn c s d t (kick g a)) (turn c s d t (linearKick g a v))

/-- The composition of the three tangent maps preserves the active form. -/
theorem driveForm (g c s d t : R) (h : settings g c s d t) (a v w : Active R) :
    form (linearDrive g c s d t a v) (linearDrive g c s d t a w) = form v w := by
  unfold linearDrive
  rw [kickForm, turnForm g c s d t h, kickForm]

end Rotation

def firstQ (α : R) (F : Active R → Active R) (i : Input R) :=
  one α (F i.toActive).x i.z

def firstP (α : R) (F : Active R → Active R) (i : Input R) :=
  one α (F i.toActive).u i.w

def determinant (l : Law R) (q p : Input R → R) :=
  cov l q q * cov l p p - (cov l q p)^2

theorem entrance (l : Law R) (α : R) (ha : 6*α^2 = 1) :
    cov l (firstQ α id) (firstQ α id) = 1 ∧
    cov l (firstQ α id) (firstP α id) = 0 ∧
    cov l (firstP α id) (firstP α id) = 1 := by
  have eq : firstQ α id = (fun i => α*eval initialQ i) := by
    funext i
    simp only [firstQ, one, id, initialQ, eval, evalMon, Semiring.pow_zero, Semiring.pow_one]
    grobner
  have ep : firstP α id = (fun i => α*eval initialP i) := by
    funext i
    simp only [firstP, one, id, initialP, eval, evalMon, Semiring.pow_zero, Semiring.pow_one]
    grobner
  obtain ⟨_,_,u,v,w⟩ := entranceMoments
  rw [eq, ep, covariance, covariance, covariance, u, v, w]
  exact ⟨by grobner,by grobner,by grobner⟩

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem divide (x d : R) (hd : 0 < d) : x/d*d = x := by
  have hn : d ≠ 0 := by grind
  rw [Field.div_eq_mul_inv, Semiring.mul_assoc, Field.inv_mul_cancel hn, Semiring.mul_one]

theorem prescribed :
    settings (1/10:R) (15/17) (-8/17) (12/13) (5/13) := by
  have e := divide (1:R) 10 (by grind)
  have a := divide (15:R) 17 (by grind)
  have b := divide (-8:R) 17 (by grind)
  have c := divide (12:R) 13 (by grind)
  have d := divide (5:R) 13 (by grind)
  exact ⟨by grobner,by grobner,by grobner,by grobner,by grobner⟩

theorem output (l : Law R) (α g c s d t : R) (ha : 6*α^2 = 1)
    (h : settings g c s d t) :
    let q := firstQ α (drive g c s d t)
    let p := firstP α (drive g c s d t)
    21675*cov l q q = 21739 ∧ 732615*cov l q p = -6232 ∧
      619059675*cov l p p = 616074853 := by
  have qa := divide α 85 (by grind)
  have pa := divide α 28730 (by grind)
  have eq : firstQ α (drive g c s d t) = (fun i => α/85*eval finalQ i) := by
    funext i
    rw [(expansion _ _ _ _ _ h i).1, ← Semiring.mul_assoc, qa]
    rfl
  have ep : firstP α (drive g c s d t) = (fun i => α/28730*eval finalP i) := by
    funext i
    rw [(expansion _ _ _ _ _ h i).2, ← Semiring.mul_assoc, pa]
    rfl
  obtain ⟨_,_,u,v⟩ := positionMoments
  dsimp only
  rw [eq, ep, covariance, covariance, covariance, u, v, momentumMoment]
  exact ⟨by grobner,by grobner,by grobner⟩

theorem margin (l : Law R) (q p : Input R → R)
    (h₁ : 21675*cov l q q = 21739) (h₂ : 732615*cov l q p = -6232)
    (h₃ : 619059675*cov l p p = 616074853) :
    15476491875*determinant l q p = 15446228701 ∧
    0 < determinant l q p ∧ determinant l q p < 1 ∧ cov l q q * cov l p p < 1 := by
  have e : 15476491875*determinant l q p = 15446228701 := by
    unfold determinant
    grobner
  have r : 21675*619059675*(cov l q q * cov l p p) = 21739*616074853 := by grobner
  exact ⟨e, by grind, by grind, by grind⟩

/-- The same classical sequence acts on all three particles. Both
endpoints use the first physical pair and the same scaled spectator. -/
theorem counterexample (l : Law R) (α β : R) (ha : 6*α^2 = 1) :
    let F := drive (1/10:R) (15/17) (-8/17) (12/13) (5/13)
    let q := firstQ α F
    let p := firstP α F
    (∀ i : Input R, total α β i.w i.toActive = total α β i.w (F i.toActive)) ∧
    (∀ i : Input R, i.y ≠ 0 → firstP α (kick (1/10)) i ≠ firstP α id i) ∧
    determinant l (firstQ α id) (firstP α id) = 1 ∧
    15476491875*determinant l q p = 15446228701 ∧
    0 < determinant l q p ∧ determinant l q p < 1 ∧ cov l q q * cov l p p < 1 := by
  obtain ⟨a,b,e⟩ := entrance l α ha
  obtain ⟨x,y,z⟩ := output l α _ _ _ _ _ ha prescribed
  refine ⟨fun i => (conservation α β i.w i.toActive _).2, ?_, ?_, margin l _ _ x y z⟩
  · exact fun i hy => exchange α _ i.w i.toActive ha prescribed.1 hy
  · rw [determinant, a, b, e]
    grobner

#check entranceMoments
#print axioms entranceMoments
#check positionMoments
#print axioms positionMoments
#check momentumMoment
#print axioms momentumMoment
#check evalTimes
#print axioms evalTimes
#check evalAppend
#print axioms evalAppend
#check evalMultiple
#print axioms evalMultiple
#check evalProduct
#print axioms evalProduct
#check polynomial
#print axioms polynomial
#check covariance
#print axioms covariance
#check reverseKick
#print axioms reverseKick
#check isometry
#print axioms isometry
#check conservation
#print axioms conservation
#check exchange
#print axioms exchange
#check expansion
#print axioms expansion
#check kickExpansion
#print axioms kickExpansion
#check kickForm
#print axioms kickForm
#check turnForm
#print axioms turnForm
#check driveForm
#print axioms driveForm
#check entrance
#print axioms entrance
#check divide
#print axioms divide
#check prescribed
#print axioms prescribed
#check output
#print axioms output
#check margin
#print axioms margin
#check counterexample
#print axioms counterexample

end Momentum
