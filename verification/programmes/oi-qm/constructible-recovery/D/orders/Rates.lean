import Mix
/-!
Rank calculation for independent common flips. Counts use one denominator
m * m! * 20^n. The rank row is derived from sampling the first k elements
of a random permutation, with a mixture between k and k+1.
-/
namespace Orders

theorem pre_le (v : Row) (t m : Nat) (h : t ≤ m) : pref v t ≤ pref v m := by
  induction m with
  | zero =>
    have e : t = 0 := by omega
    subst t; exact Nat.le_refl _
  | succ k step =>
    by_cases hi : t ≤ k
    · exact Nat.le_trans (step hi) (by simp [pref])
    · have u : t = k+1 := by omega
      subst t; exact Nat.le_refl _

def Faster (total : Nat) (v w : Row) (t : Nat) : Prop :=
  (total - pref v t) * w t ≤ (total - pref w t) * v t

theorem from_rates {m T : Nat} (v w : Row)
    (mass : pref v m = T) (target : pref w m = T)
    (desc : ∀ i j, i < j → j < m → w j ≤ w i)
    (rates : ∀ t, t < m → Faster T v w t) : Runs m v w := by
  apply construct v w desc _ (mass.trans target.symm)
  intro t ht
  induction t with
  | zero => simp [pref]
  | succ i ih =>
    have e := ih (by omega)
    have h := rates i ht
    have wb := pre_le w (i+1) m ht
    have va := pre_le v (i+1) m ht
    simp only [pref] at wb va ⊢
    unfold Faster at h
    by_cases z : pref w i = T
    · omega
    have bound : T - pref w i = T - pref v i + (pref v i - pref w i) := by omega
    have first : (T - pref w i) * w i ≤
        (T - pref w i) * (v i + (pref v i - pref w i)) := by
      rw [Nat.mul_add]
      conv => lhs; rw [bound,Nat.add_mul]
      apply Nat.add_le_add h
      rw [Nat.mul_comm (pref v i - pref w i)]
      exact Nat.mul_le_mul_right _ (by omega)
    have last := Nat.le_of_mul_le_mul_left first (by omega)
    omega

def factorial : Nat → Nat
  | 0 => 1
  | t+1 => (t+1) * factorial t

def hit (m k j : Nat) :=
  if j + k ≤ m then k * factorial (m - 1 - j) * factorial (m - k) / factorial (m - j - k)
  else 0

def upperK (n : Nat) := (17^n + 5^n - 1) / 5^n

def offers (n j : Nat) :=
  let m := 2^n
  let k := upperK n / m
  let r := upperK n % m
  ((m - r) * hit m k j + r * hit m (k+1) j) * 20^n

def ones : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, i => i % 2 + ones n (i/2)

def insert (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y::t => if y ≤ x then x::y::t else y::insert x t

def byRank (n : Nat) : Nat → List Nat
  | 0 => []
  | i+1 => insert (17^(n - ones n i) * 3^(ones n i)) (byRank n i)

def sorted (n : Nat) := byRank n (2^n)

def wanted (n j : Nat) := 2^n * factorial (2^n) * ((sorted n)[j]?.getD 0)
def den (n : Nat) := 2^n * factorial (2^n) * 20^n

def certificate (n : Nat) : Prop :=
  let m := 2^n
  let a := offers n
  let b := wanted n
  let T := den n
  pref a m = T ∧ pref b m = T ∧
  (∀ i j : Fin m, i.val < j.val → b j ≤ b i) ∧
  (∀ i : Fin m, (T - pref a i) * b i ≤ (T - pref b i) * a i)

instance (n : Nat) : Decidable (certificate n) := by unfold certificate; infer_instance

theorem book {n : Nat} (h : certificate n) :
    Runs (2^n) (offers n) (wanted n) := by
  obtain ⟨u,v,desc,hz⟩ := h
  exact from_rates _ _ u v (fun i j ij jm => desc ⟨i,by omega⟩ ⟨j,jm⟩ ij)
    (fun i im => hz ⟨i,im⟩)

theorem first_three : certificate 0 ∧ certificate 1 ∧ certificate 2 := by
  decide +kernel

theorem next_two : certificate 3 ∧ certificate 4 := by
  decide +kernel

theorem five : certificate 5 := by
  decide +kernel

theorem lower (n K : Nat) (d : Row)
    (success : ∀ i, i < 4^n → 17^n ≤ d i)
    (capacity : pref d (4^n) ≤ K * 20^n) : upperK n ≤ K := by
  have count : ∀ m, m ≤ 4^n → m * 17^n ≤ pref d m := by
    intro m
    induction m with
    | zero => simp [pref]
    | succ k ih =>
      intro hk
      rw [pref, Nat.succ_mul]
      exact Nat.add_le_add (ih (by omega)) (success k hk)
  have f := Nat.le_trans (count _ (Nat.le_refl _)) capacity
  have eq : 20^n = 4^n * 5^n := Nat.mul_pow 4 5 n
  rw [eq, Nat.mul_left_comm] at f
  have h := Nat.le_of_mul_le_mul_left f (Nat.pow_pos (by decide))
  have pos : 0 < 5^n := Nat.pow_pos (by decide)
  exact (Nat.div_le_iff_le_mul pos).mpr (by omega)

theorem exact_integer (n : Nat) : 4^n * 17^n ≤ upperK n * 20^n := by
  have pos : 0 < 5^n := Nat.pow_pos (by decide)
  have u := (Nat.div_le_iff_le_mul pos).mp (Nat.le_refl (upperK n))
  rw [show 20^n = 4^n * 5^n from Nat.mul_pow 4 5 n,Nat.mul_left_comm]
  exact Nat.mul_le_mul_left _ (by omega)

end Orders
