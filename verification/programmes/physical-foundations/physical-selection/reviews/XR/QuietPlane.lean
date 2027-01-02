import Mathlib

/-! No contact has a plane of quiet starts and turns another start into its opposite.
No readings, no roundness, no local tomography: only products, unlinked sharp states, linear laws. -/
namespace XR
open TensorProduct
variable {V W : Type*} [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]

/-- Four states, three of them independent, the fourth a mixture-relation with no zero weight:
if each is attached to its own partner and the relation survives, all partners are equal. -/
theorem four_points (x : Fin 3 → V) (hx : LinearIndependent ℝ x) (c : Fin 3 → ℝ)
    (hc : ∀ i, c i ≠ 0) (ρ : Fin 3 → V) (ρ' : V)
    (h : ∑ i, c i • (x i ⊗ₜ[ℝ] ρ i) = (∑ i, c i • x i) ⊗ₜ[ℝ] ρ') : ∀ i, ρ i = ρ' := by
  intro k
  obtain ⟨g, hg⟩ := (Fintype.linearCombination ℝ x).exists_leftInverse_of_injective
    (LinearMap.ker_eq_bot.mpr hx.fintypeLinearCombination_injective)
  let φ : V →ₗ[ℝ] ℝ := (LinearMap.proj k).comp g
  have hφ : ∀ i, φ (x i) = if i = k then 1 else 0 := by
    intro i
    have h1 : Fintype.linearCombination ℝ x (Pi.single i 1) = x i := by
      simp [Fintype.linearCombination_apply_single]
    have h2 := LinearMap.congr_fun hg (Pi.single i 1)
    simp only [LinearMap.comp_apply, h1, LinearMap.id_apply] at h2
    simp [φ, h2, Pi.single_apply, eq_comm]
  have := congrArg ((TensorProduct.lid ℝ V).toLinearMap ∘ₗ LinearMap.rTensor V φ) h
  simp [TensorProduct.sum_tmul, hφ, TensorProduct.smul_tmul', ite_smul] at this
  exact smul_right_injective V (hc k) this

/-- **No quiet plane.** `K`: states of a cell, `S`: sharp ones, `P`: states of a pair,
`m`: what the pair shows of the first cell, `prod x y`: separately prepared pair.
A law `C` of the pair leaves the sharp recorder states `s i`, `s'` (four in one plane) quiet;
`o` lies in that plane; `r, r'` are opposite about `o`.
If `C` turns `r` into `r'` beside `x 0` and keeps `r` beside `x 1`, then `r = r'`. -/
theorem no_quiet_plane
    (K S : Set V) (P : Set W) (prod : V ⊗[ℝ] V →ₗ[ℝ] W) (inj : Function.Injective prod)
    (m : W →ₗ[ℝ] V) (hm : ∀ x ∈ K, ∀ y ∈ K, m (prod (x ⊗ₜ y)) = x)
    (hmK : ∀ ω ∈ P, m ω ∈ K) (hprod : ∀ x ∈ K, ∀ y ∈ K, prod (x ⊗ₜ y) ∈ P)
    (hSK : S ⊆ K)
    -- sharp states are extreme, and unlinked
    (ext : ∀ s ∈ S, ∀ x ∈ K, ∀ y ∈ K, x + y = (2:ℝ) • s → x = s ∧ y = s)
    (unl : ∀ ω ∈ P, m ω ∈ S → ∃ y ∈ K, ω = prod (m ω ⊗ₜ y))
    (C : W →ₗ[ℝ] W) (hC : ∀ ω ∈ P, C ω ∈ P)
    -- four quiet sharp states of the recorder
    (s : Fin 3 → V) (hs : LinearIndependent ℝ s) (c : Fin 3 → ℝ) (hc : ∀ i, c i ≠ 0)
    (B : Fin 3 → V →ₗ[ℝ] V) (B' : V →ₗ[ℝ] V)
    (hq : ∀ i x, C (prod (x ⊗ₜ s i)) = prod (B i x ⊗ₜ s i))
    (hq' : ∀ x, C (prod (x ⊗ₜ (∑ i, c i • s i))) = prod (B' x ⊗ₜ (∑ i, c i • s i)))
    (hBi : Function.Injective B') (hBS : ∀ x ∈ S, B' x ∈ S)
    -- the point `o` of the quiet plane and an opposite pair
    (d : Fin 3 → ℝ) (r r' : V) (hr : r ∈ K) (hr' : r' ∈ K)
    (ho : r + r' = (2:ℝ) • ∑ i, d i • s i)
    -- four sharp states of the cell
    (x : Fin 3 → V) (hx : LinearIndependent ℝ x) (e : Fin 3 → ℝ) (he : ∀ i, e i ≠ 0)
    (hxS : ∀ i, x i ∈ S) (hxS' : (∑ i, e i • x i) ∈ S)
    (h0 : C (prod (x 0 ⊗ₜ r)) = prod (x 0 ⊗ₜ r')) (h1 : C (prod (x 1 ⊗ₜ r)) = prod (x 1 ⊗ₜ r))
    (hu : ∀ z ∈ S, z ≠ 0) :
    r = r' := by
  -- all quiet starts turn the cell alike
  have hB : ∀ i, B i = B' := by
    intro i
    ext z
    refine four_points s hs c hc (fun i => B i z) (B' z) ?_ i
    apply (TensorProduct.comm ℝ V V).injective
    apply inj
    have := hq' z
    simp only [TensorProduct.tmul_sum, TensorProduct.tmul_smul, map_sum, map_smul, hq] at this
    simp only [TensorProduct.sum_tmul, map_sum, map_smul, ← TensorProduct.smul_tmul',
      TensorProduct.comm_tmul] at this ⊢
    exact this
  -- hence the start `o` leaves the cell turned by `B'` and unlinked
  have hoB : ∀ z, C (prod (z ⊗ₜ (∑ i, d i • s i))) = prod (B' z ⊗ₜ (∑ i, d i • s i)) := by
    intro z
    simp only [TensorProduct.tmul_sum, TensorProduct.tmul_smul, map_sum, map_smul, hq, hB]
  -- so for a sharp cell the start `r` shows the cell turned by `B'`
  have shown : ∀ z ∈ S, m (C (prod (z ⊗ₜ r))) = B' z := by
    intro z hz
    have hzK := hSK hz
    have hBK := hSK (hBS z hz)
    have hsum : C (prod (z ⊗ₜ r)) + C (prod (z ⊗ₜ r')) = prod (B' z ⊗ₜ r) + prod (B' z ⊗ₜ r') := by
      rw [← map_add, ← map_add, ← TensorProduct.tmul_add, ← map_add, ← TensorProduct.tmul_add, ho,
        TensorProduct.tmul_smul, TensorProduct.tmul_smul, map_smul, map_smul, map_smul, hoB]
    have hmo : m (C (prod (z ⊗ₜ r))) + m (C (prod (z ⊗ₜ r'))) = (2:ℝ) • B' z := by
      rw [← map_add, hsum, map_add, hm _ hBK _ hr, hm _ hBK _ hr', two_smul]
    exact (ext _ (hBS z hz) _ (hmK _ (hC _ (hprod z hzK r hr))) _
      (hmK _ (hC _ (hprod z hzK r' hr'))) hmo).1
  have key : ∀ z ∈ S, ∃ y, C (prod (z ⊗ₜ r)) = prod (B' z ⊗ₜ y) := by
    intro z hz
    obtain ⟨y, _, hy⟩ := unl _ (hC _ (hprod z (hSK hz) r hr)) (by rw [shown z hz]; exact hBS z hz)
    exact ⟨y, by rw [hy, shown z hz]⟩
  choose! ρ hρ using key
  have hxB : LinearIndependent ℝ (fun i => B' (x i)) :=
    hx.map' B' (LinearMap.ker_eq_bot.mpr hBi)
  have all := four_points (fun i => B' (x i)) hxB e he (fun i => ρ (x i)) (ρ (∑ i, e i • x i)) (by
    apply inj
    have h := hρ _ hxS'
    simp only [TensorProduct.sum_tmul, ← TensorProduct.smul_tmul', map_sum, map_smul] at h ⊢
    rw [← h]
    exact Finset.sum_congr rfl fun i _ => by rw [hρ _ (hxS i)])
  -- read the partners off at `x 0` and `x 1`
  have part : ∀ i, ∀ t ∈ K, C (prod (x i ⊗ₜ r)) = prod (x i ⊗ₜ t) → ρ (x i) = t := by
    intro i t ht h
    have h2 := hρ _ (hxS i)
    rw [h] at h2
    have h3 := inj h2
    -- B' (x i) = x i, from the shown part at both starts
    have hz := hxS i
    have hmz := shown _ hz
    rw [h, hm _ (hSK hz) _ ht] at hmz
    rw [← hmz] at h3
    obtain ⟨φ, hφ⟩ : ∃ φ : Module.Dual ℝ V, φ (x i) ≠ 0 := by
      by_contra hall
      push Not at hall
      exact hu _ hz ((Module.forall_dual_apply_eq_zero_iff ℝ _).mp hall)
    have := congrArg ((TensorProduct.lid ℝ V).toLinearMap ∘ₗ LinearMap.rTensor V φ) h3
    simp at this
    exact (smul_right_injective V hφ this).symm
  rw [← part 1 r hr h1, ← part 0 r' hr' h0, all 0, all 1]

#print axioms four_points
#print axioms no_quiet_plane
end XR
