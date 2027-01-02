import Gap
namespace Profiles

def term (a b n k : Nat) := count n k * (a^k * b^(n-k))

theorem pascal (a b n k : Nat) :
    term a b (n+1) (k+1) = a * term a b n k + b * term a b n (k+1) := by
  unfold term
  rw [count, Nat.add_mul,Nat.pow_succ,show n+1-(k+1)=n-k by omega]
  congr 1
  · ac_rfl
  · by_cases h : k < n
    · rw [show n-k = n-(k+1)+1 by omega, Nat.pow_succ b]; ac_rfl
    · simp [empty n (k+1) (by omega)]

theorem total (a b n : Nat) :
    term a b n 0 + tail (term a b n) 0 n = (a+b)^n := by
  induction n with
  | zero => simp [tail,term,count]
  | succ n ih =>
    have aux : ∀ s,
        tail (term a b (n+1)) 0 (s+1) =
        a * (term a b n 0 + tail (term a b n) 0 s) + b * tail (term a b n) 0 (s+1) := by
      intro s
      induction s with
      | zero => simp [tail,pascal]
      | succ s step =>
        rw [tail,step,pascal]
        simp only [tail]
        simp only [Nat.mul_add]
        ac_rfl
    have f : tail (term a b n) 0 (n+1) = tail (term a b n) 0 n := by
      rw [tail]
      simp [term,empty n (n+1) (by omega)]
    have z : term a b (n+1) 0 = b * term a b n 0 := by
      simp [term,start,Nat.pow_succ,Nat.mul_comm]
    rw [aux n,f,z,Nat.pow_succ,← ih]
    simp only [Nat.add_mul,Nat.mul_add]
    ac_rfl

theorem totU (n : Nat) : 1 + U n 0 = 2^n := by
  have e : term 1 1 n = count n := by funext i; simp [term]
  simpa [e,start,U] using total 1 1 n

theorem totR (n : Nat) : 17^n + R n 0 = 20^n := by
  have e : term 3 17 n = fun j => count n j * w n j := rfl
  simpa [e,start,R,w] using total 3 17 n

theorem num_base (n : Nat) (h : 6 ≤ n) :
    5 * (17^n + n * w n 1) ≤ 4 * 20^n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases q : n = 5
    · subst n; decide +kernel
    have x := Nat.mul_le_mul_right 20 (ih (by omega))
    have y : 17 * w n 1 = 3 * 17^n := by
      have r := wstep n 0 (by omega)
      simpa [w] using r
    have z : w (n+1) 1 = 3 * 17^n := by simp [w]
    rw [Nat.pow_succ,Nat.pow_succ 20,z]
    rw [Nat.succ_mul n,← y,Nat.mul_left_comm n]
    omega

def floorSlots (n : Nat) := 17^n / 10^n

theorem available (n : Nat) : floorSlots n ≤ Orders.upperK n / 2^n := by
  have pos : 0 < 5^n := Nat.pow_pos (by decide)
  have p := (Nat.div_le_iff_le_mul pos).mp (Nat.le_refl (Orders.upperK n))
  have z := Nat.div_mul_le_self (17^n) (10^n)
  rw [show 10^n = 2^n * 5^n from Nat.mul_pow 2 5 n,← Nat.mul_assoc] at z
  unfold floorSlots
  rw [← Nat.mul_pow 2 5 n,show 2*5 = 10 from rfl] at z
  exact (Nat.le_div_iff_mul_le (Nat.pow_pos (by decide))).mpr
    (Nat.le_of_mul_le_mul_right (by omega) pos)

theorem floor_lower (n : Nat) (h : 6 ≤ n) : 9 * 17^n ≤ 10 * (floorSlots n * 10^n) := by
  have ratio : 10 * 10^n ≤ 17^n := by
    induction n with
    | zero => omega
    | succ n ih =>
      by_cases q : n = 5
      · subst n; decide +kernel
      have x := ih (by omega)
      rw [Nat.pow_succ,Nat.pow_succ 17]
      omega
  have p : 0 < 10^n := Nat.pow_pos (by decide)
  have z := (Nat.div_le_iff_le_mul p).mp (Nat.le_refl (floorSlots n))
  omega

theorem base (n : Nat) (h : 1 ≤ n) :
    V n 1 * w n 1 ≤ floorSlots n * W n 1 := by
  by_cases q : 6 ≤ n
  · have t : V n 1 ≤ 2^n := by
      have z := totU n
      rw [unext, Nat.zero_add] at z
      unfold V
      omega
    have l : 20^n ≤ 5 * W n 1 := by
      have y := totR n
      rw [rnext,Nat.zero_add,first] at y
      have v := num_base n q
      unfold W
      omega
    have u := Nat.mul_le_mul_right (w n 1) t
    have v := Nat.mul_le_mul_left (floorSlots n) l
    have f := Nat.mul_le_mul_left (2^n) (floor_lower n q)
    rw [Nat.mul_left_comm _ 9, Nat.mul_left_comm (2^n) 10,
        Nat.mul_left_comm (2^n) (floorSlots n),← Nat.mul_pow 2 10 n] at f
    have y := Nat.mul_le_mul_left 17 u
    rw [Nat.mul_left_comm 17 (2^n),wstep n 0 h,
        show w n 0 = 17^n by simp [w], Nat.mul_left_comm (2^n) 3] at y
    rw [Nat.mul_left_comm _ 5] at v
    change 9 * (2^n * 17^n) ≤ 10 * (floorSlots n * 20^n) at f
    omega
  · have e : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 := by omega
    rcases e with h|h|h|h|h <;> subst n <;> decide +kernel

theorem tail_bound (n k : Nat) (lo : 1 ≤ k) (hi : k ≤ n) :
    V n k * w n k ≤ floorSlots n * W n k := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases q : k = 0
    · subst k; exact base n hi
    exact step n k _ hi (ih (by omega) (by omega))

end Profiles
