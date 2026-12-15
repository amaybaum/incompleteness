import Std

/-! The fastest dependency of the selector on an unwrapped integer interval.
The first statement below tests the four-site gap. The interval proof also
allows arbitrary residual fields away from the relevant cone. -/

namespace Selector

abbrev Slice := Int → Nat
structure State where
  p : Slice
  c : Slice

def read (near far : Nat) : Nat := if near = 0 then far else near

def update (q lag left near far : Nat) : Nat :=
  ((left + (q - lag)) + read near far) % q

def tick (q : Nat) (s : State) : State :=
  ⟨s.c, fun i => update q (s.p i) (s.c (i - 1)) (s.c (i + 1)) (s.c (i + 2))⟩

def inc (q r : Nat) : Nat := (r + 1) % q

def pushed (q : Nat) (live : Bool) (r : Nat) : Nat :=
  if live then inc q r else r

theorem through_contact (q p l a b : Nat) (live : Bool) :
    update q p l a (pushed q live b) =
      pushed q (live && (a == 0)) (update q p l a b) := by
  by_cases ha : a = 0
  · subst a
    cases live
    · rfl
    · simp only [update, read, pushed, inc, if_true, Nat.add_mod_mod, Nat.mod_add_mod,
        beq_self_eq_true, Bool.and_true]
      simp only [Nat.add_assoc]
  · have he : (a == 0) = false := by simp [ha]
    simp [update, read, ha, he, pushed]

/-- The far value is the only input that can carry this perturbation.
The first and second lag, left input and selector may all be different. -/
theorem four_site (q b p l a p' l' a' : Nat) :
    update q p' l' a' (update q p l a (inc q b)) =
    pushed q ((a == 0) && (a' == 0)) (update q p' l' a' (update q p l a b)) := by
  change update _ _ _ _ (update _ _ _ _ (pushed q true b)) = _
  rw [through_contact, through_contact]
  simp

def Before (u v : State) (l r : Int) : Prop :=
  ∀ i, l ≤ i → i < r → v.p i = u.p i ∧ v.c i = u.c i

theorem shrink {u v : State} {l r : Int} (q : Nat) (h : Before u v l r) :
    Before (tick q u) (tick q v) (l + 1) (r - 2) := by
  intro i il ir
  constructor
  · exact (h i (by omega) (by omega)).2
  · simp only [tick]
    rw [(h i (by omega) (by omega)).1,
        (h (i-1) (by omega) (by omega)).2, (h (i+1) (by omega) (by omega)).2,
        (h (i+2) (by omega) (by omega)).2]

theorem advance {u v : State} {l r : Int} {q : Nat} {live : Bool}
    (wide : l ≤ r - 3) (h : Before u v l r)
    (hcut : v.c r = pushed q live (u.c r)) :
    (tick q v).c (r-2) =
      pushed q (live && (u.c (r-1) == 0)) ((tick q u).c (r-2)) := by
  simp only [tick]
  rw [show r-2+2 = r by omega, show r-2+1 = r-1 by omega, hcut,
    (h (r-2) (by omega) (by omega)).1, (h (r-2-1) (by omega) (by omega)).2,
    (h (r-1) (by omega) (by omega)).2, through_contact]

def run (q : Nat) (u : State) : Nat → State
  | 0 => u
  | t+1 => tick q (run q u t)

def gate (q : Nat) (u : State) (r : Int) : Nat → Bool
  | 0 => true
  | t+1 => gate q u r t && ((run q u t).c (r - 2*t - 1) == 0)

theorem inner {u v : State} {l r : Int} (q : Nat) (h : Before u v l r) (t : Nat) :
    Before (run q u t) (run q v t) (l+t) (r-2*t) := by
  induction t with
  | zero => simpa [run] using h
  | succ t ih =>
    rw [run, run, show l + (↑(t+1) : Int) = l + t + 1 by omega,
      show r - 2*(↑(t+1) : Int) = r - 2*t - 2 by omega]
    exact shrink q ih

theorem selectors {u v : State} {l r : Int} (q : Nat) (h : Before u v l r)
    (t : Nat) (w : l + 3*t < r) :
    (run q v t).c (r-2*t-1) = (run q u t).c (r-2*t-1) :=
  (inner q h t _ (by omega) (by omega)).2

theorem front {u v : State} {l r : Int} {q : Nat} (h : Before u v l r)
    (one : v.c r = inc q (u.c r)) (t : Nat) (w : l + 3*t ≤ r) :
    (run q v t).c (r-2*t) =
      pushed q (gate q u r t) ((run q u t).c (r-2*t)) := by
  induction t with
  | zero => simpa [run, gate, pushed] using one
  | succ t ih =>
    rw [show r - 2*(↑(t+1) : Int) = r - 2*t - 2 by omega, run, run, gate]
    exact advance (by omega) (inner q h t) (ih (by omega))

/-- Ports 0 and 2k. Only [-k,2k) and the initial changed current matter.
A periodic lift of an isolated switch meets this cut for circumference > 3k. -/
theorem first_arrival {q k : Nat} {u v : State}
    (h : Before u v (-(k : Int)) (2*k))
    (one : v.c (2*k) = inc q (u.c (2*k))) :
    (∀ t : Nat, t < k → (run q v t).p 0 = (run q u t).p 0 ∧
                          (run q v t).c 0 = (run q u t).c 0) ∧
    (∀ t : Nat, t < k → (run q v t).c (2*k-2*t-1) = (run q u t).c (2*k-2*t-1)) ∧
    (run q v k).c 0 = pushed q (gate q u (2*k) k) ((run q u k).c 0) := by
  refine ⟨fun t ht => inner q h t 0 (by omega) (by omega),
          fun t ht => selectors q h t (by omega), ?_⟩
  simpa using front h one k (by omega)

#print axioms through_contact
#print axioms four_site
#print axioms first_arrival
end Selector
