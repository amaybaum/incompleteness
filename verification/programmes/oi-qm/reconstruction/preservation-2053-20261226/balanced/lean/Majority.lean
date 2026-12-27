import Std
namespace Triple
def s (b : Bool) : Int := if b then 1 else -1
def maj (a b c : Bool) : Bool := (a && b) || (a && c) || (b && c)
def hit (a b : Bool) : Nat := if a == b then 1 else 0
theorem symmetry : ∀ a b c : Bool, maj a b c = maj b c a := by decide
theorem fair : ∀ a b c : Bool, maj (!a) (!b) (!c) = !(maj a b c) := by decide
theorem probability : ∀ a : Bool,
    hit a (maj a false false) + hit a (maj a false true) +
    hit a (maj a true false) + hit a (maj a true true) = 3 := by decide
def score (a b c d : Bool) : Nat :=
  let h := s a+s b+s c+s d
  (2*h-6*s a).natAbs+(2*h-6*s b).natAbs+(2*h-6*s c).natAbs+
    (2*h-6*s d).natAbs+5*h.natAbs
theorem local_max : ∀ a b c d : Bool, score a b c d ≤ 28 := by decide
theorem attained : score true true true true = 28 := by decide
end Triple
