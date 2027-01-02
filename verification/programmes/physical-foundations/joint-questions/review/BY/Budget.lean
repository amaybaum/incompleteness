/-! One copy without assuming silence: what each reading of a distant choice may add.  Core Lean.  p x y a b k as in B2: y = false means C is asked X, y = true means Z. -/
namespace Budget
def sg (b : Bool) : Rat := if b then -1 else 1
def sum3 (f : Bool → Bool → Bool → Rat) : Rat :=
  f false false false + f false false true + f false true false + f false true true +
  f true false false + f true false true + f true true false + f true true true
structure Table where
  p : Bool → Bool → Bool → Bool → Bool → Rat
  nn : ∀ x y a b k, 0 ≤ p x y a b k
  one : ∀ x y, sum3 (p x y) = 1
def E (T : Table) (x y : Bool) : Rat := sum3 (fun a b k => sg a * sg b * T.p x y a b k)
/-- average of P's answer times the copy -/
def Ek (T : Table) (x y : Bool) : Rat := sum3 (fun a b k => sg a * sg k * T.p x y a b k)
def miss (T : Table) (x : Bool) : Rat := sum3 (fun a b k => if b = k then 0 else T.p x true a b k)
/-- chance that the answer to X agrees with the copy of Z, when P asks x -/
def agree (T : Table) (x : Bool) : Rat := sum3 (fun a b k => if b = k then T.p x false a b k else 0)
def S (T : Table) : Rat := E T false false + E T false true + E T true false - E T true true
/-- the same sum with the RECORD k counted as the answer to Z, all in runs where C is asked X -/
def Srec (T : Table) : Rat := E T false false + Ek T false false + E T true false - Ek T true false
theorem record (T : Table) : Srec T ≤ 2 + 2 * (agree T false - agree T true) := by
  have o1 := T.one false false; have o2 := T.one true false
  have n0 := T.nn false false; have n1 := T.nn true false
  simp only [Srec, E, Ek, agree, sum3, sg] at *
  have f0 := n0 false false false; have f1 := n0 false false true; have f2 := n0 false true false; have f3 := n0 false true true
  have f4 := n0 true false false; have f5 := n0 true false true; have f6 := n0 true true false; have f7 := n0 true true true
  have g0 := n1 false false false; have g1 := n1 false false true; have g2 := n1 false true false; have g3 := n1 false true true
  have g4 := n1 true false false; have g5 := n1 true false true; have g6 := n1 true true false; have g7 := n1 true true true
  clear n0 n1; simp at *; grind
theorem near (T : Table) (x : Bool) : E T x true ≤ Ek T x true + 2 * miss T x ∧ Ek T x true ≤ E T x true + 2 * miss T x := by
  have n0 := T.nn x true
  simp only [E, Ek, miss, sum3, sg] at *
  have f0 := n0 false false false; have f1 := n0 false false true; have f2 := n0 false true false; have f3 := n0 false true true
  have f4 := n0 true false false; have f5 := n0 true false true; have f6 := n0 true true false; have f7 := n0 true true true
  clear n0; simp at *; constructor <;> grind
/-- no silence assumed: the surplus is paid by misses, by what (C,K) agreement tells about P's question, and by what C's question does to the average of a·k -/
theorem budget (T : Table) : S T ≤ 2 + 2 * (miss T false + miss T true) + 2 * (agree T false - agree T true)
    + (Ek T false true - Ek T false false) - (Ek T true true - Ek T true false) := by
  have r := record T; have a := (near T false).1; have b := (near T true).2
  simp only [S, Srec] at *; grind
/-- dropped runs: e = average over kept runs, k = kept share; local answers give Σ k e ≤ 2, so S ≤ 2 + (sum of the four lost shares) -/
theorem lost (e0 e1 e2 e3 k0 k1 k2 k3 : Rat) (h0 : e0 ≤ 1) (h1 : e1 ≤ 1) (h2 : e2 ≤ 1) (h3 : e3 ≤ 1)
    (l0 : k0 ≤ 1) (l1 : k1 ≤ 1) (l2 : k2 ≤ 1) (l3 : k3 ≤ 1) (h : k0*e0 + k1*e1 + k2*e2 + k3*e3 ≤ 2) :
    e0 + e1 + e2 + e3 ≤ 2 + ((1-k0) + (1-k1) + (1-k2) + (1-k3)) := by
  have a0 := Rat.mul_nonneg (show 0 ≤ 1 - e0 by grind) (show 0 ≤ 1 - k0 by grind)
  have a1 := Rat.mul_nonneg (show 0 ≤ 1 - e1 by grind) (show 0 ≤ 1 - k1 by grind)
  have a2 := Rat.mul_nonneg (show 0 ≤ 1 - e2 by grind) (show 0 ≤ 1 - k2 by grind)
  have a3 := Rat.mul_nonneg (show 0 ≤ 1 - e3 by grind) (show 0 ≤ 1 - k3 by grind)
  grind
#print axioms budget
#print axioms record
#print axioms lost
end Budget
