import Mathlib.Tactic.Ring
import Mathlib.Tactic.SplitIfs
import Mathlib.Tactic.IntervalCases
import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.Data.Set.Finite.Basic

abbrev Fld := ℤ → ℤ → ℤ

/-- law W, d = 2: new value from the value before (b) and the present neighbours (x) -/
def W (b x : Fld) : Fld := fun i j =>
  if (x (i+1) j + x (i-1) j + x i (j+1) + x i (j-1)) % 2 = 0
  then (x (i+1) j + x (i-1) j + x i (j+1) + x i (j-1)) / 2 - b i j else b i j

def F (s : Fld × Fld) : Fld × Fld := (s.2, W s.1 s.2)

/-- translate by (n,n), multiply by e -/
def sh (n e : ℤ) (x : Fld) : Fld := fun i j => e * x (i-n) (j-n)

def a0 : Fld := fun i j => if i = 0 ∧ j = 0 then 2 else 0
def a1 : Fld := fun i j => if (i = 0 ∧ j = 1) ∨ (i = 1 ∧ j = 0) then 1 else 0
def a2 : Fld := fun i j => if i = 0 ∧ j = 0 then -1 else if i = 1 ∧ j = 1 then 1 else 0

theorem W_sh (n e : ℤ) (he : e = 1 ∨ e = -1) (b x : Fld) : W (sh n e b) (sh n e x) = sh n e (W b x) := by
  funext i j
  have r1 : i + 1 - n = i - n + 1 := by ring
  have r2 : i - 1 - n = i - n - 1 := by ring
  have r3 : j + 1 - n = j - n + 1 := by ring
  have r4 : j - 1 - n = j - n - 1 := by ring
  simp only [W, sh, r1, r2, r3, r4]
  generalize x (i-n+1) (j-n) = A
  generalize x (i-n-1) (j-n) = B
  generalize x (i-n) (j-n+1) = C
  generalize x (i-n) (j-n-1) = D
  generalize b (i-n) (j-n) = y
  rcases he with rfl | rfl <;> split_ifs <;> omega

theorem z0 {i j : ℤ} (h : i < 0 ∨ 1 < i ∨ j < 0 ∨ 1 < j) : a0 i j = 0 := by
  simp only [a0]; exact if_neg (by omega)
theorem z1 {i j : ℤ} (h : i < 0 ∨ 1 < i ∨ j < 0 ∨ 1 < j) : a1 i j = 0 := by
  simp only [a1]; exact if_neg (by omega)
theorem z2 {i j : ℤ} (h : i < 0 ∨ 1 < i ∨ j < 0 ∨ 1 < j) : a2 i j = 0 := by
  simp only [a2]; rw [if_neg (by omega), if_neg (by omega)]

theorem b1 : W a0 a1 = a2 := by
  funext i j
  by_cases h : -1 ≤ i ∧ i ≤ 3 ∧ -1 ≤ j ∧ j ≤ 3
  · obtain ⟨h1, h2, h3, h4⟩ := h
    interval_cases i <;> interval_cases j <;> decide
  · simp only [W]
    rw [z1 (by omega), z1 (by omega), z1 (by omega), z1 (by omega), z0 (by omega), z2 (by omega)]; decide

theorem b2 : W a1 a2 = sh 0 (-1) a1 := by
  funext i j
  by_cases h : -1 ≤ i ∧ i ≤ 3 ∧ -1 ≤ j ∧ j ≤ 3
  · obtain ⟨h1, h2, h3, h4⟩ := h
    interval_cases i <;> interval_cases j <;> decide
  · simp only [W, sh]
    rw [z2 (by omega), z2 (by omega), z2 (by omega), z2 (by omega), z1 (by omega), z1 (by omega)]; decide

