import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Weighted preparations, oriented separately on each retained category.
   Only the terminal scoring orientation is common. The coefficients
   below include the denominator of the tilt, so no roots are required. -/
namespace RetainedTest

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] {I : Type} {p u e δ : R}

def horizontal (u : R) := 81-25*u*u
def vertical (u : R) := 90*u
def radius (u : R) := 81+25*u*u
def mass (u : R) := 81+45*u

def reliability (u : R) := 0 ≤ u ∧ u ≤ 1

theorem horizontalLower (h : reliability u) : 56 ≤ horizontal u := by
  have k := mul_nonneg (show 0 ≤ 1-u by unfold reliability at h; grind)
    (show 0 ≤ 1+u by unfold reliability at h; grind)
  unfold horizontal
  grind

theorem tilt (h : reliability u) :
    0 < horizontal u ∧ 0 ≤ vertical u ∧ 0 < radius u ∧
    horizontal u*horizontal u+vertical u*vertical u=radius u*radius u := by
  have i := horizontalLower h
  have k := mul_nonneg h.1 h.1
  unfold reliability horizontal vertical radius at *
  grind

theorem lotteries (h : reliability u) :
    horizontal u ≤ mass u ∧ radius u ≤ mass u ∧
    2*mass u=radius u+horizontal u+vertical u := by
  have k := mul_nonneg h.1 h.1
  have l := mul_nonneg h.1 (show 0 ≤ 1-u by unfold reliability at h; grind)
  unfold reliability horizontal vertical radius mass at *
  grind

/-- The event is this category and a wrong terminal sign for one
    balanced input. Near is its mass at the more likely pole.
    The allowed error is in probability units before rescaling. -/
def ticket (u wrong near far tilted ε : R) :=
  0 ≤ tilted ∧ 0 ≤ ε ∧
  radius u*tilted+(mass u-radius u)*near ≤
    horizontal u*wrong+(mass u-horizontal u)*far+mass u*ε

/-- e sums the two wrong masses, one on each balanced input.
    δ pays for the pair of one-sided ticket errors. -/
def tested (p u e δ : R) :=
  0 ≤ p ∧ reliability u ∧
  ∃ w a b t v ε η,
    ticket u w a b t ε ∧ ticket u (e-w) (p*(1+u)-a) (p*(1-u)-b) v η ∧
    mass u*(ε+η) ≤ horizontal u*δ

theorem exactCharge {s : R} (h : reliability u) :
    mass u*s ≤ horizontal u*δ ↔ 9*s ≤ (9-5*u)*δ := by
  have k : 0 < 9+5*u := by unfold reliability at h; grind
  rw [← Field.IsOrdered.mul_le_mul_iff_of_pos_left k (a := 9*s) (b := (9-5*u)*δ)]
  unfold mass horizontal
  grind

theorem uniformCharge {s : R} (h : reliability u) (n : 0 ≤ s) :
    mass u*s ≤ horizontal u*(9/4*s) := by
  rw [exactCharge h]
  have k := mul_nonneg (show 0 ≤ 1-u by unfold reliability at h; grind) n
  grind

theorem projection (h : tested p u e δ) :
    horizontal u*(p-e-δ) ≤ (81-65*u*u)*p := by
  obtain ⟨_,k,w,a,b,t,v,ε,η,h1,h2,h3⟩ := h
  have r := (tilt k).2.2.1
  have i := mul_nonneg (show 0 ≤ radius u by grind) h1.1
  have j := mul_nonneg (show 0 ≤ radius u by grind) h2.1
  obtain ⟨_,_,l⟩ := h1
  obtain ⟨_,_,m⟩ := h2
  unfold horizontal mass radius at *
  grind

def deviation (p u : R) := p*(u-3/5)*(u-3/5)

def slack (p u e δ : R) :=
  45*p-27*p*u-36*(p-e-δ)-25*deviation p u

def surplus (p u : R) := p*u*((5*u-3)*(5*u-3))*(25*u+27)

