import Bin
namespace Profiles

def w (n k : Nat) := 3^k * 17^(n-k)
def R (n k : Nat) := tail (fun j => count n j * w n j) k n
def W (n k : Nat) := R n k + w n k

theorem wstep (n k : Nat) (kn : k < n) : 17 * w n (k+1) = 3 * w n k := by
  unfold w
  rw [show n-k = n-(k+1)+1 by omega, Nat.pow_succ, Nat.pow_succ 17]
  ac_rfl

theorem rnext (n k : Nat) : R n k = count n (k+1) * w n (k+1) + R n (k+1) := by
  unfold R
  simpa only using tail_rel (f:=fun j => count n j * w n j) n k (by
    rw [empty _ _ (by omega),Nat.zero_mul])

theorem zeros (n k : Nat) (h : n ≤ k) : U n k = 0 ∧ R n k = 0 := by
  suffices ∀ s, tail (count n) k s = 0 ∧
      tail (fun j => count n j * w n j) k s = 0 from this n
  intro s
  induction s with
  | zero => exact ⟨rfl,rfl⟩
  | succ s ih =>
    simp only [tail,ih.1,ih.2,empty n (k+s+1) (by omega),Nat.zero_mul,Nat.zero_add]
    trivial

def gap (n k : Nat) := U n k * w n k - R n k

theorem rbound (n k : Nat) : R n k ≤ U n k * w n k := by
  by_cases h : k < n
  · have u := rbound n (k+1)
    have q := wstep n k h
    have m : w n (k+1) ≤ w n k := by omega
    calc
      _ ≤ U n k * w n (k+1) := by
        rw [rnext,unext,Nat.add_mul]
        omega
      _ ≤ _ := Nat.mul_le_mul_left _ m
  · rw [(zeros n k (by omega)).2]
    omega
termination_by n-k

theorem gap_step (n k : Nat) (h : k < n) :
    gap n k = U n k * (w n k - w n (k+1)) + gap n (k+1) := by
  have q := wstep n k h
  have r := rbound n k
  have t := rbound n (k+1)
  have v := Nat.mul_le_mul_left (U n k) (show w n (k+1) ≤ w n k by omega)
  have x : U n k * w n (k+1) = count n (k+1) * w n (k+1) + U n (k+1) * w n (k+1) := by
    rw [unext,Nat.add_mul]
  have y := rnext n k
  unfold gap
  rw [Nat.mul_sub]
  omega

theorem fall (n k j : Nat) (kj : k ≤ j) :
    17 * gap n (j+1) * V n k ≤ 3 * gap n j * V n (k+1) := by
  by_cases h : j+1 < n
  · have u := fall n k (j+1) (by omega)
    have l := tail_ratio n k j kj
    have a := wstep n j (by omega)
    have b := wstep n (j+1) h
    have e : 17 * (w n (j+1) - w n (j+1+1)) = 3 * (w n j - w n (j+1)) := by
      rw [Nat.mul_sub,Nat.mul_sub,a,b]
    rw [gap_step n (j+1) h, gap_step n j (by omega)]
    simp only [Nat.mul_add,Nat.add_mul]
    refine Nat.add_le_add ?_ u
    calc
      _ = 17 * (w n (j+1) - w n (j+1+1)) * (U n (j+1) * V n k) := by ac_rfl
      _ ≤ 3 * (w n j - w n (j+1)) * (U n j * V n (k+1)) := by
        rw [e]; exact Nat.mul_le_mul_left _ l
      _ = _ := by ac_rfl
  · have z := zeros n (j+1) (by omega)
    simp [gap,z.1]
termination_by n-j

theorem gap_mass (n k : Nat) : gap n k + W n k = V n k * w n k := by
  have b := rbound n k
  unfold gap W V
  rw [Nat.add_mul,Nat.one_mul]
  omega

theorem step (n k L : Nat) (kn : k < n)
    (old : V n k * w n k ≤ L * W n k) :
    V n (k+1) * w n (k+1) ≤ L * W n (k+1) := by
  have f := fall n k k (Nat.le_refl _)
  have e := wstep n k kn
  have t : 3 * W n k * V n (k+1) ≤ 17 * W n (k+1) * V n k := by
    have move : 17 * (gap n (k+1) + W n (k+1)) * V n k =
        3 * (gap n k + W n k) * V n (k+1) := by
      rw [gap_mass,gap_mass]
      calc
        _ = V n (k+1) * (17 * w n (k+1)) * V n k := by ac_rfl
        _ = _ := by rw [e]; ac_rfl
    simp only [Nat.mul_add,Nat.add_mul] at move
    omega
  apply Nat.le_of_mul_le_mul_left (c := 17 * V n k) _ (Nat.mul_pos (by decide) (by unfold V; omega))
  calc
    _ = (17 * w n (k+1)) * V n k * V n (k+1) := by ac_rfl
    _ = (V n k * w n k) * (3 * V n (k+1)) := by rw [e]; ac_rfl
    _ ≤ L * W n k * (3 * V n (k+1)) := Nat.mul_le_mul_right _ old
    _ = L * (3 * W n k * V n (k+1)) := by ac_rfl
    _ ≤ L * (17 * W n (k+1) * V n k) := Nat.mul_le_mul_left _ t
    _ = _ := by ac_rfl

end Profiles
