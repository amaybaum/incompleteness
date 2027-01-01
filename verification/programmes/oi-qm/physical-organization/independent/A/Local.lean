import Std
/- Local implications conditional on the neighborhood sums in REPORT.md.
   These do not verify the embedding of the supports into a whole lattice. -/
namespace Formation.Local
def step (old sum : Nat) := ((sum + 1) / 3 + 8 - old) % 8
def record (e : Nat) := step 3 (20 - e)
def heater (e : Nat) := step 2 (18 - e)
def marker (e s : Nat) := step (3 - e) (s + heater e + 12)

theorem action (a b : Bool) :
    let e := a.toNat
    let s := record e
    s = 4 - e ∧ heater e = 4 ∧ marker e s = 4 ∧
    marker e (3+b.toNat) = 3 + e + b.toNat ∧
    step 3 (s + 16) = 4 - e ∧ step 4 (s + 16) = 3 - e ∧
    step s (20 - 3*e) = 3 ∧ step 4 (20-e) = 3 - e := by
  cases a <;> cases b <;> decide

theorem response (a d f : Bool) :
    let e := a.toNat
    let x := d.toNat
    let y := f.toNat
    let c := step 3 (19-x-y)
    let u := step (3-x) 18
    let v := step (3-y) 18
    let others := step 4 (18-e) + step 3 (18-e) + 3 + 3
    c = 3 ∧ u = 3+x ∧ v = 3+y ∧ others = 11 ∧
    step c ((u+4)%8 + v + others) = (if d then 2 else 4) ∧
    step c (u + (v+4)%8 + others) = (if f then 2 else 4) := by
  cases a <;> cases d <;> cases f <;> decide

#print axioms action
#print axioms response
end Formation.Local
