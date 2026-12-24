import Transfer
import Quadratures

/-!
# Actual predictability, the unsorted scan and robust transfer

The same weights are used at all phases and for the direct read. The
coordinates use the convention Re((c + i s)(x + i y)) = c x - s y.
-/
namespace Records
open Std Lean.Grind Classical
noncomputable section
variable {K R : Type}

section Coordinates
variable [Field K] [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]
  {B : Direct R K} {A : Alphabet R}

def Direct.average (h : B.Normal A) := Integral.finite A B.mass (Direct.mass_pos h)

theorem Direct.normal_average (h : B.Normal A) :
    (Direct.average h).L (fun _ => 1) = 1 :=
  Integral.finite_normal A B.mass _ h.total

theorem abs_scale {a : K} (h : 0 ≤ a) (z : K) :
    magnitude (a*z) = a*magnitude z := by
  by_cases hz : 0 ≤ z
  · have := nonnegMul h hz
    grind [magnitude]
  · have := nonnegMul h (show 0 ≤ -z by grind)
    have eq : magnitude z = -z := by grind [magnitude]
    rw [eq, Ring.mul_neg]
    grind [magnitude]

theorem Direct.prediction (h : B.Normal A) {z : R → K}
    (hz : ∀ r, B.plus r-B.minus r = B.mass r*z r) :
    B.advantage A = (Direct.average h).L (fun r => magnitude (z r)) := by
  unfold advantage
  simp only [average, Integral.finite]
  congr 1
  funext r
  rw [hz,abs_scale (B.mass_pos h r)]

def Direct.visSq (h : B.Normal A) (x y : R → K) :=
  let m := Direct.average h
  m.L x*m.L x + m.L y*m.L y

/-- Mean branch slack plus three actual centered second moments. -/
theorem Direct.decompose (h : B.Normal A) {z : R → K} (x y : R → K)
    (hz : ∀ r, B.plus r-B.minus r = B.mass r*z r) :
    let m := Direct.average h
    1 - B.advantage A*B.advantage A - Direct.visSq h x y =
      m.loss z x y + m.spread (fun r => magnitude (z r)) + m.spread x + m.spread y := by
  let m := Direct.average h
  have e : m.loss (fun r => magnitude (z r)) x y = m.loss z x y := by
    unfold Integral.loss
    congr 1
    funext r
    grind [magnitude]
  have hs := m.slack (Direct.normal_average h) (z := fun r => magnitude (z r))
    (x := x) (y := y) trivial trivial trivial
  rw [e] at hs
  rw [B.prediction h hz]
  exact hs

theorem Direct.disk (h : B.Normal A) {z x y : R → K}
    (hz : ∀ r, B.plus r-B.minus r = B.mass r*z r)
    (ball : ∀ r, z r*z r+x r*x r+y r*y r ≤ 1) :
    B.advantage A*B.advantage A + Direct.visSq h x y ≤ 1 := by
  let m := Direct.average h
  have hs := B.decompose h x y hz
  have hw := m.loss_nonneg trivial trivial trivial ball
  have ha := m.spread_nonneg (f := fun r => magnitude (z r)) trivial
  have hx := m.spread_nonneg (f := x) trivial
  have hy := m.spread_nonneg (f := y) trivial
  grind

/-- A unit-phase projection is bounded by the amplitude. -/
theorem project {x y c s v : K} (unit : c*c+s*s = 1)
    (pv : 0 ≤ v) (bound : x*x+y*y ≤ v*v) :
    -v ≤ c*x-s*y ∧ c*x-s*y ≤ v := by
  have h := squareNonneg (c*y+s*x)
  have eq : (c*x-s*y)*(c*x-s*y) + (c*y+s*x)*(c*y+s*x) =
      (c*c+s*s)*(x*x+y*y) := by grind
  rw [unit] at eq
  have sq : (c*x-s*y)*(c*x-s*y) ≤ v*v := by grind
  have f (a : K) (ha : a*a ≤ v*v) : a ≤ v := by
    by_cases gt : v < a
    · have pos : 0 < a := by grind
      have := OrderedRing.mul_lt_mul_of_pos_left gt pos
      have := OrderedRing.mul_le_mul_of_nonneg_right (Preorder.le_of_lt gt) pv
      grind
    grind
  have := f (-(c*x-s*y)) (by grind)
  have := f (c*x-s*y) sq
  grind
end Coordinates

variable [Field K] [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]
  {P Q B : Direct R K} {A : Alphabet R}

/-- The posterior on all nonempty rows and a bounded zero representative. -/
def Direct.posterior (B : Direct R K) (r : R) :=
  if 0 < B.mass r then (B.plus r-B.minus r)/B.mass r else 0

theorem Direct.condition (hb : B.Normal A) (r : R) :
    B.plus r - B.minus r = B.mass r * B.posterior r ∧
    -1 ≤ B.posterior r ∧ B.posterior r ≤ 1 ∧
    (B.mass r = 0 → B.posterior r = 0) := by
  have pp := hb.plus r
  have pn := hb.minus r
  by_cases h : 0 < B.mass r
  · have eq : B.mass r * B.posterior r = B.plus r - B.minus r := by
      rw [posterior,if_pos h]
      exact numerator _ h
    have lo := cancelNonneg (x := 1+B.posterior r) h (by
      rw [Semiring.left_distrib,eq]
      unfold mass
      grind)
    have hi := cancelNonneg (x := 1-B.posterior r) h (by
      have e : B.mass r * (1-B.posterior r) = B.mass r - (B.plus r-B.minus r) := by grind
      rw [e]
      unfold mass
      grind)
    grind
  · have hm : B.mass r = 0 := by have := B.mass_pos hb r; grind
    have := B.zero_row hb hm
    rw [posterior,if_neg h]
    grind

