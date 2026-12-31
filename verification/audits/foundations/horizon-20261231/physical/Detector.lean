import Std
namespace PhysicalDetector

def total (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => total f n + f n

theorem mono {n : Nat} {f g : Nat → Nat} (h : ∀ i, i < n → f i ≤ g i) :
    total f n ≤ total g n := by
  induction n with
  | zero => exact Nat.le_refl 0
  | succ n ih =>
    simp only [total]
    exact Nat.add_le_add (ih fun i hi => h i (by omega)) (h n (by omega))

theorem flat (n c : Nat) : total (fun _ => c) n = n*c := by
  induction n with
  | zero => simp [total]
  | succ n ih => simp [total, ih, Nat.succ_mul]

theorem plus (n : Nat) (f g : Nat → Nat) :
    total (fun i => f i + g i) n = total f n + total g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [total, ih]; omega

theorem scale (n c : Nat) (f : Nat → Nat) :
    total (fun i => c * f i) n = c * total f n := by
  induction n with
  | zero => simp [total]
  | succ n ih => simp only [total, ih, Nat.mul_add]

theorem swap (n k : Nat) (f : Nat → Nat → Nat) :
    total (fun i => total (f i) k) n =
    total (fun j => total (fun i => f i j) n) k := by
  induction n with
  | zero => simp [total, flat]
  | succ n ih => simp only [total, ih, plus]

theorem each_le {j k : Nat} (f : Nat → Nat) (h : j < k) :
    f j ≤ total f k := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [total]
    by_cases e : j = k
    · subst j; omega
    · have := ih (by omega); omega

/-- Each decoder row has mass at most D. A symbol can favor at most d−1 labels. -/
theorem capacity (n d D : Nat) (hd : 0 < d) (row : Nat → Nat) (h : total row n ≤ D) :
    total (fun i => if D < d*row i then 1 else 0) n ≤ d-1 := by
  let b := fun i => if D < d*row i then 1 else 0
  have h1 : total (fun i => (D+1)*b i) n ≤ total (fun i => d*row i) n := by
    apply mono
    intro i _
    unfold b
    split <;> simp <;> omega
  rw [scale, scale] at h1
  have lt : d*D < (D+1)*d := by rw [Nat.mul_comm (D+1), Nat.mul_succ]; omega
  change total b n ≤ d-1
  have := Nat.mul_le_mul_left d h
  apply Classical.byContradiction
  intro contra
  have := Nat.mul_le_mul_left (D+1) (show d ≤ total b n by omega)
  omega

/-- One label is weak at every detector symbol, even with randomized readout. -/
theorem weak (n k d D : Nat) (hd : 0 < d) (hn : k*(d-1) < n)
    (dec : Nat → Nat → Nat) (rows : ∀ j, j < k → total (dec j) n ≤ D) :
    ∃ i, i < n ∧ ∀ j, j < k → d * dec j i ≤ D := by
  apply Classical.byContradiction
  intro bad
  let b := fun j i => if D < d * dec j i then 1 else 0
  have cover : total (fun _ => 1) n ≤ total (fun i => total (fun j => b j i) k) n := by
    apply mono
    intro i hi
    apply Classical.byContradiction
    intro h
    apply bad
    refine ⟨i, hi, fun j hj => ?_⟩
    have e := each_le (fun t => b t i) hj
    by_cases h' : D < d * dec j i
    · have z : b j i = 1 := ite_eq_left h'
      omega
    · omega
  have bound : total (fun j => total (b j) n) k ≤ total (fun _ => d-1) k := by
    apply mono
    exact fun j hj => capacity n d D hd (dec j) (rows j hj)
  rw [flat, Nat.mul_one, ← swap k n b] at cover
  rw [flat] at bound
  omega

/-- An arbitrary stochastic encoder cannot improve the weak label. -/
theorem mixture (k d D : Nat) (w r : Nat → Nat) (h : ∀ j, j < k → d*r j ≤ D) :
    d * total (fun j => w j * r j) k ≤ D * total w k := by
  rw [← scale, ← scale]
  apply mono
  intro j hj
  rw [Nat.mul_left_comm, Nat.mul_comm D]
  exact Nat.mul_le_mul_left _ (h j hj)

/-- If every seed has a label with conditional error ≥ 1/2 and the aggregate
    error of each label is ≤ 1/n, each seed has mass ≤ 2/n. -/
theorem seedCap (n s W D : Nat) (hd : 0 < D)
    (w : Nat → Nat) (e : Nat → Nat → Nat)
    (bad : ∀ j, j < s → ∃ i, i < n ∧ D ≤ 2*e i j)
    (risk : ∀ i, i < n → n * total (fun j => w j * e i j) s ≤ W * D)
    (j : Nat) (hj : j < s) : n*w j ≤ 2*W := by
  obtain ⟨i,hi,he⟩ := bad j hj
  have a := Nat.le_trans (Nat.mul_le_mul_left n (each_le (fun t => w t * e i t) hj)) (risk i hi)
  have b := Nat.mul_le_mul_left (n*w j) he
  have c : n*w j*D ≤ 2*W*D := by
    calc
      n*w j*D ≤ n*w j*(2*e i j) := b
      _ = 2*(n*(w j*e i j)) := by grind
      _ ≤ 2*(W*D) := Nat.mul_le_mul_left 2 a
      _ = 2*W*D := by grind
  exact Nat.le_of_mul_le_mul_right c hd

theorem seedCount (n s W : Nat) (w : Nat → Nat) (hw : 0 < W)
    (one : total w s = W) (cap : ∀ j, j < s → n*w j ≤ 2*W) :
    n ≤ 2*s := by
  have h : total (fun j => n*w j) s ≤ total (fun _ => 2*W) s := mono cap
  rw [scale, flat, one, ← Nat.mul_assoc, Nat.mul_comm s] at h
  exact Nat.le_of_mul_le_mul_right h hw

#print axioms weak
#print axioms mixture
#print axioms seedCap
#print axioms seedCount
end PhysicalDetector
