import OIBridge.CellsTurn
import OIBridge.CellsBall

/-! # Steps 4 and 5: a cell is a ball, and its number of parameters is odd -/

namespace OIBridge.Cells
namespace World
open Module
variable {W : World}

/-- the directions of a cell: differences of states -/
abbrev V0 (W : World) : Submodule ℝ W.V := LinearMap.ker (W.u W.cell)

namespace Exact
variable (X : W.Exact)

theorem u_c : W.u _ X.c = 1 := W.Ω_unit (c_mem (X := X))

/-- the part of a vector along the directions -/
noncomputable def dir : W.V →ₗ[ℝ] W.V0 :=
  LinearMap.codRestrict _ (LinearMap.id - (W.u _).smulRight X.c) fun x => by
    simp [LinearMap.mem_ker, X.u_c]

theorem dir_coe (x : W.V) : ((X.dir x : W.V0) : W.V) = x - W.u _ x • X.c := rfl

theorem dir_of (v : W.V0) : X.dir v = v := by
  apply Subtype.ext; rw [dir_coe, LinearMap.mem_ker.1 v.2]; simp

/-- the body, seen from its centre -/
def B : Set W.V0 := {v | X.c + (v : W.V) ∈ W.K}

/-- the boundary, seen from the centre -/
def A : Set W.V0 := {v | W.Sharp (X.c + (v : W.V))}

theorem A_sub_B : X.A ⊆ X.B := fun _ h => h.1

theorem B_compact : IsCompact X.B := by
  have h : Topology.IsClosedEmbedding fun v : W.V0 => X.c + (v : W.V) :=
    (Homeomorph.addLeft X.c).isClosedEmbedding.comp
      (Submodule.closed_of_finiteDimensional W.V0).isClosedEmbedding_subtypeVal
  exact h.isCompact_preimage (W.Ω_compact _)

theorem B_convex : Convex ℝ X.B := by
  intro x hx y hy a b ha hb hab
  have := W.Ω_convex W.cell hx hy ha hb hab
  change X.c + ((a • x + b • y : W.V0) : W.V) ∈ W.K
  convert this using 1
  have : X.c = (a + b) • X.c := by rw [hab, one_smul]
  nth_rewrite 1 [this]
  push_cast; module

theorem B_neg (x) (hx : x ∈ X.B) : -x ∈ X.B := by
  have := opp_mem (X := X) hx
  change X.c + ((-x : W.V0) : W.V) ∈ W.K
  convert this using 1; push_cast; module

theorem B_span : Submodule.span ℝ X.B = ⊤ := by
  have h1 : X.dir '' W.K ⊆ X.B := by
    rintro _ ⟨x, hx, rfl⟩
    change X.c + ((X.dir x : W.V0) : W.V) ∈ W.K
    rw [dir_coe, W.Ω_unit hx]; simpa using hx
  have h2 : Submodule.map X.dir ⊤ = ⊤ := by
    rw [Submodule.map_top, LinearMap.range_eq_top]; exact fun v => ⟨v, X.dir_of v⟩
  rw [eq_top_iff, ← h2, ← W.Ω_span W.cell, Submodule.map_span]
  exact Submodule.span_mono h1

theorem zero_mem_B : (0 : W.V0) ∈ X.B := by
  change X.c + ((0 : W.V0) : W.V) ∈ W.K; simpa using c_mem (X := X)

theorem B_interior : (interior X.B).Nonempty := by
  rw [X.B_convex.interior_nonempty_iff_affineSpan_eq_top]
  have h := X.B_span
  rw [AffineSubspace.affineSpan_eq_top_iff_vectorSpan_eq_top_of_nonempty ℝ _ _ ⟨_, X.zero_mem_B⟩,
    vectorSpan_eq_span_vsub_set_right ℝ X.zero_mem_B]
  simpa using h

theorem B_ray (x) (hx : x ∈ X.B) (h0 : x ≠ 0) :
    ∃ a ∈ X.A, ∃ t : ℝ, 0 < t ∧ t ≤ 1 ∧ x = t • a := by
  have hne : X.c + (x : W.V) ≠ X.c := by simpa using h0
  obtain ⟨b, hb, hb', t, ht, ht1, e⟩ :=
    exists_frontier_ray (W.Ω_compact _) (c_mem (X := X)) hx hne
  have hbu : b - X.c ∈ W.V0 := by
    rw [LinearMap.mem_ker, map_sub, W.Ω_unit hb, X.u_c, sub_self]
  refine ⟨⟨b - X.c, hbu⟩, ?_, t, ht, ht1, ?_⟩
  · change W.Sharp (X.c + (b - X.c)); rw [add_sub_cancel]; exact ⟨hb, hb'⟩
  · apply Subtype.ext; push_cast; exact add_left_cancel e

variable {X} in
theorem ax_mem {a} (ha : W.Sharp a) : a - X.c ∈ W.V0 := by
  rw [LinearMap.mem_ker, map_sub, W.Ω_unit ha.1, X.u_c, sub_self]

