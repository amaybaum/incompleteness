import Repeated

namespace Integrated
variable {α β S : Type}

def countAcross (xs : List α) (c : α → Nat) (f : Test α → α → Bool) :
    List (Test α) → Nat
  | [] => 0
  | t::ts => tally xs c (f t) + countAcross xs c f ts

private theorem count_bound (xs : List α) (c : α → Nat) (ts : List (Test α)) :
    countAcross xs c Test.credit ts ≤ countAcross xs c Test.right ts ∧
    countAcross xs c Test.right ts ≤ ts.length * mass xs c := by
  induction ts with
  | nil => simp [countAcross]
  | cons t ts ih =>
    simp only [countAcross,List.length_cons,Nat.succ_mul]
    exact ⟨Nat.add_le_add (tally_mono xs c t) ih.1,
      by rw [Nat.add_comm _ (mass xs c)]; exact Nat.add_le_add (tally_le xs c _) ih.2⟩

private theorem constant_ticket (xs : List α) (c : α → Nat) (ts : List (Test α)) (h : Nat) :
    geom xs c (ticket (mass xs c) (fun _ => h) ts) =
      bet (mass xs c) h true ^ countAcross xs c Test.right ts *
      bet (mass xs c) h false ^ (ts.length * mass xs c - countAcross xs c Test.right ts) := by
  induction ts with
  | nil =>
    simp [ticket,countAcross,geom]
    induction xs with
    | nil => rfl
    | cons x xs ih => simp [ih]
  | cons t ts ih =>
    let b := bet (mass xs c) h
    let w := ticket (mass xs c) (fun _ => h) ts
    change geom xs c (fun x => b (t.right x)*w x) = _
    rw [geom_mul xs c (fun x => b (t.right x)) w,two_costs xs c t.right b]
    unfold w b
    rw [ih, List.length_cons, Nat.succ_mul, countAcross]
    have ht := tally_le xs c t.right
    have hs := (count_bound xs c ts).2
    have eq : ts.length * mass xs c + mass xs c -
        (tally xs c t.right + countAcross xs c Test.right ts) =
      (mass xs c - tally xs c t.right) +
      (ts.length * mass xs c - countAcross xs c Test.right ts) := by omega
    rw [eq,Nat.pow_add,Nat.pow_add]
    ac_rfl

private theorem aggregate (n m h k : Nat) (hb : h ≤ n) (hk : m*h ≤ k) (ku : k ≤ m*n) :
    factor n h ^ m ≤ bet n h true ^ k * bet n h false ^ (m*n-k) := by
  let a := bet n h true
  let b := bet n h false
  have le : b ≤ a := by
    unfold a b bet
    by_cases t : n ≤ 2*h <;> simp [t] <;> omega
  have eq : (n-h)*m = k-m*h+(m*n-k) := by
    rw [Nat.mul_comm (n-h),Nat.mul_sub]; omega
  unfold factor
  rw [Nat.mul_pow,← Nat.pow_mul,← Nat.pow_mul,eq,Nat.pow_add,← Nat.mul_assoc]
  apply Nat.mul_le_mul_right
  apply Nat.le_trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left le (k-m*h)))
  rw [← Nat.pow_add, Nat.mul_comm h,Nat.add_sub_of_le hk]
  exact Nat.le_refl _

/-- A lower bound h/N on the pooled average of the distinct marginal
success rates suffices. No common value is required across the columns. -/
theorem mean_budget (xs : List α) (c : α → Nat) (z : α → β) (ys : List β)
    (ts : List (Test α)) (hn : xs.Nodup) (hc : ∀ x ∈ xs, 0 < c x)
    (cover : ∀ x ∈ xs, z x ∈ ys) (hu : uniqueCode xs z ts)
    (h : Nat) (hb : h ≤ mass xs c)
    (hs : ts.length * h ≤ countAcross xs c Test.credit ts) :
    (mass xs c)^(mass xs c) * factor (mass xs c) h ^ ts.length ≤
      ((2*mass xs c)^ts.length * ys.length)^(mass xs c) * geom xs c c := by
  have q := pack (mass xs c) (fun _ => h) (fun _ => hb) xs z ys ts hn cover hu
  have r := coding xs c _ _ hc q
  rw [constant_ticket] at r
  have bounds := count_bound xs c ts
  exact Nat.le_trans (Nat.mul_le_mul_left _
    (aggregate _ _ _ _ hb (Nat.le_trans hs bounds.1) bounds.2)) r

theorem repeated_mean (xs : List α) (c : α → Nat) (as : List (Stage α S)) (s : α → S)
    (slots : List (S × List Bool))
    (hn : xs.Nodup) (hc : ∀ x ∈ xs, 0 < c x)
    (cover : ∀ x ∈ xs, (finalStock as s x, queries as x) ∈ slots)
    (sep : ∀ x ∈ xs, ∀ y ∈ xs, s x = s y → messages as x = messages as y →
      queries as x = queries as y → x = y)
    (h : Nat) (hb : h ≤ mass xs c)
    (hs : 2*as.length * h ≤ countAcross xs c Test.credit (tests as s)) :
    (mass xs c)^(mass xs c) * factor (mass xs c) h ^ (2*as.length) ≤
      ((2*mass xs c)^(2*as.length) * slots.length)^(mass xs c) * geom xs c c := by
  rw [← columns as s] at hs ⊢
  refine mean_budget xs c (fun x => (finalStock as s x, queries as x))
    slots (tests as s) hn hc cover ?_ h hb hs
  intro x hx y hy he ht
  have hi := recover as s x y (Prod.mk.inj he).2 (Prod.mk.inj he).1 ht
  exact sep x hx y hy hi.1 hi.2 (Prod.mk.inj he).2

#print axioms mean_budget
#print axioms repeated_mean
end Integrated
