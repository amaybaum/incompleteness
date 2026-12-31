import Std

/- Count first hits, allowing earlier exits to become unrecognizable.
   List entries may repeat to represent integer weights. A single result
   is none, some false (a miss on an attempted delivery) or some true. -/
namespace Arrival

variable {α : Type}

def total (xs : List α) (f : α → Nat) := (xs.map f).sum

theorem total_add (xs : List α) (f g : α → Nat) :
    total xs (fun x => f x + g x) = total xs f + total xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [total, List.map_cons, List.sum_cons] at *
    omega

theorem total_scale (xs : List α) (k : Nat) (f : α → Nat) :
    total xs (fun x => k * f x) = k * total xs f := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
    simp only [total, List.map_cons, List.sum_cons, Nat.mul_add] at *
    rw [ih]

theorem total_le (xs : List α) {f g : α → Nat} (h : ∀ x ∈ xs, f x ≤ g x) :
    total xs f ≤ total xs g := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons x xs ih =>
    exact Nat.add_le_add (h x (by simp)) (ih fun y hy => h y (by simp [hy]))

theorem total_eq (xs : List α) {f g : α → Nat} (h : ∀ x ∈ xs, f x = g x) :
    total xs f = total xs g := by
  apply Nat.le_antisymm
  · exact total_le xs fun x hx => by rw [h x hx]; exact Nat.le_refl _
  · exact total_le xs fun x hx => by rw [h x hx]; exact Nat.le_refl _

theorem total_one (xs : List α) : total xs (fun _ => 1) = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [total,List.map_cons,List.sum_cons,List.length_cons] at *
    omega

/-- At most r later hits after a first hit. The p largest weights
    among n opportunities, with truncation when p exceeds n. -/
