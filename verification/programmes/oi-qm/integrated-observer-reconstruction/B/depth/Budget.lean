import Coding

namespace Integrated
variable {α β : Type}

/-- A coordinate records correctness after completing missing replies,
and credit actually earned. True credit implies correctness. -/
structure Test (α : Type) where
  right : α → Bool
  credit : α → Bool
  sound : ∀ x, credit x = true → right x = true

def tally (xs : List α) (c : α → Nat) (p : α → Bool) :=
  mass xs (fun x => if p x then c x else 0)

theorem tally_le (xs : List α) (c : α → Nat) (p : α → Bool) :
    tally xs c p ≤ mass xs c := by
  induction xs with
  | nil => simp [mass,tally]
  | cons x xs ih =>
    simp only [tally,mass,List.map_cons,List.sum_cons] at *
    split <;> omega

theorem tally_mono (xs : List α) (c : α → Nat) (t : Test α) :
    tally xs c t.credit ≤ tally xs c t.right := by
  induction xs with
  | nil => simp [tally,mass]
  | cons x xs ih =>
    simp only [tally,mass,List.map_cons,List.sum_cons] at *
    cases h : t.credit x
    · simp; omega
    · simp [t.sound x h]; exact ih

def bet (n h : Nat) (b : Bool) : Nat :=
  if n ≤ 2*h then if b then 2*h else 2*(n-h) else n

def factor (n h : Nat) : Nat :=
  bet n h true ^ h * bet n h false ^ (n-h)

def gains (xs : List α) (c : α → Nat) : List (Test α) → Nat
  | [] => 1
  | t::ts => factor (mass xs c) (tally xs c t.credit) * gains xs c ts

def ticket (n : Nat) (h : Test α → Nat) : List (Test α) → α → Nat
  | [], _ => 1
  | t::ts, x => bet n (h t) (t.right x) * ticket n h ts x

theorem geom_mul (xs : List α) (c v w : α → Nat) :
    geom xs c (fun x => v x * w x) = geom xs c v * geom xs c w := by
  induction xs with
  | nil => simp [geom]
  | cons x xs ih =>
    simp only [geom,List.map_cons,List.prod_cons,Nat.mul_pow] at *
    rw [ih]; ac_rfl

theorem two_costs (xs : List α) (c : α → Nat) (p : α → Bool) (f : Bool → Nat) :
    geom xs c (fun x => f (p x)) =
      f true ^ tally xs c p * f false ^ (mass xs c - tally xs c p) := by
  induction xs with
  | nil => simp [geom,tally,mass]
  | cons x xs ih =>
    have ht := tally_le xs c p
    cases he : p x
    · have eq : c x + mass xs c - (0+tally xs c p) = c x + (mass xs c - tally xs c p) := by omega
      change f (p x) ^ c x * geom xs c (fun x => f (p x)) =
        f true ^ ((if p x then c x else 0)+tally xs c p) *
        f false ^ (c x+mass xs c-((if p x then c x else 0)+tally xs c p))
      rw [ih,he,if_neg (by decide : ¬false = true),eq,Nat.zero_add,Nat.pow_add]
      ac_rfl
    · change f (p x) ^ c x * geom xs c (fun x => f (p x)) =
        f true ^ ((if p x then c x else 0)+tally xs c p) *
        f false ^ (c x+mass xs c-((if p x then c x else 0)+tally xs c p))
      rw [ih,he,if_pos rfl,Nat.add_sub_add_left,Nat.pow_add]
      ac_rfl

theorem prefer_right (n h k : Nat) (hk : h ≤ k) (kn : k ≤ n) :
    factor n h ≤ bet n h true ^ k * bet n h false ^ (n-k) := by
  have le : bet n h false ≤ bet n h true := by
    unfold bet
    by_cases a : n ≤ 2*h <;> simp [a] <;> omega
  have f : n-h = (k-h) + (n-k) := by omega
  unfold factor
  rw [f,Nat.pow_add,← Nat.mul_assoc]
  apply Nat.mul_le_mul_right
  apply Nat.le_trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left le (k-h)))
  rw [← Nat.pow_add,Nat.add_sub_of_le hk]
  exact Nat.le_refl _

theorem lower (xs : List α) (c : α → Nat) (ts : List (Test α)) :
    gains xs c ts ≤
      geom xs c (ticket (mass xs c) (fun t => tally xs c t.credit) ts) := by
  induction ts with
  | nil =>
    have h : geom xs c (fun _ => 1) = 1 := by
      induction xs with
      | nil => rfl
      | cons x xs ih => simp [geom] at *; exact ih
    simp [gains,ticket,h]
  | cons t ts ih =>
    let w := ticket (mass xs c) (fun u => tally xs c u.credit) ts
    let b := bet (mass xs c) (tally xs c t.credit)
    change _ ≤ geom xs c (fun x => b (t.right x) * w x)
    rw [geom_mul xs c (fun x => b (t.right x)) w, two_costs xs c t.right b, gains]
    exact Nat.mul_le_mul (prefer_right _ _ _ (tally_mono xs c t) (tally_le xs c _)) ih

