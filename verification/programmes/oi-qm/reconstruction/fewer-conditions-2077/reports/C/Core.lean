/-! Algebraic hearts of PROOFS.md, core Lean only. -/
namespace C

/-- a weight of the disc pair, up to sign, or zero -/
def Ok (a b : Int) : Bool :=
  (a == 0 && b == 0) || (a == 1 && b == 0) || (a == -1 && b == 0) || (a == 0 && b == 1) ||
  (a == 0 && b == -1) || (a == 1 && b == 1) || (a == -1 && b == -1) || (a == 1 && b == -1) || (a == -1 && b == 1)
def Same (a b c d : Int) : Bool := (a == c && b == d) || (a == -c && b == -d)
def Zero (a b : Int) : Bool := a == 0 && b == 0
/-- different weights stay different up to sign, unless both are zero -/
def Sep (a b c d : Int) : Bool := !(Same a b c d) || Zero a b
def Loc (a b : Int) : Bool := Ok a b && !(Zero a b) && (a == 0 || b == 0)

def Adm (a b c d : Int) : Bool :=
  Ok a b && Ok c d && Ok (a+c) (b+d) && Ok (a-c) (b-d) &&
  Sep a b c d && Sep a b (a+c) (b+d) && Sep a b (a-c) (b-d) &&
  Sep c d (a+c) (b+d) && Sep c d (a-c) (b-d) && Sep (a+c) (b+d) (a-c) (b-d)

theorem ok_range {a b : Int} (h : Ok a b = true) :
    (a = -1 ∨ a = 0 ∨ a = 1) ∧ (b = -1 ∨ b = 0 ∨ b = 1) := by
  simp [Ok] at h; omega

/-- No half pages for the disc: a law keeps all visible weights or hides all; kept: cells to cells. -/
theorem disc_pages (a b c d : Int) (h : Adm a b c d = true) :
    (a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0) ∨ (Loc a b = true ∧ Loc c d = true) := by
  have h1 : Ok a b = true := by simp [Adm] at h; simp [h]
  have h2 : Ok c d = true := by simp [Adm] at h; simp [h]
  obtain ⟨ha, hb⟩ := ok_range h1
  obtain ⟨hc, hd⟩ := ok_range h2
  rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;>
  rcases hc with rfl | rfl | rfl <;> rcases hd with rfl | rfl | rfl <;>
  first | (exfalso; revert h; decide) | decide

theorem bern (p : Nat) (n : Nat) : p ^ n * (p + n) ≤ (p+1) ^ n * p := by
  induction n with
  | zero => simp
  | succ n ih =>
    have e1 : p ^ (n+1) * (p + (n+1)) ≤ (p ^ n * (p + n)) * (p+1) := by
      rw [Nat.pow_succ, Nat.mul_assoc, Nat.mul_assoc]
      apply Nat.mul_le_mul_left
      have : p * (p + (n+1)) = p*p + p*n + p := by
        rw [Nat.mul_add, Nat.mul_add]; omega
      have h2 : (p + n) * (p+1) = p*p + p*n + p + n := by
        rw [Nat.mul_add, Nat.add_mul, Nat.mul_comm n p]; omega
      omega
    calc p ^ (n+1) * (p + (n+1)) ≤ (p ^ n * (p + n)) * (p+1) := e1
      _ ≤ ((p+1) ^ n * p) * (p+1) := Nat.mul_le_mul_right _ ih
      _ = (p+1) ^ (n+1) * p := by rw [Nat.pow_succ, Nat.mul_right_comm]

/-- If a shrink factor p/q obeys (p/q)^n >= 1/c for all n, then nothing shrinks. -/
theorem no_shrink (p q c : Nat) (hp : 0 < p) (h : ∀ n, q ^ n ≤ c * p ^ n) : q ≤ p := by
  apply Nat.le_of_not_lt
  intro hlt
  have hb := bern p (c * p + 1)
  have hq : (p+1) ^ (c*p+1) ≤ q ^ (c*p+1) := Nat.pow_le_pow_left hlt _
  have h3 : p ^ (c*p+1) * (p + (c*p+1)) ≤ p ^ (c*p+1) * (c * p) := by
    calc _ ≤ (p+1) ^ (c*p+1) * p := hb
      _ ≤ (c * p ^ (c*p+1)) * p := Nat.mul_le_mul_right _ (Nat.le_trans hq (h _))
      _ = p ^ (c*p+1) * (c * p) := by rw [Nat.mul_comm c, Nat.mul_assoc]
  have := Nat.le_of_mul_le_mul_left h3 (Nat.pow_pos hp)
  omega

/-- A form that is nonnegative near a zero has no linear part there (homogeneous version). -/
theorem no_linear (A B : Int) (h : ∀ s t : Int, 0 ≤ A*(t*t) + B*(s*t)) : B = 0 := by
  have h0 := h 0 1
  have h1 := h (-(B*(A+1))) 1
  simp at h0 h1
  have e : B * (B*(A+1)) = (B*B)*(A+1) := by rw [Int.mul_assoc]
  rw [Int.mul_neg, e] at h1
  apply Classical.byContradiction
  intro hB
  have hs : 1 ≤ B*B := by
    rcases Int.lt_or_gt_of_ne hB with g | g
    · have := Int.mul_pos_of_neg_of_neg g g; omega
    · have := Int.mul_pos g g; omega
  have := Int.mul_le_mul_of_nonneg_right hs (show 0 ≤ A+1 by omega)
  omega

#print axioms disc_pages
#print axioms no_shrink
#print axioms no_linear
end C
