import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Algebra.Order.Floor
import Mathlib.Tactic

namespace Axis
def R (m : ℤ) : ℤ := (m + 1) / 3

/-- **Middle-axis law.** a i / b i: real field at the forward / backward neighbour on three axes, nested, total
span at most one level. The rounded sum of the six floors is the floor pair of the MIDDLE axis alone. -/
theorem middle_axis (a1 a2 a3 b1 b2 b3 : ℝ) (h1 : b3 ≤ b2) (h2 : b2 ≤ b1) (h3 : b1 ≤ a1) (h4 : a1 ≤ a2)
    (h5 : a2 ≤ a3) (h6 : a3 ≤ b3 + 1) :
    R (⌊a1⌋ + ⌊b1⌋ + ⌊a2⌋ + ⌊b2⌋ + ⌊a3⌋ + ⌊b3⌋) = ⌊a2⌋ + ⌊b2⌋ := by
  have g1 := Int.floor_mono h1
  have g2 := Int.floor_mono h2
  have g3 := Int.floor_mono h3
  have g4 := Int.floor_mono h4
  have g5 := Int.floor_mono h5
  have g6 : ⌊a3⌋ ≤ ⌊b3⌋ + 1 := by rw [← Int.floor_add_one]; exact Int.floor_mono h6
  unfold R; omega

/-- Hence an arbitrary real shape whose middle axis is the third one rides along that axis, one cell per tick. -/
theorem ride (G : ℤ → ℤ → ℤ → ℝ)
    (hn : ∀ x y z, G x (y-1) z ≤ G x y (z-1) ∧ G x y (z-1) ≤ G (x-1) y z ∧ G (x-1) y z ≤ G (x+1) y z ∧
      G (x+1) y z ≤ G x y (z+1) ∧ G x y (z+1) ≤ G x (y+1) z ∧ G x (y+1) z ≤ G x (y-1) z + 1)
    (X : ℤ → ℤ → ℤ → ℤ → ℤ) (hX : ∀ t x y z, X t x y z = ⌊G x y (z+t)⌋) (t x y z : ℤ) :
    X (t+1) x y z = R (X t (x+1) y z + X t (x-1) y z + X t x y (z+1) + X t x y (z-1)
      + X t x (y+1) z + X t x (y-1) z) - X (t-1) x y z := by
  simp only [hX]
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := hn x y (z+t)
  have := middle_axis _ _ _ _ _ _ h1 h2 h3 h4 h5 h6
  have e1 : z + 1 + t = z + t + 1 := by ring
  have e2 : z - 1 + t = z + t - 1 := by ring
  have e3 : z + (t + 1) = z + t + 1 := by ring
  have e4 : z + (t - 1) = z + t - 1 := by ring
  rw [e1, e2, e3, e4, this]; ring

open Filter Topology in
/-- **Rigidity lemma.** A C¹ phase that sends every 1/N-grid into the 1/N-grid is affine with integer slope. -/
theorem rigid (g g' : ℝ → ℝ) (hd : ∀ x, HasDerivAt g (g' x) x) (hc : Continuous g')
    (hg : ∀ (N : ℕ) (j : ℤ), 0 < N → ∃ m : ℤ, g ((j:ℝ) / N) = m / N) :
    ∃ (k : ℤ) (b : ℝ), ∀ x, g x = k * x + b := by
  have clo : IsClosed (Set.range ((↑) : ℤ → ℝ)) := Int.isClosedEmbedding_coe_real.isClosed_range
  have rat : ∀ r : ℚ, g' r ∈ Set.range ((↑) : ℤ → ℝ) := by
    intro r
    have hs := (hasDerivAt_iff_tendsto_slope_zero).1 (hd (r:ℝ))
    have hN : Tendsto (fun n : ℕ => ((((n:ℝ)+1) * r.den)⁻¹ : ℝ)) atTop (𝓝[≠] 0) := by
      rw [tendsto_nhdsWithin_iff]
      have hdp : (0:ℝ) < r.den := by exact_mod_cast r.den_pos
      refine ⟨?_, Eventually.of_forall fun n => ?_⟩
      · exact tendsto_inv_atTop_zero.comp ((tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds).atTop_mul_const hdp)
      · have : (0:ℝ) < ((n:ℝ)+1) * r.den := by positivity
        exact (inv_pos.2 this).ne'
    refine clo.mem_of_tendsto (hs.comp hN) (Eventually.of_forall fun n => ?_)
    have hdp : (0:ℝ) < r.den := by exact_mod_cast r.den_pos
    have hNpos : 0 < (n+1) * r.den := Nat.mul_pos (Nat.succ_pos n) r.den_pos
    obtain ⟨m1, h1⟩ := hg ((n+1) * r.den) (r.num * (n+1) + 1) hNpos
    obtain ⟨m0, h0⟩ := hg ((n+1) * r.den) (r.num * (n+1)) hNpos
    have hr : (r:ℝ) = r.num / r.den := by exact_mod_cast (Rat.num_div_den r).symm
    have hn : ((n:ℝ)+1) ≠ 0 := by positivity
    have e0 : (r:ℝ) = ((r.num * (n+1) : ℤ) : ℝ) / (((n+1) * r.den : ℕ) : ℝ) := by
      rw [hr]; push_cast; field_simp
    have e1 : (r:ℝ) + (((n:ℝ)+1) * r.den)⁻¹ = ((r.num * (n+1) + 1 : ℤ) : ℝ) / (((n+1) * r.den : ℕ) : ℝ) := by
      rw [hr]; push_cast; field_simp
    refine ⟨m1 - m0, ?_⟩
    simp only [Function.comp, smul_eq_mul]
    have h0' : g (r:ℝ) = (m0:ℝ) / (((n+1) * r.den : ℕ) : ℝ) := by rw [e0]; exact h0
    rw [e1, h1, h0']; push_cast; field_simp
  have all : ∀ x, g' x ∈ Set.range ((↑) : ℤ → ℝ) := by
    intro x
    have : IsClosed (g' ⁻¹' Set.range ((↑) : ℤ → ℝ)) := clo.preimage hc
    have dq : Dense (Set.range ((↑) : ℚ → ℝ)) := Rat.denseRange_cast
    have sub : Set.range ((↑) : ℚ → ℝ) ⊆ g' ⁻¹' Set.range ((↑) : ℤ → ℝ) := by
      rintro _ ⟨r, rfl⟩; exact rat r
    exact (this.closure_subset_iff.2 sub) (dq x)
  choose F hF using all
  have hFc : Continuous F := by
    rw [Int.isClosedEmbedding_coe_real.isInducing.continuous_iff]
    have : ((↑) : ℤ → ℝ) ∘ F = g' := funext hF
    rw [this]; exact hc
  have hconst : ∀ x, F x = F 0 := fun x => PreconnectedSpace.constant inferInstance hFc
  refine ⟨F 0, g 0, fun x => ?_⟩
  have hder : ∀ x, HasDerivAt (fun x => g x - (F 0 : ℝ) * x) 0 x := by
    intro x
    have h := (hd x).sub ((hasDerivAt_id x).const_mul (F 0 : ℝ))
    have e : g' x - (F 0:ℝ) * 1 = 0 := by rw [← hF x, hconst x]; ring
    rw [e] at h; exact h
  have := is_const_of_deriv_eq_zero (fun x => (hder x).differentiableAt) (fun x => (hder x).deriv) x 0
  simp only [mul_zero, sub_zero] at this; linarith
end Axis
#print axioms Axis.middle_axis
#print axioms Axis.ride
#print axioms Axis.rigid
