import Std

/-!
A common recovery before a choice. A row records one possible source history.
The sender's complete timely word is split into an early part and a later part.
The proof permits an arbitrary response to this word and the request. It uses
local stock accounts, allowing loss, on any indexed family of time intervals.
The physical identification of all inputs, words and accounts is separate.
-/

namespace Transport

structure Flow where
  arrive : Nat
  depart : Nat

def incoming (p : List Flow) := (p.map Flow.arrive).sum
def outgoing (p : List Flow) := (p.map Flow.depart).sum

/-- Count an arrival only when it has become available to this tick. -/
inductive Balance : Nat → List Flow → Nat → Prop where
  | stop (a) : Balance a [] a
  | tick {a b c : Nat} {t : Flow} {p : List Flow}
      (localStep : t.depart + b ≤ a + t.arrive)
      (rest : Balance b p c) : Balance a (t :: p) c

theorem Balance.total {a c : Nat} {p : List Flow} (h : Balance a p c) :
    outgoing p + c ≤ a + incoming p := by
  induction h with
  | stop => simp [outgoing, incoming]
  | @tick a b c t p step _ ih =>
    change (t.depart + outgoing p) + c ≤ a + (t.arrive + incoming p)
    rw [Nat.add_assoc, ← Nat.add_assoc a]
    exact Nat.le_trans (Nat.add_le_add_left ih t.depart)
      (by rw [← Nat.add_assoc]; exact Nat.add_le_add_right step (incoming p))

structure Account where
  start : Nat
  ticks : List Flow
  finish : Nat

def Account.tracks (a : Account) (load limit : Nat) : Prop :=
  Balance a.start a.ticks a.finish ∧ load ≤ outgoing a.ticks ∧
  a.start + incoming a.ticks ≤ limit + a.finish

theorem Account.bound {a : Account} {load limit : Nat}
    (h : a.tracks load limit) : load ≤ limit :=
  Nat.le_of_add_le_add_right (Nat.le_trans (Nat.add_le_add_right h.2.1 a.finish)
    (Nat.le_trans h.1.total h.2.2))

variable {H E L X Q B I : Type}

private theorem countRows (rows : List H) (n : H → Nat) :
    rows.length ≤ (rows.filter fun h => n h == 0).length + (rows.map n).sum := by
  induction rows with
  | nil => exact Nat.le_refl 0
  | cons a t ih =>
    rw [List.length_cons, List.map_cons, List.sum_cons, List.filter_cons]
    by_cases h : n a = 0
    · rw [if_pos (beq_iff_eq.mpr h), List.length_cons, h, Nat.zero_add, Nat.succ_add]
      exact Nat.succ_le_succ ih
    · rw [if_neg (fun e => h (beq_iff_eq.mp e))]
      refine Nat.le_trans (Nat.succ_le_succ ih) ?_
      rw [← Nat.one_add, Nat.add_left_comm]
      exact Nat.add_le_add_left (Nat.add_le_add_right (Nat.pos_of_ne_zero h) _) _

/-- Count every wrong request, with repeated entries in the menu counted repeatedly. -/
def errors [BEq B] (menu : List Q) (want : H → Q → B)
    (send : H → E × L) (act : E × L → Q → B) (h : H) : Nat :=
  (menu.filter fun q => !(act (send h) q == want h q)).length

/-- Use one row per distinct combination of first label and required response pattern. -/
def Distinct (menu : List Q) (label : H → X) (want : H → Q → B) (i j : H) : Prop :=
  label i = label j → ∃ q ∈ menu, want i q ≠ want j q

