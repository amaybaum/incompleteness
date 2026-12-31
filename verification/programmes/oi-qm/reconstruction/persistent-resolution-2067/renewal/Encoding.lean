import Std

/-!
A countable-state obstruction over rational strip masses.
At mesh 1/n scale each strip to have mass one. The entry a i k
is the mass on the exiting strip i paid by label k at setting i.
Exact factorization forces exclusive payments and the entry cap.
Only a finite common truncation with at least 3/4 mass per strip
is required. No measure library or real approximation is assumed.
-/

namespace ExitingStrips

def total (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | k+1 => total f k + f k

theorem plus (f g : Nat → Rat) (n : Nat) :
    total (fun i => f i + g i) n = total f n + total g n := by
  induction n with
  | zero => simp [total, Rat.add_zero]
  | succ n ih => simp only [total, ih]; grind

theorem swap (a : Nat → Nat → Rat) (n k : Nat) :
    total (fun i => total (a i) k) n =
      total (fun j => total (fun i => a i j) n) k := by
  induction n with
  | zero =>
    simp only [total]
    induction k with
    | zero => rfl
    | succ k ih => simp only [total]; grind
  | succ n ih =>
    simp only [total, ih]
    exact (plus (fun j => total (fun i => a i j) n) (a n) k).symm

theorem exclusive (p q : Nat → Rat)
    (absent : ∀ i j, i < j → p j * q i = 0)
    {i j : Nat} (lt : i < j) :
    p i * q i = 0 ∨ p j * q j = 0 := by
  have e := absent i j lt
  grind

theorem one (f : Nat → Rat) (n : Nat) (b : Rat) (pos : 0 ≤ b)
    (bound : ∀ i, i < n → f i ≤ b)
    (only : ∀ i j, i < j → j < n → f i = 0 ∨ f j = 0) :
    total f n ≤ b := by
  induction n with
  | zero => exact pos
  | succ n ih =>
    by_cases h : f n = 0
    · rw [total, h, Rat.add_zero]
      exact ih (by intros; apply bound; omega) (by intros; apply only <;> omega)
    · have z (k : Nat) (hk : k ≤ n) : total f k = 0 := by
        induction k with
        | zero => rfl
        | succ k prev =>
          have e := (only k n hk (by omega)).resolve_right h
          rw [total, prev (by omega), e, Rat.add_zero]
      rw [total, z n (by omega), Rat.zero_add]
      exact bound n (by omega)

theorem lower (f : Nat → Rat) (n : Nat)
    (rows : ∀ i, i < n → 3 ≤ 4 * f i) :
    3 * (n : Rat) ≤ 4 * total f n := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    have b := rows n (by omega)
    have c := ih (by intros; apply rows; omega)
    rw [total]
    grind

theorem upper (f m : Nat → Rat) (n k r : Nat) (order : k ≤ r)
    (small : ∀ j, f j ≤ 1)
    (cap : ∀ j, f j ≤ (n : Rat) * m j) :
    total f r ≤ (k : Rat) + (n : Rat) * (total m r - total m k) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le order
  induction d with
  | zero =>
    suffices h : total f k ≤ (k : Rat) by grind
    induction k with
    | zero => simp [total]
    | succ k ih =>
      have h := small k
      rw [total]
      grind
  | succ r ih =>
    have h := cap (k+r)
    rw [← Nat.add_assoc, total, total]
    grind

/-- A summable envelope has this fixed tail property. -/
def Tail (m : Nat → Rat) :=
  ∃ k, ∀ r, k ≤ r → 4 * (total m r - total m k) ≤ 1

def Grid (m : Nat → Rat) (n : Nat) :=
  ∃ a : Nat → Nat → Rat,
    (∀ i j, i < n → a i j ≤ 1 ∧ a i j ≤ (n : Rat) * m j) ∧
    (∀ i l j, i < l → l < n → a i j = 0 ∨ a l j = 0) ∧
    ∀ k, ∃ r, k ≤ r ∧ ∀ i, i < n → 3 ≤ 4 * total (a i) r

theorem noGrid (m : Nat → Rat) (pos : ∀ i, 0 ≤ m i) (tail : Tail m) :
    ¬ (∀ n, 0 < n → Grid m n) := by
  intro grids
  obtain ⟨k, hk⟩ := tail
  let n := 2*k+1
  obtain ⟨a, cap, disj, approx⟩ := grids n (by unfold n; omega)
  obtain ⟨r, le, row⟩ := approx k
  let f := fun j => total (fun i => a i j) n
  have low : 3 * (n : Rat) ≤ 4 * total f r := by
    unfold f
    rw [← swap]
    exact lower _ _ row
  have small (j : Nat) : f j ≤ 1 :=
    one _ _ _ (by decide) (fun i h => (cap i j h).1) (fun i l => disj i l j)
  have lim (j : Nat) : f j ≤ (n : Rat) * m j :=
    one _ _ _ (by
      have h := Rat.mul_le_mul_of_nonneg_left (pos j) (show 0 ≤ (n : Rat) by grind)
      grind)
      (fun i h => (cap i j h).2) (fun i l => disj i l j)
  have high := upper f m n k r le small lim
  have t := hk r le
  have rowCost : (n : Rat) * (4 * (total m r - total m k)) ≤ (n : Rat) * 1 := by
    exact Rat.mul_le_mul_of_nonneg_left t (by grind)
  have nn : (n : Rat) = 2 * (k : Rat) + 1 := by unfold n; grind
  grind

#print axioms exclusive
#print axioms one
#print axioms noGrid

end ExitingStrips