def fuel (r : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | _+1, 0 => 0
  | n+1, p+1 => 1 + fuel r n r + fuel r n p

def weight (r n : Nat) := 1 + fuel r n r

theorem fuel_mono (r n p : Nat) : fuel r n p ≤ fuel r (n+1) p := by
  induction n generalizing p with
  | zero => simp [fuel]
  | succ n ih =>
    cases p with
    | zero => simp [fuel]
    | succ p =>
      simp only [fuel]
      exact Nat.add_le_add (Nat.add_le_add_left (ih _) _) (ih _)

theorem fuel_zero (r n : Nat) : fuel r n 0 = 0 := by cases n <;> rfl

theorem weight_once (n : Nat) : weight 1 n = n + 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [weight, fuel, fuel_zero] at *
    omega

theorem unrestricted (n r p : Nat) (hr : n ≤ r) (hp : n ≤ p) :
    1 + fuel r n p = 2 ^ n := by
  induction n generalizing p with
  | zero => rfl
  | succ n ih =>
    cases p with
    | zero => omega
    | succ p =>
      rw [fuel, Nat.pow_succ]
      have a := ih r (by omega) (by omega)
      have b := ih p (by omega) (by omega)
      omega

abbrev Test (α : Type) := α → Option Bool
def count (b : Bool) (t : Test α) (x : α) : Nat :=
  if t x = some b then 1 else 0

def hit (t : Test α) (x : α) := count true t x + count false t x

def first : List (Test α) → Test α
  | [], _ => none
  | t :: ts, x => match t x with
    | none => first ts x
    | some b => some b

def visits (ts : List (Test α)) (x : α) := ts.countP (fun t => (t x).isSome)

def Half (xs : List α) (t : Test α) :=
  total xs (count true t) ≤ total xs (count false t)

def score (r : Nat) (b : Bool) : List (Test α) → α → Nat
  | [], _ => 0
  | t :: ts, x => weight r ts.length * count b t x + score r b ts x

theorem score_limit (x : α) (ts : List (Test α)) (r p : Nat) (b : Bool)
    (h : visits ts x ≤ p) : score r b ts x ≤ fuel r ts.length p := by
  induction ts generalizing p with
  | nil => simp [score, fuel]
  | cons t ts ih =>
    simp only [visits, List.countP_cons] at h
    cases e : t x with
    | none =>
      simp [e] at h
      simpa [score, count, e] using Nat.le_trans (ih p h) (fuel_mono r ts.length p)
    | some c =>
      simp [e] at h
      cases p with
      | zero => omega
      | succ p =>
        have q := ih p (by unfold visits; omega)
        rw [score,List.length_cons,fuel]
        exact Nat.add_le_add (by simp [weight, count, e]; split <;> simp) q

theorem score_half (xs : List α) (ts : List (Test α)) (r : Nat)
    (h : ∀ t ∈ ts, Half xs t) :
    total xs (score r true ts) ≤ total xs (score r false ts) := by
  induction ts with
  | nil => exact Nat.le_refl _
  | cons t ts ih =>
    simp only [List.mem_cons, or_imp, forall_and, forall_eq] at h
    change total xs (fun x => weight r ts.length * count true t x + score r true ts x)
      ≤ total xs (fun x => weight r ts.length * count false t x + score r false ts x)
    rw [total_add, total_add, total_scale, total_scale]
    exact Nat.add_le_add (Nat.mul_le_mul_left _ h.1) (ih h.2)

/-- A correct first hit has one unit more weight than all possible
    later failures. At most twice the initial weight pays for an error. -/
theorem per_start (x : α) (ts : List (Test α)) (r W : Nat)
    (h : visits ts x ≤ r+1) (hw : weight r (ts.length-1) ≤ W) :
    hit (first ts) x + score r false ts x ≤
      score r true ts x + 2 * W * count false (first ts) x := by
  induction ts with
  | nil => simp [score,hit,count,first]
  | cons t ts ih =>
    simp only [visits, List.countP_cons] at h
    simp only [List.length_cons,Nat.add_sub_cancel] at hw
    cases e : t x with
    | none =>
      simp [e] at h
      have am : fuel r (ts.length - 1) r ≤ fuel r ts.length r := by
        cases ts.length with
        | zero => exact Nat.le_refl _
        | succ n => exact fuel_mono _ _ _
      have w : weight r (ts.length-1) ≤ W :=
        Nat.le_trans (Nat.add_le_add_left am _) hw
      simpa [score,hit,first,count,e] using ih h w
    | some b =>
      simp [e] at h
      have lim := score_limit x ts r r false h
      unfold weight at hw
      cases b <;> simp [score, hit, count, first, e, weight] <;> omega

/-- General finite first-hit bound with r extra visits allowed per start. -/
theorem recurrence (xs : List α) (ts : List (Test α)) (r : Nat)
    (half : ∀ t ∈ ts, Half xs t) (cap : ∀ x ∈ xs, visits ts x ≤ r+1) :
    total xs (hit (first ts)) ≤
      2 * weight r (ts.length - 1) * total xs (count false (first ts)) := by
  have h := total_le xs fun x hx =>
    per_start x ts r _ (cap x hx) (Nat.le_refl _)
  rw [total_add, total_add, total_scale] at h
  have hh := score_half xs ts r half
  omega

theorem certified (xs : List α) (ts : List (Test α))
    (half : ∀ t ∈ ts, Half xs t) (cap : ∀ x ∈ xs, visits ts x ≤ 1) :
    Half xs (first ts) := by
  have h := recurrence xs ts 0 half cap
  unfold hit at h
  rw [total_add] at h
  simp only [weight,fuel_zero] at h
  unfold Half
  omega

theorem no_hits (xs : List α) : total xs (hit (first [])) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change hit (first []) x + total xs (hit (first [])) = 0
    rw [ih]; rfl

theorem one_reentry (xs : List α) (ts : List (Test α))
    (half : ∀ t ∈ ts, Half xs t) (cap : ∀ x ∈ xs, visits ts x ≤ 2) :
    total xs (hit (first ts)) ≤
      2 * ts.length * total xs (count false (first ts)) := by
  cases ts with
  | nil => rw [no_hits]; exact Nat.zero_le _
  | cons t ts =>
    simpa [weight_once] using recurrence xs (t :: ts) 1 half cap

theorem time_limit (xs : List α) (ts : List (Test α)) (half : ∀ t ∈ ts, Half xs t) :
    total xs (hit (first ts)) ≤
      2 ^ ts.length * total xs (count false (first ts)) := by
  cases ts with
  | nil => rw [no_hits]; exact Nat.zero_le _
  | cons t ts =>
    have cap : ∀ x ∈ xs, visits (t :: ts) x ≤ ts.length+1 :=
      fun _ _ => List.countP_le_length
    have h := recurrence xs (t :: ts) ts.length half cap
    simp only [List.length_cons, Nat.add_sub_cancel, weight] at h
    rw [unrestricted _ _ _ (Nat.le_refl _) (Nat.le_refl _)] at h
    rwa [List.length_cons, Nat.pow_succ, Nat.mul_comm _ 2]

/-- The smallest positive flag event has mass at least 1 / denominator. -/
def Floor (xs : List α) (denominator : Nat) (t : Test α) :=
  (∃ x ∈ xs, t x ≠ none) → xs.length ≤ denominator * total xs (hit t)

theorem event_step (xs : List α) (t : Test α) (ts : List (Test α)) (d : Nat)
    (b : Half xs t) (atom : Floor xs d t)
    (tail : total xs (hit (first ts)) ≤ 2 * d * total xs (count false (first ts))) :
    total xs (hit (first (t :: ts))) ≤ 2 * d * total xs (count false (first (t :: ts))) := by
  by_cases pos : ∃ x ∈ xs, t x ≠ none
  · have a := atom pos
    have c : total xs (count false t) ≤ total xs (count false (first (t :: ts))) := by
      apply total_le
      intro x _
      cases e : t x <;> simp [first, count, e]
    have h : total xs (hit t) ≤ 2 * total xs (count false (first (t :: ts))) := by
      unfold hit
      rw [total_add]
      unfold Half at b
      omega
    have u : total xs (hit (first (t :: ts))) ≤ xs.length := by
      rw [← total_one xs]
      apply total_le
      intro x _
      cases e : first (t :: ts) x with
      | none => simp [hit,count,e]
      | some b => cases b <;> simp [hit,count,e]
    rw [Nat.mul_comm 2 d, Nat.mul_assoc]
    exact Nat.le_trans u (Nat.le_trans a (Nat.mul_le_mul_left d h))
  · have eq : ∀ x ∈ xs, first (t :: ts) x = first ts x := by
      intro x hx
      have hn : t x = none := by
        cases e : t x with
        | none => rfl
        | some b => exact False.elim (pos ⟨x,hx,by simp [e]⟩)
      simp [first, hn]
    have aux (f : Test α → α → Nat) (hf : ∀ a b x, a x = b x → f a x = f b x) :
        total xs (f (first (t :: ts))) = total xs (f (first ts)) :=
      total_eq xs fun x hx => hf _ _ x (eq x hx)
    rw [aux hit (by intros; simp_all only [hit,count]),
        aux (count false) (by intros; simp_all only [count])]
    exact tail

theorem event_limit (xs : List α) (ts : List (Test α)) (d : Nat)
    (half : ∀ t ∈ ts, Half xs t) (atom : ∀ t ∈ ts, Floor xs d t) :
    total xs (hit (first ts)) ≤ 2 * d * total xs (count false (first ts)) := by
  induction ts with
  | nil => rw [no_hits]; exact Nat.zero_le _
  | cons t ts ih =>
    exact event_step xs t ts d (half t (by simp)) (atom t (by simp))
      (ih (fun y hy => half y (by simp [hy])) (fun y hy => atom y (by simp [hy])))

theorem two_limits (xs : List α) (ts : List (Test α)) (k : Nat)
    (half : ∀ t ∈ ts, Half xs t) (atom : ∀ t ∈ ts, Floor xs (2^k) t) :
    total xs (hit (first ts)) ≤
      2 ^ min ts.length (k+1) * total xs (count false (first ts)) := by
  rw [Nat.min_def]
  split
  · exact time_limit xs ts half
  · rw [Nat.pow_succ, Nat.mul_comm _ 2]
    exact event_limit xs ts _ half atom

/-- Public branch decisions can have arbitrarily rare outcomes. It is
    enough to impose Half and Floor on each offer given the public prefix. -/
inductive Tree (α : Type) where
  | stop
  | fork (g : α → Bool) (l r : Tree α)
  | offer (t : Test α) (z : Tree α)

def outcome : Tree α → Test α
  | .stop => fun _ => none
  | .fork g l r => fun x => if g x then outcome l x else outcome r x
  | .offer t z => first [t, outcome z]

def valid (d : Nat) (xs : List α) : Tree α → Prop
  | .stop => True
  | .fork g l r => valid d (xs.filter g) l ∧ valid d (xs.filter (fun x => !g x)) r
  | .offer t z => Half xs t ∧ Floor xs d t ∧ valid d xs z

theorem split_mass (xs : List α) (g : α → Bool) (l r : Tree α)
    (f : Test α → α → Nat) (resp : ∀ a b x, a x = b x → f a x = f b x) :
    total xs (f (outcome (.fork g l r))) =
      total (xs.filter g) (f (outcome l)) +
      total (xs.filter (fun x => !g x)) (f (outcome r)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases e : g x
    · have z := resp (outcome (.fork g l r)) (outcome r) x (by simp [outcome,e])
      simp [total, e, z] at *
      omega
    · have z := resp (outcome (.fork g l r)) (outcome l) x (by simp [outcome,e])
      simp [total, e, z] at *
      omega

theorem public_limit (xs : List α) (z : Tree α) (d : Nat) (h : valid d xs z) :
    total xs (hit (outcome z)) ≤ 2 * d * total xs (count false (outcome z)) := by
  induction z generalizing xs with
  | stop =>
    change total xs (hit (first [])) ≤ _
    rw [no_hits]
    exact Nat.zero_le _
  | offer t z ih =>
    rcases h with ⟨a,b,c⟩
    have eq : first [outcome z] = outcome z := by
      funext x
      cases e : outcome z x <;> simp [first,e]
    apply event_step xs t [outcome z] d a b
    rw [eq]
    exact ih xs c
  | fork g l r il ir =>
    rcases h with ⟨hl,hr⟩
    rw [split_mass xs g l r hit (by intros; simp_all only [hit,count]),
        split_mass xs g l r (count false) (by intros; simp_all only [count]), Nat.mul_add]
    exact Nat.add_le_add (il _ hl) (ir _ hr)

#print axioms public_limit
#print axioms per_start
#print axioms recurrence
#print axioms certified
#print axioms one_reentry
#print axioms time_limit
#print axioms event_limit
#print axioms two_limits

/- A witness with n auxiliaries and n+1 opportunities. The first
   component is the old specimen p. The list holds auxiliary p bits. -/
namespace Nested
abbrev Row := Bool × List Bool

def extend (b : Bool) (x : Row) : Row := (x.1,b :: x.2)
def tail (x : Row) : Row := (x.1,x.2.tail)
def starts : Nat → List Row
  | 0 => [(false, []), (true, [])]
  | n+1 => (starts n).map (extend false) ++ (starts n).map (extend true)

def zero : List Bool → Bool
  | [] => true
  | b :: bs => !b && zero bs

/-- Guess one on the initial all-zero flag. -/
def opening (x : Row) : Option Bool := if zero x.2 then some x.1 else none

/-- The subsequent guess 1 + u + v is right just when v is one. -/
def probe (x : Row) : Option Bool :=
  match x.2 with
  | [] => none
  | b :: bs => if zero bs then some b else none

def later (t : Test Row) (x : Row) := t (tail x)

def rounds : Nat → List (Test Row)
  | 0 => []
  | n+1 => probe :: (rounds n).map later

def schedule (n : Nat) := opening :: rounds n

theorem cardinality (n : Nat) : (starts n).length = 2 ^ (n+1) := by
  induction n with
  | zero => rfl
  | succ n ih => simp [starts,ih,Nat.pow_succ]; omega

theorem width (n : Nat) (x : Row) (h : x ∈ starts n) : x.2.length = n := by
  induction n generalizing x with
  | zero =>
    simp [starts] at h
    rcases h with rfl | rfl <;> rfl
  | succ n ih =>
    simp only [starts,List.mem_append,List.mem_map] at h
    rcases h with ⟨y,hy,rfl⟩|⟨y,hy,rfl⟩ <;> simp [extend,ih y hy]

theorem split_total (n : Nat) (f : Row → Nat) :
    total (starts (n+1)) f =
      total (starts n) (fun x => f (extend false x)) +
      total (starts n) (fun x => f (extend true x)) := by
  simp [total,starts,List.sum_append,Function.comp_def]

theorem lifted (ts : List (Test Row)) (x : Row) :
    first (ts.map later) x = first ts (tail x) := by
  induction ts with
  | nil => rfl
  | cons t ts ih => simp [first,later,ih]

theorem first_score (n : Nat) (x : Row) (hw : x.2.length = n) :
    first (schedule n) x = some (x.1 || !zero x.2) := by
  induction n generalizing x with
  | zero =>
    rcases x with ⟨a,_|_⟩
    · simp [schedule,first,opening,zero]
    · simp at hw
  | succ n ih =>
    rcases x with ⟨a,_|⟨b,bs⟩⟩
    · simp at hw
    · simp at hw
      have old := ih (a,bs) hw
      cases e : zero bs
      · simpa [schedule,rounds,opening,probe,first,lifted,tail,zero,e] using old
      · cases b <;> simp [schedule,rounds,opening,probe,first,zero,e]

theorem total_zero (xs : List α) : total xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change 0 + total xs (fun _ => 0) = 0
    rw [ih]

theorem opening_count (n : Nat) (b : Bool) :
    total (starts n) (count b opening) = 1 := by
  induction n with
  | zero => cases b <;> rfl
  | succ n ih =>
    rw [split_total]
    change total (starts n) (count b opening) + total (starts n) (fun _ => 0) = 1
    rw [ih,total_zero]

theorem zero_count (n : Nat) :
    total (starts n) (fun x => if zero x.2 then 1 else 0) = 2 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [split_total]
    simp [extend,zero,total_zero,ih]

theorem has_both (n : Nat) (t : Test Row) (ht : t ∈ schedule n) :
    total (starts n) (count true t) = total (starts n) (count false t) ∧
    0 < total (starts n) (count false t) := by
  induction n generalizing t with
  | zero =>
    simp [schedule,rounds] at ht
    subst t
    simp [opening_count]
  | succ n ih =>
    simp only [schedule,rounds,List.mem_cons,List.mem_map] at ht
    rcases ht with rfl|rfl|⟨y,hy,rfl⟩
    · simp [opening_count]
    · rw [split_total,split_total]
      simp [count,probe,extend,total_zero,zero_count]
    · obtain ⟨h,p⟩ := ih y (by simp [schedule,hy])
      rw [split_total,split_total]
      have eq (a b : Bool) :
          (fun x => count b (later y) (extend a x)) = count b y := rfl
      rw [eq,eq,eq,eq]
      omega

theorem hits (n : Nat) :
    total (starts n) (hit (first (schedule n))) = 2^(n+1) := by
  rw [← cardinality, ← total_one]
  apply total_eq
  intro x hx
  have a := first_score n x (width n x hx)
  cases e : x.1 || !zero x.2 <;> simp [hit,count,a,e]

theorem errors (n : Nat) :
    total (starts n) (count false (first (schedule n))) = 1 := by
  rw [← opening_count n false]
  apply total_eq
  intro x hx
  have a := first_score n x (width n x hx)
  cases e : zero x.2 <;> cases u : x.1 <;> simp [count,opening,a,e,u]

theorem length (n : Nat) : (schedule n).length = n+1 := by
  suffices h : (rounds n).length = n by simp [schedule,h]
  induction n with
  | zero => rfl
  | succ n ih => simp [rounds,ih]

theorem sharp (n : Nat) :
    (schedule n).length = n+1 ∧
    (∀ t ∈ schedule n, Half (starts n) t ∧ Floor (starts n) (2^n) t) ∧
    total (starts n) (hit (first (schedule n))) = 2^(n+1) ∧
    total (starts n) (count false (first (schedule n))) = 1 := by
  refine ⟨length n, ?_, hits n, errors n⟩
  intro t ht
  obtain ⟨h,p⟩ := has_both n t ht
  constructor
  · unfold Half; omega
  · intro _
    unfold hit
    rw [cardinality, Nat.pow_succ, total_add, h]
    exact Nat.mul_le_mul_left _ (by omega)

#print axioms first_score
#print axioms has_both
#print axioms sharp
end Nested
end Arrival
