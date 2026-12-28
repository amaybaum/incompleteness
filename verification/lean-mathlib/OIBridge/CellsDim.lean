import OIBridge.CellsLinks
import OIBridge.CellsCleanBits

/-! # Two or three numbers, and three

A cell whose questions all have a record with a blank start is described by two or three numbers
(`dim_two_or_three`): no assumption about joint readings, hidden numbers or principle 4 is used. With
three balanced questions there are exactly three (`dim_three`). With principle 4 the cells are then
quantum bits (`bits_of_even`). -/
namespace OIBridge.Cells
namespace World
open Module Matrix
open scoped ComplexOrder
variable {W : World}

namespace Dim
theorem ext_sharp (X : W.Exact) {M : Type*} [AddCommGroup M] [Module ℝ M] {f h : W.V →ₗ[ℝ] M}
    (e : ∀ y, W.Sharp y → f y = h y) : f = h :=
  LinearMap.ext_on (sharp_span X) fun y hy => e y hy

section
variable {X : W.Exact} (Gs : ∀ {a}, W.Sharp a → Record X a) (hU : W.Unlinked)

/-- the half turn of the first cell of a pair, as an invertible law; the second cell may be linked to it -/
noncomputable def turnP {a : W.V} (ha : W.Sharp a) : W.P ≃ₗ[ℝ] W.P :=
  LinearEquiv.ofLinearMap ((Gs ha).turnR W.cell) (sy_turnR (Gs ha) ha hU W.cell).choose
    (sy_turnR (Gs ha) ha hU W.cell).choose_spec.1 (sy_turnR (Gs ha) ha hU W.cell).choose_spec.2.1

theorem turnP_mem {a : W.V} (ha : W.Sharp a) (x) : turnP Gs hU ha x ∈ W.Ω _ ↔ x ∈ W.Ω _ := by
  have h := (sy_turnR (Gs ha) ha hU W.cell).choose_spec
  refine ⟨fun hx => ?_, h.2.2.1 x⟩
  have := h.2.2.2 _ hx
  have e : (sy_turnR (Gs ha) ha hU W.cell).choose ((Gs ha).turnR W.cell x) = x :=
    LinearMap.congr_fun h.2.1 x
  exact (congrArg (· ∈ W.Ω (W.comp W.cell W.cell)) e).mp this

theorem turnP_cond {a : W.V} (ha : W.Sharp a) (r : W.Read W.cell) (x) :
    W.condR r (turnP Gs hU ha x) = (Gs ha).turn (W.condR r x) := (Gs ha).turnR_cond _ (.cell r)

theorem turnP_prod {a : W.V} (ha : W.Sharp a) (x y : W.V) :
    turnP Gs hU ha (W.prod x y) = W.prod ((Gs ha).turn x) y := by
  -- a sharp second cell stays unlinked; the rest follows by linearity
  have hs : ∀ y, W.Sharp y → ∀ x ∈ W.K, turnP Gs hU ha (W.prod x y) = W.prod ((Gs ha).turn x) y := by
    intro y hy x hx
    have hm := (turnP_mem Gs hU ha _).2 (W.prod_mem hx hy.1)
    have h1 : margR (turnP Gs hU ha (W.prod x y)) = y := by
      refine X.yes_only hy _ (W.condL_one_mem hm) ?_
      have h2 := W.val_joint' (W.one W.cell) (X.e y) (turnP Gs hU ha (W.prod x y))
      change W.val (X.e y) (W.condL (W.one _) _) = 1
      rw [h2, turnP_cond, W.condR_prod, map_smul, map_smul, W.val_one, X.yes hy, one_smul,
        W.Ω_unit ((Gs ha).turn_mem ha hU hx)]
    obtain ⟨p, hp, h3⟩ := hU.right hm hy h1
    have h4 := turnP_cond Gs hU ha (W.one _) (W.prod x y)
    rw [h3, W.condR_prod, W.condR_prod, W.val_one, W.Ω_unit hy.1, one_smul, one_smul] at h4
    rw [h3, h4]
  have h5 : ∀ y, W.Sharp y → (turnP Gs hU ha).toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y =
      (W.prod (s := W.cell) (t := W.cell)).flip y ∘ₗ (Gs ha).turn := fun y hy =>
    ext_states fun x hx => hs y hy x hx
  have h6 : (turnP Gs hU ha).toLinearMap ∘ₗ W.prod x = W.prod ((Gs ha).turn x) :=
    ext_sharp X fun y hy => LinearMap.congr_fun (h5 y hy) x
  exact LinearMap.congr_fun h6 y

