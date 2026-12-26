import Controls
/-! A non-point triple and a signed probe at a nonzero offset.
All displayed grids are unnormalised. -/
open Lean.Grind Std Join Distill Records SplitCompare ProbeControl T9 T9Mask T9Compile T9Mixed
namespace T9Stress

def source : Tab Rat := fun x y =>
  if x=0 then if y=0 then 5/9 else if y=1 then 1/9 else 0
  else if x=y then if x=1 then 2/9 else 1/9 else 0

def probe : Tab Rat := signed (1/6 : Rat) 2 1

def seed : Grid Rat :=
  ⟨⟨135/729,0,0⟩,⟨0,0,30/729⟩,⟨0,30/729,0⟩⟩

def afterX : Grid Rat :=
  ⟨⟨18225/531441,0,0⟩,⟨0,900/531441,0⟩,⟨0,0,900/531441⟩⟩

def afterY : Grid Rat :=
  ⟨⟨332150625/282429536481,0,0⟩,⟨0,0,810000/282429536481⟩,
    ⟨0,810000/282429536481,0⟩⟩

theorem norm_source : sigma source = 1 := by
  simp [sigma,sum3,source]
  grind

theorem norm_probe : sigma probe = 1 :=
  (signed_side (t:=(1/6:Rat)) (by grind) 2 1).1.1

theorem triple_grid : Join.mk (Join.triple source) = seed := by
  apply Records.ext
  intro i j
  rw [cell_mk]
  rcases abc i with rfl|rfl|rfl <;> rcases abc j with rfl|rfl|rfl <;>
    simp [Join.triple,sigma,sum3,source,plus3,minus3,cell,take3,seed] <;> grind

theorem first_grid : agree seed 2 = afterX := by
  simp [agree,repeatRow,join,seed,afterX] <;> grind

theorem second_grid : agree afterX 2 = afterY := by
  simp [agree,repeatRow,join,afterX,afterY] <;> grind

theorem final_cell : matchAt afterY (shift probe 2 1) = -(662681250/1694577218886 : Rat) := by
  simp [matchAt,SplitCompare.dot,shift,Join.mk,probe,signed_value,plus3,minus3,afterY]
  grind

theorem nested :
    let f := experiment source probe 2 1 2 2
    f.supply.labels = List.replicate 12 source ++ [probe] ∧
    InverseTranspose f.supply.layout f.code.out f.code.p.G f.code.p.H ∧
    fibre f.supply f.code.out f.code.p.G f.code.p.H f.code.tests =
      -(662681250/1694577218886 : Rat) := by
  have pos : 0 < 2 := by decide
  obtain ⟨labs,_,_,valid,e⟩ := T9Mixed.global source probe 2 1 pos pos
  rw [Reduced.probe,triple_grid,first_grid,second_grid,final_cell] at e
  exact ⟨labs,valid,e⟩

end T9Stress