variable {X} in
theorem e_ax {a} (ha : W.Sharp a) : 2 * W.val (X.e a) (a - X.c) = 1 := by
  rw [map_sub, X.yes ha, val_c ha]; norm_num

end Exact

namespace Record
variable {X : W.Exact} {a : W.V} (G : Record X a) (ha : W.Sharp a) (hU : W.Unlinked)
include ha hU

theorem turn_mem {x} (hx : x ∈ W.K) : G.turn x ∈ W.K := by
  have h1 : G.bwd G.z x ∈ W.K :=
    W.condR_one_mem ((G.symm_mem _).2 (W.prod_mem hx (G.z_sharp ha hU).1))
  exact W.condR_one_mem ((G.g_mem _).2 (W.prod_mem h1 (X.opp_sharp G.w_sharp).1))

theorem turn_dir (v : W.V0) :
    G.turn v = (2 * (2 * W.val (X.e a) v)) • (a - X.c) - (v : W.V) := by
  rw [G.turn_eq ha hU]
  simp only [D, LinearMap.add_apply, LinearMap.smulRight_apply, W.val_compl, LinearMap.sub_apply,
    LinearMap.mem_ker.1 v.2]
  module

theorem turn_c : G.turn X.c = X.c := by
  rw [G.turn_eq ha hU]
  simp only [D, LinearMap.add_apply, LinearMap.smulRight_apply, W.val_compl, LinearMap.sub_apply,
    X.u_c, Exact.val_c ha]
  module

/-- the half turn on directions -/
noncomputable def turn0 : W.V0 →ₗ[ℝ] W.V0 :=
  G.turn.restrict (p := W.V0) (q := W.V0) fun v hv => by
    have h := G.turn_dir ha hU ⟨v, hv⟩
    simp only at h
    rw [LinearMap.mem_ker, h, map_sub, map_smul, map_sub, W.Ω_unit ha.1, X.u_c,
      LinearMap.mem_ker.1 hv]
    simp

theorem turn0_coe (v : W.V0) : ((G.turn0 ha hU v : W.V0) : W.V) = G.turn v := rfl

theorem turn0_eq (v : W.V0) : G.turn0 ha hU v =
    (2 * (2 * W.val (X.e a) v)) • (⟨a - X.c, Exact.ax_mem (X := X) ha⟩ : W.V0) - v := by
  apply Subtype.ext; rw [turn0_coe, G.turn_dir ha hU]; rfl

theorem turn0_ax : G.turn0 ha hU ⟨a - X.c, Exact.ax_mem (X := X) ha⟩ = ⟨a - X.c, Exact.ax_mem (X := X) ha⟩ := by
  rw [G.turn0_eq ha hU]; simp only [Exact.e_ax (X := X) ha]; module

theorem turn0_turn0 (v) : G.turn0 ha hU (G.turn0 ha hU v) = v := by
  conv_lhs => rw [G.turn0_eq ha hU v]
  rw [map_sub, map_smul, G.turn0_ax ha hU, G.turn0_eq ha hU v]; module

/-- the half turn on directions, as an invertible map -/
noncomputable def turnE : W.V0 ≃ₗ[ℝ] W.V0 :=
  LinearEquiv.ofInvolutive (G.turn0 ha hU) (G.turn0_turn0 ha hU)

theorem turnE_B : G.turnE ha hU '' X.B = X.B := by
  have h : ∀ v ∈ X.B, G.turn0 ha hU v ∈ X.B := fun v hv => by
    have := G.turn_mem ha hU hv
    rw [map_add, G.turn_c ha hU] at this; exact this
  ext v
  constructor
  · rintro ⟨w, hw, rfl⟩; exact h w hw
  · intro hv; exact ⟨_, h v hv, G.turn0_turn0 ha hU v⟩

end Record

