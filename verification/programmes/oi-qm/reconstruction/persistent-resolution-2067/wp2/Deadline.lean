import Std

/-!
A finite deadline event has a fixed rational probability on each
setting cell. A simulator sees a uniform sample on a sliding interval.
At each refinement allow even a different bounded bin test. Its moving
sum has bounded adjacent increments, independently of the refinement.
This is a discrete obstruction, with a common denominator for the
event and the bin scores. No limit or measure library is imported.
-/
namespace DatedOrigin

def window (g : Int → Int) (i : Int) : Nat → Int
  | 0 => 0
  | n+1 => window g i n + g (i+n)

theorem slide (g : Int → Int) (i : Int) (n : Nat) :
    window g (i+1) n - window g i n = g (i+n) - g i := by
  induction n with
  | zero => simp [window]
  | succ n ih =>
    rw [window, window]
    have e : i+1+(n : Int) = i+((n+1 : Nat) : Int) := by omega
    rw [e]
    omega

/-- Refinement s has s fine bins per setting cell. Use a sample
interval of n ≥ s fine bins and integer scores between 0 and M. -/
def Fits (p : Int → Int) (M E : Int) (s : Int) (n : Nat)
    (g : Int → Int) : Prop :=
  (∀ j, 0 ≤ g j ∧ g j ≤ M) ∧
  ∀ i, (p (i/s) - E) * n ≤ window g i n ∧
       window g i n ≤ (p (i/s) + E) * n

theorem boundary (p : Int → Int) (M E s : Int) (n : Nat) (g : Int → Int)
    (hs : 0 < s) (big : M < (n : Int)) (fit : Fits p M E s n g) (a : Int) :
    p a ≤ p (a+1) + 2*E ∧ p (a+1) ≤ p a + 2*E := by
  let i := (a+1)*s - 1
  have l : i/s = a := by
    apply (Int.ediv_eq_iff_of_pos hs).mpr
    unfold i
    rw [Int.add_mul, Int.one_mul]
    omega
  have r : (i+1)/s = a+1 := by
    unfold i
    rw [Int.sub_add_cancel, Int.mul_ediv_cancel _ (by omega)]
  have left := fit.2 i
  have right := fit.2 (i+1)
  rw [l] at left
  rw [r] at right
  have jump := slide g i n
  have start := fit.1 i
  have stop := fit.1 (i+n)
  constructor
  · by_cases h : p a ≤ p (a+1) + 2*E
    · exact h
    · have t := Int.mul_le_mul_of_nonneg_right
        (show p (a+1) + E + 1 ≤ p a - E by omega)
        (show 0 ≤ (n : Int) by omega)
      rw [Int.add_mul, Int.one_mul] at t
      omega
  · by_cases h : p (a+1) ≤ p a + 2*E
    · exact h
    · have t := Int.mul_le_mul_of_nonneg_right
        (show p a + E + 1 ≤ p (a+1) - E by omega)
        (show 0 ≤ (n : Int) by omega)
      rw [Int.add_mul, Int.one_mul] at t
      omega

/-- For exact agreement even one refinement with n > M suffices.
All setting cells give the same event probability. -/
theorem uninformative (p : Int → Int) (M s : Int) (n : Nat) (g : Int → Int)
    (hs : 0 < s) (big : M < (n : Int)) (fit : Fits p M 0 s n g) :
    ∀ a b, p a = p b := by
  have adj (a : Int) : p a = p (a+1) := by
    have h := boundary p M 0 s n g hs big fit a
    omega
  have extend (a : Int) (k : Nat) : p a = p (a+k) := by
    induction k with
    | zero => simp
    | succ k ih => rw [Int.natCast_succ, ← Int.add_assoc, ← adj, ← ih]
  have same (a b : Int) (h : a ≤ b) : p a = p b := by
    have e : a + ((b-a).toNat : Int) = b := by omega
    exact e ▸ extend a (b-a).toNat
  intro a b
  by_cases h : a ≤ b
  · exact same a b h
  · exact (same b a (by omega)).symm

#print axioms slide
#print axioms boundary
#print axioms uninformative
end DatedOrigin
