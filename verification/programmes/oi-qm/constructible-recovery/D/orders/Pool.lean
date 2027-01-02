import Assemble
namespace Profiles
open Orders

/- Permutations of m names. The first k are offered. The first j priority
names have been missed. There are (m-j)! ways to finish a placement. -/
def choices (m k : Nat) : Nat → Nat
  | 0 => 1
  | j+1 => choices m k j * (m-j-k)

def live (m k j : Nat) := choices m k j * factorial (m-j)
def chosen (m k j : Nat) := choices m k j * k * factorial (m-j-1)

theorem reach {m k : Nat} (km : k ≤ m) (j : Nat) :
    choices m k j = 0 ∨ k ≤ m-j := by
  induction j with
  | zero => exact Or.inr km
  | succ j ih =>
    rw [choices]
    by_cases h : k ≤ m-(j+1)
    · exact Or.inr h
    · simp [show m-j-k=0 by omega]

theorem balance {m k j : Nat} (km : k ≤ m) (hj : j < m) :
    live m k j = chosen m k j + live m k (j+1) := by
  unfold live chosen
  rw [choices]
  rcases reach km j with z|h
  · simp [z]
  · rw [show m-(j+1) = m-j-1 by omega,← Nat.add_mul,← Nat.mul_add,
        Nat.add_sub_of_le h, Nat.mul_assoc]
    have q : factorial (m-j) = (m-j)*factorial (m-j-1) := by
      cases e : m-j with
      | zero => omega
      | succ x => simp [factorial]
    rw [q]

theorem live_zero {m k : Nat} (km : k ≤ m) (lo : 0 < k) : live m k m = 0 := by
  have h := reach km m
  simp [live,show choices m k m = 0 by omega]

theorem hit_id {m j : Nat} (k : Nat) (hj : j < m) :
    live m k j * k = (m-j) * chosen m k j := by
  have q : factorial (m-j) = (m-j)*factorial (m-j-1) := by
    cases e : m-j with
    | zero => omega
    | succ x => simp [factorial]
  unfold live chosen
  rw [q]
  ac_rfl

def alloc (m K a j : Nat) := a * ((m-K%m) * chosen m (K/m) j + K%m * chosen m (K/m+1) j)
def escrow (m K a j : Nat) := a * ((m-K%m) * live m (K/m) j + K%m * live m (K/m+1) j)

theorem sizes {m K : Nat} (pos : 0 < m) (lo : m ≤ K) (hi : K ≤ m*m) :
    1 ≤ K/m ∧ K/m ≤ m ∧ (K%m = 0 ∨ K/m+1 ≤ m) := by
  have q := (Nat.le_div_iff_mul_le pos).mpr (show 1*m ≤ K by omega)
  have f := (Nat.div_le_iff_le_mul pos).mpr (show K ≤ m*m+m-1 by omega)
  refine ⟨q,f,?_⟩
  by_cases e : K/m = m
  · have u := Nat.mod_add_div K m
    rw [e] at u
    omega
  · omega

theorem book_keep {m K : Nat} (pos : 0 < m) (lo : m ≤ K) (hi : K ≤ m*m) (a j : Nat)
    (hj : j ≤ m) :
    pref (alloc m K a) j + escrow m K a j = a * (m * factorial m) := by
  obtain ⟨_,f,u⟩ := sizes pos lo hi
  induction j with
  | zero =>
    simp only [pref,escrow,live,choices,Nat.sub_zero,Nat.one_mul,Nat.zero_add]
    rw [← Nat.add_mul,Nat.sub_add_cancel (Nat.le_of_lt (Nat.mod_lt K pos))]
  | succ j ih =>
    have g := ih (by omega)
    rw [← g,pref,Nat.add_assoc]
    apply congrArg
    unfold escrow alloc
    rw [balance f hj]
    rcases u with z | q
    · rw [z]; simp [Nat.mul_add]
    rw [balance q hj]
    simp only [Nat.mul_add]
    ac_rfl

