/- A4: algebra behind "coupling -> speed difference". Model statements only; no reading as OI's law. -/
set_option linter.unusedSectionVars false
open Lean.Grind
namespace A4
variable {R : Type} [Field R] [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]
/-- shift = kinematic number k of the field type times sum of coupling * charge factor -/
def shift (k a3 a2 aY c3 c2 y : R) : R := k*(a3*c3 + a2*c2 + aY*y)
/-- u and d: whatever a3 and a2 are, the shifts agree iff k = 0 or aY = 0 -/
theorem u_d_iff [IsCharP R 0] (k a3 a2 aY : R) :
    shift k a3 a2 aY (4/3) 0 (4/9) = shift k a3 a2 aY (4/3) 0 (1/9) ↔ k = 0 ∨ aY = 0 := by
  simp only [shift]
  constructor
  · intro h
    have : k * aY = 0 := by grind
    exact Field.of_mul_eq_zero this
  · rintro (h | h) <;> subst h <;> grind
/-- if the factors are ordered and one is strictly larger, no positive couplings equalise the pair (k < 0) -/
theorem ordered_never (k a b c x y z x' y' z' : R) (hk : k < 0) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hx : x' ≤ x) (hy : y' ≤ y) (hz : z' < z) : shift k a b c x y z < shift k a b c x' y' z' := by
  have h1 : 0 ≤ a*(x-x') := OrderedRing.mul_nonneg (Std.le_of_lt ha) (by grind)
  have h2 : 0 ≤ b*(y-y') := OrderedRing.mul_nonneg (Std.le_of_lt hb) (by grind)
  have h3 : 0 < c*(z-z') := OrderedRing.mul_pos hc (by grind)
  have h4 : 0 < (-k)*(a*(x-x') + b*(y-y') + c*(z-z')) := OrderedRing.mul_pos (by grind) (by grind)
  simp only [shift]; grind
/-- equal shifts for all couplings iff equal charge factors (k /= 0) -/
theorem protected_iff (k c3 c2 y c3' c2' y' : R) (hk : k ≠ 0) :
    (∀ a b c, shift k a b c c3 c2 y = shift k a b c c3' c2' y') ↔ c3 = c3' ∧ c2 = c2' ∧ y = y' := by
  simp only [shift]
  constructor
  · intro h
    have h1 := h 1 0 0; have h2 := h 0 1 0; have h3 := h 0 0 1
    have e1 : k*(c3-c3') = 0 := by grind
    have e2 : k*(c2-c2') = 0 := by grind
    have e3 : k*(y-y') = 0 := by grind
    refine ⟨?_, ?_, ?_⟩
    · rcases Field.of_mul_eq_zero e1 with h | h; exact absurd h hk; grind
    · rcases Field.of_mul_eq_zero e2 with h | h; exact absurd h hk; grind
    · rcases Field.of_mul_eq_zero e3 with h | h; exact absurd h hk; grind
  · rintro ⟨rfl, rfl, rfl⟩ a b c; rfl
/-- equal couplings are not enough: with a3=a2=a1=a (hypercharge weight 3/5) the five factors are 21/10,8/5,7/5,9/10,3/5 -/
theorem equal_couplings [IsCharP R 0] (k a : R) :
    shift k a a a (4/3) (3/4) (3/5*(1/36)) = k*a*(21/10) ∧ shift k a a a (4/3) 0 (3/5*(4/9)) = k*a*(8/5) ∧
    shift k a a a (4/3) 0 (3/5*(1/9)) = k*a*(7/5) ∧ shift k a a a 0 (3/4) (3/5*(1/4)) = k*a*(9/10) ∧
    shift k a a a 0 0 (3/5*1) = k*a*(3/5) := by
  simp only [shift]; refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> grind
/-- kinematic number of a charged scalar, in units pi*xi: x = 1/xi^2, Ts, Tt the space and time integrals.
    First form (from the diagrams) = second form, using the sum rule I = 3Ts+Tt. -/
theorem scalar_form [IsCharP R 0] (x Ts Tt I : R) (h : I = 3*Ts + Tt) :
    2*(Ts - Tt*x - I/2*(1-x)) = -(Ts*(1-3*x) + Tt*(1+x)) := by grind
/-- strictly negative as soon as xi^2 >= 3 -/
theorem scalar_neg (x Ts Tt : R) (h0 : 0 < x) (hx : 3*x ≤ 1) (hs : 0 ≤ Ts) (ht : 0 < Tt) :
    -(Ts*(1-3*x) + Tt*(1+x)) < 0 := by
  have h1 : 0 ≤ Ts*(1-3*x) := OrderedRing.mul_nonneg hs (by grind)
  have h2 : 0 < Tt*(1+x) := OrderedRing.mul_pos ht (by grind)
  grind
/-- equal steps and equal integrals: zero -/
theorem scalar_equal_steps (T : R) : -(T*(1-3*1) + T*(1+1)) = 0 := by grind
/-- rescaling a field changes both kinetic coefficients and not their ratio -/
theorem normalisation (z At As : R) (hz : z ≠ 0) (hA : At ≠ 0) : (z*As)/(z*At) = As/At := by grind
/-- one tuned bare number per species always works, and only one -/
theorem tuned (v s b : R) : b + s = v ↔ b = v - s := by grind
/-- OI's step ratio xi^2 = 3: only the time integral is left -/
theorem scalar_at_three [IsCharP R 0] (Ts Tt : R) : -(Ts*(1-3*(1/3)) + Tt*(1+1/3)) = -(4/3)*Tt := by grind
/-- continued to the full real-time step, 1/xi^2 = -1/3: only the sum 3Ts+Tt is left (compare R-SOF P6) -/
theorem scalar_real_time [IsCharP R 0] (Ts Tt : R) : -(Ts*(1-3*(-1/3)) + Tt*(1+(-1/3))) = -(2/3)*(3*Ts+Tt) := by grind
/-- integrand of the carrier shift: negative when 0 < rs < rt -/
theorem carrier_neg (rs rt : R) (h0 : 0 < rs) (h : rs < rt) : rs*(rs-rt) < 0 := by
  have : 0 < rs*(rt-rs) := OrderedRing.mul_pos h0 (by grind)
  grind
/-- exchange of the pair u, d costs nothing without hypercharge -/
theorem u_d_without_hypercharge (k a3 a2 : R) : shift k a3 a2 0 (4/3) 0 (4/9) = shift k a3 a2 0 (4/3) 0 (1/9) := by
  simp only [shift]; grind
/-- a common shift drops out of every difference -/
theorem common (d d' x : R) : (d+x) - (d'+x) = d - d' := by grind
end A4
#print axioms A4.u_d_iff
#print axioms A4.ordered_never
#print axioms A4.protected_iff
#print axioms A4.equal_couplings
#print axioms A4.scalar_form
#print axioms A4.scalar_neg
#print axioms A4.normalisation
#print axioms A4.scalar_at_three
#print axioms A4.scalar_real_time
#print axioms A4.carrier_neg
#print axioms A4.u_d_without_hypercharge
