import OIBridge.CellsLinks
import OIBridge.CellsCleanBits
import OIBridge.CellsBlank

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
  let β := (3/5 : ℝ) • e 0 + (4/5 : ℝ) • e 1
  have hβ : ‖β‖ = 1 := by
    have : ‖β‖ ^ 2 = 1 := by
      rw [← real_inner_self_eq_norm_sq]
      simp only [β, real_inner_smul_left, real_inner_smul_right, inner_add_left, inner_add_right, he]
      norm_num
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
  -- the two directions `e 2`, `e 3` are left alone, `e 0` isn't
  have R2 : ∀ t : ℝ, ∀ j, j = 2 ∨ j = 3 → R (C.pt 1 (t • e j)) = C.pt 1 (t • e j) := by
    intro t j hj
    refine C.ext (uR _) ?_
    rw [vR]
    rcases hj with rfl | rfl <;>
      simp [β, inner_add_right, real_inner_smul_left, real_inner_smul_right, he]
  have R0 : inner ℝ (C.vec (R (C.pt 1 (e 0)))) (e 0) = (-527/625 : ℝ) := by
    rw [vR]
    simp only [C.vec_pt, β, inner_sub_left, inner_add_right, inner_add_left, real_inner_smul_left,
      real_inner_smul_right, he]
    norm_num
  have hc : X.c = (1/2 : ℝ) • w + (1/2 : ℝ) • X.opp w := by module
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
  have k2 : ∀ x ∈ W.Ω _, margL x = v 1 2 → margL (L.symm x) = v 1 2 :=
    keeps_of_center (X := X) hU hLs (hv 1 2 (.inl rfl))
      (by rw [LinearEquiv.symm_apply_eq]; exact (Lv 1 2 (.inl rfl)).symm)
  have spl : ∀ t j (ht : t = 1 ∨ t = -1), j = 2 ∨ j = 3 → ∀ y,
      L (W.prod (v t j) y) = W.prod (v t j) (U L (v t j) y) := fun t j ht hj y =>
    U_split hL hU (hv t j ht) (k1 t j ht hj) y
  -- the partner goes the same way for both ends of the direction `e 2`: compare with the ends of `e 3`
  let S := U L (v 1 2)
  have same : ∀ y, U L (v (-1) 2) y = S y := fun y => by
    have h5 : W.prod (v 1 2) (U L (v 1 2) y) + W.prod (v (-1) 2) (U L (v (-1) 2) y) =
        W.prod (v 1 3) (U L (v 1 3) y) + W.prod (v (-1) 3) (U L (v (-1) 3) y) := by
      rw [← spl 1 2 (.inl rfl) (.inl rfl), ← spl (-1) 2 (.inr rfl) (.inl rfl), ← spl 1 3 (.inl rfl) (.inr rfl),
        ← spl (-1) 3 (.inr rfl) (.inr rfl), ← map_add, ← map_add, ← LinearMap.add_apply, ← LinearMap.add_apply,
        ← map_add, ← map_add, show v 1 2 + v (-1) 2 = v 1 3 + v (-1) 3 from C.ext (by simp [v]) (by simp [v])]
    have rd : ∀ s, (s = 1 ∨ s = -1) → ∀ t j, W.val (X.e (v s 2)) (v t j) = (1 + if j = 2 then s * t else 0) / 2 :=
      fun s hs t j => by
        rw [C.val_e (Gs (hv s 2 hs)) (hv s 2 hs) hU]
        simp [v, real_inner_smul_left, real_inner_smul_right, he, mul_comm]
    have h6 : ∀ s, (s = 1 ∨ s = -1) →
        U L (v s 2) y = (1/2 : ℝ) • U L (v 1 3) y + (1/2 : ℝ) • U L (v (-1) 3) y := fun s hs => by
      have h7 := congrArg (W.condL (X.e (v s 2))) h5
      simp only [map_add, W.condL_prod, rd s hs, Fin.reduceEq, reduceIte] at h7
      rcases hs with rfl | rfl <;> norm_num at h7 ⊢ <;> exact h7
    rw [h6 _ (.inr rfl)]; exact (h6 _ (.inl rfl)).symm
  -- choose an output at right angles to `w`; the partner leaves in it, whatever the cell
  obtain ⟨p, hp0, hp⟩ : ∃ p, p ≠ 0 ∧ inner ℝ p (C.vec w) = 0 := by
    by_cases h0 : inner ℝ (e 0) (C.vec w) = 0
    · exact ⟨e 0, fun h => by simpa [h] using hen 0, h0⟩
    refine ⟨inner ℝ (e 1) (C.vec w) • e 0 - inner ℝ (e 0) (C.vec w) • e 1, fun h => h0 ?_, by
      rw [inner_sub_left, real_inner_smul_left, real_inner_smul_left]; ring⟩
    have h1 := congrArg (inner ℝ · (e 1)) h
    simp only [inner_sub_left, real_inner_smul_left, he, inner_zero_left] at h1
    simpa using h1
  have hq : W.Sharp (C.pt 1 (‖p‖⁻¹ • p)) :=
    C.sharp_pt (by rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.2 hp0)])
  set q := C.pt 1 (‖p‖⁻¹ • p) with hqe
  let T := U L.symm (v 1 2)
  have ST : ∀ y, S (T y) = y := fun y => by
    simpa using U_symm_U (g := L.symm) hLs hU (hv 1 2 (.inl rfl)) k2 y
  have Tc : T X.c = X.c := by
    have h1 : S X.c = X.c := (congrArg margR (Lv 1 2 (.inl rfl))).trans (margR_prod (hv 1 2 (.inl rfl)).1 _)
    have h2 : T (S X.c) = X.c := U_symm_U hL hU (hv 1 2 (.inl rfl)) (k1 1 2 (.inl rfl) (.inl rfl)) _
    rwa [h1] at h2
  have out : ∀ {q}, W.Sharp q → ∀ x, L (W.prod x (T q)) = W.prod (margL (L (W.prod x (T q)))) q := fun {q} hq =>
    neutral (X := X) hL hU (hv 1 2 (.inl rfl)) (U_mem hLs (hv 1 2 (.inl rfl)).1 hq.1) hq (ST q)
      (by rw [show X.opp (v 1 2) = v (-1) 2 from C.ext (by simp [v, X.u_c]; norm_num) (by simp [v])]
          exact (same _).trans (ST q))
  have cT : X.c = (1/2 : ℝ) • T q + (1/2 : ℝ) • T (X.opp q) := by
    conv_lhs => rw [← Tc, show X.c = (1/2 : ℝ) • q + (1/2 : ℝ) • X.opp q by module]
    rw [map_add, map_smul, map_smul]
  have h3 : L (W.prod (C.pt 1 (e 0)) X.c) = (1/2 : ℝ) • L (W.prod (C.pt 1 (e 0)) (T q)) +
      (1/2 : ℝ) • L (W.prod (C.pt 1 (e 0)) (T (X.opp q))) := by
    conv_lhs => rw [cT]
    rw [map_add, map_smul, map_smul, map_add, map_smul, map_smul]
  rw [Lc, out hq, out (X.opp_sharp hq)] at h3
  -- compare the parts along `w`
  have a3 : W.val (X.e w) q = 1 / 2 := by
    rw [C.val_e (Gs hw) hw hU, hqe, C.u_pt, C.vec_pt, real_inner_smul_left, hp]; simp
  have a4 : W.val (X.e w) (X.opp q) = 1 / 2 := by
    rw [map_sub, map_smul, Exact.val_c (X := X) hw, a3]; norm_num
  have h4 := congrArg (fun t => (2 : ℝ) • W.condR (X.e w) t - W.condR (W.one _) t) h3
  simp only [map_add, map_smul, W.condR_prod, W.val_one, X.yes hw, show W.val (X.e w) (X.opp w) = 0 from X.no hw,
    a3, a4, W.Ω_unit hw.1, W.Ω_unit (X.opp_sharp hw).1, W.Ω_unit hq.1, W.Ω_unit (X.opp_sharp hq).1] at h4
  have h6 := congrArg (fun t => inner ℝ (C.vec t) (e 0)) h4
  simp only [map_add, map_sub, map_smul, inner_add_left, inner_sub_left, real_inner_smul_left, R0, C.vec_pt, he,
    reduceIte] at h6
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
    have hd : (Matrix.of fun i j => inner ℝ (v j) (v i) : Matrix (Fin 3) (Fin 3) ℝ).det ≠ 0 :=
      det_ne_zero_of_sum_row_lt_diag fun i => by
        simp only [Matrix.of_apply, hn, Real.norm_eq_abs, abs_one]
        refine (Finset.sum_lt_sum_of_nonempty (Finset.card_pos.1 (by simp)) fun j hj =>
          hin i j (Finset.ne_of_mem_erase hj).symm).trans_eq (by simp)
    exact congrFun (Matrix.eq_zero_of_mulVec_eq_zero hd (funext fun i => by
      simpa [Matrix.mulVec, dotProduct, sum_inner, real_inner_smul_left, mul_comm] using
        congrArg (inner ℝ · (v i)) hc))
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

