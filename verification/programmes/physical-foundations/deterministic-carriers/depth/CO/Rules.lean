import Mathlib
/-!
(1) Which kick rules are possible for one carrier; (2) which sign rules of two carriers have operators in ANY Hilbert space;
(3) the transition formulas. -/
/-- A test p of one two-digit carrier reads a linear form and kicks the digits by h·K p. If a repeated test always gives the same
answer (K p does not turn the answer to p), then K = 0 (a plain digit) or K = the exchange-of-digits kick (exclusive tests). -/
theorem kick_rule (K : Matrix (Fin 2) (Fin 2) (ZMod 2))
    (rep : ∀ p : Fin 2 → ZMod 2, p ⬝ᵥ (K.mulVec p) = 0) : K = 0 ∨ K = !![0, 1; 1, 0] := by
  revert rep; revert K; decide

/-- Two carriers with separate tests A 0,1,2 and B 0,1,2 (B with square 1, each A commuting with each B). Let the joint
tests A i * B (s i) of a pairing s multiply to the sign e, those of the turned pairing to the sign e'. Then e = e'. So the sign may depend
only on the sense (even or odd) of the pairing: in any ring, hence in any Hilbert space. -/
theorem turned_pairing {R : Type*} [Ring R] (A B : Fin 3 → R) (hB : ∀ j, B j * B j = 1)
    (hc : ∀ i j, A i * B j = B j * A i) (x y z : Fin 3) (e e' : ℤ)
    (h1 : (A 0 * B x) * (A 1 * B y) * (A 2 * B z) = (e : R))
    (h2 : (A 0 * B y) * (A 1 * B z) * (A 2 * B x) = (e' : R)) : (e : R) = e' := by
  have r : ∀ u v w, (A 0 * B u) * (A 1 * B v) * (A 2 * B w) = (A 0 * A 1 * A 2) * (B u * B v * B w) := by
    intro u v w
    calc _ = A 0 * (B u * A 1) * B v * A 2 * B w := by noncomm_ring
      _ = A 0 * A 1 * B u * (B v * A 2) * B w := by rw [← hc 1 u]; noncomm_ring
      _ = A 0 * A 1 * (B u * A 2) * B v * B w := by rw [← hc 2 v]; noncomm_ring
      _ = _ := by rw [← hc 2 u]; noncomm_ring
  have cw : ∀ j, (A 0 * A 1 * A 2) * B j = B j * (A 0 * A 1 * A 2) := by
    intro j
    calc _ = A 0 * A 1 * (A 2 * B j) := by noncomm_ring
      _ = A 0 * (A 1 * B j) * A 2 := by rw [hc 2 j]; noncomm_ring
      _ = (A 0 * B j) * A 1 * A 2 := by rw [hc 1 j]; noncomm_ring
      _ = _ := by rw [hc 0 j]; noncomm_ring
  rw [r] at h1 h2
  have k : B x * ((A 0 * A 1 * A 2) * (B x * B y * B z)) * B x = (A 0 * A 1 * A 2) * (B y * B z * B x) := by
    calc _ = (B x * (A 0 * A 1 * A 2)) * (B x * B y * B z) * B x := by noncomm_ring
      _ = (A 0 * A 1 * A 2) * (B x * B x) * (B y * B z * B x) := by rw [← cw x]; noncomm_ring
      _ = _ := by rw [hB x]; noncomm_ring
  rw [h1, h2] at k
  rw [← k, (Int.cast_commute e (B x)).symm.eq, mul_assoc, hB x, mul_one]

/-- **Transition.** d = bias of the hidden digit, P(h = 0) = (1+d)/2, 0 ≤ d ≤ 1.
D = chance that a certain answer is turned by an excluded test, J = best chance to name both excluded values,
F = mean quality of a copy made by reading both, V = square sum 6 minus the bound 4 + visible change 2 d. -/
theorem transition (d : ℚ) (D J F V : ℚ) (hD : D = (1 - d) / 2) (hJ : J = (1 + d) / 2)
    (hF : F = (1 + J) / 2) (hV : V = 6 - (4 + 2 * d)) : D + J = 1 ∧ F = 1 - D / 2 ∧ V = 4 * D ∧ (0 < V ↔ d < 1) := by
  subst hD hJ hF hV
  refine ⟨by ring, by ring, by ring, ?_⟩
  constructor <;> intro h <;> linarith
#print axioms kick_rule
#print axioms turned_pairing
#print axioms transition
