import Std

namespace Coexist

abbrev Wave := Int → Int → Int → Bool
abbrev Lane := Int → Int → Bool
abbrev Data := Int → Bool

-- The q=2 rounded update on Z³ in older/newer order.
def flux (u : Wave) (x y z : Int) : Bool :=
  let n := (u (x-1) y z).toNat + (u (x+1) y z).toNat +
           (u x (y-1) z).toNat + (u x (y+1) z).toNat +
           (u x y (z-1)).toNat + (u x y (z+1)).toNat
  decide (((n+1)/3)%2 = 1)

def step (s : Wave × Wave) : Wave × Wave :=
  (s.2, fun x y z => xor (flux s.2 x y z) (s.1 x y z))

def live (y z : Int) : Prop := y%3 = 0 ∧ z = 0
instance (y z : Int) : Decidable (live y z) := by unfold live; infer_instance

def layer (f : Lane) : Wave := fun x y z =>
  if live y z then f y x else false

private theorem orth (a b : Bool) :
    decide (((a.toNat+b.toNat+1)/3)%2 = 1) = (a && b) := by
  cases a <;> cases b <;> rfl

private theorem single (a : Bool) :
    ((a.toNat + 1)/3)%2 ≠ 1 := by cases a <;> decide

theorem lanes (f : Lane) :
    flux (layer f) = layer (fun y x => f y (x-1) && f y (x+1)) := by
  funext x y z
  by_cases h : live y z
  · have m : ¬ live (y-1) z := by unfold live at *; omega
    have p : ¬ live (y+1) z := by unfold live at *; omega
    have u : ¬ live y (z-1) := by unfold live at *; omega
    have v : ¬ live y (z+1) := by unfold live at *; omega
    simp [flux, layer, h,m,p,u,v,orth]
  · simp only [flux, layer, if_neg h]
    split <;> split <;> split <;> split <;> unfold live at * <;> first | omega | simp [single]

def rails (a m : Data) : Lane := fun y x =>
  if x = 0 then a y else if x = 2 then m y else false
def mid (b : Data) : Lane := fun y x => if x = 1 then b y else false

theorem fluxRails (a marker : Data) : flux (layer (rails a marker)) = layer (mid (fun y => a y && marker y)) := by
  rw [lanes]
  apply congrArg layer
  funext y x
  by_cases h : x = 1
  · subst x; simp [rails, mid]
  · have m : x-1 ≠ 0 := by omega
    have p : x+1 ≠ 2 := by omega
    by_cases v : x+1 = 0
    · have k : x-1 ≠ 2 := by omega
      simp [rails, mid, h,m,p,k]
    · simp [rails, mid, h,m,p,v]

theorem fluxMid (b : Data) : flux (layer (mid b)) = fun _ _ _ => false := by
  rw [lanes]
  funext x y z
  by_cases h : x-1 = 1
  · have k : x+1 ≠ 1 := by omega
    simp [layer,mid,k]
  · simp [layer,mid,h]

def code (a m b : Data) := (layer (mid b), layer (rails a m))
def add (a m b : Data) : Data := fun y => xor (a y && m y) (b y)

theorem half (a m b : Data) : step (step (code a m b)) = code a m (add a m b) := by
  simp only [step, code, fluxRails]
  have hx : (fun x y z => xor (layer (mid (fun y => a y && m y)) x y z) (layer (mid b) x y z)) =
      layer (mid (add a m b)) := by
    funext x y z
    by_cases l : live y z <;> by_cases k : x = 1 <;> simp [layer,mid,add,l,k]
  rw [hx,fluxMid]
  simp

theorem period (a m b : Data) :
    step (step (step (step (code a m b)))) = code a m b := by
  rw [half,half]
  have hh : add a m (add a m b) = b := by
    funext y
    unfold add
    cases a y <;> cases m y <;> cases b y <;> rfl
  rw [hh]

theorem readHalf (a m b : Data) (i : Int) :
    let s := step (step (code a m b))
    s.2 0 (3*i) 0 = a (3*i) ∧ s.1 1 (3*i) 0 = xor (a (3*i) && m (3*i)) (b (3*i)) := by
  have h : live (3*i) 0 := by unfold live; omega
  rw [half]
  simp [code,layer,mid,rails,h,add]

#print axioms Coexist.half
#print axioms Coexist.period
#print axioms Coexist.readHalf

-- Decode the three ports at phase two with blank targets.
def data (z x r : Bool) : Data := fun y => if y = 0 then z else if y = 3 then x else if y = 6 then r else false
def report (z x r : Bool) :=
  let a := data z x r
  let s := step (step (code a (data true true true) (fun _ => false)))
  let P := s.2 0 0 0
  let Q := s.1 1 0 0
  let E := s.2 0 6 0
  let F := s.1 1 3 0 == s.1 1 6 0
  (P,Q,E,F)
theorem readout (z x r : Bool) :
    report z x r = (z,z,r,x == r) := by
  unfold report
  dsimp only
  rw [half]
  simp [code,layer,live,rails,mid,add,data]

-- Eight equiprobable seeds per row, with repetitions.
def seeds : List (Bool × Bool × Bool) :=
  [ (false,false,false), (false,false,true), (false,true,false), (false,true,true),
    (true,false,false), (true,false,true), (true,true,false), (true,true,true) ]
def prep (k : Nat) (s : Bool × Bool × Bool) :=
  let (z,x,r) := s
  if k = 1 then (true,x,r) else if k = 2 then (z,true,r)
  else if k = 3 then (z,!z,r) else (z,x,r)
def scores (k : Nat) : List Nat :=
  let rows := seeds.map (fun s =>
    let (z,x,r) := prep k s
    let (p,q,e,f) := (z,z,r,x == r)
    [p,x,xor z x,e && f,q,e,f,xor p q])
  (List.range 8).map (fun i => (rows.map (fun row => row[i]!.toNat)).sum)
theorem table :
    (List.range 4).map scores =
    [[4,4,4,2,4,4,4,0], [8,4,4,2,8,4,4,0],
     [4,8,4,4,4,4,4,0], [4,4,8,2,4,4,4,0]] := by decide
#print axioms Coexist.readout
#print axioms Coexist.table

end Coexist
