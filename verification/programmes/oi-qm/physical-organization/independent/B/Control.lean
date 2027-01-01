/- Standalone fragment, using Lean core only. -/
namespace Control

def out (late m : Bool) : Int × Int × Int :=
  if late then (if m then (280,494,620) else (280,374,518))
  else (if m then (-12,468,590) else (-12,348,488))

def gap (m : Bool) : Int := if m then 366 else 360

/-- Exact ordered lags modulo one translation, with even the decoded label free. -/
theorem lag_match (late m label : Bool) (a : Int) :
    (let v := out late m
     v.1 = a ∧ v.2.1 = a + gap label ∧ v.2.2 = a + 500) ↔
    late = false ∧ m = false ∧ label = false ∧ a = -12 := by
  cases late <;> cases m <;> cases label <;> simp [out, gap] <;> omega

abbrev Field := Int → Int → Int → Int
def full (a b : Field) : Field := fun x y z =>
  ((b (x-1) y z + b (x+1) y z + b x (y-1) z + b x (y+1) z +
    b x y (z-1) + b x y (z+1) + 1) / 3 - a x y z) % 8

def bit (b : Bool) : Int := if b then 1 else 0
def stock (x y : Bool) : Field := fun i j k =>
  if i = 2 ∧ j = 0 ∧ k = 0 then 3-bit x else
  if i = -2 ∧ j = 0 ∧ k = 0 then 3-bit y else
  if i = 1 ∧ j = 1 ∧ k = 0 then 2 else
  if i = 0 ∧ j = 0 ∧ k = 2 then 1 else 3
def flat : Field := fun _ _ _ => 3
def command (b : Field) (j : Bool) : Field := fun l m n =>
  if l = 1 ∧ m = 1 ∧ n = 0 then b l m n - bit j else
  if l = -1 ∧ m = -1 ∧ n = 0 then b l m n + bit j else b l m n
def reply (x y j : Bool) : Int :=
  let a := command (full (stock x y) flat) j
  let b := full flat a
  full a b 0 0 0

/-- Exact three updates under the full six-neighbor law with one external command. -/
theorem perfect : ∀ x y j : Bool, reply x y j = 3 + bit (if j then y else x) := by
  decide +kernel

/-- Conditional calculation for the final threshold in V1. The 1650-tick
    boundary values and physical delivery at this junction are separate obligations. -/
def gate (x y j h m : Bool) : Int :=
  let left := (bit x + 1 - bit j + 1) / 3
  let right := (bit y + bit j + 1) / 3
  ((18 + bit m + 1 - bit h + left + right + 1) / 3 - 3) % 8
theorem calibration : ∀ x y j h m : Bool,
    gate x y j h m =
      if m = h then 3 + bit (if j then y else x) else 3 + bit m := by
  decide +kernel

end Control
#print axioms Control.lag_match
#print axioms Control.perfect
#print axioms Control.calibration