theorem factor (p u e δ : R) :
    horizontal u*slack p u e δ =
    surplus p u+36*((81-65*u*u)*p-horizontal u*(p-e-δ)) := by
  unfold horizontal slack surplus deviation
  grind

theorem strengthened (h : tested p u e δ) :
    surplus p u ≤ horizontal u*slack p u e δ := by
  have k := projection h
  rw [factor]
  grind

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem nonnegative (a : 0 ≤ p) (h : reliability u) : 0 ≤ surplus p u := by
  have b := h.1
  exact mul_nonneg (mul_nonneg (mul_nonneg a b) (square (5*u-3))) (by grind)

theorem zeroSurplus (a : 0 < p) (h : reliability u) :
    surplus p u = 0 ↔ u=0 ∨ u=3/5 := by
  constructor
  · intro k
    by_cases t : u=0
    · exact .inl t
    have r : 0 < u := by unfold reliability at h; grind
    by_cases q : 5*u=3
    · exact .inr (by grind)
    have b : 0 < (5*u-3)*(5*u-3) := by
      by_cases z : 0 < 5*u-3
      · exact mul_pos z z
      · have l := mul_pos (show 0 < 3-5*u by grind) (show 0 < 3-5*u by grind)
        grind
    have n := mul_pos (mul_pos (mul_pos a r) b) (show 0 < 25*u+27 by grind)
    unfold surplus at k
    grind
  · intro k
    unfold surplus
    grind

theorem row (h : tested p u e δ) : 0 ≤ slack p u e δ := by
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left (tilt h.2.1).1).mp
  have k := strengthened h
  have i := nonnegative h.1 h.2.1
  grind

theorem rowEquality (h : tested p u e δ) (a : 0 < p) :
    slack p u e δ=0 ↔
    (u=0 ∨ u=3/5) ∧ horizontal u*(p-e-δ)=(81-65*u*u)*p := by
  have n := nonnegative h.1 h.2.1
  have b := projection h
  have k := factor p u e δ
  rw [← zeroSurplus a h.2.1]
  constructor
  · intro g
    rw [g] at k
    grind
  · intro g
    have l := (tilt h.2.1).1
    have m := (Field.IsOrdered.mul_le_mul_iff_of_pos_left l).mp
      (show horizontal u*slack p u e δ ≤ horizontal u*0 by grind)
    have j := row h
    grind

def total (xs : List I) (f : I → R) : R :=
  match xs with
  | [] => 0
  | i :: tail => f i + total tail f

variable {P U E D : I → R} {xs : List I}

def guess (xs : List I) (P U : I → R) :=
  (1+total xs (fun i => P i*U i))/2

def correct (xs : List I) (E : I → R) := 1-total xs E/2

def risk (xs : List I) (P U : I → R) :=
  total xs (fun i => deviation (P i) (U i))

def budget (xs : List I) (P U E D : I → R) :=
  total xs (fun i => slack (P i) (U i) (E i) (D i))

theorem expand (xs : List I) (P U E D : I → R) :
    budget xs P U E D = 45*total xs P-27*total xs (fun i => P i*U i)-
      36*(total xs P-total xs E-total xs D)-25*risk xs P U := by
  unfold budget risk
  induction xs with
  | nil => simp only [total]; grind
  | cons i xs ih => simp only [total,slack] at *; grind

theorem addRows (xs : List I) (h : ∀ i, tested (P i) (U i) (E i) (D i)) :
    0 ≤ budget xs P U E D ∧
    (budget xs P U E D=0 ↔ ∀ i ∈ xs, slack (P i) (U i) (E i) (D i)=0) := by
  unfold budget
  induction xs with
  | nil => simp only [total,List.not_mem_nil]; grind
  | cons i xs ih =>
    have b := row (h i)
    simp only [total,List.mem_cons]
    grind

theorem riskNonnegative (xs : List I) (h : ∀ i, 0 ≤ P i) (U : I → R) :
    0 ≤ risk xs P U := by
  unfold risk
  induction xs with
  | nil => simp only [total]; grind
  | cons i xs ih =>
    have b := mul_nonneg (h i) (square (U i-3/5))
    simp only [total,deviation]
    unfold deviation at ih
    grind