include hU in
theorem controlled {n : ℕ} (C : Coord X n) {a : W.V} (ha : W.Sharp a) {b : W.V}
    (hb : W.Sharp b) : ∃ L : W.P ≃ₗ[ℝ] W.P, (∀ x, L x ∈ W.Ω _ ↔ x ∈ W.Ω _) ∧
      (∀ x, L (W.prod x (Gs ha).w) = W.prod x (Gs ha).w) ∧
      (∀ x, L (W.prod x (X.opp (Gs ha).w)) =
        W.prod ((Gs hb).turn ((Gs ha).turn ((Gs hb).turn ((Gs ha).turn x))))
          (X.opp (Gs ha).w)) := by
  set G := Gs ha with hG
  let T := G.Bsym ha hU
  have hT : ∀ x, T x ∈ W.K ↔ x ∈ W.K := G.Bsym_mem ha hU
  have hb' : W.Sharp (T b) := OIBridge.Cells.World.Exact.sym_sharp (X := X) T hT hb
  have i1 : ∀ x, T ((Gs hb).turn x) = (Gs hb').turn (T x) :=
    C.sym_turn hU T hT hb hb' _ _ rfl
  have i2 : ∀ x, T (G.turn x) = G.turn (T x) :=
    C.sym_turn hU T hT ha ha _ _ (G.Bsym_a ha hU)
  have g1 : ∀ x, G.g (W.prod x G.w) = W.prod (T x) G.z := G.g_w ha hU
  have g2 : ∀ x, G.g (W.prod x (X.opp G.w)) = W.prod (G.turn (T x)) (X.opp G.z) := fun x => by
    rw [G.g_w' ha hU, G.fwd_opp ha hU]; rfl
  have tt : ∀ {a} (ha : W.Sharp a) x, (Gs ha).turn ((Gs ha).turn x) = x := fun ha x =>
    (Gs ha).turn_turn ha hU x
  refine ⟨((G.g.trans (turnP Gs hU hb')).trans G.g.symm).trans (turnP Gs hU hb), ?_, ?_, ?_⟩
  · intro x
    simp only [LinearEquiv.trans_apply]
    rw [turnP_mem, G.symm_mem, turnP_mem, G.g_mem]
  · intro x
    simp only [LinearEquiv.trans_apply]
    rw [g1, turnP_prod, ← i1, ← g1, LinearEquiv.symm_apply_apply, turnP_prod, tt]
  · intro x
    simp only [LinearEquiv.trans_apply]
    rw [g2, turnP_prod, ← i2, ← i1]
    have : ∀ y, W.prod (T y) (X.opp G.z) = G.g (W.prod (G.turn y) (X.opp G.w)) := fun y => by
      rw [g2, ← i2, G.turn_turn ha hU]
    rw [this, LinearEquiv.symm_apply_apply, turnP_prod]

include Gs hU in
/-- **At most three numbers.** -/
theorem dim_le_three {n : ℕ} (C : Coord X n) : n ≤ 3 := by
  by_contra hn
  have h4 : 4 ≤ n := by omega
  let i : Fin 4 → Fin n := Fin.castLE h4
  have hi : ∀ j k, i j = i k ↔ j = k := fun j k => (Fin.castLE_injective h4).eq_iff
  let e : Fin 4 → EuclideanSpace ℝ (Fin n) := fun j => EuclideanSpace.single (i j) 1
  have he : ∀ j k, inner ℝ (e j) (e k) = if j = k then (1 : ℝ) else 0 := fun j k => by
    simp [e, EuclideanSpace.inner_single_left, hi]
  have hen : ∀ j, ‖e j‖ = 1 := fun j => by simp [e]
  let s : ℝ := Real.sqrt 2 / 2
  have hs : s * s = 1 / 2 := by
    have := Real.mul_self_sqrt (show (0:ℝ) ≤ 2 by norm_num)
    simp only [s]; nlinarith
  let β := s • (e 0 + e 1)
  have hβ : ‖β‖ = 1 := by
    have : ‖β‖ ^ 2 = 1 := by
      rw [← real_inner_self_eq_norm_sq]
      simp only [β, real_inner_smul_left, real_inner_smul_right, inner_add_left, inner_add_right, he]
      simp; linarith
    nlinarith [norm_nonneg β]
  have ha := C.sharp_pt (hen 0)
  have hb := C.sharp_pt hβ
  obtain ⟨L, hL, L1, L2⟩ := controlled Gs hU C ha hb
  set w := (Gs ha).w
  have hw : W.Sharp w := (Gs ha).w_sharp
  let R : W.V → W.V := fun x =>
    (Gs hb).turn ((Gs ha).turn ((Gs hb).turn ((Gs ha).turn x)))
  have uR : ∀ x, W.u _ (R x) = W.u _ x := fun x => by
    simp only [R]; rw [Coord.u_turn _ hb hU, Coord.u_turn _ ha hU, Coord.u_turn _ hb hU, Coord.u_turn _ ha hU]
  have vR : ∀ x, C.vec (R x) = _ := fun x => by
    simp only [R]; rw [C.vec_turn _ hb hU, C.vec_turn _ ha hU, C.vec_turn _ hb hU, C.vec_turn _ ha hU]
  -- the two directions `e 2`, `e 3` are left alone, `e 0` is reversed
  have R2 : ∀ t : ℝ, ∀ j, j = 2 ∨ j = 3 → R (C.pt 1 (t • e j)) = C.pt 1 (t • e j) := by
    intro t j hj
    refine C.ext (uR _) ?_
    rw [vR]
    rcases hj with rfl | rfl <;>
      simp [β, inner_add_right, real_inner_smul_left, real_inner_smul_right, he]
  have R0 : C.vec (R (C.pt 1 (e 0))) = -e 0 := by
    rw [vR]
    simp only [C.vec_pt, β, inner_sub_left, inner_add_right, inner_add_left, real_inner_smul_left,
      real_inner_smul_right, he]
    simp only [smul_smul, smul_add]
    simp
    have h1 : 2 * s * s = 1 := by linarith
    match_scalars <;> nlinarith [hs]
  have hc : X.c = (1/2 : ℝ) • w + (1/2 : ℝ) • X.opp w := by module
  have hcK := Exact.c_mem (X := X)
  have Lc : ∀ x, L (W.prod x X.c) =
      (1/2 : ℝ) • W.prod x w + (1/2 : ℝ) • W.prod (R x) (X.opp w) := fun x => by
    conv_lhs => rw [hc]
    rw [map_add, map_smul, map_smul, map_add, map_smul, map_smul, L1, L2]
  let v : ℝ → Fin 4 → W.V := fun t j => C.pt 1 (t • e j)
  have hv : ∀ t j, (t = 1 ∨ t = -1) → W.Sharp (v t j) := fun t j ht =>
    C.sharp_pt (by rcases ht with rfl | rfl <;> simp [hen])
  have Lv : ∀ t j, j = 2 ∨ j = 3 → L (W.prod (v t j) X.c) = W.prod (v t j) X.c := by
    intro t j hj
    rw [Lc, R2 t j hj]
    conv_rhs => rw [hc]
    rw [map_add, map_smul, map_smul]
  have k1 : ∀ t j (ht : t = 1 ∨ t = -1), j = 2 ∨ j = 3 → ∀ x ∈ W.Ω _, margL x = v t j →
      margL (L x) = v t j := fun t j ht hj =>
    keeps_of_center (X := X) hU hL (hv t j ht) (Lv t j hj)
  have hLs : ∀ x, L.symm x ∈ W.Ω _ ↔ x ∈ W.Ω _ := fun x => by rw [← hL]; simp
  have k2 : ∀ t j (ht : t = 1 ∨ t = -1), j = 2 ∨ j = 3 → ∀ x ∈ W.Ω _, margL x = v t j →
      margL (L.symm x) = v t j := fun t j ht hj =>
    keeps_of_center (X := X) hU hLs (hv t j ht)
      (by rw [LinearEquiv.symm_apply_eq]; exact (Lv t j hj).symm)
  have spl : ∀ t j (ht : t = 1 ∨ t = -1), j = 2 ∨ j = 3 → ∀ y,
      L (W.prod (v t j) y) = W.prod (v t j) (U L (v t j) y) := fun t j ht hj y =>
    U_split hL hU (hv t j ht) (k1 t j ht hj) y
  have cv : ∀ j, X.c = (1/2 : ℝ) • v 1 j + (1/2 : ℝ) • v (-1) j := fun j =>
    C.ext (by simp [v, X.u_c]; norm_num) (by simp [v])
  -- hence the centre stays a product
  let S := U L (v 1 2)
  have ctr : ∀ y, L (W.prod X.c y) = W.prod X.c (S y) := by
    intro y
    have e1 : ∀ j, j = 2 ∨ j = 3 → L (W.prod X.c y) =
        (1/2 : ℝ) • W.prod (v 1 j) (U L (v 1 j) y) + (1/2 : ℝ) • W.prod (v (-1) j) (U L (v (-1) j) y) :=
      fun j hj => by
        conv_lhs => rw [cv j]
        rw [map_add, map_smul, map_smul, LinearMap.add_apply, LinearMap.smul_apply,
          LinearMap.smul_apply, map_add, map_smul, map_smul, spl 1 j (.inl rfl) hj,
          spl (-1) j (.inr rfl) hj]
    have h2 := e1 2 (.inl rfl)
    have h3 := e1 3 (.inr rfl)
    -- read the direction `e 2`
    have q2 := C.sharp_pt (hen 2)
    have rd : ∀ t j, W.val (X.e (C.pt 1 (e 2))) (v t j) = (1 + if j = 2 then t else 0) / 2 :=
      fun t j => by
        rw [C.val_e (Gs q2) q2 hU]
        simp [v, real_inner_smul_left, he]
    have h5 := h2.symm.trans h3
    have h6 := congrArg (W.condL (X.e (C.pt 1 (e 2)))) h5
    have h7 := congrArg (W.condL (W.one W.cell)) h5
    simp only [map_add, map_smul, W.condL_prod, rd, W.val_one, W.Ω_unit (hv 1 _ (.inl rfl)).1,
      W.Ω_unit (hv (-1) _ (.inr rfl)).1] at h6 h7
    norm_num at h6 h7
    have h8 : U L (v 1 2) y = U L (v (-1) 2) y := by
      have a1 : U L (v 1 2) y = (1/2 : ℝ) • U L (v 1 3) y + (1/2 : ℝ) • U L (v (-1) 3) y := by
        have := congrArg (fun q => (2 : ℝ) • q) h6
        simpa [smul_smul, smul_add] using this
      have a2 : U L (v 1 2) y + U L (v (-1) 2) y = U L (v 1 3) y + U L (v (-1) 3) y := by
        have := congrArg (fun q => (2 : ℝ) • q) h7
        simpa [smul_smul, smul_add] using this
      have a3 : (2 : ℝ) • U L (v 1 2) y = U L (v 1 2) y + U L (v (-1) 2) y := by
        rw [a2]; nth_rewrite 1 [a1]; module
      rw [two_smul] at a3; exact add_left_cancel a3
    rw [h2, ← h8]
    conv_rhs => rw [cv 2]
    rw [map_add, map_smul, map_smul]; rfl
  -- choose an input whose output is at right angles to `w`
  obtain ⟨p, hp, hpw⟩ : ∃ p, ‖p‖ = 1 ∧ inner ℝ p (C.vec w) = 0 := by
    by_cases h0 : inner ℝ (e 0) (C.vec w) = 0
    · exact ⟨e 0, hen 0, h0⟩
    set α := inner ℝ (e 0) (C.vec w)
    set γ := inner ℝ (e 1) (C.vec w)
    let q := γ • e 0 - α • e 1
    have hq : ‖q‖ ^ 2 = γ ^ 2 + α ^ 2 := by
      rw [← real_inner_self_eq_norm_sq]
      simp only [q, inner_sub_left, inner_sub_right, real_inner_smul_left, real_inner_smul_right, he]
      simp; ring
    have hq0 : 0 < ‖q‖ := by
      have : 0 < α ^ 2 := by positivity
      have h2 : 0 < ‖q‖ ^ 2 := by rw [hq]; positivity
      exact (norm_nonneg q).lt_of_ne' fun h => by rw [h] at h2; norm_num at h2
    refine ⟨‖q‖⁻¹ • q, by rw [norm_smul]; simp [hq0.ne'], ?_⟩
    rw [real_inner_smul_left]
    simp only [q, inner_sub_left, real_inner_smul_left]
    change ‖q‖⁻¹ * (γ * α - α * γ) = 0
    ring
  have hU1 : ∀ y, U L.symm (v 1 2) (S y) = y :=
    U_symm_U hL hU (hv 1 2 (.inl rfl)) (k1 1 2 (.inl rfl) (.inl rfl))
  have hU2 : ∀ y, S (U L.symm (v 1 2) y) = y := fun y => by
    have := U_symm_U (g := L.symm) hLs hU (hv 1 2 (.inl rfl)) (k2 1 2 (.inl rfl) (.inl rfl)) y
    simpa using this
  have hs1 : W.Sharp (C.pt 1 p) := C.sharp_pt hp
  let y := U L.symm (v 1 2) (C.pt 1 p)
  have hy : y ∈ W.K := U_mem hLs (hv 1 2 (.inl rfl)).1 hs1.1
  have hSy : S y = C.pt 1 p := hU2 _
  -- then the partner leaves in that sharp state, whatever the cell
  have out : ∀ (y : W.V) (_ : y ∈ W.K) (q : W.V) (_ : W.Sharp q) (_ : S y = q) (x : W.V) (_ : x ∈ W.K),
      ∃ ζ, L (W.prod x y) = W.prod ζ q := by
    intro y hy q hq hSy x hx
    have h1 : margR (L (W.prod x y)) = q := by
      refine X.yes_only hq _ (W.condL_one_mem ((hL _).2 (W.prod_mem hx hy))) ?_
      refine Exact.eq_one_of_c (X := X) (φ := W.val (X.e q) ∘ₗ margR ∘ₗ L.toLinearMap ∘ₗ
        (W.prod (s := W.cell) (t := W.cell)).flip y) (fun x hx => val_le_one _
          (W.condL_one_mem ((hL _).2 (W.prod_mem hx hy)))) ?_ hx
      change W.val (X.e q) (margR (L (W.prod X.c y))) = 1
      rw [ctr, margR_prod hcK, hSy, X.yes hq]
    obtain ⟨σ, -, h2⟩ := hU.right ((hL _).2 (W.prod_mem hx hy)) hq h1
    exact ⟨σ, h2⟩
  have Sc : S X.c = X.c := by
    have h1 := ctr X.c
    have h2 := congrArg margR h1
    rw [margR_prod hcK, Lc] at h2
    rw [← h2, map_add, map_smul, map_smul, margR_prod hcK,
      margR_prod (C.mem_K.2 ⟨by rw [uR, X.u_c], by
        rw [vR]; simp⟩)]
    exact hc.symm
  have hSy' : S (X.opp y) = X.opp (C.pt 1 p) := by
    rw [map_sub, map_smul, Sc, hSy]
  have hx0 := (C.sharp_pt (hen 0)).1
  obtain ⟨ζ, h1⟩ := out y hy _ hs1 hSy _ hx0
  obtain ⟨ζ', h2⟩ := out _ (Exact.opp_mem (X := X) hy) _ (X.opp_sharp hs1) hSy' _ hx0
  have h3 : L (W.prod (C.pt 1 (e 0)) X.c) =
      (1/2 : ℝ) • W.prod ζ (C.pt 1 p) + (1/2 : ℝ) • W.prod ζ' (X.opp (C.pt 1 p)) := by
    have : X.c = (1/2 : ℝ) • y + (1/2 : ℝ) • X.opp y := by module
    nth_rewrite 1 [this]
    rw [map_add, map_smul, map_smul, map_add, map_smul, map_smul, h1, h2]
  rw [Lc] at h3
  -- compare the parts along `w`
  have rw1 : ∀ x, W.val (X.e w) x = (W.u _ x + inner ℝ (C.vec x) (C.vec w)) / 2 :=
    C.val_e (Gs hw) hw hU
  have h4 := congrArg (fun t => (2 : ℝ) • W.condR (X.e w) t - W.condR (W.one _) t) h3
  simp only [map_add, map_smul, W.condR_prod, W.val_one, rw1, C.opp_pt, C.u_pt, C.vec_pt, hpw,
    inner_neg_left] at h4
  have hww : inner ℝ (C.vec w) (C.vec w) = (1 : ℝ) := by
    rw [real_inner_self_eq_norm_sq, C.norm_sharp hw]; norm_num
  have uw := W.Ω_unit hw.1
  have uw' := W.Ω_unit (X.opp_sharp hw).1
  rw [uw', C.vec_opp, inner_neg_left, hww, uw] at h4
  have h5 := congrArg C.vec h4
  simp only [map_add, map_sub, map_smul, C.vec_pt, R0] at h5
  have h6 := congrArg (fun t => inner ℝ t (e 0)) h5
  simp only [inner_add_left, inner_sub_left, real_inner_smul_left, inner_neg_left, he] at h6
  norm_num at h6
  linarith

include Gs hU in
/-- **Two or three numbers.** -/
theorem dim_two_or_three : finrank ℝ W.V0 = 2 ∨ finrank ℝ W.V0 = 3 := by
  obtain ⟨C⟩ := exists_coord X (fun ha => Gs ha) hU
  have h1 := dim_le_three Gs hU C
  have h2 := two_le X (fun ha => Gs ha) hU
  omega

include Gs hU in
/-- **Three balanced questions leave three numbers.** An error below one quarter does no harm. -/
theorem dim_three (h3 : ThreeEven X) : finrank ℝ W.V0 = 3 := by
  obtain ⟨C⟩ := exists_coord X (fun ha => Gs ha) hU
  obtain ⟨a, ha, h⟩ := h3
  have hle := dim_le_three Gs hU C
  let v := fun i => C.vec (a i)
  have hn : ∀ i, inner ℝ (v i) (v i) = (1 : ℝ) := fun i => by
    rw [real_inner_self_eq_norm_sq, C.norm_sharp (ha i)]; norm_num
  have hin : ∀ i j, i ≠ j → |inner ℝ (v j) (v i)| < (1 / 2 : ℝ) := fun i j hij => by
    have h1 := h i j hij
    rw [C.val_e (Gs (ha i)) (ha i) hU, W.Ω_unit (ha j).1] at h1
    rw [abs_lt] at h1 ⊢
    constructor <;> linarith [h1.1, h1.2]
  have ind : LinearIndependent ℝ v := by
    rw [Fintype.linearIndependent_iff]
    intro c hc
    obtain ⟨i, -, hi⟩ := Finset.exists_max_image Finset.univ (fun i => |c i|) ⟨0, Finset.mem_univ _⟩
    have e1 : ∑ j, c j * inner ℝ (v j) (v i) = 0 := by
      have := congrArg (fun x => inner ℝ x (v i)) hc
      simpa [sum_inner, real_inner_smul_left] using this
    have e2 := Finset.add_sum_erase Finset.univ (fun j => c j * inner ℝ (v j) (v i)) (Finset.mem_univ i)
    simp only [hn, mul_one] at e2
    have hz : |c i| = 0 := by
      by_contra hne
      have hpos : 0 < |c i| := lt_of_le_of_ne (abs_nonneg _) (Ne.symm hne)
      have b : ∀ j ∈ Finset.univ.erase i, |c j * inner ℝ (v j) (v i)| ≤ |c i| * |inner ℝ (v j) (v i)| :=
        fun j _ => by rw [abs_mul]; exact mul_le_mul_of_nonneg_right (hi j (Finset.mem_univ _)) (abs_nonneg _)
      have b2 : ∑ j ∈ Finset.univ.erase i, |c j * inner ℝ (v j) (v i)| <
          ∑ j ∈ Finset.univ.erase i, |c i| * (1 / 2) := by
        refine Finset.sum_lt_sum_of_nonempty ?_ fun j hj => lt_of_le_of_lt (b j hj)
          (mul_lt_mul_of_pos_left (hin i j (Finset.ne_of_mem_erase hj).symm) hpos)
        exact Finset.card_pos.1 (by simp)
      have b3 : |c i| ≤ ∑ j ∈ Finset.univ.erase i, |c j * inner ℝ (v j) (v i)| := by
        have : c i = -∑ j ∈ Finset.univ.erase i, c j * inner ℝ (v j) (v i) := by linarith
        rw [this, abs_neg]; exact Finset.abs_sum_le_sum_abs _ _
      have b4 : ∑ j ∈ Finset.univ.erase i, |c i| * (1 / 2) = |c i| := by
        rw [Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ _)]; simp; ring
      linarith
    intro j
    exact abs_eq_zero.1 (le_antisymm ((hi j (Finset.mem_univ _)).trans hz.le) (abs_nonneg _))
  have := ind.fintype_card_le_finrank
  simp at this
  omega
end
end Dim

/-- With three numbers and principle 4 for these records, all six principles hold. -/
theorem principles_of_three {X : W.Exact} (Gs : ∀ {a}, W.Sharp a → Record X a) (hU : W.Unlinked)
    (h3 : finrank ℝ W.V0 = 3)
    (hc : ∀ L : List {a // W.Sharp a}, (L.map fun a => (Gs a.2).turn).prod = 1 →
      ∀ R, (L.map fun a => (Gs a.2).turnR R).prod = 1) : ∃ P : W.Principles, P.X = X := by
  obtain ⟨C⟩ := exists_coord X (fun ha => Gs ha) hU
  rw [h3] at C
  let α : EuclideanSpace ℝ (Fin 3) := !₂[1, 0, 0]
  have hα : ‖α‖ = 1 := by simp [α, EuclideanSpace.norm_eq, Fin.sum_univ_three]
  have ha := C.sharp_pt hα
  let M : EuclideanSpace ℝ (Fin 3) →ₗ[ℝ] EuclideanSpace ℝ (Fin 3) :=
    { toFun := fun v => !₂[v 0, -v 2, v 1]
      map_add' := fun x y => by ext i; fin_cases i <;> simp <;> ring
      map_smul' := fun r x => by ext i; fin_cases i <;> simp }
  let L : Module.End ℝ W.V :=
    { toFun := fun x => C.pt (W.u _ x) (M (C.vec x))
      map_add' := fun x y => C.ext (by simp) (by simp)
      map_smul' := fun r x => C.ext (by simp) (by simp) }
  have hLa : ∀ x, L x = C.pt (W.u _ x) (M (C.vec x)) := fun _ => rfl
  refine ⟨⟨X, Gs, hU, hc, _, ha, L, fun x hx => ?_, ?_⟩, rfl⟩
  · rw [C.mem_K] at hx ⊢
    rw [hLa, C.u_pt, C.vec_pt]
    refine ⟨hx.1, le_of_eq_of_le ?_ hx.2⟩
    rw [EuclideanSpace.norm_eq, EuclideanSpace.norm_eq]
    congr 1; simp [M, Fin.sum_univ_three]; ring
  · refine LinearMap.ext fun x => C.ext ?_ ?_
    · rw [Coord.u_turn _ ha hU, Module.End.mul_apply, hLa, hLa]; simp
    · rw [C.vec_turn _ ha hU, Module.End.mul_apply, hLa, hLa]
      ext i; fin_cases i <;> simp [M, α, PiLp.inner_apply, Fin.sum_univ_three] <;> ring

/-- **Facts and principle 4 leave quantum bits**, once every question has a coherent record with a blank
start. -/
theorem principles_of_even {Z : W.Labels} {X : W.Exact} (Gs : ∀ {a}, W.Sharp a → Record X a)
    (hG : ∀ {a} (h : W.Sharp a), Coherent Z (Gs h).toContact) (hU : W.Unlinked) (h3 : ThreeEven X)
    (h4 : NoCovert Z X) : ∃ P : W.Principles, P.X = X :=
  principles_of_three Gs hU (Dim.dim_three Gs hU h3) (h4 Gs hG)

end World
end OIBridge.Cells

#print axioms OIBridge.Cells.World.Dim.dim_two_or_three
#print axioms OIBridge.Cells.World.principles_of_even
