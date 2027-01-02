import Std

namespace SharpTransfer
open Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [OrderedRing R]

structure Branch (R : Type) where
  w : R
  dist : R
  loss : R

def total (f : Branch R → R) : List (Branch R) → R
  | [] => 0
  | r::rs => r.w*f r + total f rs

def mass (xs : List (Branch R)) := total (fun _ => (1:R)) xs

theorem tangent {c : R} (hc : 0 ≤ c)
    (xs : List (Branch R)) (h : ∀ r ∈ xs, 0 ≤ r.w ∧ c*r.dist*r.dist ≤ r.loss) (t : R) :
    c*(2*t*total Branch.dist xs - t*t*mass xs) ≤ total Branch.loss xs := by
  induction xs with
  | nil => simp [mass,total]; grind
  | cons r rs ih =>
    have hr := h r (by simp)
    have hi := ih (fun u hu => h u (by simp [hu]))
    have sq : 0 ≤ (r.dist-t)*(r.dist-t) := by
      rcases Std.le_total (a:=r.dist) (b:=t) with h0|h0
      · have hn : 0 ≤ t-r.dist := by grind
        have := OrderedRing.mul_nonneg hn hn
        grind
      · have hn : 0 ≤ r.dist-t := by grind
        exact OrderedRing.mul_nonneg hn hn
    have := OrderedRing.mul_nonneg hc sq
    have hj := OrderedRing.mul_nonneg hr.1
      (show 0 ≤ r.loss - c*(2*t*r.dist-t*t) by grind)
    simp only [total,mass] at hi ⊢
    grind

/-- A uniform quadratic exposure modulus on admissible conditional
states controls the whole side-first adaptive test. -/
theorem transfer {c e : R} (hc : 0 ≤ c) (xs : List (Branch R))
    (h : ∀ r ∈ xs, 0 ≤ r.w ∧ c*r.dist*r.dist ≤ r.loss)
    (hm : mass xs = 1) (he : total Branch.loss xs ≤ e) :
    c*total Branch.dist xs*total Branch.dist xs ≤ e := by
  have := tangent hc xs h (total Branch.dist xs)
  rw [hm] at this
  grind

end SharpTransfer
#print axioms SharpTransfer.transfer
