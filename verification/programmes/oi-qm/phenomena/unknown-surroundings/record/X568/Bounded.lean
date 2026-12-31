/-! X568. A place that moves by arrivals (height = sum of net arrivals) cannot stay bounded if, at each step, the arrivals leave a free choice
that does not depend on the past.  lo m < hi m: two net arrivals that are both allowed at step m whatever came before. -/
namespace Bounded
def sum (e : Nat → Int) : Nat → Int | 0 => 0 | n+1 => sum e n + e n
theorem apart (lo hi : Nat → Int) (h : ∀ m, lo m + 1 ≤ hi m) : ∀ n : Nat, sum lo n + n ≤ sum hi n := by
  intro n; induction n with
  | zero => simp [sum]
  | succ n ih => have := h n; simp only [sum]; omega
/-- some allowed word drives the place out of every window [-B, B] -/
theorem leaves (lo hi : Nat → Int) (h : ∀ m, lo m + 1 ≤ hi m) (B : Nat) :
    ∃ e : Nat → Int, (∀ m, e m = lo m ∨ e m = hi m) ∧ ∃ n, ¬ (-(B:Int) ≤ sum e n ∧ sum e n ≤ B) := by
  have a := apart lo hi h (2*B+1)
  by_cases c : -(B:Int) ≤ sum lo (2*B+1) ∧ sum lo (2*B+1) ≤ B
  · exact ⟨hi, fun _ => .inr rfl, 2*B+1, by omega⟩
  · exact ⟨lo, fun _ => .inl rfl, 2*B+1, c⟩
end Bounded
#print axioms Bounded.leaves
