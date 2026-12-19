import Std

/-!
# Exposures, detected records and actuating a second gate

Real application in LAW and RESULT. Work in an ordered commutative ring.
Ratios are represented by their defining equalities. The continuous
source and the operation of the actual lines are separate hypotheses.
-/

namespace Dose
open Std Lean.Grind
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

/-- At a positive total charge scale H, dividing out both H and
the reference width a is justified at every sample, ties included. -/
theorem charge {H a r q f g : K} (live : 0 < H)
    (openRef : 0 < a) (ratio : g = a*q) :
    (H*(a*r) ≤ H*(g*f)) ↔ r ≤ q*f := by
  have eq : H*(g*f) = H*(a*(q*f)) := by rw [ratio]; grind
  rw [eq]
  constructor
  · intro hr
    by_cases e : r ≤ q*f
    · exact e
    have j : q*f < r := by grind
    have := OrderedRing.mul_lt_mul_of_pos_left
      (OrderedRing.mul_lt_mul_of_pos_left j openRef) live
    grind
  · intro h
    exact OrderedRing.mul_le_mul_of_nonneg_left
      (OrderedRing.mul_le_mul_of_nonneg_left h (Preorder.le_of_lt openRef))
      (Preorder.le_of_lt live)

/-- Four comparison lines at two samples, in order plus early, plus
final, minus final, minus early. Cuts are coordinates on the same rail. -/
def pattern (r l x y u : K) (e p m d : Prop) : Prop :=
  (e ↔ r ≤ l) ∧ (p ↔ r ≤ x) ∧ (m ↔ y ≤ r) ∧ (d ↔ u ≤ r)

theorem endpoints {f q k : K} (lo : 0 ≤ f) (hi : f ≤ 1)
    (early : 0 ≤ k) (nested : k ≤ q) (safe : q ≤ 1) :
    0 ≤ k*f ∧ k*f ≤ q*f ∧ q*f ≤ 1-q*(1-f) ∧
    1-q*(1-f) ≤ 1-k*(1-f) ∧ 1-k*(1-f) ≤ 1 := by
  have hl : 0 ≤ 1-f := by grind
  have := OrderedRing.mul_le_mul_of_nonneg_right early lo
  have := OrderedRing.mul_le_mul_of_nonneg_right nested lo
  have := OrderedRing.mul_le_mul_of_nonneg_right early hl
  have := OrderedRing.mul_le_mul_of_nonneg_right nested hl
  grind

/-- Apart from a shared threshold tie, these five intervals exhaust
every fault-free command with ordered cuts, including zero-width strips. -/
theorem partition {r l x y u : K} {e p m d : Prop}
    (a : l ≤ x) (b : x ≤ y) (c : y ≤ u)
    (tie : ¬(r = x ∧ r = y)) (t : pattern r l x y u e p m d) :
    ((e ∧ p ∧ ¬ m ∧ ¬ d) ↔ r ≤ l) ∧
    ((¬ e ∧ p ∧ ¬ m ∧ ¬ d) ↔ l < r ∧ r ≤ x) ∧
    ((¬ e ∧ ¬ p ∧ ¬ m ∧ ¬ d) ↔ x < r ∧ r < y) ∧
    ((¬ e ∧ ¬ p ∧ m ∧ ¬ d) ↔ y ≤ r ∧ r < u) ∧
    ((¬ e ∧ ¬ p ∧ m ∧ d) ↔ u ≤ r) ∧
    (r ≤ l ∨ (l < r ∧ r ≤ x) ∨ (x < r ∧ r < y) ∨
      (y ≤ r ∧ r < u) ∨ u ≤ r) := by
  unfold pattern at t
  grind

/-- The unit interval on which both final lines are high. -/
def both (f r : K) : Prop := r ≤ 2*f ∧ 1-r ≤ 2*(1-f)

def HasWidth (P : K → Prop) (w : K) : Prop :=
  ∃ l u : K, 0 ≤ l ∧ l ≤ u ∧ u ≤ 1 ∧ w = u-l ∧
    ∀ r, 0 ≤ r → r ≤ 1 → (P r ↔ l ≤ r ∧ r ≤ u)

/-- High exposure. A pulse pair ordered either way gives the same
double-hit width if the absolute power imbalance d is the same. -/
theorem overlap {d f : K} (a : 0 ≤ d) (b : d ≤ 1)
    (power : 2*f = 1+d ∨ 2*f = 1-d) : HasWidth (both f) (1-d) := by
  unfold HasWidth both
  rcases power with h | h
  · exact ⟨d, 1, by grind⟩
  · exact ⟨0, 1-d, by grind⟩

