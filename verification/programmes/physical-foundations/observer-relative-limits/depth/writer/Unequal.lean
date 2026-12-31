import Std
open Lean.Grind Std
/- Unequal-hazard certificate. At each intact node with mass p+q, f = pq/(p+q).
   Each intact branch has conditional mass w, local geometric mean z of its
   conditional probabilities and child potential g. Thus g*w = f*z².
   The supplying model must account for every branch and every cost. -/
namespace Unequal
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

structure Edge (R : Type) where
  w : R
  z : R
  g : R
  err : R
  dmg : R

def sum (bs : List (Edge R)) (u : Edge R → R) : R :=
  bs.foldr (fun i n => u i + n) 0

/-- Bookkeeping identity from unnormalized path masses. -/
theorem link {f g p q u v w : R}
    (hm : 0 < p+q) (hf : f*(p+q)=p*q)
    (hw : w*(p+q)=p*u^2+q*v^2)
    (hg : g*(p*u^2+q*v^2)=(p*u^2)*(q*v^2)) :
    g*w=f*(u*v)^2 := by
  have k : (p+q)*(g*w-f*(u*v)^2)=0 := by
    have r := congrArg (fun t => g*t) hw
    have s := congrArg (fun t => t*(u*v)^2) hf
    grind
  by_cases l : g*w < f*(u*v)^2
  · have b := OrderedRing.mul_lt_mul_of_pos_left l hm
    grind
  · by_cases r : f*(u*v)^2 < g*w
    · have b := OrderedRing.mul_lt_mul_of_pos_left r hm
      grind
    · grind

theorem localStep {f g w z : R}
    (hf : 0 ≤ f) (hg : 0 ≤ g) (hw : 0 ≤ w)
    (h : g*w = f*z^2) : 2*f*z ≤ g+f*w := by
  have k := OrderedRing.mul_nonneg hf (OrderedRing.sq_nonneg (a:=w-z))
  have k' : g*w + f*w*w - 2*f*z*w ≥ 0 := by grind
  apply Classical.byContradiction
  intro hn
  have d : 0 < 2*f*z - (g+f*w) := by grind
  by_cases h0 : w=0
  · have hz : f*z^2 = 0 := by grind
    have r' := congrArg (fun a => f*a) hz
    have sq : (f*z)*(f*z) = 0 := by grind
    have eq : f*z = 0 := by
      by_cases pp : 0 < f*z
      · have e := OrderedRing.mul_pos pp pp
        grind
      · by_cases nn : 0 < -(f*z)
        · have e := OrderedRing.mul_pos nn nn
          grind
        · grind
    have eq' : 2*f*z = 0 := by grind
    rw [eq', h0] at hn
    grind
  · have p := OrderedRing.mul_pos d (show 0<w by grind)
    grind

inductive Trial (t : R) : R → R → R → Prop
  | stop (f e : R) (he : f ≤ e) : Trial t f e 0
  | sense (f h d : R) (bs : List (Edge R))
      (hf : 0 ≤ f)
      (wt : sum bs Edge.w ≤ 1)
      (law : 1-sum bs Edge.z ≤ t*h)
      (paid : f*h ≤ d)
      (data : ∀ i ∈ bs, 0 ≤ i.g ∧ 0 ≤ i.w ∧ i.g*i.w = f*i.z^2)
      (kids : ∀ i ∈ bs, Trial t i.g i.err i.dmg) :
      Trial t f (sum bs Edge.err) (d+sum bs Edge.dmg)

theorem forest (bs : List (Edge R)) {f t : R}
    (hf : 0 ≤ f)
    (data : ∀ i ∈ bs, 0 ≤ i.g ∧ 0 ≤ i.w ∧ i.g*i.w = f*i.z^2)
    (ih : ∀ i ∈ bs, i.g ≤ i.err + 2*t*i.dmg) :
    2*f*sum bs Edge.z ≤ sum bs Edge.err + 2*t*sum bs Edge.dmg + f*sum bs Edge.w := by
  induction bs with
  | nil => simp [sum]; grind
  | cons i bs tail =>
    have c := data i (.head bs)
    have a := localStep hf c.1 c.2.1 c.2.2
    have b := ih i (.head bs)
    have k := tail (fun x h => data x (.tail _ h)) (fun x h => ih x (.tail _ h))
    simp only [sum, List.foldr_cons] at k ⊢
    grind

theorem potential {f t e d : R} (ht : 0 ≤ t) (q : Trial t f e d) :
    f ≤ e+2*t*d := by
  induction q with
  | stop => grind
  | sense f h d bs hf wt law paid data _ ih =>
    have a := forest bs hf data ih
    have b := OrderedRing.mul_le_mul_of_nonneg_left wt hf
    have c := OrderedRing.mul_le_mul_of_nonneg_left law hf
    have r := OrderedRing.mul_le_mul_of_nonneg_left paid ht
    grind

theorem uniformGap {f t e d : R} (ht : 1 ≤ t) (hi : 4*f=1) (he : 0 ≤ e)
    (q : Trial t f e d) : 1 ≤ 8*t*(d+e) := by
  have a := potential (show 0 ≤ t by grind) q
  have b := OrderedRing.mul_nonneg he (show 0 ≤ 2*t-1 by grind)
  grind

#print axioms link
#print axioms localStep
#print axioms forest
#print axioms potential
#print axioms uniformGap
end Unequal
