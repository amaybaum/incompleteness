import OIBridge.CellsKeep

/-! # The two-cell law is fixed up to one sign -/

namespace OIBridge.Cells
namespace World
open Module
variable {W : World}
namespace Setting
variable (S : W.Setting)

/-- The table of a law of a pair: a quarter turn of the first cell about axis 1, in the sense given
by axis 3 of the second, and the same with the cells exchanged up to the sign `κ`. -/
structure Quarter (κ : ℝ) (K : W.P ≃ₗ[ℝ] W.P) : Prop where
  h00 : K (S.d 0 0) = S.d 0 0
  h03 : K (S.d 0 3) = S.d 0 3
  h10 : K (S.d 1 0) = S.d 1 0
  h13 : K (S.d 1 3) = S.d 1 3
  h20 : K (S.d 2 0) = S.d 3 3
  h30 : K (S.d 3 0) = -S.d 2 3
  h23 : K (S.d 2 3) = S.d 3 0
  h33 : K (S.d 3 3) = -S.d 2 0
  h01 : K (S.d 0 1) = κ • S.d 1 2
  h02 : K (S.d 0 2) = -κ • S.d 1 1
  h11 : K (S.d 1 1) = κ • S.d 0 2
  h12 : K (S.d 1 2) = -κ • S.d 0 1

theorem s2 : (Real.sqrt 2 / 2) * (Real.sqrt 2 / 2) = 1 / 2 := by
  have := Real.mul_self_sqrt (show (0:ℝ) ≤ 2 by norm_num)
  nlinarith