theorem weighted {m K : Nat} (pos : 0 < m) (a : Nat) :
    m * alloc m K a 0 = a * (factorial m * K) := by
  have eq : ∀ k, m * chosen m k 0 = factorial m * k := by
    intro k; simpa [live,choices] using (hit_id k (j:=0) pos).symm
  have e : (m-K%m)*(K/m) + K%m*(K/m+1) = K := by
    rw [Nat.mul_add,Nat.mul_one,← Nat.add_assoc,← Nat.add_mul,
        Nat.sub_add_cancel (Nat.le_of_lt (Nat.mod_lt K pos)),Nat.add_comm,Nat.mod_add_div]
  unfold alloc
  rw [Nat.mul_left_comm m a,Nat.mul_add m,Nat.mul_left_comm m (m-K%m),
    Nat.mul_left_comm m (K%m),eq,eq]
  apply congrArg
  calc
    _ = factorial m * ((m-K%m)*(K/m) + K%m*(K/m+1)) := by rw [Nat.mul_add (factorial m) ((m-K%m)*(K/m))]; ac_rfl
    _ = _ := by rw [e]

theorem size_exact (n : Nat) : 2^n ≤ upperK n ∧ upperK n ≤ 2^n * 2^n := by
  have p : 0 < 5^n := Nat.pow_pos (by decide)
  constructor
  · apply (Nat.le_div_iff_mul_le p).mpr
    rw [← Nat.mul_pow]
    have u := Nat.pow_le_pow_left (show 2*5 ≤ 17 by decide) n
    omega
  · apply (Nat.div_le_iff_le_mul p).mpr
    rw [← Nat.mul_pow,← Nat.mul_pow]
    have u := Nat.pow_le_pow_left (show 17 ≤ 2*2*5 by decide) n
    omega

def full (n : Nat) := alloc (2^n) (upperK n) (20^n)

theorem book_counts (n : Nat) : Book n (den n) (full n) := by
  let m := 2^n
  let K := upperK n
  have p : 0 < m := Nat.pow_pos (by decide)
  obtain ⟨lo,hi⟩ := size_exact n
  change m ≤ K at lo
  change K ≤ m*m at hi
  have D : den n = 20^n * (m * factorial m) := Nat.mul_comm _ _
  have keep := book_keep p lo hi (20^n)
  constructor
  · have u := keep m (Nat.le_refl _)
    obtain ⟨a,b,c⟩ := sizes p lo hi
    unfold escrow at u
    rw [live_zero b a] at u
    rw [D]
    change pref (alloc m K (20^n)) m = _
    rcases c with z|q
    · simp [z] at u
      exact u
    rw [live_zero q (by omega)] at u
    simpa only [Nat.mul_zero,Nat.zero_add,Nat.add_zero] using u
  · have h : 4^n = m*m := Nat.mul_pow 2 2 n
    rw [D,h]
    change m*m*alloc m K (20^n) 0 = _ * K
    rw [Nat.mul_assoc m m, weighted p]
    ac_rfl
  · intro j _ hj
    change j < m at hj
    have u := keep j (by omega)
    rw [D,← u]
    change (_ + _ - pref (alloc m K (20^n)) j) * (K/m) ≤ (m-j) * alloc m K (20^n) j
    rw [Nat.add_sub_cancel_left]
    unfold escrow alloc
    rw [Nat.mul_assoc,Nat.mul_left_comm (m-j) (20^n)]
    apply Nat.mul_le_mul_left
    rw [Nat.add_mul,Nat.mul_add (m-j),Nat.mul_assoc,Nat.mul_assoc (K%m),hit_id _ hj]
    apply Nat.add_le_add
    · exact Nat.le_of_eq (by ac_rfl)
    · have f := Nat.mul_le_mul_left (live m (K/m+1) j) (Nat.le_succ (K/m))
      rw [hit_id _ hj] at f
      rw [Nat.mul_left_comm (m-j) (K%m)]
      exact Nat.mul_le_mul_left _ f

end Profiles
