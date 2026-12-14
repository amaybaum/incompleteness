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

/-- Opposite leaves can only be contributed by different contacts. -/
def hit (a b : Bool) (z : Leaf) : Nat := if (a,b) = z then 1 else 0

theorem split_contacts (z : Block) (b d : Bool) :
    occ (false,b) z * occ (true,d) z =
    hit false b z.1 * occ (true,d) z + hit true d z.1 * occ (false,b) z := by
  obtain ⟨⟨c,f⟩,⟨g,h⟩⟩ := z
  cases c <;> cases f <;> cases g <;> cases h <;> cases b <;> cases d <;> decide

/-- In the fixed product the first hit is still the actual first hit.
Only the terms multiplying the hit can differ from the switched counts. -/
theorem split_fixed (u : Marks) (v : Bool → Marks) (m : Marks) (b d : Bool) :
    let left := occ (false,b) (fixed u v m false)
    let right := occ (true,d) (fixed u v m true)
    let first := (contacts false u v m).1
    left * right = hit false b first * right + hit true d first * left := by
  dsimp only
  rw [← second_lookup, ← second_lookup]
  exact split_contacts (contacts true u v m) b d

#print axioms split_contacts
#print axioms split_fixed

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

/-- A switch can change the partner but its positive replies on a
given leaf cannot exceed the inventory for that request. This also
holds on second lookup, because repeated requests keep their permutation. -/
def ones (m : Marks) : Nat :=
  (if m.1 then 1 else 0) + (if m.2 then 1 else 0)

def word (x y : Marks) (a : Bool) : Marks := if a then x else y

theorem inventory (reuse : Bool) (u x y m : Marks) (a : Bool) :
    occ (a,true) (contacts reuse u (word x y) m) ≤ ones (word x y a) := by
  obtain ⟨c,d⟩ := u
  obtain ⟨r,s⟩ := m
  cases reuse <;> cases a <;> cases c <;> cases d <;> cases r <;> cases s <;>
    simp [contacts, word, occ, pick, ones] <;> omega

theorem forced_both (reuse : Bool) (u x y m : Marks) (hx : ones x = 2)
    (hy : ones y = 2) (hu : ones u = 1) :
    let z := contacts reuse u (word x y) m
    occ (true,true) z * occ (false,true) z = 1 := by
  have full : ∀ v : Marks, ones v = 2 → v = (true,true) := by
    rintro ⟨c,d⟩
    cases c <;> cases d <;> decide
  rw [full x hx, full y hy]
  obtain ⟨c,d⟩ := u
  cases c <;> cases d <;> simp [ones] at hu <;>
    simp [contacts, word, occ, pick]

theorem inventory_count (u : Marks) : ones u = 0 ∨ ones u = 1 ∨ ones u = 2 := by
  obtain ⟨c,d⟩ := u
  cases c <;> cases d <;> decide

theorem fixed_joint (u v : Marks) (m b : Bool) :
    let k := occ (true,b) (run false (m,m) u v)
    let n := if b then ones v else 2 - ones v
    k ≤ ones u ∧ k ≤ n ∧ ones u + n ≤ k + 2 := by
  obtain ⟨c,d⟩ := u
  obtain ⟨r,s⟩ := v
  cases c <;> cases d <;> cases r <;> cases s <;> cases m <;> cases b <;> decide

theorem reverse_wings (u v : Marks) (m a b : Bool) :
    occ (a,b) (run false (m,m) u v) = occ (b,a) (run false (m,m) v u) := by
  obtain ⟨c,d⟩ := u
  obtain ⟨r,s⟩ := v
  cases c <;> cases d <;> cases r <;> cases s <;> cases m <;> cases a <;> cases b <;> decide

#print axioms inventory
#print axioms forced_both
#print axioms inventory_count
#print axioms fixed_joint
#print axioms reverse_wings

#print axioms second_lookup
#print axioms stable_address
#print axioms each_transcript
#print axioms first_moment
#print axioms second_moment
#print axioms cross_fixed
#print axioms marked_repeats

end Pairing