/-! # Fact 1 excludes a world of recorders without a blank start

A *reversing* contact for the question of `a` leaves every start of the recorder alone if the cell is in
`a` and turns every start into its opposite if the cell is in `a'`. If such a contact passes the test
`h1` (the word of three contacts returns everything), then it hides everything that lies at right angles
to the question (`hides`), and no contact for this question gives a strong link (`no_strong`). -/
namespace OIBridge.Cells
namespace World
open Module Filter Topology
variable {W : World}

namespace Strong
variable {X : W.Exact}

/-- the opposite of a vector: total probability kept, direction reversed -/
noncomputable def rev (X : W.Exact) : W.V →ₗ[ℝ] W.V := (2 : ℝ) • (W.u _).smulRight X.c - LinearMap.id

theorem rev_apply (y : W.V) : rev X y = (2 * W.u _ y) • X.c - y := by simp [rev, smul_smul]

theorem rev_state {y : W.V} (hy : y ∈ W.K) : rev X y = X.opp y := by
  rw [rev_apply, W.Ω_unit hy, mul_one]

theorem rev_dir {v : W.V} (hv : W.u _ v = 0) : rev X v = -v := by rw [rev_apply, hv]; simp

/-- a direction on which every sharp question gives nothing is zero -/
theorem sep (X : W.Exact) {v : W.V} (hu : W.u _ v = 0) (h : ∀ y, W.Sharp y → W.val (X.e y) v = 0) :
    v = 0 := by
  by_contra hne
  obtain ⟨a, ha⟩ := X.exists_sharp
  obtain ⟨t, -, hs⟩ := Blank.ray X ha hne hu
  have h1 := X.yes hs
  rw [map_add, map_smul, h _ hs, Blank.half X hs] at h1; norm_num at h1

