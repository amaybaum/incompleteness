import Shift

namespace Integrated.Replacement

/-- Number of ordinary positive signs summed across both local choices.
The two settings share each launch. -/
def positive : List Triple → Nat
  | [] => 0
  | t::rest => (!t.first).toNat + (!t.second).toNat + positive rest

theorem agreement_floor (ts : List Triple) :
    positive ts ≤ ts.length + agreements ts := by
  induction ts with
  | nil => simp [positive]
  | cons t rest ih =>
    have p : (!t.first).toNat + (!t.second).toNat ≤ 1 + same t := by
      rcases t with ⟨a,b,c⟩
      cases a <;> cases b <;> cases c <;> decide
    simp only [positive,List.length_cons,agreements,List.map_cons,List.sum_cons] at *
    omega

/-- High-shift correction from review. At each remote setting both
ordinary positive marginals have target 41/50. With deficit at most
e each (in counts), a measured change d in the disagreement count
cannot exceed 9/25 of the launches plus twice the error allowance. -/
theorem measured_shift (L : Int) (h : L=4 ∨ L=12) (single : Bool)
    (z x : List Triple) (e d : Nat) (size : z.length = x.length)
    (pz : 82*z.length ≤ 50*(positive z + 2*e))
    (px : 82*x.length ≤ 50*(positive x + 2*e))
    (amount : count L single x = count L single z + d ∨
              count L single z = count L single x + d) :
    25*d ≤ 9*z.length + 50*e := by
  have a := complement L h single z
  have b := complement L h single x
  have u := agreement_floor z
  have v := agreement_floor x
  omega

#print axioms agreement_floor
#print axioms measured_shift
end Integrated.Replacement
