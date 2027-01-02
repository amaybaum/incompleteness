import Std

/- External stimulation of a complete signed stripe. The two axial digits
   at an even member have sum a. At the odd members their sum is 12-a. -/

namespace ReadersSupply

def change (axial transverse : Int) :=
  (1 + axial + transverse)/3 - (1 + axial + 12)/3

theorem contact (a t : Int) (ht : 0 ≤ t) (hv : t ≤ 28) :
    -4 ≤ change a t ∧ change a t ≤ 6 ∧
    -2 ≤ 3 * change a t - (t-12) ∧ 3 * change a t - (t-12) ≤ 2 := by
  unfold change
  omega

theorem balanced (a d p q r s : Int) (hp : 0 ≤ p ∧ p ≤ 28) (hq : 0 ≤ q ∧ q ≤ 28)
    (hr : 0 ≤ r ∧ r ≤ 28) (hs : 0 ≤ s ∧ s ≤ 28) (sum : p+r=q+s)
    (e : change a p % 8 = d % 8) (f : change (12-a) q % 8 = (-d) % 8)
    (g : change a r % 8 = d % 8) (h : change (12-a) s % 8 = (-d) % 8) :
    change a p + change a r = change (12-a) q + change (12-a) s := by
  have hp' := contact a p hp.1 hp.2
  have hq' := contact (12-a) q hq.1 hq.2
  have hr' := contact a r hr.1 hr.2
  have hs' := contact (12-a) s hs.1 hs.2
  omega

theorem two (a p q r s : Int) (hp : 0 ≤ p ∧ p ≤ 28) (hq : 0 ≤ q ∧ q ≤ 28)
    (hr : 0 ≤ r ∧ r ≤ 28) (hs : 0 ≤ s ∧ s ≤ 28) (sum : p+r=q+s)
    (e : change a p % 8 = 2) (f : change (12-a) q % 8 = 6)
    (g : change a r % 8 = 2) (h : change (12-a) s % 8 = 6) : False := by
  have hp' := contact a p hp.1 hp.2
  have hq' := contact (12-a) q hq.1 hq.2
  have hr' := contact a r hr.1 hr.2
  have hs' := contact (12-a) s hs.1 hs.2
  have bal := balanced a 2 p q r s hp hq hr hs sum e f g h
  have aa : change a p = 2 := by omega
  have ar : change a r = 2 := by omega
  have cases : (change (12-a) q = 6 ∧ change (12-a) s = -2) ∨
               (change (12-a) q = -2 ∧ change (12-a) s = 6) := by omega
  clear hp' hq' hr' hs' e f g h bal
  unfold change at *
  omega

theorem stripe (a d p q r s : Int) (hp : 0 ≤ p ∧ p ≤ 28) (hq : 0 ≤ q ∧ q ≤ 28)
    (hr : 0 ≤ r ∧ r ≤ 28) (hs : 0 ≤ s ∧ s ≤ 28) (sum : p+r=q+s)
    (e : change a p % 8 = d % 8) (f : change (12-a) q % 8 = (-d) % 8)
    (g : change a r % 8 = d % 8) (h : change (12-a) s % 8 = (-d) % 8) :
    d % 8 = 0 ∨ d % 8 = 4 := by
  have bal := balanced a d p q r s hp hq hr hs sum e f g h
  have ev : d % 8 = 0 ∨ d % 8 = 2 ∨ d % 8 = 4 ∨ d % 8 = 6 := by omega
  rcases ev with A | B | C | D
  · exact Or.inl A
  · exact False.elim (two a p q r s hp hq hr hs sum
      (by omega) (by omega) (by omega) (by omega))
  · exact Or.inr C
  · have eq : 12 - (12-a) = a := by omega
    exact False.elim (two (12-a) q p s r hq hp hs hr sum.symm
      (by omega) (by rw [eq]; omega) (by omega) (by rw [eq]; omega))

/-- Set all eight exterior digits to 6. This realizes magnitude 4.
    Raising one exterior digit by 3 gives a unit at both affected members. -/
theorem exceptions (a : Int) : change a 24 = 4 ∧ change a 15 = 1 := by
  unfold change
  omega

end ReadersSupply

#print axioms ReadersSupply.contact
#print axioms ReadersSupply.balanced
#print axioms ReadersSupply.two
#print axioms ReadersSupply.stripe
#print axioms ReadersSupply.exceptions