/-- a reading that tells two sharp states apart with certainty: they are opposite -/
theorem opposite {f : W.Read W.cell} {p q : W.V} (hp : W.Sharp p) (hq : W.Sharp q)
    (h1 : W.val f p = 1) (h0 : W.val f q = 0) : q = X.opp p := by
  have hp' := (X.opp_sharp hp).1
  have hc : W.val f X.c = 1 / 2 := by
    have a1 := W.val_nonneg f hp'
    have a2 := val_le_one f (X.opp_sharp hq).1
    simp only [map_sub, map_smul, smul_eq_mul, h1, h0] at a1 a2
    linarith
  exact Exact.zero_unique (X := X) (fun x hx => W.val_nonneg f hx) (by rw [hc]; norm_num) hq.1 hp' h0
    (by simp only [map_sub, map_smul, smul_eq_mul, h1, hc]; norm_num)

section
variable {g : W.P ≃ₗ[ℝ] W.P} (hg : ∀ x, g x ∈ W.Ω _ ↔ x ∈ W.Ω _) {a : W.V} (ha : W.Sharp a)
  (keeps : ∀ x ∈ W.Ω (W.comp W.cell W.cell), W.val (X.e a) (margL (g x)) = W.val (X.e a) (margL x))
  (ga : ∀ y, g (W.prod a y) = W.prod a y)
  (gb : ∀ y, g (W.prod (X.opp a) y) = W.prod (X.opp a) (rev X y))

include hg ha keeps ga gb

/-- A linear test that is never negative on results of the contact and gives nothing for the two sharp
states of the question gives nothing at all. -/
theorem null {y : W.V} (hy : y ∈ W.K) (e f : W.Read W.cell)
    (h1 : W.val (W.joint e f) (W.prod a y) = 0)
    (h2 : W.val (W.joint e f) (W.prod (X.opp a) (X.opp y)) = 0) {x : W.V} (hx : x ∈ W.K) :
    W.val (W.joint e f) (g (W.prod x y)) = 0 := by
  refine Exact.eq_zero_of_c (X := X) (φ := W.val (W.joint e f) ∘ₗ g.toLinearMap ∘ₗ
    (W.prod (s := W.cell) (t := W.cell)).flip y)
    (fun x hx => W.val_nonneg _ ((hg _).2 (W.prod_mem hx hy))) ?_ hx
  have e : X.c = (1/2 : ℝ) • a + (1/2 : ℝ) • X.opp a := by module
  simp only [LinearMap.comp_apply, LinearMap.flip_apply, LinearEquiv.coe_coe]
  rw [e, map_add, map_smul, map_smul, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply,
    map_add, map_smul, map_smul, ga, gb, rev_state hy, map_add, map_smul, map_smul, h1, h2]
  simp

