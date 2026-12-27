import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring

/-!
# Four exchanges of two private gate histories

For each arm the first argument selects the shared history and the second
the local input. A choice i puts input i on the first row and !i on the
second. The opposite-response test instead compares the same input twice.
-/

noncomputable section

namespace GateExchange

set_option autoImplicit false

abbrev Arm := Bool → Bool → Bool
abbrev Table := Bool → Bool → ℝ

def value (b : Bool) : ℝ := if b then 1 else 0

def exchanged (a : Arm) (i : Bool) : ℝ :=
  value (a false i) - value (a true (!i))

def held (a : Arm) (i : Bool) : ℝ :=
  value (a false i) - value (a true i)

def score (t r : Arm) (i j : Bool) : ℝ := -(exchanged t i * exchanged r j)

def comparison (t r : Arm) (i j : Bool) : ℝ := -(held t i * held r j)

def opposition (t r : Arm) : ℝ := by
  classical
  exact if ∃ i j, 0 < comparison t r i j then 1 else 0

def four (f : Table) : ℝ :=
  f false false + f false true + f true false + f true true

def kept (q : Table) : ℝ :=
  min (min (q false false) (q false true)) (min (q true false) (q true true))

private theorem bounded (a b c d : Bool) :
    -((value a - value b) * (value c - value d)) ≤ 1 := by
  have unit (x y : Bool) : |value x - value y| ≤ 1 := by
    cases x <;> cases y <;> simp [value]
  refine (neg_le_abs _).trans ?_
  rw [abs_mul]
  exact (mul_le_mul (unit a b) (unit c d) (abs_nonneg _) zero_le_one).trans (by simp)

private theorem compared (t r : Arm) (i j : Bool) :
    comparison t r i j ≤ opposition t r := by
  classical
  unfold opposition
  split
  · exact bounded _ _ _ _
  · rename_i h
    exact le_of_not_gt (fun p => h ⟨i, j, p⟩)

private theorem four_mono {f g : Table} (h : ∀ i j, f i j ≤ g i j) : four f ≤ four g :=
  add_le_add (add_le_add (add_le_add (h _ _) (h _ _)) (h _ _)) (h _ _)

private theorem lower (q : Table) (i j : Bool) : kept q ≤ q i j := by
  cases i <;> cases j <;> simp [kept]

/-- The four exchanged scores in aggregate compare the same inputs. -/
theorem exchange (t r : Arm) : four (score t r) = four (comparison t r) := by
  simp only [four, score, comparison, exchanged, held, Bool.not_false, Bool.not_true]
  ring

/-- The weight lost on each pairing pays at most one per unit. The rest
pays only if some fixed choice of inputs gives opposite changes. -/
theorem weighted (t r : Arm) (q : Table) (hq : ∀ i j, 0 ≤ q i j) :
    four (fun i j => q i j * score t r i j) ≤
      four (fun i j => q i j - kept q + kept q * opposition t r) := by
  have hm : 0 ≤ kept q :=
    le_min (le_min (hq _ _) (hq _ _)) (le_min (hq _ _) (hq _ _))
  calc
    _ = four (fun i j => (q i j - kept q) * score t r i j) +
          kept q * four (score t r) := by
      unfold four
      ring
    _ = four (fun i j => (q i j - kept q) * score t r i j +
          kept q * comparison t r i j) := by
      rw [exchange]
      unfold four
      ring
    _ ≤ _ := by
      apply four_mono
      intro i j
      apply add_le_add
      · exact mul_le_of_le_one_right (sub_nonneg.mpr (lower q i j)) (bounded _ _ _ _)
      · exact mul_le_mul_of_nonneg_left (compared t r i j) hm

end GateExchange

end

#print axioms GateExchange.exchange
#print axioms GateExchange.weighted
