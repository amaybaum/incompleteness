import Std

/-!
Access and sampling arithmetic. Birth at -T and elapsed ticks k give
the current coordinate i - (k - T) in the outgoing solution. The
previous slot adds one. The unit-speed growth bound is a premise.
-/
namespace History

def profile (b : Int → Bool) (i t : Int) :=
  (b (i-t+1),b (i-t))

theorem cone (a T k : Nat) (i : Int) (b : Int → Bool)
    (front : i ≤ (a : Int)+k)
    (cut : ∀ m, m ≤ (a : Int)+T+1 → b m = false) :
    profile b i ((k : Int)-T) = (false,false) := by
  exact Prod.ext (cut _ (by omega)) (cut _ (by omega))

def marker (m t : Int) : Bool := decide (t = m)

theorem hidden (T a k j : Nat) (i : Int) (front : i ≤ (a : Int)+k)
    (large : (a+T+1)/2 < j) :
    profile (marker (2*j)) i ((k : Int)-T) = (false,false) := by
  apply cone _ _ _ _ _ front
  intro m h
  simp only [marker, decide_eq_false_iff_not]
  omega

theorem older (j : Nat) :
    profile (marker (2*j)) 0 (1-2*(j : Int)) = (true,false) := by
  simp only [profile, marker, Prod.mk.injEq, decide_eq_true_eq,
    decide_eq_false_iff_not]
  omega

/-- At distance 2^-j, floor(2^j Z) is one higher than floor(2^j V).
    This theorem checks the comparison after that premise. -/
theorem toggled (m n : Nat) (increment : n = m+1) : m%2 ≠ n%2 := by
  omega

/-- Inputs to the pivot solver are the past digit, residual answers,
    and commanded parity. The physical pivot coefficients are separate. -/
def works (d a b h u v : Bool) :=
  ((a ^^ u) = (b ^^ v)) ∧ ((d ^^ b ^^ v) = h)

theorem unique (d a b h : Bool) :
    ∀ u v, works d a b h u v ↔
      u = (a ^^ d ^^ h) ∧ v = (b ^^ d ^^ h) := by
  unfold works
  cases d <;> cases a <;> cases b <;> cases h <;> decide

#print axioms cone
#print axioms hidden
#print axioms older
#print axioms toggled
#print axioms unique
end History
