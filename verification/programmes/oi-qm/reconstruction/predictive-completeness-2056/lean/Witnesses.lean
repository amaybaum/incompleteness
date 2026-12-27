import Flags

/-!
Finite positive witnesses. Equalities of reconstructed cells are checked
for all settings, including both marginal distributions. All cells use the
ordering ++, +-, -+, --. A repeated record may be given a distinct label.
-/

namespace Predict.Witnesses
open Branch SignCut Label

deriving instance DecidableEq for Cell

def add (x y : Cell) : Cell := ⟨x.pp+y.pp, x.pn+y.pn, x.np+y.np, x.nn+y.nn⟩

def observed (i j : Label) : List Branch → Cell
  | [] => ⟨0,0,0,0⟩
  | r :: rs => add (r.cells i j) (observed i j rs)

theorem observed_append (i j : Label) (rs ss : List Branch) :
    observed i j (rs ++ ss) = add (observed i j rs) (observed i j ss) := by
  induction rs with
  | nil => simp [observed, add]
  | cons r rs ih => simp only [List.cons_append, observed, ih, add, Nat.add_assoc]

def fair (u v : Nat) : Cell := ⟨u,v,v,u⟩

def reconstruct (rs : List Branch) (u v w z : Nat) : Prop :=
  ∀ i j, observed i j rs = if i = j then fair u v else fair w z

theorem combine {rs ss : List Branch} {u v w z p q s t : Nat}
    (h : reconstruct rs u v w z) (h' : reconstruct ss p q s t) :
    reconstruct (rs ++ ss) (u+p) (v+q) (w+s) (z+t) := by
  intro i j
  rw [observed_append, h i j, h' i j]
  split <;> rfl

def point (n : Nat) (x y : Bool) : Cell :=
  if x then (if y then ⟨n,0,0,0⟩ else ⟨0,n,0,0⟩)
  else (if y then ⟨0,0,n,0⟩ else ⟨0,0,0,n⟩)

def determined (n : Nat) (x y : Five Bool) : Branch where
  n := n
  cells i j := point n (x i) (y j)
  x i := if x i then (n : Int) else -(n : Int)
  y j := if y j then (n : Int) else -(n : Int)
  g := x
  norm i j := by cases x i <;> cases y j <;> simp [point, Cell.mass]
  margA i j := by cases x i <;> cases y j <;> simp [point, Cell.alice]
  margB i j := by cases x i <;> cases y j <;> simp [point, Cell.bob]

def residual (u v w z : Nat) (h : u+v=w+z) : Branch where
  n := 2*(u+v)
  cells i j := if i = j then fair u v else fair w z
  x _ := 0
  y _ := 0
  g _ := true
  norm i j := by split <;> simp only [Cell.mass, fair] <;> omega
  margA i j := by split <;> simp only [Cell.alice, fair] <;> omega
  margB i j := by split <;> simp only [Cell.bob, fair] <;> omega

theorem residual_cells (u v w z : Nat) (h : u+v=w+z) :
    reconstruct [residual u v w z h] u v w z := by
  intro i j
  simp only [observed, residual]
  split <;> rfl

def aligned (n : Nat) : List Branch :=
  [determined n (fun _ => true) (fun _ => true),
   determined n (fun _ => false) (fun _ => false)]

theorem aligned_cells (n : Nat) : reconstruct (aligned n) n 0 n 0 := by
  intro i j
  simp [aligned, observed, determined, point, add, fair]

/-- Minority pair and both orientations, Bob always opposite. -/
def pair (i j : Label) : List Branch :=
  let x := fun k => decide (k = i ∨ k = j)
  [determined 1 x (fun k => !(x k)), determined 1 (fun k => !(x k)) x]

def lists : List Branch :=
  pair a b ++ pair a c ++ pair a d ++ pair a e ++ pair b c ++
  pair b d ++ pair b e ++ pair c d ++ pair c e ++ pair d e

theorem lists_cells : reconstruct lists 0 10 6 4 := by
  intro i j
  cases i <;> cases j <;> decide

/-- Mass 88, with unrestricted residual. -/
def ns := aligned 12 ++ (lists ++ lists ++ lists) ++ [residual 0 2 2 0 rfl]

/-- Mass 32 at t = 1/2. -/
def half := aligned 4 ++ lists ++ [residual 0 2 2 0 rfl]

/-- Mass 44, residual diagonal -1 and off-diagonal 1/3. -/
def ch := aligned 6 ++ lists ++ [residual 0 6 4 2 rfl]

/-- Mass 44, residual diagonal -1/2 and off-diagonal 1/2. -/
def extra := aligned 4 ++ lists ++ [residual 2 6 6 2 rfl]

/-- Mass 44, flag lies entirely on the aligned branches. -/
def flag := aligned 6 ++ [residual 0 16 10 6 rfl]

theorem ns_cells : reconstruct ns 12 32 32 12 :=
  combine (combine (aligned_cells 12) (combine (combine lists_cells lists_cells)
    lists_cells)) (residual_cells 0 2 2 0 rfl)

theorem half_cells : reconstruct half 4 12 12 4 :=
  combine (combine (aligned_cells 4) lists_cells) (residual_cells 0 2 2 0 rfl)

theorem ch_cells : reconstruct ch 6 16 16 6 :=
  combine (combine (aligned_cells 6) lists_cells) (residual_cells 0 6 4 2 rfl)

theorem extra_cells : reconstruct extra 6 16 16 6 :=
  combine (combine (aligned_cells 4) lists_cells) (residual_cells 2 6 6 2 rfl)

theorem flag_cells : reconstruct flag 6 16 16 6 :=
  combine (aligned_cells 6) (residual_cells 0 16 10 6 rfl)

theorem ns_values : pooled mass ns = 88 ∧ pooled fixedMass ns = 84 ∧
    pooled (fun r => r.hits a) ns = 430 := by decide

theorem half_values : pooled mass half = 32 ∧ pooled fixedMass half = 28 ∧
    pooled (fun r => r.hits a) half = 150 := by decide

theorem ch_values : pooled mass ch = 44 ∧ pooled fixedMass ch = 32 := by decide

theorem extra_values : pooled mass extra = 44 ∧ pooled fixedMass extra = 28 := by decide

theorem flag_values : pooled mass flag = 44 ∧ pooled fixedMass flag = 12 ∧
    pooled modified flag = 25*44 := by decide

#check ns_cells
#check ns_values
#check half_cells
#check half_values
#check ch_cells
#check ch_values
#check extra_cells
#check extra_values
#check flag_cells
#check flag_values
#print axioms ns_cells
#print axioms ns_values
#print axioms half_cells
#print axioms half_values
#print axioms ch_cells
#print axioms ch_values
#print axioms extra_cells
#print axioms extra_values
#print axioms flag_cells
#print axioms flag_values
end Predict.Witnesses
