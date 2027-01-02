import Mathlib.Tactic.Ring
import Mathlib.Tactic.SplitIfs
import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.Data.Set.Finite.Basic

/-- law W, d = 2: new value from the value before and the present neighbours -/
def W (b x : ℤ → ℤ → ℤ) : ℤ → ℤ → ℤ := fun i j =>
  if (x (i+1) j + x (i-1) j + x i (j+1) + x i (j-1)) % 2 = 0
  then (x (i+1) j + x (i-1) j + x i (j+1) + x i (j-1)) / 2 - b i j else b i j

def F (s : (ℤ → ℤ → ℤ) × (ℤ → ℤ → ℤ)) : (ℤ → ℤ → ℤ) × (ℤ → ℤ → ℤ) := (s.2, W s.1 s.2)

def two (a c v : ℤ) : ℤ → ℤ → ℤ := fun i j => if i = a ∧ j = c then v else 0

/-- the state at time 4n: one cell of value 2e at (n,n), then two cells of value e; e = 1 or -1 -/
def P (n e : ℤ) : (ℤ → ℤ → ℤ) × (ℤ → ℤ → ℤ) :=
  (fun i j => if i = n ∧ j = n then 2*e else 0,
   fun i j => if (i = n ∧ j = n+1) ∨ (i = n+1 ∧ j = n) then e else 0)

def Q2 (n e : ℤ) : ℤ → ℤ → ℤ := fun i j => if i = n ∧ j = n then -e else if i = n+1 ∧ j = n+1 then e else 0

set_option maxHeartbeats 1500000 in
theorem s2 (n e : ℤ) (he : e = 1 ∨ e = -1) : W (P n e).2 (Q2 n e) = fun i j => - (P n e).2 i j := by
  funext i j
  have q : ∀ a b, (a = n ∧ b = n ∧ Q2 n e a b = -e) ∨ (a = n+1 ∧ b = n+1 ∧ Q2 n e a b = e) ∨
      ((¬(a = n ∧ b = n)) ∧ (¬(a = n+1 ∧ b = n+1)) ∧ Q2 n e a b = 0) := by
    intro a b; simp only [Q2]; split_ifs <;> omega
  have p : (((i = n ∧ j = n+1) ∨ (i = n+1 ∧ j = n)) ∧ (P n e).2 i j = e) ∨
      ((¬((i = n ∧ j = n+1) ∨ (i = n+1 ∧ j = n))) ∧ (P n e).2 i j = 0) := by
    simp only [P]; split_ifs <;> omega
  have q1 := q (i+1) j
  have q2 := q (i-1) j
  have q3 := q i (j+1)
  have q4 := q i (j-1)
  simp only [W]
  generalize Q2 n e (i+1) j = A at *
  generalize Q2 n e (i-1) j = B at *
  generalize Q2 n e i (j+1) = C at *
  generalize Q2 n e i (j-1) = D at *
  generalize (P n e).2 i j = y at *
  clear q
  have hp : e % 2 = 1 := by omega
  clear he
  rcases q1 with h1|h1|h1 <;> rcases q2 with h2|h2|h2 <;> (try (exfalso; omega)) <;>
    rcases q3 with h3|h3|h3 <;> (try (exfalso; omega)) <;> rcases q4 with h4|h4|h4 <;> (try (exfalso; omega)) <;>
    rcases p with h5|h5 <;> first | (exfalso; omega) | (split_ifs <;> omega)

