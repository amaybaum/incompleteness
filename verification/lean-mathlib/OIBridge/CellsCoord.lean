import OIBridge.CellsHidden

/-! # Coordinates of a cell

`vec x` is the direction part of `x` in the coordinates of step 4; a state is a point of the unit
ball, a sharp state a point of the unit sphere. -/

namespace OIBridge.Cells
namespace World
open Module
variable {W : World}

/-- linear coordinates in which the body of a cell is the unit ball -/
structure Coord (X : W.Exact) (n : ℕ) where
  Ψ : W.V0 ≃ₗ[ℝ] EuclideanSpace ℝ (Fin n)
  ball : X.B = {x | ‖Ψ x‖ ≤ 1}
  iso : ∀ T : W.V0 ≃ₗ[ℝ] W.V0, T '' X.B = X.B → ∀ x, ‖Ψ (T x)‖ = ‖Ψ x‖

namespace Coord
variable {X : W.Exact} {n : ℕ} (C : Coord X n)

noncomputable def vec : W.V →ₗ[ℝ] EuclideanSpace ℝ (Fin n) := C.Ψ.toLinearMap ∘ₗ X.dir

/-- the vector with total probability `p` and direction `v` -/
noncomputable def pt (p : ℝ) (v : EuclideanSpace ℝ (Fin n)) : W.V := p • X.c + (C.Ψ.symm v : W.V)

@[simp] theorem u_pt (p v) : W.u _ (C.pt p v) = p := by
  simp [pt, X.u_c, LinearMap.mem_ker.1 (C.Ψ.symm v).2]

@[simp] theorem vec_pt (p v) : C.vec (C.pt p v) = v := by
  have : X.dir (C.pt p v) = C.Ψ.symm v := by
    apply Subtype.ext; rw [X.dir_coe, u_pt, pt]; abel
  simp [vec, this]

theorem pt_eta (x : W.V) : C.pt (W.u _ x) (C.vec x) = x := by
  simp only [pt, vec, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply,
    X.dir_coe]; abel

theorem ext {x y : W.V} (hu : W.u _ x = W.u _ y) (hv : C.vec x = C.vec y) : x = y := by
  rw [← C.pt_eta x, ← C.pt_eta y, hu, hv]

@[simp] theorem vec_c : C.vec X.c = 0 := by
  have : X.c = C.pt 1 0 := by simp [pt]
  rw [this, vec_pt]

theorem mem_K {x : W.V} : x ∈ W.K ↔ W.u _ x = 1 ∧ ‖C.vec x‖ ≤ 1 := by
  have h : ∀ v : W.V0, X.c + (v : W.V) ∈ W.K ↔ ‖C.Ψ v‖ ≤ 1 := fun v => by
    change v ∈ X.B ↔ _
    rw [C.ball]; rfl
  constructor
  · intro hx
    have hu := W.Ω_unit hx
    refine ⟨hu, (h _).1 ?_⟩
    rw [X.dir_coe, hu]; simpa using hx
  · rintro ⟨hu, hv⟩
    have := (h _).2 hv
    rw [X.dir_coe, hu] at this; simpa using this

theorem pt_mem {v : EuclideanSpace ℝ (Fin n)} (hv : ‖v‖ ≤ 1) : C.pt 1 v ∈ W.K := by
  rw [C.mem_K]; simpa using hv

theorem sharp_pt {v : EuclideanSpace ℝ (Fin n)} (hv : ‖v‖ = 1) : W.Sharp (C.pt 1 v) := by
  have := sharp_of_norm X C.Ψ C.ball (v := C.Ψ.symm v) (by simpa using hv)
  simpa [pt] using this

