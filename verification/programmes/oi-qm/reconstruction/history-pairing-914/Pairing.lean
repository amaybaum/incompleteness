import Std

/-!
A two-contact counterexample, in units of one of sixteen equally weighted
starts in either nonempty guess sector. The first wing is indexed first.
False denotes address 1, true denotes address 2. A switch requests r for a
negative first answer and s for a positive one. r and s are the exchange
bits for the actual setting pairs. Both permutations are self-inverse.
-/

set_option autoImplicit false
namespace Pairing

abbrev Leaf := Bool × Bool
abbrev Block := Leaf × Leaf
abbrev Marks := Bool × Bool

def pick (x : Marks) (i : Bool) : Bool := if i then x.2 else x.1
def occ (l : Leaf) (v : Block) : Nat :=
  (if l = v.1 then 1 else 0) + (if l = v.2 then 1 else 0)

/-- Two second-wing response words, one for each possible request.
The first committed address fixes the unused address. In the removal
control, the second request instead selects its own partner for slot 2. -/
def contacts (reuse : Bool) (u : Marks) (v : Bool → Marks) (m : Marks) : Block :=
  let i := pick m u.1
  let j := if reuse then !(pick m u.2) else !i
  ((u.1, pick (v u.1) i), (u.2, pick (v u.2) j))

/-- Both contacts under a fixed request, indexed by the first sign
that would have requested it. -/
def fixed (u : Marks) (v : Bool → Marks) (m : Marks) (a : Bool) : Block :=
  let i := pick m a
  ((u.1, pick (v a) i), (u.2, pick (v a) (!i)))

theorem second_lookup (u : Marks) (v : Bool → Marks) (m : Marks) (a b : Bool) :
    occ (a,b) (contacts true u v m) = occ (a,b) (fixed u v m a) := by
  obtain ⟨c,d⟩ := u
  cases a <;> cases c <;> cases d <;> simp [contacts, fixed, occ]

theorem stable_address (u : Marks) (v : Bool → Marks) (m : Marks)
    (h : pick m u.1 = pick m u.2) :
    contacts false u v m = contacts true u v m := by
  simp [contacts, h]

def total (f : Marks → Nat) : Nat :=
  f (false,false) + f (false,true) + f (true,false) + f (true,true)

def allStarts (f : Marks → Marks → Nat) : Nat := total (fun u => total (f u))

/-- The counterexample uses one bit at each address, for every setting. -/
def run (reuse : Bool) (m u v : Marks) : Block :=
  contacts reuse u (fun _ => v) m

/-- This complete two-contact law also covers both constants. -/
theorem each_transcript (r s a b c d : Bool) :
    allStarts (fun u v =>
      if run false (r,s) u v = ((a,b),(c,d)) then 1 else 0) = 1 := by
  cases r <;> cases s <;> cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem first_moment (r s a b : Bool) :
    allStarts (fun u v => occ (a,b) (run false (r,s) u v)) = 8 := by
  cases r <;> cases s <;> cases a <;> cases b <;> decide

theorem second_moment (r s a b c d : Bool) :
    allStarts (fun u v =>
      occ (a,b) (run false (r,s) u v) * occ (c,d) (run false (r,s) u v)) =
        (if (a,b) = (c,d) then 10 else 2) := by
  cases r <;> cases s <;> cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- Products across the two fixed requests on the very same starts.
On a change of exchange bit these sums must be 2 for the proposed lift,
but are 4 or 0. -/
theorem cross_fixed (r s b d : Bool) :
    allStarts (fun u v =>
      occ (false,b) (run false (r,r) u v) * occ (true,d) (run false (s,s) u v)) =
        (if r = s then 2 else if b = d then 4 else 0) := by
  cases r <;> cases s <;> cases b <;> cases d <;> decide

theorem marked_repeats (r s : Bool) :
    total (fun u => if pick (r,s) u.1 = !(pick (r,s) u.2) then 1 else 0) =
      (if r = s then 0 else 2) := by
  cases r <;> cases s <;> decide

#print axioms second_lookup
#print axioms stable_address
#print axioms each_transcript
#print axioms first_moment
#print axioms second_moment
#print axioms cross_fixed
#print axioms marked_repeats

end Pairing