omit hg ha keeps ga gb in
/-- If a law `F` sends every state to a part on which the reading `f` is certain, and `f` is certain only
in `p`, then `F` gives multiples of `p` only. -/
theorem line {f : W.Read W.cell} {p : W.V} (only : ∀ z ∈ W.K, W.val f z = 1 → z = p) {F : W.V →ₗ[ℝ] W.V}
    (hF : ∀ x ∈ W.K, ∃ q : ℝ, 0 ≤ q ∧ ∃ z ∈ W.K, F x = q • z)
    (h : ∀ x ∈ W.K, W.val f (F x) = W.u _ (F x)) (n : W.V) : F n = W.u _ (F n) • p := by
  have : F = (W.u _ ∘ₗ F).smulRight p := ext_states fun x hx => by
    obtain ⟨q, -, z, hz, e⟩ := hF x hx
    have h1 := h x hx
    change F x = W.u _ (F x) • p
    rw [e, map_smul, map_smul, W.Ω_unit hz, smul_eq_mul, smul_eq_mul] at h1
    rw [e, map_smul, W.Ω_unit hz, smul_eq_mul, mul_one]
    rcases mul_eq_mul_left_iff.1 h1 with h | h
    · rw [only z hz h]
    · simp [h]
  exact LinearMap.congr_fun this n