theorem norm_sharp {a : W.V} (ha : W.Sharp a) : ‖C.vec a‖ = 1 := by
  have h1 := (C.mem_K.1 ha.1).2
  have h2 : W.val (X.e a) (a - X.c) = 1 / 2 := by linarith [Exact.e_ax (X := X) ha]
  have hu := W.Ω_unit ha.1
  have hne : C.vec a ≠ 0 := fun h => by
    have : a = X.c := C.ext (by rw [hu, X.u_c]) (by rw [h, vec_c])
    rw [this, sub_self, map_zero] at h2; norm_num at h2
  have hpos : 0 < ‖C.vec a‖ := norm_pos_iff.2 hne
  by_contra hlt
  have hlt' : ‖C.vec a‖ < 1 := lt_of_le_of_ne h1 hlt
  have h3 : X.c + ‖C.vec a‖⁻¹ • (a - X.c) ∈ W.K := by
    rw [C.mem_K]; constructor
    · simp [hu, X.u_c]
    · rw [map_add, map_smul, map_sub, vec_c, zero_add, sub_zero, norm_smul]
      simp [hne]
  have h4 := val_le_one (X.e a) h3
  rw [map_add, map_smul, h2, Exact.val_c ha, smul_eq_mul] at h4
  have h5 : 1 < ‖C.vec a‖⁻¹ := (one_lt_inv₀ hpos).2 hlt'
  linarith

theorem pt_sharp {a : W.V} (ha : W.Sharp a) : C.pt 1 (C.vec a) = a := by
  have := C.pt_eta a; rwa [W.Ω_unit ha.1] at this

theorem vec_opp (a : W.V) : C.vec (X.opp a) = -C.vec a := by simp

theorem opp_pt (v) : X.opp (C.pt 1 v) = C.pt 1 (-v) :=
  C.ext (by simp [X.u_c]; norm_num) (by simp)

/-- A symmetry of the body keeps total probability and scalar products. -/
theorem sym_u (T : W.V ≃ₗ[ℝ] W.V) (hT : ∀ x, T x ∈ W.K ↔ x ∈ W.K) (x) : W.u _ (T x) = W.u _ x := by
  have : W.u _ ∘ₗ T.toLinearMap = W.u _ := ext_states fun x hx => by
    change W.u _ (T x) = _
    rw [W.Ω_unit ((hT x).2 hx), W.Ω_unit hx]
  exact LinearMap.congr_fun this x

include C in
theorem sym_norm (T : W.V ≃ₗ[ℝ] W.V) (hT : ∀ x, T x ∈ W.K ↔ x ∈ W.K) (x) :
    ‖C.vec (T x)‖ = ‖C.vec x‖ := by
  have hu := sym_u T hT
  have hus : ∀ x, W.u _ (T.symm x) = W.u _ x := fun x => by rw [← hu]; simp
  let T0 : W.V0 ≃ₗ[ℝ] W.V0 := LinearEquiv.ofLinearMap
    (T.toLinearMap.restrict fun v hv => by
      rw [LinearMap.mem_ker] at hv ⊢; exact (hu v).trans hv)
    (T.symm.toLinearMap.restrict fun v hv => by
      rw [LinearMap.mem_ker] at hv ⊢; exact (hus v).trans hv)
    (by ext v; simp) (by ext v; simp)
  have hT0 : ∀ v, ((T0 v : W.V0) : W.V) = T v := fun _ => rfl
  have hB : ∀ v, T0 v ∈ X.B ↔ v ∈ X.B := fun v => by
    change X.c + ((T0 v : W.V0) : W.V) ∈ W.K ↔ X.c + (v : W.V) ∈ W.K
    rw [hT0, ← hT (X.c + v), map_add, Exact.sym_c (X := X) T hT]
  have himg : T0 '' X.B = X.B := by
    ext v; constructor
    · rintro ⟨w, hw, rfl⟩; exact (hB w).2 hw
    · intro hv; exact ⟨T0.symm v, (hB _).1 (by simpa using hv), by simp⟩
  have h1 := C.iso T0 himg (X.dir x)
  have h2 : T0 (X.dir x) = X.dir (T x) := by
    apply Subtype.ext
    rw [hT0, X.dir_coe, X.dir_coe, hu, map_sub, map_smul, Exact.sym_c (X := X) T hT]
  rw [h2] at h1; exact h1