/-- first law: the partner's axis 3 tells whether the cell makes a half turn about axis 3 -/
theorem exists_L : ∃ L ∈ S.Law, L (S.d 0 0) = S.d 0 0 ∧ L (S.d 1 0) = S.d 1 3 ∧ L (S.d 2 0) = S.d 2 3 ∧
    L (S.d 3 0) = S.d 3 0 ∧ L (S.d 0 3) = S.d 0 3 ∧ L (S.d 1 3) = S.d 1 0 ∧ L (S.d 2 3) = S.d 2 0 ∧
    L (S.d 3 3) = S.d 3 3 := by
  have ha := S.sharp3 (x := 1) (y := 0) (z := 0) (by norm_num)
  have hb := S.sharp3 (x := Real.sqrt 2 / 2) (y := Real.sqrt 2 / 2) (z := 0) (by have := s2; nlinarith)
  obtain ⟨L, -, L1, L2, hL⟩ := exists_controlled S.Q S.C ha hb
  have hLaw := hL S.Law S.contact_law S.turnP_law
  set w := (S.Q.G ha).w
  have hw : W.Sharp w := (S.Q.G ha).w_sharp
  -- turn the second cell so that `w` becomes axis 3
  obtain ⟨g, hg, hgw⟩ : ∃ (g : W.V) (hg : W.Sharp g), (S.Q.G hg).turn w = S.bs 0 + S.bs 3 := by
    have hn : S.co 1 w ^ 2 + S.co 2 w ^ 2 + S.co 3 w ^ 2 = 1 := by
      have := S.C.norm_sharp hw
      rw [EuclideanSpace.norm_eq, Real.sqrt_eq_one, Fin.sum_univ_three] at this
      simp only [Real.norm_eq_abs, sq_abs] at this
      exact this
    have h0 : S.co 0 w = 1 := W.Ω_unit hw.1
    by_cases h3 : S.co 3 w = -1
    · have h1 : S.co 1 w = 0 := by nlinarith [sq_nonneg (S.co 1 w), sq_nonneg (S.co 2 w)]
      have h2 : S.co 2 w = 0 := by nlinarith [sq_nonneg (S.co 1 w), sq_nonneg (S.co 2 w)]
      refine ⟨_, ha, ?_⟩
      rw [S.co_turn ha, h0, h1, h2, h3]; module
    · have hz : -1 ≤ S.co 3 w := by nlinarith [sq_nonneg (S.co 1 w), sq_nonneg (S.co 2 w)]
      have hpos : 0 < 2 * (1 + S.co 3 w) := by
        have := lt_of_le_of_ne hz (Ne.symm h3); linarith
      set r := (Real.sqrt (2 * (1 + S.co 3 w)))⁻¹
      have hr : r * r * (2 * (1 + S.co 3 w)) = 1 := by
        have h4 := Real.mul_self_sqrt hpos.le
        have h5 : Real.sqrt (2 * (1 + S.co 3 w)) ≠ 0 := (Real.sqrt_pos.2 hpos).ne'
        have h6 : r * r * (Real.sqrt (2 * (1 + S.co 3 w)) * Real.sqrt (2 * (1 + S.co 3 w))) = 1 := by
          simp only [r]; field_simp
        rwa [h4] at h6
      have hg := S.sharp3 (x := r * S.co 1 w) (y := r * S.co 2 w) (z := r * (S.co 3 w + 1))
        (by linear_combination r ^ 2 * hn + hr)
      refine ⟨_, hg, ?_⟩
      rw [S.co_turn hg, h0]
      have k : r * S.co 1 w * S.co 1 w + r * S.co 2 w * S.co 2 w + r * (S.co 3 w + 1) * S.co 3 w =
          r * (1 + S.co 3 w) := by linear_combination r * hn
      rw [k]
      have e1 : 2 * (r * (1 + S.co 3 w)) * (r * S.co 1 w) - S.co 1 w = 0 := by linear_combination S.co 1 w * hr
      have e2 : 2 * (r * (1 + S.co 3 w)) * (r * S.co 2 w) - S.co 2 w = 0 := by linear_combination S.co 2 w * hr
      have e3 : 2 * (r * (1 + S.co 3 w)) * (r * (S.co 3 w + 1)) - S.co 3 w = 1 := by
        linear_combination (S.co 3 w + 1) * hr
      rw [e1, e2, e3]; module
  have hgg : ∀ x, (S.Q.G hg).turn ((S.Q.G hg).turn x) = x := (S.Q.G hg).turn_turn hg S.Q.unlinked
  have tc : (S.Q.G hg).turn (S.bs 0) = S.bs 0 := (S.Q.G hg).turn_c hg S.Q.unlinked
  let L' := S.turn2 hg * L * S.turn2 hg
  have A1 : ∀ x, L' (W.prod x (S.bs 0 + S.bs 3)) = W.prod x (S.bs 0 + S.bs 3) := fun x => by
    simp only [L', LinearEquiv.mul_apply]
    rw [← hgw, turn2_prod, hgg, L1, turn2_prod]
  have hopp : (S.Q.G hg).turn (S.bs 0 - S.bs 3) = S.Q.X.opp w := by
    have : S.bs 0 - S.bs 3 = (2 : ℝ) • S.bs 0 - (S.bs 0 + S.bs 3) := by module
    rw [this, map_sub, map_smul, tc, ← hgw, hgg]; rfl
  have hopp' : (S.Q.G hg).turn (S.Q.X.opp w) = S.bs 0 - S.bs 3 := by rw [← hopp, hgg]
  let R : W.V → W.V := fun x => (S.Q.G hb).turn ((S.Q.G ha).turn ((S.Q.G hb).turn ((S.Q.G ha).turn x)))
  have A2 : ∀ x, L' (W.prod x (S.bs 0 - S.bs 3)) = W.prod (R x) (S.bs 0 - S.bs 3) := fun x => by
    simp only [L', LinearEquiv.mul_apply]
    rw [turn2_prod, hopp, L2, turn2_prod, hopp']
  have Rb : R (S.bs 0) = S.bs 0 ∧ R (S.bs 1) = -S.bs 1 ∧ R (S.bs 2) = -S.bs 2 ∧ R (S.bs 3) = S.bs 3 := by
    have hs := s2
    set s := Real.sqrt 2 / 2
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
    · simp only [R]
      rw [S.co_turn ha, S.co_turn hb, S.co_turn ha, S.co_turn hb]
      refine S.co_ext fun j => ?_
      simp only [map_add, map_smul, map_neg, S.co_bs]
      fin_cases j <;> simp <;> ring_nf <;>
        simp only [show s ^ 2 = 1 / 2 by nlinarith] <;> norm_num
  have B0 : ∀ x, L' (W.prod x (S.bs 0)) = (1/2 : ℝ) • (W.prod x (S.bs 0 + S.bs 3) + W.prod (R x) (S.bs 0 - S.bs 3)) := fun x => by
    rw [← A1, ← A2, ← map_add, ← map_smul, ← map_add, ← map_smul]; congr 2; module
  have B3 : ∀ x, L' (W.prod x (S.bs 3)) = (1/2 : ℝ) • (W.prod x (S.bs 0 + S.bs 3) - W.prod (R x) (S.bs 0 - S.bs 3)) := fun x => by
    rw [← A1, ← A2, ← map_sub, ← map_smul, ← map_sub, ← map_smul]; congr 2; module
  refine ⟨L', mul_mem (mul_mem (S.turn2_law hg) hLaw) (S.turn2_law hg), ?_⟩
  obtain ⟨r0, r1, r2, r3⟩ := Rb
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
  · simp only [d, B0, B3, r0, r1, r2, r3, map_add, map_sub, map_neg, LinearMap.neg_apply]; module

end Setting
end World
end OIBridge.Cells
