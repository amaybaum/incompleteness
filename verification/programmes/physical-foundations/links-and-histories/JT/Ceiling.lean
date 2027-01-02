/-! What silence alone allows in the uncopied test. Core Lean, counts of runs. Written by JT.
A body (yes along 0 deg) has met a device along 60 deg; they are apart. A table t gives for (answer of the body, answer of the device) the number of runs.
N runs each time. Level 1; `quantum_counts` shows that the quantum numbers meet all hypotheses and reach the bound. -/
namespace Ceiling
abbrev T := Bool → Bool → Nat
def E (t : T) : Int := t true true + t false false - t true false - t false true      -- N times the average of the product
def A (t : T) : Int := t true true + t true false - t false true - t false false      -- N times the body's own average
def runs (t : T) : Nat := t true true + t true false + t false true + t false false
/-- The device's own counts are the same whatever the body was asked. -/
def Silent (p q : T) : Prop := ∀ w, p true w + p false w = q true w + q false w
/-- Two questions to the body, ONE question of any kind to the device. -/
theorem room (p q : T) (N : Nat) (hp : runs p = N) (hq : runs q = N) (s : Silent p q) :
    E p - E q + (A p + A q) ≤ 2 * N ∧ E p - E q - (A p + A q) ≤ 2 * N := by
  have a := s true; have b := s false
  simp only [runs, E, A] at *; omega
/-- The pointer test: group "up" holds 3/4 of the runs; in it the body's average is 1/2 (as a body sure along 60), in the other -1/2. -/
def Sorted (t : T) (N : Nat) : Prop :=
  4 * (t true true + t false true) = 3 * N ∧ 2 * ((t true true : Int) - t false true) = t true true + t false true ∧
  2 * ((t false false : Int) - t true false) = t true false + t false false
theorem pointer (t : T) (N : Nat) (hN : runs t = N) (h : Sorted t N) : 2 * E t = N ∧ 4 * A t = N := by
  obtain ⟨a, b, c⟩ := h; simp only [runs, E, A] at *; omega
/-- **S ≤ 5/2 from silence and single-body counts alone.** z0, z2: pointer looked at, body asked 0 or 120; w0, w2: any other question to the device.
The body's own average doesn't depend on what is done with the device (sA). -/
theorem silent_ceiling (z0 z2 w0 w2 : T) (N : Nat) (r0 : runs z0 = N) (r2 : runs z2 = N) (u0 : runs w0 = N) (u2 : runs w2 = N)
    (g0 : Sorted z0 N) (g2 : Sorted z2 N) (sA0 : A w0 = A z0) (sA2 : A w2 = A z2) (sB : Silent w0 w2) :
    2 * (E z0 + E z2 + E w0 - E w2) ≤ 5 * N := by
  have a := pointer z0 N r0 g0; have b := pointer z2 N r2 g2; have c := (room w0 w2 N u0 u2 sB).1; omega
def tab (a b c d : Nat) : T := fun x y => if x then (if y then a else b) else (if y then c else d)
/-- The quantum counts of 16 runs (device asked at right angles to its pointer): all hypotheses, and equality. -/
theorem quantum_counts : let z := tab 9 1 3 3; let w0 := tab 8 2 0 6; let w2 := tab 2 8 6 0
    runs z = 16 ∧ runs w0 = 16 ∧ runs w2 = 16 ∧ Sorted z 16 ∧ A w0 = A z ∧ A w2 = A z ∧ Silent w0 w2 ∧ 2 * (E z + E z + E w0 - E w2) = 5 * 16 := by
  refine ⟨by decide, by decide, by decide, ⟨by decide, by decide, by decide⟩, by decide, by decide, ?_, by decide⟩
  intro w; cases w <;> decide
/-- The same single-body counts without any link: S = 1. So these counts fix neither S nor, as the worlds of the report show, the share that returns. -/
theorem no_link : let z := tab 9 1 3 3; let w := tab 5 5 3 3
    runs w = 16 ∧ A w = A z ∧ Silent w w ∧ (E z + E z + E w - E w) = 1 * 16 := by
  refine ⟨by decide, by decide, fun _ => rfl, by decide⟩
#print axioms silent_ceiling
#print axioms quantum_counts
#print axioms no_link
end Ceiling
