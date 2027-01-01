import Std

/- Entries are densities K·p times a common clearing denominator.
   All profiles use a common refinement of the uniform base measure.
   Each average is exact in these units. -/
namespace OrgC.Profile

def mass : List Nat → Nat
  | [] => 0
  | x :: xs => x + mass xs

def tail (b : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => x - b + tail b xs

/-- Finite chains of shuffling and exact block averaging. No premise
    about a decoder or the performance of any device occurs here. -/
inductive Mix : List Nat → List Nat → Prop where
  | perm {xs ys : List Nat} (h : xs.Perm ys) : Mix xs ys
  | average (xs : List Nat) (m : Nat) (h : mass xs = xs.length * m) :
      Mix xs (List.replicate xs.length m)
  | join {xs ys us vs : List Nat} : Mix xs ys → Mix us vs → Mix (xs ++ us) (ys ++ vs)
  | chain {xs ys zs : List Nat} : Mix xs ys → Mix ys zs → Mix xs zs

theorem byPerm (b : Nat) {xs ys : List Nat} (h : xs.Perm ys) :
    tail b xs = tail b ys := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp only [tail, ih]
  | swap x y l => simp only [tail]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem byAppend (b : Nat) (xs ys : List Nat) :
    tail b (xs ++ ys) = tail b xs + tail b ys := by
  induction xs with
  | nil => simp [tail]
  | cons a l ih => simp [tail, ih, Nat.add_assoc]

theorem byReplication (b m n : Nat) :
    tail b (List.replicate n m) = n * (m - b) := by
  induction n with
  | zero => simp [tail]
  | succ n ih => simp [List.replicate_succ, tail, ih, Nat.succ_mul, Nat.add_comm]

theorem centered (b : Nat) (xs : List Nat) :
    mass xs ≤ tail b xs + xs.length * b := by
  induction xs with
  | nil => simp [mass]
  | cons a l ih =>
    simp only [tail, mass, List.length_cons, Nat.succ_mul]
    omega

/-- Integrated excess decreases through every finite chain. -/
theorem monotone (b : Nat) {xs ys : List Nat} (h : Mix xs ys) :
    tail b ys ≤ tail b xs := by
  induction h with
  | perm p => rw [byPerm b p]; exact Nat.le_refl _
  | average xs m h =>
    rw [byReplication, Nat.mul_sub, ← h]
    have := centered b xs
    omega
  | join _ _ ih1 ih2 =>
    rw [byAppend, byAppend]
    exact Nat.add_le_add ih1 ih2
  | chain _ _ ih1 ih2 => exact Nat.le_trans ih2 ih1

theorem subTail (b : Nat) {us ys : List Nat} (h : us.Sublist ys) :
    tail b us ≤ tail b ys := by
  induction h with
  | slnil => exact Nat.le_refl _
  | cons x h ih => simp only [tail]; omega
  | cons_cons x h ih => simp only [tail]; omega

/-- Every selected sublist of a reachable profile is capped by the
    initial profile and the number of selected positions alone. -/
theorem cut (b : Nat) {xs ys us : List Nat} (h : Mix xs ys) (s : us.Sublist ys) :
    mass us ≤ tail b xs + us.length * b := by
  have := centered b us
  have := subTail b s
  have := monotone b h
  omega

#print axioms byPerm
#print axioms byAppend
#print axioms byReplication
#print axioms centered
#print axioms monotone
#print axioms subTail
#print axioms cut
end OrgC.Profile
