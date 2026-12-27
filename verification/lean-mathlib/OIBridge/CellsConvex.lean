import Mathlib

/-! # Boundary states of a compact convex body -/

namespace OIBridge.Cells
open Set

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {K : Set V}

/-- A point of a body from which a chord can't be prolonged lies in the boundary. -/
theorem mem_frontier_of_stop {x k : V} (hx : x ∈ K) (hk : k ∈ K)
    (h : ∀ ε : ℝ, 0 < ε → x + ε • (x - k) ∉ K) : x ∈ intrinsicFrontier ℝ K := by
  by_contra hn
  have hcl : x ∈ intrinsicClosure ℝ K := subset_intrinsicClosure hx
  have hin : x ∈ intrinsicInterior ℝ K := by
    by_contra hi
    exact hn (by rw [← intrinsicClosure_sdiff_intrinsicInterior]; exact ⟨hcl, hi⟩)
  obtain ⟨y, hy, rfl⟩ := mem_intrinsicInterior.1 hin
  let γ : ℝ → affineSpan ℝ K := fun ε =>
    ⟨AffineMap.lineMap (y : V) k (-ε), AffineMap.lineMap_mem _ y.2 (subset_affineSpan ℝ K hk)⟩
  have hγ : Continuous γ := by
    refine Continuous.subtype_mk ?_ _
    simp only [AffineMap.lineMap_apply]; fun_prop
  have hval : ∀ ε, (γ ε : V) = y + ε • ((y : V) - k) := by
    intro ε
    simp only [γ, AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add]
    module
  have hopen : IsOpen (γ ⁻¹' interior ((↑) ⁻¹' K : Set (affineSpan ℝ K))) :=
    isOpen_interior.preimage hγ
  have h0 : (0 : ℝ) ∈ γ ⁻¹' interior ((↑) ⁻¹' K : Set (affineSpan ℝ K)) := by
    have : γ 0 = y := by apply Subtype.ext; rw [hval 0]; simp
    simpa [mem_preimage, this] using hy
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hopen 0 h0
  have h2 : δ / 2 ∈ Metric.ball (0 : ℝ) δ := by
    simpa [abs_of_pos hδ] using hδ
  have := interior_subset (hball h2)
  rw [mem_preimage, hval] at this
  exact h (δ / 2) (by positivity) this

/-- Every point of a compact body lies on a chord from `c` to a boundary point. -/
theorem exists_frontier_ray (hK : IsCompact K) {c x : V} (hcK : c ∈ K)
    (hx : x ∈ K) (hne : x ≠ c) :
    ∃ b ∈ K, b ∈ intrinsicFrontier ℝ K ∧ ∃ t : ℝ, 0 < t ∧ t ≤ 1 ∧ x = c + t • (b - c) := by
  let S : Set ℝ := {s | 0 ≤ s ∧ c + s • (x - c) ∈ K}
  have h1 : (1 : ℝ) ∈ S := ⟨zero_le_one, by simpa using hx⟩
  have hd : 0 < ‖x - c‖ := norm_pos_iff.2 (sub_ne_zero.2 hne)
  obtain ⟨R, hR⟩ := hK.isBounded.exists_norm_le
  have hbdd : BddAbove S := by
    refine ⟨(R + ‖c‖) / ‖x - c‖, ?_⟩
    rintro s ⟨hs0, hs⟩
    rw [le_div_iff₀ hd]
    calc s * ‖x - c‖ = ‖s • (x - c)‖ := by rw [norm_smul, Real.norm_of_nonneg hs0]
      _ = ‖(c + s • (x - c)) - c‖ := by simp
      _ ≤ ‖c + s • (x - c)‖ + ‖c‖ := norm_sub_le _ _
      _ ≤ R + ‖c‖ := by gcongr; exact hR _ hs
  have hclosed : IsClosed S := by
    have : S = Ici 0 ∩ (fun s : ℝ => c + s • (x - c)) ⁻¹' K := rfl
    rw [this]
    exact isClosed_Ici.inter (hK.isClosed.preimage (by fun_prop))
  have hmem : sSup S ∈ S := hclosed.csSup_mem ⟨1, h1⟩ hbdd
  set m := sSup S
  have hm1 : 1 ≤ m := le_csSup hbdd h1
  have hm0 : 0 < m := by linarith
  refine ⟨c + m • (x - c), hmem.2, mem_frontier_of_stop hmem.2 hcK ?_, m⁻¹, by positivity,
    inv_le_one_of_one_le₀ hm1, ?_⟩
  · intro ε hε hin
    have : m + ε * m ∈ S := by
      refine ⟨by positivity, ?_⟩
      convert hin using 1
      simp only [add_sub_cancel_left, add_smul, smul_smul]; abel
    have := le_csSup hbdd this
    nlinarith [mul_pos hε hm0]
  · rw [add_sub_cancel_left, smul_smul, inv_mul_cancel₀ hm0.ne', one_smul]; abel

/-- A bounded set has at most one centre of symmetry. -/
theorem centre_unique (hK : Bornology.IsBounded K) {c c' : V} (hcK : c ∈ K)
    (h : ∀ x ∈ K, (2 : ℝ) • c - x ∈ K) (h' : ∀ x ∈ K, (2 : ℝ) • c' - x ∈ K) : c' = c := by
  have step : ∀ n : ℕ, c + (n : ℝ) • ((2 : ℝ) • (c' - c)) ∈ K := by
    intro n
    induction n with
    | zero => simpa using hcK
    | succ n ih =>
      have := h' _ (h _ ih)
      convert this using 1
      push_cast; module
  obtain ⟨R, hR⟩ := hK.exists_norm_le
  by_contra hne
  have hd : 0 < ‖(2 : ℝ) • (c' - c)‖ := norm_pos_iff.2 (smul_ne_zero two_ne_zero (sub_ne_zero.2 hne))
  obtain ⟨n, hn⟩ := exists_nat_gt ((R + ‖c‖) / ‖(2 : ℝ) • (c' - c)‖)
  rw [div_lt_iff₀ hd] at hn
  have h1 := hR _ (step n)
  have h2 : (n : ℝ) * ‖(2 : ℝ) • (c' - c)‖ ≤ R + ‖c‖ := by
    calc (n : ℝ) * ‖(2 : ℝ) • (c' - c)‖ = ‖(n : ℝ) • ((2 : ℝ) • (c' - c))‖ := by
          rw [norm_smul (n : ℝ)]; simp
      _ = ‖(c + (n : ℝ) • ((2 : ℝ) • (c' - c))) - c‖ := by simp
      _ ≤ ‖c + (n : ℝ) • ((2 : ℝ) • (c' - c))‖ + ‖c‖ := norm_sub_le _ _
      _ ≤ R + ‖c‖ := by gcongr
  linarith

end OIBridge.Cells
