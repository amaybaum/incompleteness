/- Heart of three results of D (core Lean, no Mathlib). -/
namespace D

/-! 1. Two Bell values, partners are balls.  Numbers are rational. -/
theorem sqn (x : Rat) : 0 ≤ x * x := by
  rcases Rat.le_total (a := 0) (b := x) with h | h
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -x := by grind
    have := Rat.mul_nonneg h' h'
    grind

/-- Averaging over the joint results (b,e) with weights p, signs carried by X resp. Y:
    one Jensen step (two terms; iterate for four). -/
theorem jensen (p q X X' : Rat) (hp : 0 ≤ p) (hq : 0 ≤ q) (h : p + q = 1) :
    (p*X + q*X')*(p*X + q*X') ≤ p*(X*X) + q*(X'*X') := by
  have k : p*(X*X) + q*(X'*X') - (p*X + q*X')*(p*X + q*X') = (p*q)*((X-X')*(X-X')) := by
    have : q = 1 - p := by grind
    subst this; grind
  have := Rat.mul_nonneg (Rat.mul_nonneg hp hq) (sqn (X-X'))
  grind

/-- Bell value from the two half-sum directions u1 ⊥ u2. -/
theorem cauchy (c s x y S : Rat) (h : c*c + s*s = 1) (hS : S = 2*(c*x + s*y)) :
    S*S ≤ 4*(x*x + y*y) := by
  have k : 4*((c*c+s*s)*(x*x + y*y)) - S*S = 4*((s*x - c*y)*(s*x - c*y)) := by subst hS; grind
  rw [h] at k
  have := sqn (s*x - c*y)
  grind

/-- q1,q2: strengths of B along principal directions u1,u2 of A; t1,t2: of E along v1,v2;
    u1 ⊥ v2 and u2 ⊥ v1 give the two ball bounds. -/
theorem monogamy (q1 q2 t1 t2 S S' : Rat)
    (h1 : q1*q1 + t2*t2 ≤ 1) (h2 : q2*q2 + t1*t1 ≤ 1)
    (hS : S*S ≤ 4*(q1*q1 + q2*q2)) (hS' : S'*S' ≤ 4*(t1*t1 + t2*t2)) :
    S*S + S'*S' ≤ 8 := by grind

/-- the strength in a plane doesn't depend on the orthonormal basis: rotation by (c,s) of two rows -/
theorem basis (c s x y : Rat) (h : c*c + s*s = 1) :
    (c*x + s*y)*(c*x + s*y) + (c*y - s*x)*(c*y - s*x) = x*x + y*y := by
  have : (c*x + s*y)*(c*x + s*y) + (c*y - s*x)*(c*y - s*x) = (c*c+s*s)*(x*x+y*y) := by grind
  rw [this, h]; grind

/-! 2. Orientation: signs on a triangle, reflections r of cells. -/
theorem balanced : ∀ a b c : Bool,
    (∃ r1 r2 r3 : Bool, (a ^^ r1 ^^ r2) = false ∧ (b ^^ r2 ^^ r3) = false ∧ (c ^^ r1 ^^ r3) = false)
      ↔ (a ^^ b ^^ c) = false := by decide

/-! 3. Mirrored loop: |000> -(law on 13)-> Bell on 13 -(mirrored exchange 12)-> ; reading: singlet on 23, 0 on 1.
    Index of basis states: bits (i,j,k) of cells 1,2,3. -/
abbrev B := Bool
def bell (i j k i' j' k' : B) : Int := if i = k ∧ i' = k' ∧ j = false ∧ j' = false then 1 else 0   -- 2 x density
def swap12 (f : B→B→B→B→B→B→Int) : B→B→B→B→B→B→Int := fun i j k i' j' k' => f j i k j' i' k'
def t1 (f : B→B→B→B→B→B→Int) : B→B→B→B→B→B→Int := fun i j k i' j' k' => f i' j k i j' k'
def sing (i j k i' j' k' : B) : Int :=   -- 2 x projector (singlet 23) x |0><0| on 1
  if i = false ∧ i' = false ∧ j ≠ k ∧ j' ≠ k' then (if j = j' then 1 else -1) else 0
def bs : List B := [false, true]
def tr (f g : B→B→B→B→B→B→Int) : Int :=
  (bs.flatMap fun i => bs.flatMap fun j => bs.flatMap fun k => bs.flatMap fun i' => bs.flatMap fun j' =>
    bs.map fun k' => f i j k i' j' k' * g i' j' k' i j k).foldl (·+·) 0
/-- 4 x probability = -2: probability -1/2 for the mirrored exchange; 0 for the unmirrored one. -/
theorem frustrated : tr (t1 (swap12 (t1 bell))) sing = -2 := by decide
theorem unfrustrated : tr (swap12 bell) sing = 0 := by decide
end D
#print axioms D.jensen
#print axioms D.cauchy
#print axioms D.monogamy
#print axioms D.basis
#print axioms D.balanced
#print axioms D.frustrated
#print axioms D.unfrustrated
