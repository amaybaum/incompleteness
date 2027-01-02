import Total

namespace Profiles
open Orders

theorem tied (n k t : Nat) (lo : 1 ≤ k) (hi : k ≤ n) :
    (V n k + t) * w n k ≤
      (upperK n / 2^n) * (W n k + t * w n k) := by
  have p : 1 ≤ floorSlots n := (Nat.le_div_iff_mul_le (Nat.pow_pos (by decide))).mpr
    (by rw [Nat.one_mul]; exact Nat.pow_le_pow_left (by decide) _)
  have f := Nat.mul_le_mul_left (t*w n k) p
  rw [Nat.mul_one,Nat.mul_comm _ (floorSlots n)] at f
  apply Nat.le_trans _ (Nat.mul_le_mul_right _ (available n))
  rw [Nat.add_mul,Nat.mul_add]
  exact Nat.add_le_add (tail_bound n k lo hi) f

/-- Facts identifying a descending list of mask weights. At each rank
after the first, t is the number of *additional* ties in the suffix. -/
structure Target (n scale T : Nat) (b : Row) : Prop where
  mass : pref b (2^n) = T
  den : T = scale * 20^n
  desc : ∀ i j, i < j → j < 2^n → b j ≤ b i
  first : b 0 = scale * 17^n
  suffix : ∀ j, 0 < j → j < 2^n → ∃ k t, 1 ≤ k ∧ k ≤ n ∧
    b j = scale * w n k ∧ 2^n - j = V n k + t ∧
    T - pref b j = scale * (W n k + t * w n k)

/-- Facts about first hits of a uniform subset in one parity block. -/
structure Book (n T : Nat) (v : Row) : Prop where
  mass : pref v (2^n) = T
  first : 4^n * v 0 = T * upperK n
  hits : ∀ j, 0 < j → j < 2^n →
    (T - pref v j) * (upperK n / 2^n) ≤ (2^n - j) * v j

theorem compile {n scale T : Nat} {b v : Row}
    (profile : Target n scale T b) (bookRow : Book n T v) :
    Runs (2^n) v b := by
  apply from_rates v b bookRow.mass profile.mass profile.desc
  intro j hj
  by_cases eq : j = 0
  · subst j
    simp only [Faster,pref,Nat.sub_zero]
    apply Nat.mul_le_mul_left
    apply Nat.le_of_mul_le_mul_left (c:=4^n) _ (Nat.pow_pos (by decide))
    rw [bookRow.first,profile.first,profile.den]
    calc
      _ = scale * (4^n * 17^n) := by ac_rfl
      _ ≤ scale * (upperK n * 20^n) := Nat.mul_le_mul_left _ (exact_integer n)
      _ = _ := by ac_rfl
  have jp : 0 < j := by omega
  obtain ⟨k,t,lo,hi,bj,entries,remaining⟩ := profile.suffix j jp hj
  have u : (2^n - j) * b j ≤ (upperK n / 2^n) * (T - pref b j) := by
    rw [bj,entries,remaining,Nat.mul_left_comm _ scale,Nat.mul_left_comm (upperK n / 2^n) scale]
    exact Nat.mul_le_mul_left _ (tied n k t lo hi)
  have z := bookRow.hits j jp hj
  unfold Faster
  apply Nat.le_of_mul_le_mul_left (c:=2^n - j) _ (by omega)
  calc
    _ = (T - pref v j) * ((2^n - j) * b j) := by ac_rfl
    _ ≤ (T - pref v j) * ((upperK n / 2^n) * (T - pref b j)) := Nat.mul_le_mul_left _ u
    _ = ((T - pref v j) * (upperK n / 2^n)) * (T - pref b j) := by ac_rfl
    _ ≤ ((2^n - j) * v j) * (T - pref b j) := Nat.mul_le_mul_right _ z
    _ = _ := by ac_rfl

end Profiles