/-- A device can leave any transcript, provided equal transcripts and
completed error patterns identify the same launch on the stated support. -/
def uniqueCode (xs : List α) (z : α → β) (ts : List (Test α)) :=
  ∀ x ∈ xs, ∀ y ∈ xs, z x = z y →
    (∀ t ∈ ts, t.right x = t.right y) → x = y

private theorem slots (xs : List α) (z : α → β) (ys : List β) (hn : xs.Nodup)
    (cover : ∀ x ∈ xs, z x ∈ ys) (hu : uniqueCode xs z []) :
    xs.length ≤ ys.length := by
  induction xs generalizing ys with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨l,r,hr⟩ := List.mem_iff_append.mp (cover x (by simp))
    have hc : ∀ y ∈ xs, z y ∈ l++r := by
      intro y hy
      have hit := cover y (by simp [hy])
      rw [hr,List.mem_append,List.mem_cons] at hit
      rcases hit with h|h|h
      · exact List.mem_append_left _ h
      · have bad := hu y (by simp [hy]) x (by simp) h (by simp)
        exact False.elim ((List.nodup_cons.mp hn).1 (bad ▸ hy))
      · exact List.mem_append_right _ h
    have step := ih (l++r) (List.nodup_cons.mp hn).2 hc
      (fun a ha b hb => hu a (by simp [ha]) b (by simp [hb]))
    simp only [hr,List.length_append,List.length_cons] at *
    omega

private theorem split_mass (xs : List α) (p : α → Bool) (w : α → Nat) (f : Bool → Nat) :
    mass xs (fun x => f (p x)*w x) = f true * mass (xs.filter p) w +
      f false * mass (xs.filter fun x => !(p x)) w := by
  induction xs with
  | nil => simp [mass]
  | cons x xs ih =>
    cases h : p x <;> simp [h,mass,Nat.mul_add] at * <;> omega

theorem pack (n : Nat) (h : Test α → Nat) (hb : ∀ t, h t ≤ n)
    (xs : List α) (z : α → β) (ys : List β) (ts : List (Test α)) (hn : xs.Nodup)
    (cover : ∀ x ∈ xs, z x ∈ ys) (hu : uniqueCode xs z ts) :
    mass xs (ticket n h ts) ≤ (2*n)^ts.length * ys.length := by
  induction ts generalizing xs with
  | nil =>
    have h1 : mass xs (ticket n h []) = xs.length := by
      clear hn cover hu
      induction xs with
      | nil => rfl
      | cons x xs ih => simp [mass,ticket] at *; omega
    simp [h1]
    exact slots xs z ys hn cover hu
  | cons t ts ih =>
    let P := (2*n)^ts.length * ys.length
    have each (p : α → Bool) (v : Bool) (hval : ∀ x, p x = true → t.right x = v) :
        mass (xs.filter p) (ticket n h ts) ≤ P := by
      apply ih _ (hn.filter p)
      · exact fun x hx => cover x (List.mem_filter.mp hx).1
      · intro x hx y hy eq he
        obtain ⟨mx,px⟩ := List.mem_filter.mp hx
        obtain ⟨my,py⟩ := List.mem_filter.mp hy
        apply hu x mx y my eq
        intro s hs
        rcases List.mem_cons.mp hs with rfl|hs
        · exact (hval x px).trans (hval y py).symm
        · exact he s hs
    let b := bet n (h t)
    have total : b true + b false = 2*n := by
      have := hb t
      unfold b bet
      by_cases a : n ≤ 2*(h t) <;> simp [a] <;> omega
    change mass xs (fun x => b (t.right x) * ticket n h ts x) ≤ _
    rw [split_mass xs t.right _ b]
    apply Nat.le_trans (Nat.add_le_add
      (Nat.mul_le_mul_left _ (each t.right true (by simp)))
      (Nat.mul_le_mul_left _ (each (fun x => !(t.right x)) false (by simp))))
    rw [← Nat.add_mul,total,List.length_cons,Nat.pow_succ]
    exact Nat.le_of_eq (by unfold P; ac_rfl)

/-- Exponential form of the finite repeated-guess bound, with arbitrary
positive integer row multiplicities and missed replies counted against yield. -/
theorem observation_budget (xs : List α) (c : α → Nat) (z : α → β) (ys : List β)
    (ts : List (Test α)) (hn : xs.Nodup) (hc : ∀ x ∈ xs, 0 < c x)
    (cover : ∀ x ∈ xs, z x ∈ ys) (hu : uniqueCode xs z ts) :
    (mass xs c)^(mass xs c) * gains xs c ts ≤
      ((2*mass xs c)^ts.length * ys.length)^(mass xs c) * geom xs c c := by
  let h := fun t : Test α => tally xs c t.credit
  have q := pack (mass xs c) h (fun t => tally_le xs c t.credit) xs z ys ts hn cover hu
  exact Nat.le_trans (Nat.mul_le_mul_left _ (lower xs c ts)) (coding xs c _ _ hc q)

#print axioms observation_budget
end Integrated
