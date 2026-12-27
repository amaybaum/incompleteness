/- three cells; letters 0=1, 1=x, 2=p, 3=y. A quarter-turn pair law on cells (i,j) with generator letters (u,v); flag = wrong sign on the numbers Y shared with the third cell -/
def m (a b : Nat) : Nat × Nat :=
  if a = 0 then (0,b) else if b = 0 then (0,a) else if a = b then (0,0)
  else if (a,b) = (1,3) then (1,2) else if (a,b) = (3,2) then (1,1) else if (a,b) = (2,1) then (1,3)
  else if (a,b) = (3,1) then (3,2) else if (a,b) = (2,3) then (3,1) else (3,3)
abbrev P := Nat × Nat × Nat
def g3 (t : P) (i : Nat) : Nat := if i = 0 then t.1 else if i = 1 then t.2.1 else t.2.2
def str (i j u v : Nat) : P := let f := fun n => if n = i then u else if n = j then v else 0; (f 0, f 1, f 2)
def law (i j u v : Nat) (bad : Bool) (t : P) : Int × P :=
  let s := str i j u v
  let a := m s.1 t.1; let b := m s.2.1 t.2.1; let c := m s.2.2 t.2.2
  let k := (a.1+b.1+c.1) % 4
  if k % 2 = 0 then (1,t) else
    let o : P := (a.2,b.2,c.2)
    ((if k = 1 then 1 else -1) * (if bad && g3 t (3-i-j) == 3 then (-1:Int) else 1), o)
def run (w : List (Nat × Nat × Nat × Nat × Bool)) (t : P) : Int × P :=
  w.foldl (fun q s => let r := law s.1 s.2.1 s.2.2.1 s.2.2.2.1 s.2.2.2.2 q.2; (q.1*r.1, r.2)) (1,t)
def xs : List P := [(0,0,0),(1,0,0),(0,1,0),(0,0,1),(1,1,0),(1,0,1),(0,1,1),(1,1,1)]
def eff (e : List (Nat × Int)) (t : P) : Int :=
  ((e.zip [t.1,t.2.1,t.2.2]).map (fun q => if q.2 = 0 then 1 else if q.2 = q.1.1 then q.1.2 else 0)).foldl (·*·) 1
/-- 8 × probability of the product reading e after the laws w on the product state x=+1 on every cell -/
def prob8 (w : List (Nat × Nat × Nat × Nat × Bool)) (e : List (Nat × Int)) : Int :=
  xs.foldl (fun a t => let r := run w t; a + r.1 * eff e r.2) 0
def witnesses : List (List (Nat × Nat × Nat × Nat × Bool) × List (Nat × Int)) := [
  ([(0,1,3,2,false), (0,2,1,3,true), (1,2,3,1,false)], [(2,1), (1,1), (2,1)]),
  ([(0,1,3,2,false), (0,2,3,2,true), (1,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (0,2,3,2,true), (1,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,1,3,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,1,3,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,1,3,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,1,3,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,3,2,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,3,2,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,3,2,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,3,2,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,3,2,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,3,2,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,3,2,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,3,2,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(1,2,3,2,false), (0,1,2,3,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (0,2,1,3,true), (1,2,3,1,false)], [(2,1), (1,1), (2,1)]),
  ([(0,1,3,2,false), (0,2,3,2,true), (1,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (0,2,3,2,true), (1,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,1,3,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,1,3,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,1,3,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,1,3,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,3,2,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,3,2,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,3,2,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,3,2,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,3,2,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,3,2,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,3,2,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,false), (1,2,3,2,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(1,2,3,2,false), (0,1,3,1,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (0,2,1,3,true), (1,2,3,1,false)], [(2,1), (1,1), (2,1)]),
  ([(0,1,3,2,true), (0,2,3,2,true), (1,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (0,2,3,2,true), (1,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,1,3,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,1,3,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,1,3,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,1,3,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,3,2,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,3,2,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,3,2,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,3,2,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,3,2,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,3,2,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,3,2,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,3,2,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(1,2,3,2,false), (0,1,3,1,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (0,2,1,3,true), (1,2,3,1,false)], [(2,1), (1,1), (2,1)]),
  ([(0,1,3,2,true), (0,2,3,2,true), (1,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (0,2,3,2,true), (1,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,1,3,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,1,3,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,1,3,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,1,3,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,3,2,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,3,2,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,3,2,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,3,2,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,3,2,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,3,2,true), (0,2,3,1,false)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,3,2,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)]),
  ([(0,1,3,2,true), (1,2,3,2,true), (0,2,3,1,true)], [(1,1), (2,1), (2,1)])]
set_option maxRecDepth 100000
/-- each of the 63 non-quantum sign choices gives a negative probability -/
theorem wrong_signs_fail : witnesses.length = 63 ∧ ∀ q ∈ witnesses, prob8 q.1 q.2 < 0 := by decide
/-- the same words with the quantum signs are harmless -/
theorem quantum_ok : ∀ q ∈ witnesses, 0 ≤ prob8 (q.1.map (fun s => (s.1,s.2.1,s.2.2.1,s.2.2.2.1,false))) q.2 := by decide
#print axioms wrong_signs_fail
#print axioms quantum_ok

/-- sign pattern: one flag per pair and per kind of law (y on the first / on the second cell) -/
def flagOf (s : List Bool) (l : Nat × Nat × Nat × Nat × Bool) : Bool :=
  s.getD (2*(l.1+l.2.1-1) + (if l.2.2.1 = 3 then 0 else 1)) false
def allPatterns : List (List Bool) :=
  let t := [false,true]
  t.flatMap fun a => t.flatMap fun b => t.flatMap fun c => t.flatMap fun d => t.flatMap fun e => t.map fun f => [a,b,c,d,e,f]
/-- EVERY one of the 64 patterns except the quantum one has a witness that uses exactly its own signs -/
theorem every_wrong_pattern_fails : allPatterns.length = 64 ∧
   allPatterns.all (fun s => s == [false,false,false,false,false,false] ||
    witnesses.any (fun q => q.1.all (fun l => l.2.2.2.2 == flagOf s l) && decide (prob8 q.1 q.2 < 0))) = true := by
  decide +kernel
#print axioms every_wrong_pattern_fails
#eval witnesses.eraseDups.length