def Direct.scan (B : Direct R K) (A : Alphabet R) (x y : R → K) (c s : K) :=
  tally A.labels (fun r => B.mass r * ((1+c*x r-s*y r)/2))

theorem Direct.harmonic (h : B.Normal A) (x y : R → K) (c s : K) :
    2*B.scan A x y c s =
      1+c*(Direct.average h).L x-s*(Direct.average h).L y := by
  have eq : (fun r => 2*(B.mass r*((1+c*x r-s*y r)/2))) =
      (fun r => B.mass r + c*(B.mass r*x r) - s*(B.mass r*y r)) := by
    funext r
    grind
  unfold scan
  rw [← tally_scale,eq,tally_sub,tally_add,tally_scale,tally_scale,h.total]
  rfl

theorem Direct.fringe (h : B.Normal A) {x y : R → K} {v : K}
    (pv : 0 ≤ v) (ev : v*v = Direct.visSq h x y) :
    (∀ c s, c*c+s*s=1 → (1-v)/2 ≤ B.scan A x y c s ∧ B.scan A x y c s ≤ (1+v)/2) ∧
    (∃ c s, c*c+s*s=1 ∧ B.scan A x y c s = (1+v)/2 ∧
      B.scan A x y (-c) (-s) = (1-v)/2) := by
  let u := (Direct.average h).L x
  let w := (Direct.average h).L y
  change v*v = u*u+w*w at ev
  have law (c s : K) : 2*B.scan A x y c s = 1+c*u-s*w := B.harmonic h x y c s
  have bounds (c s : K) (unit : c*c+s*s=1) :
      (1-v)/2 ≤ B.scan A x y c s ∧ B.scan A x y c s ≤ (1+v)/2 := by
    have := project (x := u) (y := w) unit pv (by grind)
    have := law c s
    grind
  refine ⟨bounds, ?_⟩
  by_cases hv : 0 < v
  · let c := u/v
    let s := (-w)/v
    have ec : v*c = u := numerator u hv
    have es : v*s = -w := numerator (-w) hv
    have sq : 0 < v*v := by have := OrderedRing.mul_lt_mul_of_pos_left hv hv; grind
    have unit : c*c+s*s=1 := by
      apply cancel sq
      calc
        _ = (v*c)*(v*c) + (v*s)*(v*s) := by grind
        _ = _ := by rw [ec, es]; grind
    have extreme : c*u-s*w=v := by
      apply cancel hv
      calc
        _ = (v*c)*u-(v*s)*w := by grind
        _ = _ := by rw [ec,es]; grind
    have := law c s
    have := law (-c) (-s)
    exact ⟨c,s,unit,by grind,by grind⟩
  · have := bounds 1 0 (by grind)
    have := bounds (-1) (-0) (by grind)
    exact ⟨1,0,by grind,by grind,by grind⟩

theorem row_fringe {z x y c s : K} (hc : c*c+s*s=1) (ball : z*z+x*x+y*y ≤ 1) :
    0 ≤ (1+c*x-s*y)/2 ∧ 0 ≤ (1-c*x+s*y)/2 ∧
    (1+c*x-s*y)/2 + (1-c*x+s*y)/2 = 1 := by
  have := squareNonneg z
  have := project (x := x) (y := y) (v := 1) hc (by grind) (by grind)
  grind

theorem robust_disk (hp : P.Normal A) (hq : Q.Normal A) (hb : B.Normal A)
    {z x y : R → K} (hz : ∀ r, B.plus r-B.minus r = B.mass r*z r)
    (ball : ∀ r, z r*z r+x r*x r+y r*y r ≤ 1) :
    let safe := positive (separation A P Q - 2*allowance A P Q B)
    safe*safe + Direct.visSq hb x y ≤ 1 := by
  let safe := positive (separation A P Q - 2*allowance A P Q B)
  have low : 0 ≤ safe := positive_nonneg _
  have upper : safe ≤ B.advantage A := by
    have := transfer hp hq hb
    have := B.adv_nonneg A
    unfold safe
    grind [positive,magnitude]
  have := OrderedRing.mul_le_mul_of_nonneg_left upper low
  have := OrderedRing.mul_le_mul_of_nonneg_right upper (B.adv_nonneg A)
  have := B.disk hb hz ball
  grind

theorem tagged_disk (hb : B.Normal A) (p : ∀ r, B.plus r = P.mass r / 2)
    (q : ∀ r, B.minus r = Q.mass r / 2)
    {z x y : R → K} (hz : ∀ r, B.plus r-B.minus r = B.mass r*z r)
    (ball : ∀ r, z r*z r+x r*x r+y r*y r ≤ 1) :
    separation A P Q * separation A P Q + Direct.visSq hb x y ≤ 1 := by
  rw [← exact_transfer A P Q B p q]
  exact B.disk hb hz ball

end
end Records

#print axioms Records.Direct.prediction
#print axioms Records.Direct.decompose
#print axioms Records.Direct.disk
#print axioms Records.Direct.condition
#print axioms Records.Direct.harmonic
#print axioms Records.Direct.fringe
#print axioms Records.row_fringe
#print axioms Records.robust_disk
#print axioms Records.tagged_disk
