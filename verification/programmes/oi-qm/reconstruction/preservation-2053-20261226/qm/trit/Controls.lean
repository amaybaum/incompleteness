import Reuse
import ProbeControl
/-! Arbitrary positive widths and offsets, including the reverse zero prefix. -/
open Lean.Grind Std Join Distill Maximal ProbeControl T9 T9Mask T9Circuit T9Compile T9Mixed
namespace T9Controls

variable {R : Type} [Field R]

theorem reverse_zero (v : Tab R) (t : R) (r s i j : Z) {n m : Nat} (hn : 0<n) (hm : 0<m) :
    (experiment (signed t r s) v i j n m).weight = 0 :=
  (weight _ _ i j hn hm).trans (ProbeControl.reverse _ _ _ _ _ _ hn hm)

theorem forward_sign (t : R) (r s i j : Z) {n m : Nat} (hn : 0<n) (hm : 0<m) :
    (experiment point (signed t r s) i j n m).weight =
      (if i=r ∧ j=s then -2*t else t) := by
  rw [weight _ _ i j hn hm,ProbeControl.forward _ _ _ hn hm,signed_value]

theorem prefix_zero (t : R) (r s x y : Z) :
    let tree := Plan.triple (signed t r s)
    projected tree.supply tree.code x y = 0 := by
  dsimp only
  rw [(Plan.triple (signed t r s)).correct.cell,Plan.grid,Records.cell_mk,triple_signed]
  unfold Family.iso
  split <;> rfl

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem both_orders (r s : Z) :
    ∃ t : R, 0<t ∧ 6*t=1 ∧
      sigma (point (R:=R)) = 1 ∧ sigma (signed t r s) = 1 ∧
      point ≠ signed t r s ∧
      ∀ i j n m, 0<n → 0<m →
        (experiment (signed t r s) point i j n m).weight = 0 ∧
        (experiment point (signed t r s) i j n m).weight =
          (if i=r ∧ j=s then -2*t else t) := by
  obtain ⟨t,ht,scale,op,_,qv,nv,_⟩ := ProbeControl.all_offsets (R:=R) r s
  have ne : point ≠ signed t r s := fun eq => nv (eq ▸ op)
  exact ⟨t,ht,scale,op.1,qv.1,ne, fun i j _ _ hn hm =>
    ⟨reverse_zero _ _ _ _ i j hn hm,forward_sign _ _ _ i j hn hm⟩⟩

theorem nested :
    let p := point (R:=Rat)
    let v := signed (1/6 : Rat) 2 1
    let f := experiment p v 2 1 2 2
    let g := experiment v p 2 1 2 2
    sigma p = 1 ∧ sigma v = 1 ∧ f.code.out.width = 13 ∧
    f.weight = -(1/3 : Rat) ∧ g.weight = 0 := by
  have pos : 0 < 2 := by decide
  have sc : (6 : Rat) * (1/6) = 1 := by grind
  refine ⟨(point_side (R:=Rat)).1.1,(signed_side sc 2 1).1.1,
    width _ _ _ _ pos pos,?_,reverse_zero _ _ _ _ _ _ pos pos⟩
  exact (forward_sign (1/6 : Rat) 2 1 2 1 pos pos).trans (by rw [if_pos ⟨rfl,rfl⟩]; grind)

end T9Controls
