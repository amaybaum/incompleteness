# writes Loop.lean: the contact as a signed exchange of letters is computed here from the 4x4 matrix of the quantum contact
import numpy as np
s=[np.eye(2),np.diag([1,-1]),np.array([[0,1],[1,0]]),np.array([[0,-1j],[1j,0]])]
U=np.array([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]]); row=[]
for a in range(4):
    for b in range(4):
        v=[round((np.trace(np.kron(s[a],s[b]) @ U @ np.kron(s[c],s[d]) @ U.T)/4).real) for c in range(4) for d in range(4)]
        k=[i for i in range(16) if v[i]]; assert len(k)==1; row.append((k[0]//4,k[0]%4,v[k[0]]))
t=", ".join("(%d,%d,%d)"%r for r in row)
open("Loop.lean","w").write('''/-! Theorem D, last step, exact: one law for all with the device named mirrored gives a negative chance when three bodies meet in a loop.
Letters 0,1,2,3 = e (no question), z, x, y. Numbers a + b*sqrt 3 are pairs of integers. Table `T` written by mkloop.py from the quantum contact. -/
namespace Loop
abbrev N := Int × Int
def mul (u v : N) : N := (u.1*v.1 + 3*u.2*v.2, u.1*v.2 + u.2*v.1)
def add (u v : N) : N := (u.1+v.1, u.2+v.2)
/-- quantum contact: letters (body, device) after = sign times letters before -/
def T : List (Nat × Nat × Int) := ['''+t+''']
/-- sign of a mirrored name (y turned over) -/
def y (b : Nat) : Int := if b == 3 then -1 else 1
/-- contact as an exchange of letters; `m` = device named mirrored -/
def con (m : Bool) (a b : Nat) : Nat × Nat × Int := let t := T.getD (4*a+b) (0,0,0); (t.1, t.2.1, if m then t.2.2 * y b * y t.2.1 else t.2.2)
abbrev Tab := Nat → Nat → Nat → N
def scale (k : Int) (u : N) : N := (k*u.1, k*u.2)
def c12 (m : Bool) (p : Tab) : Tab := fun a b c => let t := con m a b; scale t.2.2 (p t.1 t.2.1 c)
def c23 (m : Bool) (p : Tab) : Tab := fun a b c => let t := con m b c; scale t.2.2 (p a t.1 t.2.1)
def c13 (m : Bool) (p : Tab) : Tab := fun a b c => let t := con m a c; scale t.2.2 (p t.1 b t.2.1)
/-- twice the letters of "yes" along 0, 180 and 300 degrees -/
def d0 : Nat → N | 0 => (2,0) | 1 => (2,0) | _ => (0,0)
def d180 : Nat → N | 0 => (2,0) | 1 => (-2,0) | _ => (0,0)
def d300 : Nat → N | 0 => (2,0) | 1 => (1,0) | 2 => (0,-1) | _ => (0,0)
def prod (u v w : Nat → N) : Tab := fun a b c => mul (mul (u a) (v b)) (w c)
/-- 512 times the chance that all three answer yes along (300, 300, 0), after fresh starts yes along (300, 0, 180) and the contacts `w` -/
def chance (w : Tab → Tab) : N :=
  let p := w (prod d300 d0 d180); let q := prod d300 d300 d0
  (List.range 64).foldl (fun s i => add s (mul (q (i/16) (i/4%4) (i%4)) (p (i/16) (i/4%4) (i%4)))) (0,0)
/-- no turn is needed: contacts 1-2, 2-3, 1-3. Chance = -48*sqrt 3/512 = -3*sqrt 3/32 = -0.162 -/
theorem mirrored_loop : chance (fun p => c13 true (c23 true (c12 true p))) = (0, -48) := by decide +kernel
/-- the same plan with the quantum contact: this never happens -/
theorem quantum_loop : chance (fun p => c13 false (c23 false (c12 false p))) = QVAL := by decide +kernel
/-- without the third contact the mirrored name is harmless in this plan: same chance as quantum -/
theorem chain : chance (fun p => c23 true (c12 true p)) = chance (fun p => c23 false (c12 false p)) := by decide +kernel
end Loop
#eval Loop.chance (fun p => Loop.c13 false (Loop.c23 false (Loop.c12 false p)))
#eval Loop.chance (fun p => Loop.c23 true (Loop.c12 true p))
#eval Loop.chance (fun p => Loop.c23 false (Loop.c12 false p))
#print axioms Loop.mirrored_loop
#print axioms Loop.quantum_loop
#print axioms Loop.chain
'''.replace("QVAL","(0, 0)"))