theorem sym_inner (T : W.V ≃ₗ[ℝ] W.V) (hT : ∀ x, T x ∈ W.K ↔ x ∈ W.K) (x y) :
    inner ℝ (C.vec (T x)) (C.vec (T y)) = inner ℝ (C.vec x) (C.vec y) := by
  rw [real_inner_eq_norm_add_mul_self_sub_norm_mul_self_sub_norm_mul_self_div_two,
    real_inner_eq_norm_add_mul_self_sub_norm_mul_self_sub_norm_mul_self_div_two,
    ← map_add, ← map_add, C.sym_norm T hT, C.sym_norm T hT, ← map_add, C.sym_norm T hT]

section
variable {a : W.V} (G : Record X a) (ha : W.Sharp a) (hU : W.Unlinked)
include G ha hU

/-- The half turn is the ordinary half turn. -/
theorem vec_turn (x) : C.vec (G.turn x) =
    (2 * inner ℝ (C.vec x) (C.vec a)) • C.vec a - C.vec x := by
  obtain ⟨v, rfl⟩ : ∃ v : W.V0, a = X.c + (v : W.V) :=
    ⟨X.dir a, by rw [X.dir_coe, W.Ω_unit ha.1]; simp⟩
  have h4 : ∀ v : W.V0, C.vec (v : W.V) = C.Ψ v := fun v => by simp [vec, X.dir_of]
  have hv : C.vec (X.c + (v : W.V)) = C.Ψ v := by rw [map_add, vec_c, zero_add, h4]
  have h1 := turn_coord X hU C.Ψ C.iso (by rw [← hv]; exact C.norm_sharp ha) ha G (X.dir x)
  have h2 : G.turn x = W.u _ x • X.c + G.turn (X.dir x : W.V) := by
    have hx : x = W.u _ x • X.c + (X.dir x : W.V) := by rw [X.dir_coe]; abel
    conv_lhs => rw [hx]
    rw [map_add, map_smul, G.turn_c ha hU]
  rw [hv, h2, h1, map_add, map_smul, vec_c, smul_zero, zero_add, h4, map_sub, map_smul]
  rfl

theorem u_turn (x) : W.u _ (G.turn x) = W.u _ x := by
  have : W.u _ ∘ₗ G.turn = W.u _ := ext_states fun x hx => by
    rw [LinearMap.comp_apply, W.Ω_unit (G.turn_mem ha hU hx), W.Ω_unit hx]
  exact LinearMap.congr_fun this x

/-- The question of `a` in coordinates. -/
theorem val_e (x) : W.val (X.e a) x = (W.u _ x + inner ℝ (C.vec x) (C.vec a)) / 2 := by
  have h1 := G.turn_eq ha hU x
  have h2 := C.vec_turn G ha hU x
  have ha1 := C.norm_sharp ha
  have h3 : C.vec (D X a x) = (2 * W.val (X.e a) x - W.u _ x) • C.vec a := by
    simp only [D, LinearMap.add_apply, LinearMap.smulRight_apply, map_add, map_smul, W.val_compl,
      LinearMap.sub_apply, map_sub, vec_c]
    module
  rw [h1, map_sub, map_smul, h3] at h2
  have h4 := congrArg (fun v => inner ℝ v (C.vec a)) h2
  simp only [inner_sub_left, real_inner_smul_left, real_inner_self_eq_norm_sq, ha1] at h4
  linarith

end

end Coord

theorem exists_coord (X : W.Exact) (G : ∀ {a}, W.Sharp a → Record X a) (hU : W.Unlinked) :
    Nonempty (Coord X (finrank ℝ W.V0)) := by
  obtain ⟨Ψ, h1, h2⟩ := cell_ball X G hU
  exact ⟨⟨Ψ, h1, h2⟩⟩

end World
end OIBridge.Cells
