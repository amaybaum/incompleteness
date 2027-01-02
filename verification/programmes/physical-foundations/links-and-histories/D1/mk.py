import json
W=json.load(open("witness.json"))
head='''/-! Two like bodies in the plane, one joint number j beyond the table: all sign patterns of a contact.
Numbers are a + b*sqrt3, written (a, b). Common positive factors are dropped, so only signs of chances matter.
Written by mk.py from exact witnesses; the kernel recomputes every chance. -/
abbrev N := Int × Int
def ad (x y : N) : N := (x.1 + y.1, x.2 + y.2)
def sm (c : Int) (x : N) : N := (c * x.1, c * x.2)
def r3 (x : N) : N := (3 * x.2, x.1)                      -- times sqrt3
def ml (x y : N) : N := (x.1*y.1 + 3*(x.2*y.2), x.1*y.2 + x.2*y.1)
/-- a + b*sqrt3 < 0 -/
def isNeg (x : N) : Bool := (x.1 < 0 && (x.2 ≤ 0 || 3*(x.2*x.2) < x.1*x.1)) || (0 ≤ x.1 && x.2 < 0 && x.1*x.1 < 3*(x.2*x.2))
/-- letters of the couple: first letter body, second letter device; e = no question; j = the joint number -/
structure V where (ee ez ex ze zz zx xe xz xx j : N)
/-- a sign pattern: kicks on the device; P = contact from (xe, xz) to (xx, j); Q = from (xx, j) to (xe, xz);
rho = what a turn does to j; eta = what exchanging the two bodies does to j -/
structure Pat where (fp fm p00 p01 p10 p11 q00 q01 q10 q11 rho eta : Int) deriving DecidableEq
def contact (p : Pat) (v : V) : V where
  ee := sm 2 v.ee
  ze := sm 2 v.ze
  zz := sm 2 v.ez
  ez := sm 2 v.zz
  ex := ad (sm (p.fp + p.fm) v.ex) (sm (p.fp - p.fm) v.zx)
  zx := ad (sm (p.fp - p.fm) v.ex) (sm (p.fp + p.fm) v.zx)
  xx := ad (sm (2*p.p00) v.xe) (sm (2*p.p01) v.xz)
  j  := ad (sm (2*p.p10) v.xe) (sm (2*p.p11) v.xz)
  xe := ad (sm (2*p.q00) v.xx) (sm (2*p.q01) v.j)
  xz := ad (sm (2*p.q10) v.xx) (sm (2*p.q11) v.j)
def back (p : Pat) (v : V) : V where                       -- the contact run backwards
  ee := sm 2 v.ee
  ze := sm 2 v.ze
  zz := sm 2 v.ez
  ez := sm 2 v.zz
  ex := ad (sm (p.fp + p.fm) v.ex) (sm (p.fp - p.fm) v.zx)
  zx := ad (sm (p.fp - p.fm) v.ex) (sm (p.fp + p.fm) v.zx)
  xe := ad (sm (2*p.p00) v.xx) (sm (2*p.p10) v.j)
  xz := ad (sm (2*p.p01) v.xx) (sm (2*p.p11) v.j)
  xx := ad (sm (2*p.q00) v.xe) (sm (2*p.q10) v.xz)
  j  := ad (sm (2*p.q01) v.xe) (sm (2*p.q11) v.xz)
def swap (p : Pat) (v : V) : V := ⟨v.ee, v.ze, v.xe, v.ez, v.zz, v.xz, v.ex, v.zx, v.xx, sm p.eta v.j⟩
def up (z x : N) : N × N := (ad z (sm (-1) (r3 x)), ad (r3 z) x)
def turn1 (p : Pat) (v : V) : V :=                          -- body turned by 60 degrees
  ⟨sm 2 v.ee, sm 2 v.ez, sm 2 v.ex, (up v.ze v.xe).1, (up v.zz v.xz).1, (up v.zx v.xx).1,
   (up v.ze v.xe).2, (up v.zz v.xz).2, (up v.zx v.xx).2, sm (2*p.rho) v.j⟩
def turn2 (p : Pat) (v : V) : V := swap p (turn1 p (swap p v))
def rep : Nat → (V → V) → V → V
  | 0, _, v => v
  | n+1, f, v => rep n f (f v)
def dir : Nat → N × N                                       -- twice (cos, sin) of 60k degrees
  | 0 => ((2,0),(0,0)) | 1 => ((1,0),(0,1)) | 2 => ((-1,0),(0,1))
  | 3 => ((-2,0),(0,0)) | 4 => ((-1,0),(0,-1)) | _ => ((1,0),(0,-1))
def start (k l : Nat) : V :=
  let a := dir k; let b := dir l
  ⟨(4,0), sm 2 b.1, sm 2 b.2, sm 2 a.1, ml a.1 b.1, ml a.1 b.2, sm 2 a.2, ml a.2 b.1, ml a.2 b.2, (0,0)⟩
def ask (k l : Nat) (v : V) : N :=                          -- chance that both say yes, up to a positive factor
  let s := start k l
  ad (ad (ad (ml s.ee v.ee) (ml s.ez v.ez)) (ad (ml s.ex v.ex) (ml s.ze v.ze)))
     (ad (ad (ml s.zz v.zz) (ml s.zx v.zx)) (ad (ad (ml s.xe v.xe) (ml s.xz v.xz)) (ml s.xx v.xx)))
def act (p : Pat) : Nat → V → V
  | 0 => contact p | 1 => back p
  | 2 => fun v => swap p (contact p (swap p v)) | _ => fun v => swap p (back p (swap p v))
/-- a plan: start directions, first contact, turns, second contact, questions -/
structure Plan where (c1 k l c2 e1 e2 s1 s2 : Nat)
def chance (p : Pat) (w : Plan) : N :=
  ask w.e1 w.e2 (act p w.c2 (rep w.l (turn2 p) (rep w.k (turn1 p) (act p w.c1 (start w.s1 w.s2)))))
def signs : List Int := [1, -1]
/-- signed 2 by 2 permutation matrices, in the order of planar2.py -/
def perms : List (Int × Int × Int × Int) :=
  signs.flatMap fun s => signs.flatMap fun t => [(s,0,0,t), (0,s,t,0)]
/-- all patterns; the name of j is fixed by asking that its row in P is + -/
def all : List Pat :=
  signs.flatMap fun fp => signs.flatMap fun fm =>
  (perms.filter fun P => 0 < P.2.2.1 + P.2.2.2).flatMap fun P => perms.flatMap fun Q =>
  signs.flatMap fun rho => signs.map fun eta =>
    ⟨fp, fm, P.1, P.2.1, P.2.2.1, P.2.2.2, Q.1, Q.2.1, Q.2.2.1, Q.2.2.2, rho, eta⟩
/-- the eight contacts of quantum theory with real numbers: |0><0| A + s |1><1| B, A in {1,Z}, B in {X, XZ} -/
def quantum : List Pat := [
 ⟨1,1, 1,0,0,1, 1,0,0,1, 1,1⟩, ⟨1,1, -1,0,0,1, -1,0,0,1, 1,1⟩,
 ⟨1,-1, 0,1,1,0, 0,-1,-1,0, 1,1⟩, ⟨1,-1, 0,-1,1,0, 0,-1,1,0, 1,1⟩,
 ⟨-1,1, 0,1,1,0, 0,1,1,0, 1,1⟩, ⟨-1,1, 0,-1,1,0, 0,1,-1,0, 1,1⟩,
 ⟨-1,-1, 1,0,0,1, -1,0,0,-1, 1,1⟩, ⟨-1,-1, -1,0,0,1, 1,0,0,-1, 1,1⟩]
'''
d=[]
for w in W: d.append("(⟨%s⟩,⟨%s⟩)"%(",".join(map(str,w[:12])),",".join(map(str,w[12:]))))
ch=[d[i:i+63] for i in range(0,len(d),63)]
s=head
for i,c in enumerate(ch): s+="def w%d : List (Pat × Plan) := [\n%s]\n"%(i,",\n".join(" "+", ".join(c[k:k+3]) for k in range(0,len(c),3)))
s+="def wits : List (Pat × Plan) := "+" ++ ".join("w%d"%i for i in range(len(ch)))+"\n"
for i in range(len(ch)): s+="theorem h%d : (w%d.all fun q => isNeg (chance q.1 q.2)) = true := by decide +kernel\n"%(i,i)
s+='''theorem count : all.length = 512 ∧ quantum.length = 8 ∧ wits.length = 504 := by decide +kernel
theorem order : (all.filter fun p => !(quantum.contains p)) = wits.map Prod.fst := by decide +kernel
/-- **Classification of the patterns.** If no plan with two contacts has a negative chance, the pattern is one of the
eight contacts of quantum theory with real numbers. -/
theorem only_quantum (p : Pat) (hp : p ∈ all) (ok : ∀ w, isNeg (chance p w) = false) : p ∈ quantum := by
  by_cases hq : quantum.contains p = true
  · exact List.contains_iff_mem.mp hq
  · have hm : p ∈ wits.map Prod.fst := by
      rw [← order]; exact List.mem_filter.mpr ⟨hp, by simp only [Bool.not_eq_true] at hq; rw [hq]; rfl⟩
    obtain ⟨q, hq1, rfl⟩ := List.mem_map.mp hm
    have key : ∀ q ∈ wits, isNeg (chance q.1 q.2) = true := by
      intro q hq; simp only [wits, List.mem_append] at hq
      rcases hq with '''+"(("*0
n=len(ch)
pat="h"
for i in range(1,n): pat="("+pat+" | h)" if i<n-1 else pat+" | h"
s=s.rstrip()+" "+pat+"\n"
for i in range(n): s+="      · exact List.all_eq_true.mp h%d q h\n"%i
s+='''    have := key q hq1; rw [ok q.2] at this; exact absurd this (by decide)
/-- the quantum contacts themselves pass the plans used here (the first 63) -/
theorem quantum_passes : (quantum.all fun p => w0.all fun q => !(isNeg (chance p q.2))) = true := by decide +kernel
#print axioms only_quantum
#print axioms quantum_passes
'''
open("Patterns.lean","w").write(s)