theorem b3 : W a2 (sh 0 (-1) a1) = sh 1 (-1) a0 := by
  funext i j
  by_cases h : -1 ≤ i ∧ i ≤ 3 ∧ -1 ≤ j ∧ j ≤ 3
  · obtain ⟨h1, h2, h3, h4⟩ := h
    interval_cases i <;> interval_cases j <;> decide
  · have k : ∀ {a b : ℤ}, (a < 0 ∨ 1 < a ∨ b < 0 ∨ 1 < b) → sh 0 (-1) a1 a b = 0 := by
      intro a b hh; simp only [sh]; rw [z1 (by omega)]; rfl
    have k' : sh 1 (-1) a0 i j = 0 := by simp only [sh]; rw [z0 (by omega)]; rfl
    simp only [W]
    rw [k (by omega), k (by omega), k (by omega), k (by omega), z2 (by omega), k']; decide

theorem b4 : W (sh 0 (-1) a1) (sh 1 (-1) a0) = sh 1 (-1) a1 := by
  funext i j
  by_cases h : -1 ≤ i ∧ i ≤ 3 ∧ -1 ≤ j ∧ j ≤ 3
  · obtain ⟨h1, h2, h3, h4⟩ := h
    interval_cases i <;> interval_cases j <;> decide
  · have k : ∀ {a b : ℤ}, (a < 1 ∨ 2 < a ∨ b < 1 ∨ 2 < b) → sh 1 (-1) a0 a b = 0 := by
      intro a b hh; simp only [sh]; rw [z0 (by omega)]; rfl
    have k1 : sh 0 (-1) a1 i j = 0 := by simp only [sh]; rw [z1 (by omega)]; rfl
    have k2 : sh 1 (-1) a1 i j = 0 := by simp only [sh]; rw [z1 (by omega)]; rfl
    simp only [W]
    rw [k (by omega), k (by omega), k (by omega), k (by omega), k1, k2]; decide

theorem sh_sh (n e : ℤ) (x : Fld) : sh n e (sh 1 (-1) x) = sh (n+1) (-e) x := by
  funext i j
  have r1 : i - n - 1 = i - (n+1) := by ring
  have r2 : j - n - 1 = j - (n+1) := by ring
  simp only [sh, r1, r2]; ring

def P (n e : ℤ) : Fld × Fld := (sh n e a0, sh n e a1)

theorem four (n e : ℤ) (he : e = 1 ∨ e = -1) : F^[4] (P n e) = P (n+1) (-e) := by
  have h1 : F (P n e) = (sh n e a1, sh n e a2) := by simp only [F, P, W_sh n e he, b1]
  have h2 : F (sh n e a1, sh n e a2) = (sh n e a2, sh n e (sh 0 (-1) a1)) := by simp only [F, W_sh n e he, b2]
  have h3 : F (sh n e a2, sh n e (sh 0 (-1) a1)) = (sh n e (sh 0 (-1) a1), sh n e (sh 1 (-1) a0)) := by
    simp only [F, W_sh n e he, b3]
  have h4 : F (sh n e (sh 0 (-1) a1), sh n e (sh 1 (-1) a0)) = P (n+1) (-e) := by
    simp only [F, P]; rw [W_sh n e he, b4, sh_sh, sh_sh]
  show F (F (F (F (P n e)))) = _
  rw [h1, h2, h3, h4]

/-- the carrier exists for ever and moves one diagonal cell every four ticks -/
theorem glider_forever (n : ℕ) : F^[4*n] (P 0 1) = P n ((-1)^n) := by
  induction n with
  | zero => simp
  | succ k ih =>
    have he : ((-1:ℤ)^k = 1 ∨ (-1:ℤ)^k = -1) := neg_one_pow_eq_or ℤ k
    have h4 : 4*(k+1) = 4 + 4*k := by ring
    have h5 : ((k+1 : ℕ) : ℤ) = (k:ℤ) + 1 := by push_cast; rfl
    have h6 : (-1:ℤ)^(k+1) = -((-1:ℤ)^k) := by ring
    rw [h4, Function.iterate_add_apply, ih, four _ _ he, h5, h6]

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
