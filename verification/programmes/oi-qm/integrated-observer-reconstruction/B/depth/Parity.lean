import Std

namespace Integrated.Replacement

/-- Same two answer ports and the answer at the remote station. -/
structure Triple where
  first : Bool
  second : Bool
  remote : Bool

def same (t : Triple) : Nat := (t.first == t.second).toNat
def win (y : Bool) (t : Triple) : Nat :=
  (t.first == t.remote).toNat + ((t.second ^^ t.remote) == y).toNat

def agreements (ts : List Triple) := (ts.map same).sum
def wins (y : Bool) (ts : List Triple) := (ts.map (win y)).sum

theorem per_use (t : Triple) :
    win false t ≤ 1 + same t ∧ win true t + same t ≤ 2 := by
  rcases t with ⟨a,b,c⟩
  cases a <;> cases b <;> cases c <;> decide

theorem per_context (ts : List Triple) :
    wins false ts ≤ ts.length + agreements ts ∧
    wins true ts + agreements ts ≤ 2*ts.length := by
  induction ts with
  | nil => simp [wins,agreements]
  | cons t ts ih =>
    have h := per_use t
    simp only [wins,agreements,List.map_cons,List.sum_cons,List.length_cons] at *
    omega

/-- The replacement may change the *total* target win count by at most e
in the direction used in the bound. The parity comparison costs up to d.
Two equal-size histograms need no pairing of their microscopic samples. -/
theorem parity_price (left right : List Triple) (w e d : Nat)
    (size : left.length = right.length)
    (parity : agreements left ≤ agreements right + d)
    (close : w ≤ wins false left + wins true right + e) :
    w ≤ 3*left.length + d + e := by
  have a := per_context left
  have b := per_context right
  omega

#print axioms parity_price
end Integrated.Replacement
