import Std
open Lean.Grind Std Lean.Grind.OrderedRing
namespace Forecast
variable {I Y R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- A normalised positive linear expectation on a finite alphabet.
structure Avg (I R : Type) [Field R] [LE R] where
  E : (I → R) → R
  cst : ∀ a, E (fun _ => a) = a
  add : ∀ f g, E (fun i => f i + g i) = E f + E g
  mul : ∀ t f, E (fun i => t*f i) = t*E f
  mono : ∀ f g, (∀ i, f i ≤ g i) → E f ≤ E g

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem Avg.sub (p : Avg I R) (f g : I → R) :
    p.E (fun i => f i - g i) = p.E f - p.E g := by
  have h := p.add f (fun i => -1*g i)
  rw [p.mul] at h
  rw [show (fun i => f i - g i) = (fun i => f i + -1*g i) by funext i; grind]
  grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem Avg.mix (p : Avg I R) (f : I → R) (a b : R) :
    p.E (fun i => (f i-a)*(f i-b)) =
       p.E (fun i => f i*f i) - (a+b)*p.E f + a*b := by
  rw [show (fun i => (f i-a)*(f i-b)) =
        (fun i => f i*f i - (a+b)*f i + a*b) by funext i; grind]
  rw [p.add,p.sub,p.mul,p.cst]

def spread (p : Avg I R) (f : I → R) := p.E (fun i => f i*f i) - p.E f*p.E f

theorem convex (p : Avg I R) (f : I → R) : 0 ≤ spread p f := by
  have h := p.mono (fun _ => 0) (fun i => (f i-p.E f)*(f i-p.E f)) (by
    intro i
    have q := sq_nonneg (a := f i-p.E f)
    grind)
  rw [p.cst,p.mix] at h
  unfold spread
  grind

-- A finite sum normalisation. This also justifies exchange of expectations.
def addUp (w : I → R) (f : I → R) : List I → R
 | [] => 0
 | i::l => w i * f i + addUp w f l

structure FiniteAvg (I R : Type) [Field R] [LE R] extends Avg I R where
  atoms : List I
  wt : I → R
  value : ∀ f, E f = addUp wt f atoms

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem exchange (p : FiniteAvg I R) (q : Avg Y R) (f : I → Y → R) :
    q.E (fun y => p.E (fun i => f i y)) = p.E (fun i => q.E (fun y => f i y)) := by
  simp only [p.value]
  generalize p.atoms = l
  induction l with
  | nil => simp only [addUp,q.cst]
  | cons i t ih =>
    simp only [addUp]
    rw [q.add,q.mul,ih]

-- Law of total variance, in the direction needed above a queried node.
theorem sandwich (p : FiniteAvg I R) (q : Avg Y R) (f : I → Y → R) :
    spread q (fun y => p.E (fun i => f i y)) ≤ p.E (fun i => spread q (f i)) := by
  let z := fun i => q.E (f i)
  have p0 : ∀ y, p.E (fun i => f i y) - p.E z = p.E (fun i => f i y - z i) := by
    intro y
    rw [p.sub]
  have h := q.mono (fun y => (p.E (fun i => f i y)-p.E z)*(p.E (fun i => f i y)-p.E z))
      (fun y => p.E (fun i => (f i y-z i)*(f i y-z i))) (by
        intro y
        rw [p0]
        have k := convex p.toAvg (fun i => f i y-z i)
        unfold spread at k
        grind)
  rw [q.mix,exchange,exchange] at h
  have l : (fun i => q.E (fun y => (f i y-z i)*(f i y-z i))) =
      (fun i => spread q (f i)) := by
    funext i
    rw [q.mix]
    unfold spread z
    grind
  rw [l] at h
  unfold spread at *
  rw [exchange]
  have rep (a b : R) : a - (b+b)*b+b*b = a - b*b := by grind
  change _ - (p.E z + p.E z) * p.E z + p.E z * p.E z ≤ _ at h
  rw [rep] at h
  exact h

end Forecast