/-- Every pure input in either axial or transverse pair. The subscript
p / m denotes the sign of the supplied polarization, e / w the other pair. -/
theorem comparePairs {d p m e w : K} (a : 0 ≤ d) (b : d ≤ 1)
    (hp : 2*p = 1+d) (hm : 2*m = 1-d)
    (he : 2*e = 1) (hw : 2*w = 1) :
    HasWidth (both p) (1-d) ∧ HasWidth (both m) (1-d) ∧
    HasWidth (both e) 1 ∧ HasWidth (both w) 1 := by
  have zero : (0 : K) ≤ 0 := by grind
  have one : (0 : K) ≤ 1 := by grind
  have aux (s : K) (h : 2*s = 1) : HasWidth (both s) 1 := by
    have := overlap (f := s) zero one (.inl (by grind))
    grind
  exact ⟨overlap a b (.inl hp), overlap a b (.inr hm), aux e he, aux w hw⟩

/-- If each mixture's recorded probability is within E of the
appropriate width, the separation survives. Only adverse sides needed. -/
theorem separated {d A T E : K} (axial : A ≤ 1-d+E)
    (transverse : 1-E ≤ T) (gap : E+E < d) : A < T := by
  grind

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
/-- Strip lengths in order down the rail. Nonnegativity from endpoints. -/
theorem widths (f q k : K) :
    q*f-k*f = (q-k)*f ∧ (1-q*(1-f))-q*f = 1-q ∧
    (1-k*(1-f))-(1-q*(1-f)) = (q-k)*(1-f) ∧
    1-(1-k*(1-f)) = k*(1-f) := by
  grind

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
/-- For either B timing tag of weight h, C sign strips of
weights k and q-k, the opposite strips and C silence, keep the full
masses before any decision to pool. g is the positive output fraction.
The equation p*g=j suffices even on a null branch. -/
theorem histories {p g j : K} (power : p*g = j) (h q k : K) :
    h*p*(k*g) = h*k*j ∧
    h*p*((q-k)*g) = h*(q-k)*j ∧
    h*p*(1-q) = h*(1-q)*p ∧
    h*p*((q-k)*(1-g)) = h*(q-k)*(p-j) ∧
    h*p*(k*(1-g)) = h*k*(p-j) := by
  subst j
  grind

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
/-- Affine branch powers p, j give affine unnormalized rows. u,v
are selected coefficients, w also allows an unconditional failure row. -/
theorem mixtures (p p' j j' u v w t : K) :
    w + u*(t*p+(1-t)*p') + v*(t*j+(1-t)*j') =
    t*(w+u*p+v*j)+(1-t)*(w+u*p'+v*j') := by
  grind

/-- Scalar work barrier. cost is the drag factor times squared
travel, cap the positive input allowance, window the longest possible
between-sample duration, crossed includes even an invalid traverse.
The continuous work inequality must be supplied for the actual drive. -/
theorem barrier {cost cap window : K} (w : 0 ≤ cap)
    (wall : window*cap < cost) (crossed : Prop)
    (work : crossed → ∃ t, t ≤ window ∧ cost ≤ t*cap) : ¬crossed := by
  intro c
  obtain ⟨t, h, m⟩ := work c
  have := OrderedRing.mul_le_mul_of_nonneg_right h w
  grind

/-- A feasible calibration of duration t can fit between guards.
Translation of a fixed program needs an actual release edge. -/
theorem replay {t lag δ : K} (fits : t ≤ 2-2*δ) :
    (-lag+δ)+t ≤ 2-lag-δ := by
  grind

/-- Robust record test at the specified gain. The only continuous
input to each high comparator is the fraction assigned to it.
This connects the two mixer power equations directly to both flags. -/
theorem liveTest {d p m e w A T E : K} (a : 0 ≤ d) (b : d ≤ 1)
    (hp : 2*p = 1+d) (hm : 2*m = 1-d)
    (he : 2*e = 1) (hw : 2*w = 1)
    (obsA : ∀ v, HasWidth (both p) v → HasWidth (both m) v → A ≤ v+E)
    (obsT : ∀ v, HasWidth (both e) v → HasWidth (both w) v → v-E ≤ T)
    (gap : E+E < d) : A < T := by
  obtain ⟨pp, mm, ee, ww⟩ := comparePairs a b hp hm he hw
  exact separated (obsA _ pp mm) (obsT _ ee ww) gap

