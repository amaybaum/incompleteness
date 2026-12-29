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

theorem s1 (n e : ℤ) (he : e = 1 ∨ e = -1) : W (P n e).1 (P n e).2 = Q2 n e := by
  funext i j
  simp only [W, P, Q2]
  rcases he with rfl | rfl <;> split_ifs <;> omega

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

theorem s3 (n e : ℤ) (he : e = 1 ∨ e = -1) :
    W (Q2 n e) (fun i j => - (P n e).2 i j) = (P (n+1) (-e)).1 := by
  funext i j
  simp only [W, P, Q2]
  rcases he with rfl | rfl <;> split_ifs <;> omega

theorem s4 (n e : ℤ) (he : e = 1 ∨ e = -1) :
    W (fun i j => - (P n e).2 i j) (P (n+1) (-e)).1 = (P (n+1) (-e)).2 := by
  funext i j
  simp only [W, P]
  rcases he with rfl | rfl <;> split_ifs <;> omega

theorem four (n e : ℤ) (he : e = 1 ∨ e = -1) : F^[4] (P n e) = P (n+1) (-e) := by
  have h1 : F (P n e) = ((P n e).2, Q2 n e) := by simp only [F, s1 n e he]
  have h2 : F ((P n e).2, Q2 n e) = (Q2 n e, fun i j => - (P n e).2 i j) := by simp only [F, s2 n e he]
  have h3 : F (Q2 n e, fun i j => - (P n e).2 i j) = (fun i j => - (P n e).2 i j, (P (n+1) (-e)).1) := by
    simp only [F, s3 n e he]
  have h4 : F (fun i j => - (P n e).2 i j, (P (n+1) (-e)).1) = P (n+1) (-e) := by
    simp only [F, s4 n e he]
  show F (F (F (F (P n e)))) = _
  rw [h1, h2, h3, h4]

/-- the carrier exists for ever and moves one diagonal cell every four ticks -/
theorem glider_forever (n : ℕ) : F^[4*n] (P 0 1) = P n ((-1)^n) := by
  induction n with
  | zero => simp
  | succ k ih =>
    have he : ((-1:ℤ)^k = 1 ∨ (-1:ℤ)^k = -1) := neg_one_pow_eq_or ℤ k
    have : 4*(k+1) = 4 + 4*k := by ring
    rw [this, Function.iterate_add_apply, ih, four _ _ he]
    congr 1
    ring

/-- one-site exact energy: the reflection keeps d y^2 - S y -/
theorem energy_kept (d q y : ℤ) : d*(q - y)^2 - (d*q)*(q - y) = d*y^2 - (d*q)*y := by ring

/-- no eternal capture: for an injective law, a state whose future stays in a finite set was always in the cycle -/
theorem no_capture {X : Type*} (f : X → X) (hf : Function.Injective f) (A : Set X) (hA : A.Finite) (x : X)
    (h : ∀ n, f^[n] x ∈ A) : x ∈ Function.periodicPts f := by
  have : ¬ Function.Injective (fun n : ℕ => f^[n] x) := by
    intro hi
    exact Set.infinite_univ (α := ℕ) (Set.Finite.of_finite_image (hA.subset (by rintro _ ⟨n, _, rfl⟩; exact h n)) hi.injOn)
  simp only [Function.Injective, not_forall] at this
  obtain ⟨a, b, hab, hne⟩ := this
  rcases lt_or_gt_of_ne hne with hl | hl
  · exact ⟨b - a, by omega, by
      have : f^[a] (f^[b-a] x) = f^[a] x := by rw [← Function.iterate_add_apply]; simpa [Nat.add_sub_cancel' hl.le] using hab.symm
      exact hf.iterate a this⟩
  · exact ⟨a - b, by omega, by
      have : f^[b] (f^[a-b] x) = f^[b] x := by rw [← Function.iterate_add_apply]; simpa [Nat.add_sub_cancel' hl.le] using hab
      exact hf.iterate b this⟩

#print axioms glider_forever
#print axioms no_capture
#print axioms energy_kept
