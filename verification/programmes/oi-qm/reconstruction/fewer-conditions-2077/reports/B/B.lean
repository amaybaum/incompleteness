/- Lean core. Quaternionic pair: concrete facts over the integers, and the hidden-label identity. -/
structure Q where
  a : Int
  b : Int
  c : Int
  d : Int
deriving DecidableEq
namespace Q
def add (x y : Q) : Q := ⟨x.a+y.a, x.b+y.b, x.c+y.c, x.d+y.d⟩
def neg (x : Q) : Q := ⟨-x.a, -x.b, -x.c, -x.d⟩
def mul (x y : Q) : Q := ⟨x.a*y.a-x.b*y.b-x.c*y.c-x.d*y.d, x.a*y.b+x.b*y.a+x.c*y.d-x.d*y.c,
  x.a*y.c-x.b*y.d+x.c*y.a+x.d*y.b, x.a*y.d+x.b*y.c-x.c*y.b+x.d*y.a⟩
def conj (x : Q) : Q := ⟨x.a, -x.b, -x.c, -x.d⟩
end Q
def o : Q := ⟨0,0,0,0⟩
def e : Q := ⟨1,0,0,0⟩
def i : Q := ⟨0,1,0,0⟩
def j : Q := ⟨0,0,1,0⟩
abbrev Mt := List (List Q)
def ix : List Nat := [0,1,2,3]
def ent (A : Mt) (r c : Nat) : Q := (A.getD r []).getD c o
def mk (f : Nat → Nat → Q) : Mt := ix.map fun r => ix.map fun c => f r c
def mmul (A B : Mt) : Mt := mk fun r c => ix.foldl (fun s k => Q.add s (Q.mul (ent A r k) (ent B k c))) o
def com (A B : Mt) : Mt := mk fun r c => Q.add (ent (mmul A B) r c) (Q.neg (ent (mmul B A) r c))
def skewH (A : Mt) : Prop := mk (fun r c => Q.conj (ent A c r)) = mk (fun r c => Q.neg (ent A r c))
instance (A : Mt) : Decidable (skewH A) := by unfold skewH; infer_instance
def zero : Mt := mk fun _ _ => o
/-- complex part (= everything joint local readings see) -/
def seen (A : Mt) : Mt := mk fun r c => ⟨(ent A r c).a, (ent A r c).b, 0, 0⟩
/-- product state 00 -/
def P : Mt := [[e,o,o,o],[o,o,o,o],[o,o,o,o],[o,o,o,o]]
/-- a law generator that isn't complex -/
def Z : Mt := [[o,o,o,j],[o,o,o,o],[o,o,o,o],[j,o,o,o]]
/-- turn of cell 1 about x : i sigma_x x 1 -/
def T : Mt := [[o,o,i,o],[o,o,o,i],[i,o,o,o],[o,i,o,o]]
theorem laws : skewH Z ∧ skewH T := by decide
/-- the law produces from a product a number that no joint local reading shows ... -/
theorem hidden : com Z P ≠ zero ∧ seen (com Z P) = zero := by decide
/-- ... a turn of cell 1 alone changes it, still unseen (C* fails) ... -/
theorem moved : com T (com Z P) ≠ zero ∧ seen (com T (com Z P)) = zero := by decide
/-- ... and it flows back into what is seen. -/
theorem back : seen (com Z (com Z P)) = com Z (com Z P) ∧ com Z (com Z P) ≠ zero := by decide
/-- Hidden label, two branches of weights p,q, shifts l,m with p*l+q*m=0: the reading of the shifted state
 is a sum of non-negative terms. x,y = branch parts of a reading (1+x>=0, 1+y>=0). -/
theorem label (p q l m x y : Int) (h : p*l + q*m = 0) (hp : 0 ≤ p) (hq : 0 ≤ q) (hl : 0 ≤ 1+l) (hm : 0 ≤ 1+m)
  (hx : 0 ≤ 1+x) (hy : 0 ≤ 1+y) : 0 ≤ p*(1+(1+l)*x) + q*(1+(1+m)*y) := by
  have k1 : 0 ≤ p*((1+l)*(1+x)) := Int.mul_nonneg hp (Int.mul_nonneg hl hx)
  have k2 : 0 ≤ q*((1+m)*(1+y)) := Int.mul_nonneg hq (Int.mul_nonneg hm hy)
  have a1 : p*(1+(1+l)*x) = p*((1+l)*(1+x)) - p*l := by
    simp only [Int.mul_add, Int.add_mul, Int.mul_one, Int.one_mul]; omega
  have a2 : q*(1+(1+m)*y) = q*((1+m)*(1+y)) - q*m := by
    simp only [Int.mul_add, Int.add_mul, Int.mul_one, Int.one_mul]; omega
  omega
#print axioms laws
#print axioms hidden
#print axioms moved
#print axioms back
#print axioms label