def score (xs : List I) (P U E : I → R) (a : R) :=
  3*guess xs P U+4*correct xs E+a*risk xs P U

theorem identity (m : total xs P=1) (U E D : I → R) :
    budget xs P U E D = 18*(6+2*total xs D-score xs P U E (25/18)) := by
  rw [expand,m]
  unfold score guess correct
  grind

theorem sharp (m : total xs P=1) (h : ∀ i, tested (P i) (U i) (E i) (D i)) :
    score xs P U E (25/18) ≤ 6+2*total xs D := by
  have b := (addRows xs h).1
  rw [identity m] at b
  grind

theorem equality (m : total xs P=1) (h : ∀ i, tested (P i) (U i) (E i) (D i)) :
    score xs P U E (25/18)=6+2*total xs D ↔
    ∀ i ∈ xs, slack (P i) (U i) (E i) (D i)=0 := by
  rw [← (addRows xs h).2,identity m]
  grind

theorem requested (m : total xs P=1) (h : ∀ i, tested (P i) (U i) (E i) (D i)) :
    score xs P U E (5/4) ≤ 6+2*total xs D ∧
    (score xs P U E (5/4)=6+2*total xs D ↔
      risk xs P U=0 ∧ score xs P U E (25/18)=6+2*total xs D) := by
  have b := sharp m h
  have r := riskNonnegative xs (fun i => (h i).1) U
  unfold score at *
  refine ⟨by grind,?_⟩
  constructor
  · intro t
    have z : risk xs P U=0 := by grind
    exact ⟨z,by rw [z] at t ⊢; grind⟩
  · rintro ⟨z,t⟩
    rw [z] at t ⊢
    grind

/-- A single retained label, equal pole laws and perfect terminal return. -/
theorem endpoint : tested (1:R) 0 0 0 := by
  refine ⟨by grind,by unfold reliability; grind,0,1/2,1/2,0,0,0,0,?_⟩
  unfold ticket radius mass horizontal
  grind

theorem optimal {a : R}
    (h : ∀ (P U E D : Unit → R), total [()] P=1 →
      (∀ i, tested (P i) (U i) (E i) (D i)) →
      score [()] P U E a ≤ 6+2*total [()] D) : a ≤ 25/18 := by
  have k := h (fun _ => 1) (fun _ => 0) (fun _ => 0) (fun _ => 0)
    (by simp only [total]; grind) (fun _ => endpoint)
  simp only [score,guess,correct,risk,total,deviation] at k
  grind

#check horizontal
#print axioms horizontal
#check vertical
#print axioms vertical
#check radius
#print axioms radius
#check mass
#print axioms mass
#check reliability
#print axioms reliability
#check horizontalLower
#print axioms horizontalLower
#check tilt
#print axioms tilt
#check lotteries
#print axioms lotteries
#check ticket
#print axioms ticket
#check tested
#print axioms tested
#check exactCharge
#print axioms exactCharge
#check uniformCharge
#print axioms uniformCharge
#check projection
#print axioms projection
#check deviation
#print axioms deviation
#check slack
#print axioms slack
#check surplus
#print axioms surplus
#check factor
#print axioms factor
#check strengthened
#print axioms strengthened
#check square
#print axioms square
#check nonnegative
#print axioms nonnegative
#check zeroSurplus
#print axioms zeroSurplus
#check row
#print axioms row
#check rowEquality
#print axioms rowEquality
#check total
#print axioms total
#check guess
#print axioms guess
#check correct
#print axioms correct
#check risk
#print axioms risk
#check budget
#print axioms budget
#check expand
#print axioms expand
#check addRows
#print axioms addRows
#check riskNonnegative
#print axioms riskNonnegative
#check score
#print axioms score
#check identity
#print axioms identity
#check sharp
#print axioms sharp
#check equality
#print axioms equality
#check requested
#print axioms requested
#check endpoint
#print axioms endpoint
#check optimal
#print axioms optimal

end RetainedTest
