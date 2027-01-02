import Group
namespace Orders

/-- A finite bag of shared seeds, each selecting a permutation of ranks. -/
structure Order (m : Nat) where
  atRank : Nat → Nat
  bounded : ∀ k, k < m → atRank k < m
  one : ∀ i j, i < m → j < m → atRank i = atRank j → i = j
  onto : ∀ k, k < m → ∃ i, i < m ∧ atRank i = k

def unitOrder (m : Nat) : Order m where
  atRank := id
  bounded := fun _ h => h
  one := fun _ _ _ _ e => e
  onto := fun k h => ⟨k,h,rfl⟩

def swap {m : Nat} (i j : Nat) (h : i < j) (g : j < m) (p : Order m) : Order m where
  atRank x := exchange i j (p.atRank x)
  bounded x hx := by
    have b := p.bounded x hx
    unfold exchange
    repeat' first | omega | split
  one x y hx hy eq := by
    apply p.one x y hx hy
    simpa only [exchange_twice] using congrArg (exchange i j) eq
  onto k hk := by
    have q : exchange i j k < m := by
      unfold exchange
      repeat' first | omega | split
    obtain ⟨x,hx,hk⟩ := p.onto _ q
    exact ⟨x,hx,by rw [hk,exchange_twice]⟩

abbrev Bag (m : Nat) := List (Order m)
def weight {m : Nat} (L : Bag m) (a : Row) (k : Nat) :=
  (L.map fun o => a (o.atRank k)).sum

theorem seed {a b : Row} {m : Nat} (runs : Runs m a b) :
    ∃ L : Bag m, 0 < L.length ∧ ∀ k, k < m → weight L a k = L.length * b k := by
  induction runs with
  | @same a b same =>
    exact ⟨[unitOrder m],by simp,fun k hk => by simp [weight,unitOrder,same k hk]⟩
  | @lottery a b c i j d h g pos step _ ih =>
    obtain ⟨L,lo,out⟩ := ih
    let lift := fun p : Order m => swap i j h g p :: List.replicate (d-1) p
    have len : ∀ S : Bag m, (S.flatMap lift).length = d*S.length := by
      intro S
      induction S with
      | nil => simp
      | cons p s ih =>
        rw [List.flatMap_cons,List.length_append,ih,List.length_cons,List.length_cons,Nat.mul_succ]
        rw [List.length_replicate]
        omega
    refine ⟨L.flatMap lift,by rw [len]; exact Nat.mul_pos pos lo,?_⟩
    intro k hk
    have rep : ∀ (u x : Nat), (List.replicate u x).sum = u*x := by
      intro u x
      induction u with
      | zero => simp
      | succ u ih => simp [List.replicate_succ,ih,Nat.succ_mul,Nat.add_comm]
    have w : ∀ (S : Bag m), weight (S.flatMap lift) a k = d * weight S b k := by
      intro S
      induction S with
      | nil => simp [weight]
      | cons p s ih =>
        have f := step (p.atRank k) (p.bounded k hk)
        unfold weight at ih ⊢
        rw [List.flatMap_cons,List.map_append,List.sum_append,ih]
        simp only [List.map_cons,
          List.sum_cons,lift,List.map_replicate,rep,swap,Nat.mul_add]
        omega
    rw [w,out k hk,len,Nat.mul_assoc]

theorem exact_bag (n : Nat) :
    ∃ L : Bag (2^n), 0 < L.length ∧
      ∀ k, k < 2^n → weight L (Profiles.full n) k = L.length * Profiles.law n k :=
  seed (Profiles.exact_orders n)

end Orders
