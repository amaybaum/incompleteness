import Circuit
/-! Direct compilation for syntax in Type. Every occurrence and offset is
part of the data, even if two distinct trees have equal numerical weights. -/
open Lean.Grind Std Join Distill Records SplitCompare T9 T9Node T9Mask T9Local T9Circuit
namespace T9Compile

inductive Plan (R : Type) where
 | pair (w : Tab R)
 | triple (w : Tab R)
 | step (b : Bool) (s : Z) (l r : Plan R)

inductive Finish (R : Type) where
 | x (i : Z) (t : Plan R)
 | y (j : Z) (t : Plan R)
 | cmp (i j : Z) (t : Plan R) (v : Tab R)

def axis (b : Bool) := if b then T9Node.Y else T9Node.X
def test (b : Bool) (s : Z) := if b then Mark.y s else Mark.x s

variable {R : Type}

def Plan.supply : Plan R → Supply R
 | .pair w => .pair (.leaf w) (.leaf w)
 | .triple w => .pair (.leaf w) (.pair (.leaf w) (.leaf w))
 | .step _ _ l r => .pair l.supply r.supply

def Plan.code : (t : Plan R) → Open t.supply.layout
 | .pair _ => double
 | .triple _ => T9Circuit.triple
 | .step b s l r => l.code.merge r.code (axis b) (test b s)

def Finish.supply : Finish R → Supply R
 | .x _ t => t.supply
 | .y _ t => t.supply
 | .cmp _ _ t v => .pair t.supply (.leaf v)

def Finish.code : (f : Finish R) → Closed f.supply.layout
 | .x i t => t.code.seal (.x i)
 | .y j t => t.code.seal (.y j)
 | .cmp i j t _ => (t.code.merge atom T9Node.cmp (.y j)).seal (.x i)

variable [Field R]

def Plan.grid : Plan R → Grid R
 | .pair w => Join.mk (Join.pair w)
 | .triple w => Join.mk (Join.triple w)
 | .step b s l r => contact b s l.grid r.grid

def Finish.scalar : Finish R → R
 | .x i t => readX t.grid i
 | .y j t => readY t.grid j
 | .cmp i j t v => matchAt t.grid (shift v i j)

def Finish.weight (f : Finish R) : R := cost f.supply f.code

theorem joined {s t : Supply R} {l : Open s.layout} {r : Open t.layout} {u v : Grid R}
    (hl : Realizes s l (cell u)) (hr : Realizes t r (cell v)) (b : Bool) (z : Z) :
    Realizes (.pair s t) (l.merge r (axis b) (test b z)) (cell (contact b z u v)) := by
  intro k
  refine (combine hl hr (axis b) (test b z) k).trans ?_
  cases b
  · simp only [axis,test,Bool.false_eq_true,if_false,binary,keep_x,T9Node.X,
      contact,Records.X,cell_mk]
    exact massX z (cell u) (cell v) k
  · simp only [axis,test,if_true,binary,keep_y,T9Node.Y,T9Node.X,
      contact,Records.X,turn_cell,cell_mk]
    exact massY z (cell u) (cell v) k

theorem Plan.correct (t : Plan R) : Realizes t.supply t.code (cell t.grid) := by
  have h (w : Tab R) : cell (Join.mk w) = w :=
    funext fun x => funext fun y => cell_mk w x y
  induction t with
  | pair w =>
    rw [Plan.grid,h]
    exact double_ok w
  | triple w =>
    rw [Plan.grid,h]
    exact triple_ok w
  | step b z l r hl hr => exact joined hl hr b z

theorem Plan.global (t : Plan R) :
    InverseTranspose t.supply.layout (.fork .single t.code.aux) t.code.p.G t.code.p.H ∧
    (∀ k : Tab R, moment t.supply t.code k = sigma (fun x y => cell t.grid x y * k x y)) ∧
    (∀ i j, projected t.supply t.code i j = cell t.grid i j) :=
  ⟨t.code.p.valid,t.correct.weighted,t.correct.cell⟩

theorem read_x (t : Plan R) (i : Z) :
    cost t.supply (t.code.seal (.x i)) = readX t.grid i := by
  rw [cost_seal,t.correct _]
  simp only [keep_x]
  exact pickX (cell t.grid) i

theorem read_y (t : Plan R) (j : Z) :
    cost t.supply (t.code.seal (.y j)) = readY t.grid j := by
  rw [cost_seal,t.correct _]
  simp only [keep_y]
  exact pickY (cell t.grid) j

theorem compare (t : Plan R) (v : Tab R) (i j : Z) :
    cost (.pair t.supply (.leaf v))
      ((t.code.merge atom T9Node.cmp (.y j)).seal (.x i)) =
    matchAt t.grid (shift v i j) := by
  refine (cost_seal (.pair t.supply (.leaf v)) (t.code.merge atom T9Node.cmp (.y j)) (.x i)).trans ?_
  refine (combine t.correct (atom_ok v) T9Node.cmp (.y j)
    (fun a b => keep ((Mark.x i).pass a b) 1)).trans ?_
  simp only [binary,keep_x,keep_y,T9Node.cmp,massCmp]
  rfl

theorem Finish.correct (f : Finish R) : f.weight = f.scalar := by
  cases f with
  | x i t => exact read_x t i
  | y j t => exact read_y t j
  | cmp i j t v => exact compare t v i j

theorem Finish.global (f : Finish R) :
    InverseTranspose f.supply.layout f.code.out f.code.p.G f.code.p.H ∧
    fibre f.supply f.code.out f.code.p.G f.code.p.H f.code.tests = f.scalar :=
  ⟨f.code.p.valid,f.correct⟩

end T9Compile