/-- A pool covering all words allowed by the accounts bounds the number of
complete successes. Each excess row costs at least one failed request. -/
theorem service_bound [BEq B] [LawfulBEq B]
    (rows : List H) (menu : List Q) (label : H → X) (want : H → Q → B)
    (send : H → E × L) (read : E → X) (act : E × L → Q → B)
    (different : rows.Pairwise (Distinct menu label want))
    (first : ∀ h ∈ rows, read (send h).1 = label h)
    (books : H → I → Account) (load limit : E × L → I → Nat)
    (track : ∀ h ∈ rows, ∀ i, (books h i).tracks (load (send h) i) (limit (send h) i))
    (pool : List (E × L))
    (cover : ∀ w, (∀ i, load w i ≤ limit w i) → w ∈ pool) :
    rows.length ≤ pool.length + (rows.map (errors menu want send act)).sum := by
  let err := errors menu want send act
  let ok (h : H) := err h == 0
  have right : ∀ h ∈ rows.filter ok, ∀ q ∈ menu, act (send h) q = want h q := by
    intro h hh q hq
    apply Classical.byContradiction
    intro ne
    have bad : 0 < err h :=
      List.length_pos_of_mem (a := q) (List.mem_filter.mpr ⟨hq, by simp [ne]⟩)
    exact Nat.ne_of_gt bad (beq_iff_eq.mp (List.mem_filter.mp hh).2)
  have unique : ((rows.filter ok).map send).Nodup := by
    apply List.pairwise_map.mpr
    refine List.Pairwise.imp_of_mem ?_ (different.filter ok)
    intro i j hi hj diff equal
    have x : label i = label j := by
      rw [← first i (List.mem_filter.mp hi).1, ← first j (List.mem_filter.mp hj).1, equal]
    obtain ⟨q, hq, ne⟩ := diff x
    apply ne
    rw [← right i hi q hq, ← right j hj q hq, equal]
  have sub : (rows.filter ok).map send ⊆ pool := by
    intro w hw
    obtain ⟨h, hh, rfl⟩ := List.mem_map.mp hw
    exact cover _ fun i => Account.bound (track h (List.mem_filter.mp hh).1 i)
  have bound := unique.length_le_of_subset sub
  rw [List.length_map] at bound
  exact Nat.le_trans (countRows rows err) (Nat.add_le_add_right bound _)

abbrev Word := Bool × Bool × Bool

def weight (w : Word) := w.1.toNat + w.2.1.toNat + w.2.2.toNat

private def pool7 : List Word :=
  [(false, false, false), (false, false, true), (false, true, false), (false, true, true),
   (true, false, false), (true, false, true), (true, true, false)]

private theorem fits (w : Word) (h : weight w ≤ 2) : w ∈ pool7 := by
  obtain ⟨e, a, b⟩ := w
  cases e <;> cases a <;> cases b <;> simp [weight, pool7] at *

/-- A two-unit source, one early slot and two later slots, no arrival by commitment.
The recovery, representation and collision can all depend on a fixed random tape. -/
theorem two_units [BEq B] [LawfulBEq B]
    (rows : List H) (menu : List Q) (label : H → X) (want : H → Q → B)
    (send : H → Word) (read : Bool → X) (act : Word → Q → B)
    (different : rows.Pairwise (Distinct menu label want))
    (first : ∀ h ∈ rows, read (send h).1 = label h)
    (ticks : H → List Flow) (left : H → Nat)
    (balance : ∀ h ∈ rows, Balance 2 (ticks h) (left h))
    (noneIn : ∀ h ∈ rows, incoming (ticks h) = 0)
    (counted : ∀ h ∈ rows, weight (send h) ≤ outgoing (ticks h)) :
    rows.length ≤ 7 + (rows.map (errors menu want send act)).sum := by
  refine service_bound rows menu label want send read act different first
    (fun h (_ : Unit) => ⟨2, ticks h, left h⟩) (fun w _ => weight w)
    (fun _ _ => 2) ?_ pool7 (fun w hw => fits w (hw ()))
  intro h hh _
  refine ⟨balance h hh, counted h hh, ?_⟩
  change 2 + incoming (ticks h) ≤ 2 + left h
  rw [noneIn h hh]
  exact Nat.le_add_right 2 _

#print axioms Balance.total
#print axioms Account.bound
#print axioms service_bound
#print axioms two_units

end Transport
