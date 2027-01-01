import Budget

namespace Integrated
abbrev Pair := Bool × Bool

/-- Each launch index fixes the source and actual request. Hardware may vary
with round and internal memory. The request comes after the common cut. -/
structure Stage (α S : Type) where
  data : α → Pair
  ask : α → Bool
  take : Pair → S → S
  read : Bool → S → Option Bool
  keep : Bool → S → S
  take_inj : ∀ d x y, take d x = take d y → x = y
  keep_inj : ∀ r x y, keep r x = keep r y → x = y

variable {α S : Type}

def column (d : α → Bool) (reply : α → Option Bool) : Test α where
  right x := d x == (reply x).getD false
  credit x := reply x == some (d x)
  sound x h := by
    have hx := beq_iff_eq.mp h
    simp [hx]

def acquired (a : Stage α S) (s : α → S) (x : α) := a.take (a.data x) (s x)
def step (a : Stage α S) (s : α → S) (x : α) := a.keep (a.ask x) (acquired a s x)

def tests : List (Stage α S) → (α → S) → List (Test α)
  | [], _ => []
  | a::as, s =>
    column (fun x => (a.data x).1) (fun x => a.read false (acquired a s x)) ::
    column (fun x => (a.data x).2) (fun x => a.read true (acquired a s x)) ::
    tests as (step a s)

def finalStock : List (Stage α S) → (α → S) → α → S
  | [], s => s
  | a::as, s => finalStock as (step a s)

def queries (as : List (Stage α S)) (x : α) := as.map fun a => a.ask x
def messages (as : List (Stage α S)) (x : α) := as.map fun a => a.data x

private theorem inferBit (a b : Bool) (o : Option Bool)
    (h : (a == o.getD false) = (b == o.getD false)) : a = b := by
  cases a <;> cases b <;> cases o with
  | none => first | rfl | contradiction
  | some c => cases c <;> first | rfl | contradiction

theorem recover (as : List (Stage α S)) (s : α → S) (x y : α)
    (hq : queries as x = queries as y)
    (hz : finalStock as s x = finalStock as s y)
    (ht : ∀ t ∈ tests as s, t.right x = t.right y) :
    s x = s y ∧ messages as x = messages as y := by
  induction as generalizing s with
  | nil => exact ⟨hz,rfl⟩
  | cons a as ih =>
    simp only [queries,List.map_cons,List.cons.injEq] at hq
    rw [tests] at ht
    have rest := ih (step a s) hq.2 hz
      (fun t hm => ht t (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hm)))
    have he := rest.1
    simp only [step,hq.1] at he
    have hm := a.keep_inj _ _ _ he
    have h1 := ht _ (List.mem_cons_self ..)
    have h2 := ht _ (List.mem_cons_of_mem _ (List.mem_cons_self ..))
    simp only [column,hm] at h1 h2
    have hd := Prod.ext (inferBit _ _ _ h1) (inferBit _ _ _ h2)
    change a.data x = a.data y at hd
    unfold acquired at hm
    rw [hd] at hm
    exact ⟨a.take_inj _ _ _ hm, by change a.data x :: messages as x = a.data y :: messages as y; rw [hd, rest.2]⟩

theorem columns (as : List (Stage α S)) (s : α → S) :
    (tests as s).length = 2*as.length := by
  induction as generalizing s with
  | nil => rfl
  | cons a as ih =>
    simp only [tests,List.length_cons,ih]
    omega

/-- Positive counts on distinct launches. No independence or equal
capacity assumed here. Count the actual requests with the final stock. -/
theorem repeated (xs : List α) (c : α → Nat) (as : List (Stage α S)) (s : α → S)
    (slots : List (S × List Bool))
    (hn : xs.Nodup) (hc : ∀ x ∈ xs, 0 < c x)
    (cover : ∀ x ∈ xs, (finalStock as s x, queries as x) ∈ slots)
    (sep : ∀ x ∈ xs, ∀ y ∈ xs, s x = s y → messages as x = messages as y →
      queries as x = queries as y → x = y) :
    (mass xs c)^(mass xs c) * gains xs c (tests as s) ≤
      ((2*mass xs c)^(2*as.length) * slots.length)^(mass xs c) * geom xs c c := by
  rw [← columns as s]
  apply observation_budget xs c (fun x => (finalStock as s x, queries as x)) _ _ hn hc cover
  intro x hx y hy he ht
  have h := recover as s x y (Prod.mk.inj he).2 (Prod.mk.inj he).1 ht
  exact sep x hx y hy h.1 h.2 (Prod.mk.inj he).2

/-- One factor is exactly the integer normalization of 2^(N*g(h/N)).
Below chance it costs zero bits. -/
theorem clipped (n h : Nat) (hh : 2*h ≤ n) (hn : h ≤ n) :
    factor n h = n^n := by
  by_cases e : n = 2*h
  · have he : 2*(n-h) = n := by omega
    unfold factor bet
    rw [if_pos (by omega : n ≤ 2*h),if_pos (by omega : n ≤ 2*h)]
    simp only [if_true, Bool.false_eq_true, if_false,he,← e, ← Nat.pow_add, Nat.add_sub_of_le hn]
  · simp only [factor,bet,if_neg (by omega : ¬ n ≤ 2*h),← Nat.pow_add,Nat.add_sub_of_le hn]

theorem balanced_gains (xs : List α) (c : α → Nat) (ts : List (Test α)) (h : Nat)
    (eq : ∀ t ∈ ts, tally xs c t.credit = h) :
    gains xs c ts = factor (mass xs c) h ^ ts.length := by
  induction ts with
  | nil => simp [gains]
  | cons t ts ih =>
    rw [gains,eq t (by simp),ih (fun u hu => eq u (by simp [hu])),List.length_cons,Nat.pow_succ,Nat.mul_comm]

#print axioms repeated
#print axioms clipped
#print axioms balanced_gains
end Integrated
