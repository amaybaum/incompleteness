import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-! # Three alike cells: 32 candidates, 30 excluded by short words
A signed question is ((a1, a2, a3), minus?), ai = 0 not asked, 1 x, 2 p, 3 y. The exchange of questions is the one from `Classify.classify`;
free are the signs e1 (y1-y1p2), e2 (y2-x1y2), u (p1x2-y1y2), v (y1x2-p1y2) and q (does the turn reverse y?). `true` = minus. -/
namespace Three
abbrev A := Fin 4
abbrev SQ := (A × A × A) × Bool
def ex (a b : A) : A × A :=
  (![![(0,0),(1,1),(0,2),(1,3)], ![(1,0),(0,1),(1,2),(0,3)], ![(2,2),(3,3),(2,0),(3,1)], ![(3,2),(2,3),(3,0),(2,1)]] : A → A → A × A) a b
structure Law where
  (q e1 e2 u v : Bool)
def sign (L : Law) (a b : A) : Bool :=
  if (a, b) = (3,0) ∨ (a, b) = (3,2) then L.e1 else if (a, b) = (0,3) ∨ (a, b) = (1,3) then L.e2
  else if (a, b) = (2,1) ∨ (a, b) = (3,3) then L.u else if (a, b) = (3,1) ∨ (a, b) = (2,3) then L.v else false
/-- acts -/
inductive Act | t1 | t2 | t3 | c12 | c21 | c13 | c31 | c23 | c32
def tn (a : A) : A := if a = 1 then 2 else if a = 2 then 1 else a
/-- question after the act -> question before it; `cij` copies cell i onto cell j and leaves the third cell alone -/
def act (L : Law) : Act → SQ → SQ
  | .t1, ((a,b,c),s) => ((tn a,b,c), xor s (L.q && a = 3))
  | .t2, ((a,b,c),s) => ((a,tn b,c), xor s (L.q && b = 3))
  | .t3, ((a,b,c),s) => ((a,b,tn c), xor s (L.q && c = 3))
  | .c12, ((a,b,c),s) => (((ex a b).1,(ex a b).2,c), xor s (sign L a b))
  | .c21, ((a,b,c),s) => (((ex b a).2,(ex b a).1,c), xor s (sign L b a))
  | .c13, ((a,b,c),s) => (((ex a c).1,b,(ex a c).2), xor s (sign L a c))
  | .c31, ((a,b,c),s) => (((ex c a).2,b,(ex c a).1), xor s (sign L c a))
  | .c23, ((a,b,c),s) => ((a,(ex b c).1,(ex b c).2), xor s (sign L b c))
  | .c32, ((a,b,c),s) => ((a,(ex c b).2,(ex c b).1), xor s (sign L c b))
/-- average of a question at the start "k1, k2, k3 surely yes" -/
def avg (k : A × A × A) (x : SQ) : ℤ :=
  if (x.1.1 = 0 ∨ x.1.1 = k.1) ∧ (x.1.2.1 = 0 ∨ x.1.2.1 = k.2.1) ∧ (x.1.2.2 = 0 ∨ x.1.2.2 = k.2.2) then (if x.2 then -1 else 1) else 0
def part (l : A × A × A) (i j k : Bool) : SQ := ((if i then l.1 else 0, if j then l.2.1 else 0, if k then l.2.2 else 0), false)
def pm (g i : Bool) : ℤ := if g && i then -1 else 1
/-- 8 times the chance that after the acts the questions l1, l2, l3 (one per cell) give the answers g (true = no), for the start k -/
def chance8 (L : Law) (w : List Act) (l k : A × A × A) (g : Bool × Bool × Bool) : ℤ :=
  ([false, true].map fun i => ([false, true].map fun j => ([false, true].map fun m =>
    pm g.1 i * pm g.2.1 j * pm g.2.2 m * avg k (w.foldl (fun x a => act L a x) (part l i j m))).sum).sum).sum
/-- control of the formula: without acts, asking the start questions gives "yes, yes, yes" surely (8/8), and even chances for other questions -/
theorem control : ∀ L : Bool × Bool, chance8 ⟨L.1, L.2, false, false, false⟩ [] (1,2,3) (1,2,3) (false,false,false) = 8 ∧
    chance8 ⟨L.1, L.2, false, false, false⟩ [] (1,2,3) (2,1,1) (false,true,false) = 1 := by decide +kernel
/-- eight tests: acts, questions, start, answers looked for -/
def tests : List (List Act × (A × A × A) × (A × A × A) × (Bool × Bool × Bool)) :=
  [([.c12, .t1, .c12], (3, 1, 1), (3, 3, 1), (true,true,false)),
   ([.c12, .t1, .c12], (3, 1, 1), (3, 3, 1), (true,false,false)),
   ([.c23, .c13, .c12], (2, 2, 1), (2, 1, 1), (true,false,true)),
   ([.c21, .t1, .c12], (3, 3, 1), (2, 3, 1), (false,false,false)),
   ([.c21, .t1, .c12], (3, 3, 1), (2, 3, 1), (true,false,false)),
   ([.c12, .c13, .c12], (2, 1, 1), (2, 1, 2), (true,true,false)),
   ([.c12, .t1, .c12], (3, 1, 1), (3, 3, 1), (false,true,false)),
   ([.c12, .t1, .c12], (3, 1, 1), (3, 3, 1), (false,false,false))]
/-- **If none of these eight chances is negative, for some signs, the law is the ordinary or the quantum one.** -/
theorem two_laws : ∀ q e1 e2 u v : Bool, (∀ t ∈ tests, 0 ≤ chance8 ⟨q, e1, e2, u, v⟩ t.1 t.2.1 t.2.2.1 t.2.2.2) → e1 = false ∧ e2 = false ∧ v = false ∧ u = q := by decide +kernel
/-- both survivors pass the tests -/
theorem survivors : ∀ q : Bool, ∀ t ∈ tests, 0 ≤ chance8 ⟨q, false, false, q, false⟩ t.1 t.2.1 t.2.2.1 t.2.2.2 := by decide +kernel
end Three
#print axioms Three.control
#print axioms Three.two_laws
#print axioms Three.survivors