/-- Width of the high-exposure double interval along the second path.
p is the nonzero branch power and g the local positive fraction.
The path pair gives d = 1, the transverse pair d = marker gain. -/
theorem lateOverlap {d p g j : K} (a : 0 ≤ d) (b : d ≤ 1)
    (live : 0 < p) (rel : p*g = j)
    (paths : 2*j = p*(1+d) ∨ 2*j = p*(1-d)) :
    HasWidth (both g) (1-d) := by
  apply overlap a b
  have canc (x : K) (h : 2*j = p*x) : 2*g = x := by
    have heq : p*(2*g) = p*x := by rw [← h, ← rel]; grind
    by_cases k : 2*g < x
    · have := OrderedRing.mul_lt_mul_of_pos_left k live
      grind
    by_cases l : x < 2*g
    · have := OrderedRing.mul_lt_mul_of_pos_left l live
      grind
    grind
  exact paths.imp (canc _) (canc _)

/-- A sufficient upper estimate for the calibration work which also
blocks a later move at the same budget. Uses only dimensional products.
u = M L², v = γ L². The right inequality covers faulty captures too. -/
theorem budgetGap {u v τ : K} (pos : 0 < τ) (drag : 0 < v) (inertia : u ≤ v*τ)
    (W : K) (cap : 3*W*τ = v) :
    6*u+4*v*(8*τ) < 3*W*(8*τ)^2 ∧ (2*τ)*W < v := by
  have hv := OrderedRing.mul_lt_mul_of_pos_right drag pos
  have e : 3*W*(8*τ)^2 = 64*(v*τ) := by rw [← cap]; grind
  have f : 3*((2*τ)*W) = 2*v := by rw [← cap]; grind
  rw [e]
  grind

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
/-- Two independent source draws, with one repeated common rail.
Each of the two mixed-label cases loses the interval p-m. -/
theorem reuse (p m d : K) (hp : 2*p = 1+d) (hm : 2*m = 1-d) :
    1+(1-(p-m))+(1-(p-m))+1 = 4-2*d := by
  grind

/-- Under half reference and full sensing the first strobe
selects a leading side. Each side can end with either one or two
lines high. The equality at r=f is retained separately. -/
theorem highPartition {r f : K} {e p m d : Prop}
    (t : pattern r f (2*f) (1-2*(1-f)) f e p m d)
    (lo : 0 ≤ f) (hi : f ≤ 1) :
    ((e ∧ p ∧ ¬m ∧ ¬d) ↔ r < 2*f-1) ∧
    ((e ∧ p ∧ m ∧ ¬d) ↔ 2*f-1 ≤ r ∧ r < f) ∧
    ((e ∧ p ∧ m ∧ d) ↔ r = f) ∧
    ((¬e ∧ p ∧ m ∧ d) ↔ f < r ∧ r ≤ 2*f) ∧
    ((¬e ∧ ¬p ∧ m ∧ d) ↔ 2*f < r) ∧
    ((p ∧ m) ↔ both f r) ∧ (e ∨ d) ∧ (p ∨ m) := by
  unfold pattern at t
  unfold both
  grind

/-- Relate the minus charge expression to the lower cut.
Use charge with (1-r, 1-f) to supply the left member. -/
theorem reflect (q r f : K) : 1-r ≤ q*(1-f) ↔ 1-q*(1-f) ≤ r := by
  grind

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
/-- Physical pre-delay branch power from the individual guide powers.
u and v are the input powers. a and c are doubled transmissions.
b has already been included in the signed calibration d. -/
theorem branch {u v a c d : K} (norm : u+v = 1)
    (t : a = 1+d) (r : c = 1-d) :
    a*u+c*v = 1+d*(u-v) ∧ a*u-c*v = (u-v)+d := by
  subst a
  subst c
  have h : d*(u+v) = d := by rw [norm]; grind
  grind

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
/-- Joint probabilities at normal dose obtained from the two
pre-delay power differences. No division by a null event. -/
theorem signs {p j z d r m : K} (hb : 2*p = 1+d*z)
    (hc : 2*j = p+r) (hr : 2*r = m) :
    4*j = 1+d*z+m ∧ 4*(p-j) = 1+d*z-m := by
  grind

end Dose

#print axioms Dose.charge
#print axioms Dose.endpoints
#print axioms Dose.partition
#print axioms Dose.overlap
#print axioms Dose.comparePairs
#print axioms Dose.separated
#print axioms Dose.widths
#print axioms Dose.histories
#print axioms Dose.mixtures
#print axioms Dose.barrier
#print axioms Dose.replay
#print axioms Dose.liveTest
#print axioms Dose.lateOverlap
#print axioms Dose.budgetGap
#print axioms Dose.reuse
#print axioms Dose.highPartition
#print axioms Dose.reflect
#print axioms Dose.branch
#print axioms Dose.signs