/-- **Step 4.** With exact questions, records and "a sharp cell is linked to nothing", the body of a
cell is a ball in suitable linear coordinates, and every symmetry keeps length there. -/
theorem cell_ball (X : W.Exact) (G : ∀ {a}, W.Sharp a → Record X a) (hU : W.Unlinked) :
    ∃ Ψ : W.V0 ≃ₗ[ℝ] EuclideanSpace ℝ (Fin (finrank ℝ W.V0)), X.B = {x | ‖Ψ x‖ ≤ 1} ∧
      ∀ T : W.V0 ≃ₗ[ℝ] W.V0, T '' X.B = X.B → ∀ x, ‖Ψ (T x)‖ = ‖Ψ x‖ := by
  refine ball_of_halfturns X.B_compact X.B_convex X.B_neg X.B_interior X.A_sub_B X.B_ray ?_
  intro v hv
  have hv' : W.Sharp (X.c + (v : W.V)) := hv
  have hax : (⟨X.c + (v : W.V) - X.c, Exact.ax_mem (X := X) hv'⟩ : W.V0) = v := by
    apply Subtype.ext; simp
  refine ⟨(G hv').turnE hv' hU, (G hv').turnE_B hv' hU, ?_,
    fun x => 2 * W.val (X.e (X.c + (v : W.V))) x, fun x => ?_⟩
  · have := (G hv').turn0_ax hv' hU
    rw [hax] at this; exact this
  · have := (G hv').turn0_eq hv' hU x
    rw [hax] at this; exact this

/-- **Step 5.** If some half turn is one procedure done twice, the number of parameters is odd. -/
theorem odd_of_halving (X : W.Exact) (hU : W.Unlinked) {a : W.V} (G : Record X a) (ha : W.Sharp a)
    (L : Module.End ℝ W.V) (hL : ∀ x ∈ W.K, L x ∈ W.K) (h : L * L = G.turn) :
    Odd (finrank ℝ W.V0) := by
  have hu : W.u _ ∘ₗ L = W.u _ := ext_states fun x hx => by
    rw [LinearMap.comp_apply, W.Ω_unit (hL x hx), W.Ω_unit hx]
  have hL0 : ∀ v ∈ W.V0, L v ∈ W.V0 := fun v hv => by
    rw [LinearMap.mem_ker] at hv ⊢
    have := LinearMap.congr_fun hu v
    rwa [LinearMap.comp_apply, hv] at this
  have h1 : (L.restrict hL0) * (L.restrict hL0) = G.turn0 ha hU := by
    ext v
    exact LinearMap.congr_fun h (v : W.V)
  let ax : W.V0 := ⟨a - X.c, Exact.ax_mem (X := X) ha⟩
  have h2 : G.turn0 ha hU = (-1 : ℝ) • LinearMap.transvection
      ((-4 : ℝ) • (W.val (X.e a) ∘ₗ W.V0.subtype)) ax := by
    ext v
    rw [G.turn0_eq ha hU]
    simp only [LinearMap.smul_apply, LinearMap.transvection.apply, LinearMap.comp_apply,
      Submodule.subtype_apply]
    simp only [ax]; push_cast; module
  have h3 := congrArg LinearMap.det h1
  rw [map_mul, h2, LinearMap.det_smul, LinearMap.transvection.det] at h3
  have h4 : W.val (X.e a) (a - X.c) = 1 / 2 := by linarith [Exact.e_ax (X := X) ha]
  have h5 : (1 : ℝ) + ((-4 : ℝ) • (W.val (X.e a) ∘ₗ W.V0.subtype)) ax = -1 := by
    simp only [LinearMap.smul_apply, LinearMap.comp_apply, Submodule.subtype_apply, ax, h4,
      smul_eq_mul]
    norm_num
  rw [h5] at h3
  by_contra hodd
  rw [Nat.not_odd_iff_even] at hodd
  rw [hodd.neg_one_pow] at h3
  nlinarith [mul_self_nonneg (LinearMap.det (L.restrict hL0))]

/-- A cell has at least two parameters. -/
theorem two_le (X : W.Exact) (G : ∀ {a}, W.Sharp a → Record X a) (hU : W.Unlinked) :
    2 ≤ finrank ℝ W.V0 := by
  obtain ⟨Ψ, hB, -⟩ := cell_ball X G hU
  by_contra hlt
  have h1 : finrank ℝ W.V0 ≤ 1 := by omega
  obtain ⟨a, ha⟩ := X.exists_sharp
  let ax : W.V0 := ⟨a - X.c, Exact.ax_mem (X := X) ha⟩
  have hax : X.c + (ax : W.V) = a := by simp [ax]
  have hne : ax ≠ 0 := fun h0 => by
    have := Exact.e_ax (X := X) ha
    have h2 : a - X.c = 0 := congrArg Subtype.val h0
    rw [h2] at this; simp at this
  apply X.not_segment (X.opp a) a
  ext x
  constructor
  · intro hx
    obtain ⟨v, hv⟩ := finrank_le_one_iff.1 h1
    obtain ⟨s, hs⟩ := hv ax
    obtain ⟨t, ht⟩ := hv (X.dir x)
    have hs0 : s ≠ 0 := by rintro rfl; exact hne (by rw [← hs, zero_smul])
    have hxv : X.dir x = (t / s) • ax := by
      rw [← ht, ← hs, smul_smul, div_mul_cancel₀ _ hs0]
    have hx' : x = X.c + (t / s) • (a - X.c) := by
      have := congrArg Subtype.val hxv
      rw [X.dir_coe, W.Ω_unit hx] at this
      simp only [ax, Submodule.coe_smul] at this
      rw [← this]; module
    -- the question of `a` bounds the factor
    have e1 := W.val_nonneg (X.e a) hx
    have e2 := val_le_one (X.e a) hx
    have e3 : W.val (X.e a) (a - X.c) = 1 / 2 := by linarith [Exact.e_ax (X := X) ha]
    rw [hx', map_add, map_smul, e3, Exact.val_c ha, smul_eq_mul] at e1 e2
    refine ⟨1 / 2 - (t / s) / 2, 1 / 2 + (t / s) / 2, by linarith, by linarith, by ring, ?_⟩
    rw [hx']; module
  · intro hx
    exact (W.Ω_convex _).segment_subset (X.opp_sharp ha).1 ha.1 hx

end World
end OIBridge.Cells
