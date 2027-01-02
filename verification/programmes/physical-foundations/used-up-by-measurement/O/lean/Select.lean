/-! In an additive law (sum of influences mod 2) every cell is an affine function of question c and facts x, y:
v = k + p·c + q·x + r·y (mod 2).  The chosen fact "x if c = 0, y if c = 1" is never of this form. -/
namespace Select
def sel (c x y : Bool) : Bool := if c then y else x
theorem not_affine : ∀ k p q r : Bool, ∃ c x y : Bool, sel c x y ≠ xor k (xor (p && c) (xor (q && x) (r && y))) := by decide
def ok (k p q r c x y : Bool) : Nat := (sel c x y == xor k (xor (p && c) (xor (q && x) (r && y)))).toNat
/-- an affine cell agrees with the chosen fact in at most 6 of the 8 cases, and 6 is reached -/
def agree (k p q r : Bool) : Nat := ok k p q r false false false + ok k p q r false false true + ok k p q r false true false + ok k p q r false true true +
  ok k p q r true false false + ok k p q r true false true + ok k p q r true true false + ok k p q r true true true
theorem at_most_six : (∀ k p q r, agree k p q r ≤ 6) ∧ agree false false true false = 6 := by decide
end Select
#print axioms Select.not_affine
#print axioms Select.at_most_six