/-- What lies at right angles to the question leaves no trace on either side alone, and with the
recorder started in the centre none in any pair of readings. -/
theorem perp {n : W.V} (hn : W.u _ n = 0) (he : W.val (X.e a) n = 0) :
    (∀ y, margR (g (W.prod n y)) = 0) ∧ ∀ r, W.condR r (g (W.prod n X.c)) = 0 := by
  have cu : ∀ (e : W.Read W.cell) z, W.val (W.compl e) z = W.u _ z - W.val e z := fun e z => by
    rw [W.val_compl, LinearMap.sub_apply]
  have no : W.val (X.e a) (X.opp a) = 0 := X.no ha
  have ca : W.val (W.compl (X.e a)) a = 0 := by rw [cu, W.Ω_unit ha.1, X.yes ha, sub_self]
  have only' : ∀ {b}, W.Sharp b → ∀ z ∈ W.K, W.val (W.compl (X.e b)) z = 1 → z = X.opp b :=
    fun hb z hz h => X.no_only hb z hz (by rw [cu, W.Ω_unit hz] at h; linarith)
  -- `f` is certain in the start `y`, and certainly fails in its opposite: two joint readings never occur
  have never : ∀ {y}, y ∈ W.K → ∀ f, W.val f y = 1 → W.val f (X.opp y) = 0 → ∀ x ∈ W.K,
      W.val (X.e a) (W.condR (W.compl f) (g (W.prod x y))) = 0 ∧
      W.val (W.compl (X.e a)) (W.condR f (g (W.prod x y))) = 0 := fun {y} hy f f1 f0 x hx => by
    rw [← W.val_joint, ← W.val_joint]
    exact ⟨null hg ha keeps ga gb hy _ _ (by rw [W.val_joint, W.condR_prod, cu, W.Ω_unit hy, f1]; simp)
        (by rw [W.val_joint, W.condR_prod, map_smul, no, smul_zero]) hx,
      null hg ha keeps ga gb hy _ _ (by rw [W.val_joint, W.condR_prod, map_smul, ca, smul_zero])
        (by rw [W.val_joint, W.condR_prod, f0]; simp) hx⟩
  -- the statistics of the question and the total are kept, for all vectors in the first place
  have k1 : ∀ {y}, y ∈ W.K → W.val (X.e a) (margL (g (W.prod n y))) = 0 := fun {y} hy => by
    have : W.val (X.e a) ∘ₗ margL ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y =
        W.val (X.e a) := ext_states fun x hx =>
      (keeps _ (W.prod_mem hx hy)).trans (congrArg _ (margL_prod x hy))
    exact (LinearMap.congr_fun this n).trans he
  have k2 : ∀ {y}, y ∈ W.K → W.u _ (margL (g (W.prod n y))) = 0 := fun {y} hy => by
    have : W.u _ ∘ₗ margL ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y = W.u _ :=
      ext_states fun x hx => (W.Ω_unit (W.condR_one_mem ((hg _).2 (W.prod_mem hx hy)))).trans (W.Ω_unit hx).symm
    exact (LinearMap.congr_fun this n).trans hn
  have cut : ∀ {y}, y ∈ W.K → ∀ f, W.val f y = 1 → W.val f (X.opp y) = 0 →
      W.condR f (g (W.prod n y)) = 0 ∧ W.condR (W.compl f) (g (W.prod n y)) = 0 := fun {y} hy f f1 f0 => by
    have e1 := line (X.yes_only ha) (F := W.condR f ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y)
      (fun x hx => W.condR_mem f ((hg _).2 (W.prod_mem hx hy)))
      (fun x hx => (sub_eq_zero.1 ((cu _ _).symm.trans (never hy f f1 f0 x hx).2)).symm) n
    have e2 := line (only' ha)
      (F := W.condR (W.compl f) ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y)
      (fun x hx => W.condR_mem _ ((hg _).2 (W.prod_mem hx hy)))
      (fun x hx => (cu _ _).trans (sub_eq_self.2 (never hy f f1 f0 x hx).1)) n
    simp only [LinearMap.comp_apply, LinearMap.flip_apply, LinearEquiv.coe_coe] at e1 e2
    have s : margL (g (W.prod n y)) = W.condR f (g (W.prod n y)) + W.condR (W.compl f) (g (W.prod n y)) := by
      rw [W.condR_compl, add_sub_cancel]
    have h1 := k1 hy
    have h2 := k2 hy
    rw [s, map_add] at h1 h2
    rw [e1, e2, map_smul, map_smul, X.yes ha, no, smul_zero, add_zero, smul_eq_mul, mul_one] at h1
    rw [h1, zero_add] at h2
    exact ⟨by rw [e1, h1, zero_smul], by rw [e2, h2, zero_smul]⟩
  have at_y : ∀ {y}, W.Sharp y → W.condR (X.e y) (g (W.prod n y)) = 0 ∧ margL (g (W.prod n y)) = 0 := fun {y} hy => by
    obtain ⟨h1, h2⟩ := cut hy.1 _ (X.yes hy) (X.no hy)
    rw [W.condR_compl, h1, sub_zero] at h2; exact ⟨h1, h2⟩
  constructor
  · refine LinearMap.congr_fun (f := margR ∘ₗ g.toLinearMap ∘ₗ W.prod n) (g := 0) (Dim.ext_sharp X fun y hy => ?_)
    have e1 := line (X.yes_only hy)
      (F := W.condL (X.e a) ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y)
      (fun x hx => W.condL_mem _ ((hg _).2 (W.prod_mem hx hy.1)))
      (fun x hx => (sub_eq_zero.1 ((cu _ _).symm.trans ((W.val_joint' _ _ _).trans
        (never hy.1 _ (X.yes hy) (X.no hy) x hx).1))).symm) n
    have e2 := line (only' hy)
      (F := W.condL (W.compl (X.e a)) ∘ₗ g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y)
      (fun x hx => W.condL_mem _ ((hg _).2 (W.prod_mem hx hy.1)))
      (fun x hx => (cu _ _).trans (sub_eq_self.2 ((W.val_joint' _ _ _).trans
        (never hy.1 _ (X.yes hy) (X.no hy) x hx).2))) n
    simp only [LinearMap.comp_apply, LinearMap.flip_apply, LinearEquiv.coe_coe] at e1 e2
    have u : ∀ e, W.u _ (W.condL e (g (W.prod n y))) = 0 := fun e => by
      rw [← W.val_one, W.val_joint']; exact (congrArg _ (at_y hy).2).trans (map_zero _)
    rw [u, zero_smul] at e1 e2
    rw [W.condL_compl, e1, sub_zero] at e2; exact e2
  · -- every reading of the cell sees a direction of the recorder on which all sharp questions fail
    intro r
    have hc : ∀ y, W.Sharp y → W.condR (X.e y) (g (W.prod n X.c)) = 0 ∧ margL (g (W.prod n X.c)) = 0 := fun y hy => by
      have hy' := X.opp_sharp hy
      have h1 := (cut hy'.1 (W.compl (X.e y)) (by rw [cu, W.Ω_unit hy'.1, X.no hy, sub_zero])
        (by rw [X.opp_opp, cu, W.Ω_unit hy.1, X.yes hy, sub_self])).1
      rw [W.condR_compl, show W.condR (W.one _) _ = 0 from (at_y hy').2, zero_sub, neg_eq_zero] at h1
      have e : X.c = (1/2 : ℝ) • y + (1/2 : ℝ) • X.opp y := by module
      rw [e]
      simp only [map_add, map_smul, h1, (at_y hy).1, (at_y hy).2, (at_y hy').2, smul_zero, add_zero, and_self]
    obtain ⟨y, hy⟩ := X.exists_sharp
    have hz : ∀ e : W.Read W.cell, W.condL e (g (W.prod n X.c)) = 0 := fun e =>
      sep X (by rw [← W.val_one, W.val_joint']; exact (congrArg _ (hc y hy).2).trans (map_zero _))
        fun y hy => by rw [W.val_joint', (hc y hy).1, map_zero]
    have h9 : ∀ e : W.Read W.cell, W.val e (W.condR r (g (W.prod n X.c))) = 0 := fun e => by
      rw [← W.val_joint', hz e, map_zero]
    exact sep X (by rw [← W.val_one]; exact h9 _) fun y _ => h9 _

end

/-- **Everything at right angles to the question is hidden** by a reversing contact, undone, that
passes the test `h1`. `R` is the reversal of the first cell of the pair by another contact. -/
theorem hides {g R : W.P ≃ₗ[ℝ] W.P} (hg : ∀ x, g x ∈ W.Ω _ ↔ x ∈ W.Ω _) {a : W.V} (ha : W.Sharp a)
    (keeps : ∀ x ∈ W.Ω (W.comp W.cell W.cell), W.val (X.e a) (margL (g x)) = W.val (X.e a) (margL x))
    (ga : ∀ y, g (W.prod a y) = W.prod a y)
    (gb : ∀ y, g (W.prod (X.opp a) y) = W.prod (X.opp a) (rev X y))
    (hR : ∀ r z, W.condR r (R z) = rev X (W.condR r z))
    (h1 : ∀ x y, g (R.symm (g.symm (W.prod (rev X x) (rev X y)))) = W.prod x y)
    {n : W.V} (hn : W.u _ n = 0) (he : W.val (X.e a) n = 0) (y : W.V) (r : W.Read W.cell) :
    W.condR r (g.symm (W.prod n y)) = 0 := by
  have hgs : ∀ x, g.symm x ∈ W.Ω _ ↔ x ∈ W.Ω _ := fun x => by rw [← hg]; simp
  have rr : ∀ y, rev X (rev X y) = y := fun y => by
    simp only [rev_apply, map_sub, map_smul, X.u_c]; module
  have ks : ∀ x ∈ W.Ω (W.comp W.cell W.cell), W.val (X.e a) (margL (g.symm x)) = W.val (X.e a) (margL x) :=
    fun x hx => by have := keeps _ ((hgs x).2 hx); simpa using this.symm
  obtain ⟨p1, p2⟩ := perp (X := X) hgs ha ks (fun y => by rw [LinearEquiv.symm_apply_eq, ga])
    (fun y => by rw [LinearEquiv.symm_apply_eq, gb, rr]) hn he
  have dir : ∀ v, W.u _ v = 0 → W.condR r (g.symm (W.prod n v)) = 0 := fun v hv => by
    have k1 := h1 n v
    rw [rev_dir hn, rev_dir hv] at k1
    simp only [map_neg, LinearMap.neg_apply, neg_neg] at k1
    have k2 : g.symm (W.prod n v) = R (g.symm (W.prod n v)) := by
      rw [← LinearEquiv.symm_apply_eq]; apply g.injective; rw [k1, LinearEquiv.apply_symm_apply]
    have k3 := hR r (g.symm (W.prod n v))
    rw [← k2, rev_apply] at k3
    have k4 : W.u _ (W.condR r (g.symm (W.prod n v))) = 0 := by
      rw [← W.val_one, ← W.val_joint']
      exact (congrArg _ (p1 v)).trans (map_zero _)
    rw [k4, mul_zero, zero_smul, zero_sub] at k3
    have k5 : (2 : ℝ) • W.condR r (g.symm (W.prod n v)) = 0 := by rw [two_smul]; nth_rewrite 1 [k3]; simp
    exact (smul_eq_zero.1 k5).resolve_left two_ne_zero
  have e : y = W.u _ y • X.c + (y - W.u _ y • X.c) := by abel
  rw [e, map_add, map_smul, map_add, map_smul, map_add, map_smul, p2,
    dir _ (by rw [map_sub, map_smul, X.u_c]; simp)]
  simp

/-- **No strong link** then arises from any contact that records this question. -/
theorem no_strong {g R : W.P ≃ₗ[ℝ] W.P} (hU : W.Unlinked) (hg : ∀ x, g x ∈ W.Ω _ ↔ x ∈ W.Ω _) {a : W.V}
    (ha : W.Sharp a)
    (keeps : ∀ x ∈ W.Ω (W.comp W.cell W.cell), W.val (X.e a) (margL (g x)) = W.val (X.e a) (margL x))
    (ga : ∀ y, g (W.prod a y) = W.prod a y)
    (gb : ∀ y, g (W.prod (X.opp a) y) = W.prod (X.opp a) (rev X y))
    (hR : ∀ r z, W.condR r (R z) = rev X (W.condR r z))
    (h1 : ∀ x y, g (R.symm (g.symm (W.prod (rev X x) (rev X y)))) = W.prod x y)
    (G : Plain X a) {x : W.V} (hx : x ∈ W.K) :
    ∃ m ∈ convexHull ℝ {z : W.P | ∃ p ∈ W.K, ∃ q ∈ W.K, z = W.prod p q},
      ∀ e f : W.Read W.cell, W.val (W.joint e f) (G.g (W.prod x G.r)) = W.val (W.joint e f) m := by
  have hgs : ∀ x, g.symm x ∈ W.Ω _ ↔ x ∈ W.Ω _ := fun x => by rw [← hg]; simp
  have ha' := X.opp_sharp ha
  -- the two ends of the recorder are opposite sharp states
  have Gs : ∀ x, G.g.symm x ∈ W.Ω _ ↔ x ∈ W.Ω _ := fun x => by rw [← G.g_mem]; simp
  have ends : ∀ {h : W.P ≃ₗ[ℝ] W.P}, (∀ x, h x ∈ W.Ω _ ↔ x ∈ W.Ω _) →
      (∀ x ∈ W.Ω (W.comp W.cell W.cell), W.val (X.e a) (margL (h x)) = W.val (X.e a) (margL x)) →
      (∀ x ∈ W.Ω _, margL x = a → margL (h x) = a) ∧
        ∀ x ∈ W.Ω _, margL x = X.opp a → margL (h x) = X.opp a := fun hm hk =>
    ⟨fun x hx h => X.yes_only ha _ (W.condR_one_mem ((hm x).2 hx)) (by rw [hk x hx, h, X.yes ha]),
      fun x hx h => X.no_only ha _ (W.condR_one_mem ((hm x).2 hx)) (by rw [hk x hx, h]; exact X.no ha)⟩
  obtain ⟨ky, kn⟩ := ends G.g_mem G.keeps
  obtain ⟨ky', kn'⟩ := ends Gs fun x hx => by have := G.keeps _ ((Gs x).2 hx); simpa using this.symm
  -- symmetries of a cell made by the contact
  have sym : ∀ {b : W.V} (_ : W.Sharp b) (_ : ∀ x ∈ W.Ω _, margL x = b → margL (G.g x) = b)
      (_ : ∀ x ∈ W.Ω _, margL x = b → margL (G.g.symm x) = b), W.Sharp (U G.g b G.r) := by
    intro b hb k k'
    let T : W.V ≃ₗ[ℝ] W.V := LinearEquiv.ofLinearMap (U G.g b) (U G.g.symm b)
      (LinearMap.ext fun y => by simpa using U_symm_U (g := G.g.symm) Gs hU hb k' y)
      (LinearMap.ext fun y => by simpa using U_symm_U G.g_mem hU hb k y)
    refine Exact.sym_sharp (X := X) T (fun x => ⟨fun h => ?_, fun h => U_mem G.g_mem hb.1 h⟩) G.r_sharp
    have := U_mem (g := G.g.symm) Gs hb.1 h
    have h2 := U_symm_U G.g_mem hU hb k x
    change U G.g.symm b (U G.g b x) ∈ W.K at this
    rwa [h2] at this
  set p := U G.g a G.r with hp
  have ps : W.Sharp p := sym ha ky ky'
  have qs : W.Sharp (U G.g (X.opp a) G.r) := sym ha' kn kn'
  have hq : U G.g (X.opp a) G.r = X.opp p := opposite (f := G.f) ps qs G.rec_yes G.rec_no
  have g1 : G.g (W.prod a G.r) = W.prod a p := U_split G.g_mem hU ha ky G.r
  have g2 : G.g (W.prod (X.opp a) G.r) = W.prod (X.opp a) (X.opp p) := by
    rw [← hq]; exact U_split G.g_mem hU ha' kn G.r
  -- then the reversing contact brings the recorder back to `p`
  have hL : ∀ x, (G.g.trans g) x ∈ W.Ω _ ↔ x ∈ W.Ω _ := fun x => by
    simp only [LinearEquiv.trans_apply]; rw [hg, G.g_mem]
  have N := neutral (X := X) (g := G.g.trans g) hL hU ha G.r_sharp.1 ps
    (by simp only [LinearEquiv.trans_apply]; rw [g1, ga, margR_prod ha.1])
    (by simp only [LinearEquiv.trans_apply]
        rw [g2, gb, rev_state (X.opp_sharp ps).1, X.opp_opp, margR_prod ha'.1]) x
  simp only [LinearEquiv.trans_apply] at N
  have hm1 := (G.g_mem _).2 (W.prod_mem hx G.r_sharp.1)
  set b := margL (g (G.g (W.prod x G.r))) with hb
  have hbK : b ∈ W.K := W.condR_one_mem ((hg _).2 hm1)
  have heb : W.val (X.e a) b = W.val (X.e a) x := by
    rw [hb, keeps _ hm1, G.keeps _ (W.prod_mem hx G.r_sharp.1), margL_prod _ G.r_sharp.1]
  set t := W.val (X.e a) x with ht
  have t0 : 0 ≤ t := W.val_nonneg _ hx
  have t1 : t ≤ 1 := val_le_one _ hx
  let n := b - (t • a + (1 - t) • X.opp a)
  have hn : W.u _ n = 0 := by
    simp only [n, map_sub, map_add, map_smul]
    rw [W.Ω_unit hbK, W.Ω_unit ha.1, X.u_c]; simp; ring
  have hen : W.val (X.e a) n = 0 := by
    have := X.no ha
    simp only [n]
    rw [map_sub, map_add, map_smul, map_smul, heb, X.yes ha, this]; simp
  have key : G.g (W.prod x G.r) = (t • W.prod a p + (1 - t) • W.prod (X.opp a) (X.opp p)) +
      g.symm (W.prod n p) := by
    have e1 : G.g (W.prod x G.r) = g.symm (W.prod b p) := by rw [← N, LinearEquiv.symm_apply_apply]
    have e2 : b = (t • a + (1 - t) • X.opp a) + n := by simp only [n]; abel
    have e3 : g.symm (W.prod a p) = W.prod a p := by rw [LinearEquiv.symm_apply_eq, ga]
    have e4 : g.symm (W.prod (X.opp a) p) = W.prod (X.opp a) (X.opp p) := by
      rw [LinearEquiv.symm_apply_eq, gb, rev_state (X.opp_sharp ps).1, X.opp_opp]
    rw [e1, e2, map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, map_smul, map_smul,
      LinearMap.smul_apply, LinearMap.smul_apply, map_add, map_add, map_smul, map_smul, e3, e4]
  refine ⟨t • W.prod a p + (1 - t) • W.prod (X.opp a) (X.opp p), ?_, fun e f => ?_⟩
  · have hull : ∀ {p q}, p ∈ W.K → q ∈ W.K →
        W.prod p q ∈ convexHull ℝ {z : W.P | ∃ p ∈ W.K, ∃ q ∈ W.K, z = W.prod p q} :=
      fun hp hq => subset_convexHull ℝ _ ⟨_, hp, _, hq, rfl⟩
    exact convex_convexHull ℝ _ (hull ha.1 ps.1) (hull ha'.1 (X.opp_sharp ps).1) t0 (by linarith) (by ring)
  · rw [key, map_add, W.val_joint e f (g.symm _),
      hides hg ha keeps ga gb hR h1 hn hen p f, map_zero, add_zero]

end Strong
end World
end OIBridge.Cells
