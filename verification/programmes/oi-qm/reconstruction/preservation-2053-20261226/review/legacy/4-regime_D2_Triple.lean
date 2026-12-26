-- Three values. A one-cell table (integers over a total 12) with negative entries. Private.
def tab : List Int := [2,1,1,-1,2,3,-1,3,2]
def W (a b : Nat) : Int := tab.getD (3*(a%3)+b%3) 0
abbrev V := Nat × Nat × Nat × Nat
def pt (f g c : V) (s t : Nat) : Int :=
  W (c.1+s*f.1+t*g.1) (c.2.1+s*f.2.1+t*g.2.1) * W (c.2.2.1+s*f.2.2.1+t*g.2.2.1) (c.2.2.2+s*f.2.2.2+t*g.2.2.2)
def ch (f g c : V) : Int :=
  pt f g c 0 0+pt f g c 0 1+pt f g c 0 2+pt f g c 1 0+pt f g c 1 1+pt f g c 1 2+pt f g c 2 0+pt f g c 2 1+pt f g c 2 2
def om (f g : V) : Nat := (f.1*g.2.1+2*f.2.1*g.1+f.2.2.1*g.2.2.2+2*f.2.2.2*g.2.2.1)%3
/-- the 40 maximal jointly askable sets of two cells, by generators -/
def sets : List (V × V) := [((1,0,0,0),(0,0,1,0)),((1,0,0,0),(0,0,1,1)),((1,0,0,0),(0,0,1,2)),((1,0,0,0),(0,0,0,1)),((1,0,0,1),(0,1,1,0)),((1,0,0,1),(0,1,1,1)),((1,0,0,1),(0,1,1,2)),((1,0,0,2),(0,1,2,0)),((1,0,0,2),(0,1,2,1)),((1,0,0,2),(0,1,2,2)),((1,0,1,0),(0,1,0,2)),((1,0,1,0),(0,1,1,2)),((1,0,1,0),(0,1,2,2)),((1,0,1,1),(0,1,0,2)),((1,0,1,1),(0,1,1,0)),((1,0,1,1),(0,1,2,1)),((1,0,1,2),(0,1,0,2)),((1,0,1,2),(0,1,1,1)),((1,0,1,2),(0,1,2,0)),((1,0,2,0),(0,1,0,1)),((1,0,2,0),(0,1,1,1)),((1,0,2,0),(0,1,2,1)),((1,0,2,1),(0,1,0,1)),((1,0,2,1),(0,1,1,0)),((1,0,2,1),(0,1,2,2)),((1,0,2,2),(0,1,0,1)),((1,0,2,2),(0,1,1,2)),((1,0,2,2),(0,1,2,0)),((1,1,0,0),(0,0,1,0)),((1,1,0,0),(0,0,1,1)),((1,1,0,0),(0,0,1,2)),((1,1,0,0),(0,0,0,1)),((1,2,0,0),(0,0,1,0)),((1,2,0,0),(0,0,1,1)),((1,2,0,0),(0,0,1,2)),((1,2,0,0),(0,0,0,1)),((0,1,0,0),(0,0,1,0)),((0,1,0,0),(0,0,1,1)),((0,1,0,0),(0,0,1,2)),((0,1,0,0),(0,0,0,1))]
def r3 : List Nat := [0,1,2]
def allc : List V := r3.flatMap fun a => r3.flatMap fun b => r3.flatMap fun c => r3.map fun d => (a,b,c,d)
theorem sets_ok : sets.length = 40 ∧ (sets.all fun p => om p.1 p.2 == 0) = true := by decide
/-- every joint chance of two copies is allowed -/
theorem pairs_pass : (sets.all fun p => allc.all fun c => decide (0 ≤ ch p.1 p.2 c)) = true := by decide +kernel
/-- joining three copies (sum of paths 0, sum of phases 0), new content u: sum over t of W(t)W(t+u)W(t-u) -/
def J (a b : Nat) : Int := (r3.map fun s => (r3.map fun t => W s t * W (s+a) (t+b) * W (s+2*a) (t+2*b)).foldl (·+·) 0).foldl (·+·) 0
def norm3 : Int := (r3.map fun a => (r3.map fun b => J a b).foldl (·+·) 0).foldl (·+·) 0
/-- the joined start occurs with positive chance and one content has chance above 1/3 -/
theorem triple_exceeds : 0 < norm3 ∧ norm3 < 3 * J 0 0 := by decide +kernel
/-- general core: a monic cubic with trace part 1 and second and third parts >= 0 has no negative root (scaled integers) -/
theorem no_negative_root (e2 e3 t : Int) (h2 : 0 ≤ e2) (h3 : 0 ≤ e3) (ht : 0 < t) :
    (-t)*(-t)*(-t) - (-t)*(-t) + e2*(-t) - e3 < 0 := by
  have a : 0 < t*t := Int.mul_pos ht ht
  have b : 0 < t*t*t := Int.mul_pos a ht
  have c : 0 ≤ e2*t := Int.mul_nonneg h2 (Int.le_of_lt ht)
  have e : (-t)*(-t)*(-t) = -(t*t*t) := by simp [Int.neg_mul, Int.mul_neg]
  have f : (-t)*(-t) = t*t := Int.neg_mul_neg t t
  have g : e2*(-t) = -(e2*t) := Int.mul_neg ..
  rw [e, f, g]; omega
/-- the content bound on the joined start is the cubic condition -/
theorem joined_bound (S L : Int) : 3*S ≤ S + 6*L ↔ S ≤ 3*L := by omega
example : (0:Int) ≤ 1 ∧ (0:Int) ≤ 1 ∧ (0:Int) < 2 := by decide
#print axioms sets_ok
#print axioms pairs_pass
#print axioms triple_exceeds
#print axioms no_negative_root
