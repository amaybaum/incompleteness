import Exclusion
/- Arbitrary cyclic alphabet. Explicit block contact, elementary number of copies;
   and the frequency test when exchange of the second input is supplied. -/
open Lean.Grind Std
namespace Contacts
variable {R : Type} [CommRing R]
attribute [local instance] Semiring.natCast

def sx (l : List (R × R)) : R :=
  match l with | [] => 0 | h::t => h.1 + sx t
def sy (l : List (R × R)) : R :=
  match l with | [] => 0 | h::t => h.2 + sy t
def dot (l : List (R × R)) : R :=
  match l with | [] => 0 | h::t => h.1*h.2 + dot t
def rest (a b : R) (l : List (R × R)) := l.map fun z => (z.1-a,z.2-b)

/-- First row reads the sum of x, second row of the inverse transpose reads
    the sum of y. The trailing pairs are x_i-x₂, y_i-y₁. -/
theorem blocks (a b c d : R) (l : List (R × R)) (char : (l.length:R)+2=0) :
    (a+c+sx l)*b + c*(b+d+sy l) + dot (rest c b l) = a*b + c*d + dot l := by
  have aux (k : List (R × R)) :
      dot (rest c b k) = dot k - sx k*b - c*sy k + (k.length:R)*c*b := by
    induction k with
    | nil => simp only [dot,sx,sy,rest,List.map_nil,List.length_nil,Semiring.natCast_zero]; grind
    | cons z t ih =>
      have e : rest c b (z::t) = (z.1-c,z.2-b)::rest c b t := rfl
      rw [e,dot,ih,dot,sx,sy,List.length_cons,Semiring.natCast_succ]; grind
  rw [aux]
  have h := congrArg (fun z => z*c*b) char
  grind

theorem recover (a b c d : R) (l : List (R × R)) :
    let w := rest c b l
    rest (-c) (-b) w = l ∧ (a+c+sx l)-c-sx (rest (-c) (-b) w) = a ∧
      (b+d+sy l)-b-sy (rest (-c) (-b) w) = d := by
  have e : rest (-c) (-b) (rest c b l) = l := by
    unfold rest
    rw [List.map_map]
    have h : (fun z : R × R => ((z.1-c) - -c,(z.2-b) - -b)) = id := by
      funext z; cases z; simp only [id]; congr 1 <;> grind
    simp only [Function.comp_def,h,List.map_id]
  dsimp only
  rw [e]; grind

/-- Coordinates after (X,Y) ↦ (-Y,X) on the second block.
    A and B are the two commuting rows' readings. -/
theorem exchange (a b x y X Y : R) :
    a*b + (-b)*a = 0 ∧
    (a*x+(-b)*(-Y)) + (b*y+a*X) = (a*x+b*y)+(a*X+b*Y) := by grind

/-- The readout of each scalar projection need only give the distribution
    of its sum with one reference. Completeness of the projections is separate. -/
theorem one {G W : Type} [AddCommGroup G] [CommRing W]
    [LE W] [LT W] [LawfulOrderLT W] [IsLinearOrder W] [OrderedRing W]
    (s : Exclusion.Space G) (u v : G → W)
    (hu : Exclusion.conv s u u = Exclusion.conv s u v)
    (hv : Exclusion.conv s v u = Exclusion.conv s v v) : u = v :=
  Exclusion.exclusion s u v 0 hu hv

/-- Two distinct product experiments are needed in general. Here even
    and odd parity agree on either single coordinate and on self-sums. -/
abbrev B := Fin 2
def parity (b : B) (x y : B) : Nat := if x+y=b then 1 else 0
def pair (b c x y : B) : Nat :=
  let f := fun i j => parity b i j * parity c (x-i) (y-j)
  f 0 0 + f 0 1 + f 1 0 + f 1 1
theorem self_only :
    (∀ x y, pair 0 0 x y = pair 1 1 x y) ∧ pair 0 0 0 0 ≠ pair 0 1 0 0 ∧
    (∀ x, parity 0 x 0 + parity 0 x 1 = parity 1 x 0 + parity 1 x 1) ∧
    (∀ y, parity 0 0 y + parity 0 1 y = parity 1 0 y + parity 1 1 y) := by decide

/-- Local verification of pairing and the retained sign on T. Rows G,H in the report. -/
abbrev Z := Fin 3
theorem trit_contact : ∀ a b c d e f : Z,
    (a+b+c)*(-d-e) + c*(d+e+f) + (a-b)*(e-d) = a*d+b*e+c*f ∧
    (a+b+c=0 → d+e+f=0 → c=b-(a-b) ∧ f=e+(e-d)) := by decide +kernel
theorem pair_contact : ∀ a b d e : Z,
    (a-b)*(e-d) + (-a-b)*(d+e) = a*d+b*e := by decide +kernel
#print axioms blocks
#print axioms recover
#print axioms exchange
#print axioms one
#print axioms self_only
#print axioms trit_contact
#print axioms pair_contact
end Contacts
