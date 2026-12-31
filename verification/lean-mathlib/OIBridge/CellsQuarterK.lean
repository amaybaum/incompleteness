import OIBridge.CellsQuarter

namespace OIBridge.Cells
namespace World
open Module
variable {W : World}
namespace Setting
variable (S : W.Setting)

/-- A law that keeps axis `i` of the cell with a neutral partner exchanges "alone" and "with axis
`i`" for the partner's axes 1 and 2. -/
theorem swap_part {Φ : W.P ≃ₗ[ℝ] W.P} (hΦ : ∀ x, Φ x ∈ W.Ω _ ↔ x ∈ W.Ω _) (h00 : Φ (S.d 0 0) = S.d 0 0)
    {i i' k : Fin 4} (hi : i ≠ 0) (hi0 : Φ (S.d i 0) = S.d i 0) (h03 : Φ (S.d 0 3) = S.d 0 3)
    (hi3 : Φ (S.d i 3) = S.d i 3) (hi' : i' ≠ 0) (hk : k ≠ 0) (hik : i ≠ k) (hq : Φ (S.d i' 0) = S.d k 3) :
    ∃ T : W.V ≃ₗ[ℝ] W.V, (∀ x, T x ∈ W.K ↔ x ∈ W.K) ∧ T (S.bs 3) = S.bs 3 ∧ ∀ j : Fin 4, j ≠ 0 → j ≠ 3 →
      Φ (S.d 0 j) = W.prod (S.bs i) (T (S.bs j)) ∧ Φ (S.d i j) = W.prod (S.bs 0) (T (S.bs j)) ∧
      S.co 0 (T (S.bs j)) = 0 ∧ S.co 3 (T (S.bs j)) = 0 := by
  have unit : ∀ s : ℝ, (s = 1 ∨ s = -1) → W.Sharp (S.bs 0 + s • S.bs i) := by
    intro s hs
    have hs2 : s ^ 2 = 1 := by rcases hs with rfl | rfl <;> norm_num
    rcases fin4 i with rfl | rfl | rfl | rfl
    · exact absurd rfl hi
    · simpa using (S.sharp3 (x := s) (y := 0) (z := 0) (by simpa using hs2))
    · simpa using (S.sharp3 (x := 0) (y := s) (z := 0) (by simpa using hs2))
    · simpa using (S.sharp3 (x := 0) (y := 0) (z := s) (by simpa using hs2))
  have fix : ∀ s : ℝ, ∀ j, Φ (S.d 0 j) = S.d 0 j → Φ (S.d i j) = S.d i j →
      Φ (W.prod (S.bs 0 + s • S.bs i) (S.bs j)) = W.prod (S.bs 0 + s • S.bs i) (S.bs j) := by
    intro s j h1 h2
    rw [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, map_add, map_smul, h1, h2]
  obtain ⟨T, hT, eT⟩ := S.keep_law hΦ (unit 1 (.inl rfl)) (fix 1 0 h00 hi0)
  obtain ⟨T', hT', eT'⟩ := S.keep_law hΦ (unit (-1) (.inr rfl)) (fix (-1) 0 h00 hi0)
  have inj : ∀ s : ℝ, (s = 1 ∨ s = -1) → ∀ y y' : W.V, W.prod (S.bs 0 + s • S.bs i) y = W.prod (S.bs 0 + s • S.bs i) y' → y = y' := by
    intro s hs y y' h
    have := congrArg margR h
    rwa [margR_prod (unit s hs).1, margR_prod (unit s hs).1] at this
  have t3 : T (S.bs 3) = S.bs 3 := inj 1 (.inl rfl) _ _ ((eT _).symm.trans (fix 1 3 h03 hi3))
  have t3' : T' (S.bs 3) = S.bs 3 := inj (-1) (.inr rfl) _ _ ((eT' _).symm.trans (fix (-1) 3 h03 hi3))
  refine ⟨T, hT, t3, fun j hj hj3 => ?_⟩
  have z : ∀ {T : W.V ≃ₗ[ℝ] W.V}, (∀ x, T x ∈ W.K ↔ x ∈ W.K) → T (S.bs 3) = S.bs 3 →
      S.co 0 (T (S.bs j)) = 0 ∧ S.co 3 (T (S.bs j)) = 0 := by
    intro T hT h3
    have a := S.sym_dot hT (S.bs j) (S.bs 3)
    rw [h3] at a
    refine ⟨?_, ?_⟩
    · rw [S.sym_co0 hT, S.co_bs, if_neg hj.symm]
    · simp only [S.co_bs] at a; simpa [Ne.symm hj3] using a
  have e0 : Φ (S.d 0 j) = W.prod (S.bs 0) ((1/2 : ℝ) • (T (S.bs j) + T' (S.bs j))) +
      W.prod (S.bs i) ((1/2 : ℝ) • (T (S.bs j) - T' (S.bs j))) := by
    have : S.d 0 j = (1/2 : ℝ) • (W.prod (S.bs 0 + (1:ℝ) • S.bs i) (S.bs j) + W.prod (S.bs 0 + (-1:ℝ) • S.bs i) (S.bs j)) := by
      simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply]; module
    rw [this, map_smul, map_add, eT, eT']
    simp only [map_add, map_sub, map_smul, LinearMap.add_apply, LinearMap.smul_apply]; module
  have e1 : Φ (S.d i j) = W.prod (S.bs 0) ((1/2 : ℝ) • (T (S.bs j) - T' (S.bs j))) +
      W.prod (S.bs i) ((1/2 : ℝ) • (T (S.bs j) + T' (S.bs j))) := by
    have : S.d i j = (1/2 : ℝ) • (W.prod (S.bs 0 + (1:ℝ) • S.bs i) (S.bs j) - W.prod (S.bs 0 + (-1:ℝ) • S.bs i) (S.bs j)) := by
      simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply]; module
    rw [this, map_smul, map_sub, eT, eT']
    simp only [map_add, map_sub, map_smul, LinearMap.add_apply, LinearMap.smul_apply]; module
  obtain ⟨z1, z2⟩ := z hT t3
  obtain ⟨z1', z2'⟩ := z hT' t3'
  have hp := S.free_part hΦ h00 hi' hj hk hi hik hq e0
    (by rw [map_smul, map_add, z1, z1']; simp) (by rw [map_smul, map_add, z2, z2']; simp)
  have hneg : T' (S.bs j) = -T (S.bs j) := by
    have := (smul_eq_zero.1 hp).resolve_left (by norm_num)
    exact eq_neg_of_add_eq_zero_right this
  have hh : (1/2 : ℝ) • (T (S.bs j) - T' (S.bs j)) = T (S.bs j) := by rw [hneg]; module
  refine ⟨?_, ?_, z1, z2⟩
  · rw [e0, hp, hh, map_zero, zero_add]
  · rw [e1, hp, hh, map_zero, add_zero]

/-- **The quarter law exists, up to the sign `κ`.** -/
theorem exists_quarter : ∃ κ : ℝ, (κ = 1 ∨ κ = -1) ∧ ∃ K ∈ S.Law, S.Quarter κ K := by
  obtain ⟨L, hL, l00, l10, l20, l30, l03, l13, l23, l33⟩ := S.exists_L
  have ha := S.sharp3 (x := 0) (y := 1) (z := 0) (by norm_num)
  have hb := S.sharp3 (x := 0) (y := Real.sqrt 2 / 2) (z := Real.sqrt 2 / 2) (by have := s2; nlinarith)
  let A := turnP S.Q hb * turnP S.Q ha
  have A_prod : ∀ x y, A (W.prod x y) = W.prod ((S.Q.G hb).turn ((S.Q.G ha).turn x)) y := fun x y => by
    simp only [A, LinearEquiv.mul_apply, turnP_prod]
  have hA : A ∈ S.Law := mul_mem (S.turnP_law hb) (S.turnP_law ha)
  have Rb : (S.Q.G hb).turn ((S.Q.G ha).turn (S.bs 0)) = S.bs 0 ∧ (S.Q.G hb).turn ((S.Q.G ha).turn (S.bs 1)) = S.bs 1 ∧
      (S.Q.G hb).turn ((S.Q.G ha).turn (S.bs 2)) = S.bs 3 ∧ (S.Q.G hb).turn ((S.Q.G ha).turn (S.bs 3)) = -S.bs 2 := by
    have hs := s2
    set s := Real.sqrt 2 / 2
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
    · rw [S.co_turn ha, S.co_turn hb]
      refine S.co_ext fun j => ?_
      simp only [map_add, map_smul, map_neg, S.co_bs]
      fin_cases j <;> simp <;> ring_nf <;>
        simp only [show s ^ 2 = 1 / 2 by nlinarith] <;> norm_num
  obtain ⟨r0, r1, r2, r3⟩ := Rb
  let K := L⁻¹ * A * L
  have hK : K ∈ S.Law := mul_mem (mul_mem (inv_mem hL) hA) hL
  have li : ∀ {x y}, L x = y → L⁻¹ y = x := fun h => by rw [← h]; exact L.symm_apply_apply _
  have Kd : ∀ x, K x = L⁻¹ (A (L x)) := fun _ => rfl
  have k00 : K (S.d 0 0) = S.d 0 0 := by rw [Kd, l00, A_prod, r0, li l00]
  have k03 : K (S.d 0 3) = S.d 0 3 := by rw [Kd, l03, A_prod, r0, li l03]
  have k10 : K (S.d 1 0) = S.d 1 0 := by rw [Kd, l10, A_prod, r1, li l10]
  have k13 : K (S.d 1 3) = S.d 1 3 := by rw [Kd, l13, A_prod, r1, li l13]
  have k20 : K (S.d 2 0) = S.d 3 3 := by rw [Kd, l20, A_prod, r2, li l33]
  have k23 : K (S.d 2 3) = S.d 3 0 := by rw [Kd, l23, A_prod, r2, li l30]
  have k30 : K (S.d 3 0) = -S.d 2 3 := by
    rw [Kd, l30, A_prod, r3, map_neg, LinearMap.neg_apply, map_neg, li l23]
  have k33 : K (S.d 3 3) = -S.d 2 0 := by
    rw [Kd, l33, A_prod, r3, map_neg, LinearMap.neg_apply, map_neg, li l20]
  obtain ⟨U, -, -, hU⟩ := S.swap_part hL.1 l00 (i := 3) (i' := 1) (k := 1) (by decide) l30 l03 l33
    (by decide) (by decide) (by decide) l10
  obtain ⟨T, hT, hT3, hT'⟩ := S.swap_part hK.1 k00 (i := 1) (i' := 2) (k := 3) (by decide) k10 k03 k13
    (by decide) (by decide) (by decide) k20
  -- twice the law is a half turn there
  have hTT : ∀ j : Fin 4, j ≠ 0 → j ≠ 3 → T (T (S.bs j)) = -S.bs j := by
    intro j h0 h3
    have h1 : K (K (S.d 0 j)) = -S.d 0 j := by
      have e : K (K (S.d 0 j)) = L⁻¹ (A (A (L (S.d 0 j)))) := by
        rw [Kd, Kd]; congr 2; exact L.apply_symm_apply _
      rw [e, (hU j h0 h3).1, A_prod, A_prod, r3, map_neg, map_neg, r2, map_neg, LinearMap.neg_apply, map_neg,
        ← (hU j h0 h3).1, li rfl]
    obtain ⟨a, b, c0, c3⟩ := hT' j h0 h3
    have eT : T (S.bs j) = S.co 1 (T (S.bs j)) • S.bs 1 + S.co 2 (T (S.bs j)) • S.bs 2 := by
      conv_lhs => rw [S.eta (T (S.bs j))]
      rw [Fin.sum_univ_four, c0, c3]; module
    have h2 : K (W.prod (S.bs 1) (T (S.bs j))) = W.prod (S.bs 0) (T (T (S.bs j))) := by
      rw [eT]
      simp only [map_add, map_smul]
      rw [(hT' 1 (by decide) (by decide)).2.1, (hT' 2 (by decide) (by decide)).2.1]
    rw [a, h2] at h1
    have := congrArg margR h1
    have hc : S.bs 0 ∈ W.K := Exact.c_mem (X := S.Q.X)
    rwa [margR_prod hc, map_neg, margR_prod hc] at this
  obtain ⟨a1, b1, c1, c1'⟩ := hT' 1 (by decide) (by decide)
  obtain ⟨a2, b2, c2, c2'⟩ := hT' 2 (by decide) (by decide)
  have eT1 : T (S.bs 1) = S.co 1 (T (S.bs 1)) • S.bs 1 + S.co 2 (T (S.bs 1)) • S.bs 2 := by
    conv_lhs => rw [S.eta (T (S.bs 1))]
    rw [Fin.sum_univ_four, c1, c1']; module
  have eT2 : T (S.bs 2) = S.co 1 (T (S.bs 2)) • S.bs 1 + S.co 2 (T (S.bs 2)) • S.bs 2 := by
    conv_lhs => rw [S.eta (T (S.bs 2))]
    rw [Fin.sum_univ_four, c2, c2']; module
  have n11 := S.sym_dot hT (S.bs 1) (S.bs 1)
  have n12 := S.sym_dot hT (S.bs 1) (T (S.bs 1))
  rw [hTT 1 (by decide) (by decide)] at n12
  have n22 := S.sym_dot hT (S.bs 2) (S.bs 2)
  have n21 := S.sym_dot hT (S.bs 2) (T (S.bs 2))
  have n3 := S.sym_dot hT (S.bs 1) (S.bs 2)
  rw [hTT 2 (by decide) (by decide)] at n21
  simp only [map_neg, S.co_bs, c1', c2', if_true, if_neg (show ¬((2 : Fin 4) = 1) by decide),
    if_neg (show ¬((3 : Fin 4) = 1) by decide), if_neg (show ¬((1 : Fin 4) = 2) by decide),
    if_neg (show ¬((3 : Fin 4) = 2) by decide)] at n11 n12 n22 n21 n3
  set κ := S.co 2 (T (S.bs 1)) with hκ
  have a0 : S.co 1 (T (S.bs 1)) = 0 := by linarith
  have d0 : S.co 2 (T (S.bs 2)) = 0 := by linarith
  have hκ2 : κ ^ 2 = 1 := by rw [a0] at n11; linear_combination n11
  rw [a0, zero_smul, zero_add] at eT1
  rw [d0, zero_smul, add_zero] at eT2
  have hc : κ * S.co 1 (T (S.bs 2)) = -1 := by
    have h := congrArg (S.co 1) (hTT 1 (by decide) (by decide))
    rw [eT1, map_smul, map_smul, map_neg, S.co_bs] at h; simpa using h
  have hc' : S.co 1 (T (S.bs 2)) = -κ := by linear_combination κ * hc - S.co 1 (T (S.bs 2)) * hκ2
  rw [hc'] at eT2
  refine ⟨κ, by have h0 : (κ - 1) * (κ + 1) = 0 := by { linear_combination hκ2 }; exact (mul_eq_zero.1 h0).imp sub_eq_zero.1 eq_neg_of_add_eq_zero_left, K, hK, k00, k03, k10, k13, k20, k30, k23, k33, ?_, ?_, ?_, ?_⟩
  · rw [a1, eT1, map_smul]
  · rw [a2, eT2, map_smul]
  · rw [b1, eT1, map_smul]
  · rw [b2, eT2, map_smul]


end Setting
end World
end OIBridge.Cells
