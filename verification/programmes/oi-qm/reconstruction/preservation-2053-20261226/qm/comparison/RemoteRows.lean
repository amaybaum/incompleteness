import Std
open Std Lean.Grind Lean.Grind.OrderedRing

/- One row of a remote transcript. x,y are submasses of the positive outcomes
   for the alternative local reads. No common pre-existing value assumed. -/
namespace Overlap
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] [DecidableLE R]

structure Row (R : Type) where
  mass : R
  x : R
  y : R

def good (r : Row R) := 0 ≤ r.x ∧ r.x ≤ r.mass ∧ 0 ≤ r.y ∧ r.y ≤ r.mass

def low (r : Row R) := if r.x + r.y ≤ r.mass then 0 else r.x + r.y - r.mass
def high (r : Row R) := if r.x ≤ r.y then r.x else r.y

def cells (r : Row R) (z : R) :=
  0 ≤ z ∧ 0 ≤ r.x-z ∧ 0 ≤ r.y-z ∧ 0 ≤ r.mass-r.x-r.y+z

theorem cellRange (r : Row R) (z : R) :
    cells r z ↔ low r ≤ z ∧ z ≤ high r := by
  unfold cells low high
  split <;> split <;> grind

theorem cellExists (r : Row R) (h : good r) : low r ≤ high r := by
  unfold good at h
  unfold low high
  split <;> split <;> grind

theorem sumInterval (a b c d z : R) (h : a ≤ b) (k : c ≤ d) :
    (∃ x y, (a ≤ x ∧ x ≤ b) ∧ (c ≤ y ∧ y ≤ d) ∧ x+y=z) ↔
      a+c ≤ z ∧ z ≤ b+d := by
  constructor
  · rintro ⟨x,y,_,_,_⟩
    grind
  · intro hh
    by_cases h₁ : z ≤ a+d
    · exact ⟨a,z-a,by grind⟩
    · exact ⟨z-d,d,by grind⟩

end Overlap
