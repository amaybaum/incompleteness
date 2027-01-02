import Rates
/-!
Binomial tails. All inequalities are integer comparisons. A strict tail
excludes the item at the anchor k. No real arithmetic or independence axiom.
-/
namespace Profiles

def count : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => count n k + count n (k+1)

theorem empty (n k : Nat) (h : n < k) : count n k = 0 := by
  induction n generalizing k with
  | zero => cases k with
    | zero => omega
    | succ => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ t => rw [count,ih t (by omega),ih _ (by omega)]

theorem start (n : Nat) : count n 0 = 1 := by cases n <;> rfl

theorem first (n : Nat) : count n 1 = n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [count,start,ih,Nat.add_comm]

theorem ratio (n k : Nat) :
    (k+1) * count n (k+1) = (n-k) * count n k := by
  induction n generalizing k with
  | zero => simp [count]
  | succ n ih =>
    cases k with
    | zero => rw [first,start]; simp
    | succ k =>
      by_cases bad : n < k
      · rw [empty _ _ (by omega),empty (n+1) _ (by omega)]
        simp
      simp only [count]
      have u := ih k
      have v := ih (k+1)
      have z : (n-(k+1)) * count n (k+1) + count n (k+1) = (n-k) * count n (k+1) := by
        by_cases e : n = k
        · rw [empty n (k+1) (by omega)]; simp
        rw [← Nat.succ_mul, show (n-(k+1)).succ = n-k by omega]
      rw [show n+1-(k+1) = n-k by omega]
      rw [Nat.mul_add,Nat.mul_add,Nat.succ_mul (k+1) (count n (k+1)),u,v,Nat.add_assoc,Nat.add_comm (count n (k+1)),z]

theorem cross (n i j s : Nat) (h : i ≤ j) :
    count n (j+s) * count n i ≤ count n (i+s) * count n j := by
  induction s with
  | zero => simp [Nat.mul_comm]
  | succ s ih =>
    apply Nat.le_of_mul_le_mul_left (c := j+s+1) _ (by omega)
    rw [← Nat.mul_assoc,← Nat.add_assoc,ratio]
    calc
      _ = (n-(j+s)) * (count n (j+s) * count n i) := Nat.mul_assoc _ _ _
      _ ≤ (n-(i+s)) * (count n (i+s) * count n j) := Nat.mul_le_mul (by omega) ih
      _ = (i+s+1) * (count n (i+s+1) * count n j) := by
        rw [← Nat.mul_assoc,← Nat.mul_assoc,ratio]
      _ ≤ _ := by rw [← Nat.add_assoc i]; exact Nat.mul_le_mul_right _ (by omega)

def tail (f : Nat → Nat) (k : Nat) : Nat → Nat
  | 0 => 0
  | s+1 => tail f k s + f (k+s+1)

theorem tail_rel {f : Nat → Nat} (n k : Nat) (endpt : f (k+n+1) = 0) :
    tail f k n = f (k+1) + tail f (k+1) n := by
  suffices ∀ s, tail f k s + f (k+s+1) = f (k+1) + tail f (k+1) s by
    simpa [endpt] using this n
  intro s
  induction s with
  | zero => simp [tail]
  | succ s ih =>
    rw [tail,ih,tail,show k+s.succ+1 = k+1+s+1 by omega,Nat.add_assoc]

def U (n k : Nat) := tail (count n) k n
def V (n k : Nat) := U n k + 1

theorem unext (n k : Nat) : U n k = count n (k+1) + U n (k+1) :=
  tail_rel n k (empty _ _ (by omega))

theorem utail (n k j : Nat) (kj : k ≤ j) :
    U n j * count n (k+1) ≤ U n k * count n (j+1) := by
  suffices ∀ s, tail (count n) j s * count n (k+1) ≤
      tail (count n) k s * count n (j+1) from this n
  intro s
  induction s with
  | zero => simp [tail]
  | succ s ih =>
    simp only [tail,Nat.add_mul]
    refine Nat.add_le_add ih ?_
    simpa only [show j+s+1 = j+1+s by omega, show k+s+1 = k+1+s by omega]
      using cross n (k+1) (j+1) s (by omega)

theorem tail_ratio (n k j : Nat) (kj : k ≤ j) :
    U n (j+1) * V n k ≤ U n j * V n (k+1) := by
  have h := utail n k j kj
  rw [unext n j,unext n k] at h
  simp only [Nat.add_mul, Nat.mul_comm (count n (j+1))] at h
  unfold V
  rw [unext n j,unext n k]
  simp only [Nat.mul_add,Nat.add_mul,Nat.mul_comm (count n (j+1)),Nat.mul_one]
  omega
end Profiles
