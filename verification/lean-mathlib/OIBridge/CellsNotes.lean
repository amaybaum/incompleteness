import OIBridge.CellsThree
import OIBridge.CellsBlank
import OIBridge.CellsFlat

/-! # Notes on single cells that find everything: principles 3, 4, 6 and the blank start follow -/
namespace OIBridge.Cells
namespace World
open Module
variable {W : World}

/-- **Notes find everything.** Joint readings of single cells on two parts fix the state of both.
The condition is asked for all systems of the frame. It is meant for a world in which every system
is made of cells: a system without cells has only the trivial reading here, so it would be forced to
have a single state. -/
def Notes (W : World) : Prop := ∀ s t (x y : W.E (W.comp s t)),
  (∀ (e : W.Read s) (r : W.Read t), W.Local e → W.Local r →
    W.val (W.joint e r) x = W.val (W.joint e r) y) → x = y

/-- A record that can be undone, WITHOUT the blank start (requirements a, b, c, e, f). -/
structure Plain (X : W.Exact) (a : W.V) extends W.Contact where
  keeps : ∀ x ∈ W.Ω (W.comp W.cell W.cell),
    W.val (X.e a) (W.condR (W.one _) (g x)) = W.val (X.e a) (W.condR (W.one _) x)
  r : W.V
  r_sharp : W.Sharp r
  f : W.Read W.cell
  rec_yes : W.val f (W.condL (W.one _) (g (W.prod a r))) = 1
  rec_no : W.val f (W.condL (W.one _) (g (W.prod ((2 : ℝ) • X.c - a) r))) = 0

theorem Notes.unlinked (N : W.Notes) (X : W.Exact) : W.Unlinked :=
  Flat.unlinked_of_exact X (fun _ x y h => N _ _ x y fun e r _ _ => h e r)
    (fun _ x y h => N _ _ x y fun e r _ _ => h e r)

/-- the blank start is a conclusion -/
noncomputable def Plain.record (N : W.Notes) {X : W.Exact} {a : W.V} (ha : W.Sharp a)
    (G : Plain X a) : Record X a :=
  have h := Blank.blank_of_local (g := G.g) X (N.unlinked X) ha G.g_mem G.keeps G.r_sharp G.f G.rec_yes
    G.rec_no fun p _ q _ h => N _ _ p q fun e f _ _ => by rw [W.val_joint, W.val_joint, h e f]
  { G with w := h.choose, w_sharp := h.choose_spec.1, none := h.choose_spec.2 }

structure Full (W : World) where
  X : W.Exact
  G : ∀ {a}, W.Sharp a → Record X a
  unlinked : W.Unlinked
  seen : W.Notes

namespace N3
section Pair
variable (Q : W.Full)

include Q in
/-- A cell and `R` together are fixed by what each result on `R` leaves for the cell. -/
theorem joint_ext {n : ℕ} {x y : W.E (W.comp W.cell (W.chain n))}
    (h : ∀ r, W.Local r → W.condR r x = W.condR r y) : x = y := by
  exact Q.seen _ _ x y fun e r _ hr => by rw [W.val_joint, W.val_joint, h r hr]

include Q in
theorem pair_ext {x y : W.P} (h : ∀ r, W.condR r x = W.condR r y) : x = y :=
  joint_ext Q (n := 0) fun r _ => h r

/-- the half turn of the first of `n + 2` cells, as an invertible law -/
noncomputable def turnL {a : W.V} (ha : W.Sharp a) (n : ℕ) :
    W.E (W.comp W.cell (W.chain n)) ≃ₗ[ℝ] W.E (W.comp W.cell (W.chain n)) :=
  LinearEquiv.ofInvolutive ((Q.G ha).turnR (W.chain n)) fun x => joint_ext Q fun r hr => by
    rw [(Q.G ha).turnR_cond _ hr, (Q.G ha).turnR_cond _ hr, (Q.G ha).turn_turn ha Q.unlinked]

theorem turnL_mem {a : W.V} (ha : W.Sharp a) (n : ℕ) (x) : turnL Q ha n x ∈ W.Ω _ ↔ x ∈ W.Ω _ := by
  have h1 : ∀ x ∈ W.Ω _, turnL Q ha n x ∈ W.Ω _ := fun x hx =>
    (Q.G ha).turnR_mem ha Q.unlinked hx
  refine ⟨fun h => ?_, h1 x⟩
  have := h1 _ h
  have e : turnL Q ha n (turnL Q ha n x) = x := LinearEquiv.symm_apply_apply (turnL Q ha n) x
  rwa [e] at this

theorem turnL_cond {a : W.V} (ha : W.Sharp a) (n : ℕ) (x) {r} (hr : W.Local r) :
    W.condR r (turnL Q ha n x) = (Q.G ha).turn (W.condR r x) := (Q.G ha).turnR_cond _ hr

/-- the half turn of the first cell of a pair -/
noncomputable def turnP {a : W.V} (ha : W.Sharp a) : W.P ≃ₗ[ℝ] W.P := turnL Q ha 0

theorem turnP_mem {a : W.V} (ha : W.Sharp a) (x) : turnP Q ha x ∈ W.Ω _ ↔ x ∈ W.Ω _ :=
  turnL_mem Q ha 0 x

theorem turnP_cond {a : W.V} (ha : W.Sharp a) (r : W.Read W.cell) (x) :
    W.condR r (turnP Q ha x) = (Q.G ha).turn (W.condR r x) := turnL_cond Q ha 0 x (.cell r)

theorem turnP_prod {a : W.V} (ha : W.Sharp a) (x y : W.V) :
    turnP Q ha (W.prod x y) = W.prod ((Q.G ha).turn x) y :=
  pair_ext Q fun r => by rw [turnP_cond, W.condR_prod, W.condR_prod, map_smul]

/-- A law that leaves `b ⊗ (centre)` alone leaves the sharp cell `b` alone. -/
theorem keeps_of_center {X : W.Exact} (hU : W.Unlinked) {L : W.P ≃ₗ[ℝ] W.P}
    (hL : ∀ x, L x ∈ W.Ω _ ↔ x ∈ W.Ω _) {b : W.V} (hb : W.Sharp b)
    (h : L (W.prod b X.c) = W.prod b X.c) (x) (hx : x ∈ W.Ω _) (hm : margL x = b) :
    margL (L x) = b := by
  obtain ⟨y, hy, rfl⟩ := hU.left hx hb hm
  refine X.yes_only hb _ (W.condR_one_mem ((hL _).2 hx)) ?_
  refine Exact.eq_one_of_c (X := X) (φ := W.val (X.e b) ∘ₗ margL ∘ₗ L.toLinearMap ∘ₗ W.prod b)
    (fun y hy => val_le_one _ (W.condR_one_mem ((hL _).2 (W.prod_mem hb.1 hy)))) ?_ hy
  change W.val (X.e b) (margL (L (W.prod b X.c))) = 1
  rw [h, margL_prod _ (Exact.c_mem (X := X)), X.yes hb]

/-- **A law that turns the cell only when the partner is in the opposite state.** For every sharp
state `b` there is one that turns by the half turns about `a` and `b`, twice each. -/
theorem exists_controlled {n : ℕ} (C : Coord Q.X n) {a : W.V} (ha : W.Sharp a) {b : W.V}
    (hb : W.Sharp b) : ∃ L : W.P ≃ₗ[ℝ] W.P, (∀ x, L x ∈ W.Ω _ ↔ x ∈ W.Ω _) ∧
      (∀ x, L (W.prod x (Q.G ha).w) = W.prod x (Q.G ha).w) ∧
      (∀ x, L (W.prod x (Q.X.opp (Q.G ha).w)) =
        W.prod ((Q.G hb).turn ((Q.G ha).turn ((Q.G hb).turn ((Q.G ha).turn x))))
          (Q.X.opp (Q.G ha).w)) ∧
      ∀ H : Subgroup (W.P ≃ₗ[ℝ] W.P), (∀ G : W.Contact, G.g ∈ H) →
        (∀ {a : W.V} (ha : W.Sharp a), turnP Q ha ∈ H) → L ∈ H := by
  have hU := Q.unlinked
  set G := Q.G ha with hG
  let T := G.Bsym ha hU
  have hT : ∀ x, T x ∈ W.K ↔ x ∈ W.K := G.Bsym_mem ha hU
  have hb' : W.Sharp (T b) := OIBridge.Cells.World.Exact.sym_sharp (X := Q.X) T hT hb
  have i1 : ∀ x, T ((Q.G hb).turn x) = (Q.G hb').turn (T x) :=
    C.sym_turn hU T hT hb hb' _ _ rfl
  have i2 : ∀ x, T (G.turn x) = G.turn (T x) :=
    C.sym_turn hU T hT ha ha _ _ (G.Bsym_a ha hU)
  have g1 : ∀ x, G.g (W.prod x G.w) = W.prod (T x) G.z := G.g_w ha hU
  have g2 : ∀ x, G.g (W.prod x (Q.X.opp G.w)) = W.prod (G.turn (T x)) (Q.X.opp G.z) := fun x => by
    rw [G.g_w' ha hU, G.fwd_opp ha hU]; rfl
  have tt : ∀ {a} (ha : W.Sharp a) x, (Q.G ha).turn ((Q.G ha).turn x) = x := fun ha x =>
    (Q.G ha).turn_turn ha hU x
  refine ⟨((G.g.trans (turnP Q hb')).trans G.g.symm).trans (turnP Q hb), ?_, ?_, ?_, ?_⟩
  · intro x
    simp only [LinearEquiv.trans_apply]
    rw [turnP_mem, G.symm_mem, turnP_mem, G.g_mem]
  · intro x
    simp only [LinearEquiv.trans_apply]
    rw [g1, turnP_prod, ← i1, ← g1, LinearEquiv.symm_apply_apply, turnP_prod, tt]
  · intro x
    simp only [LinearEquiv.trans_apply]
    rw [g2, turnP_prod, ← i2, ← i1]
    have : ∀ y, W.prod (T y) (Q.X.opp G.z) = G.g (W.prod (G.turn y) (Q.X.opp G.w)) := fun y => by
      rw [g2, ← i2, G.turn_turn ha hU]
    rw [this, LinearEquiv.symm_apply_apply, turnP_prod]
  · intro H h1 h2
    exact H.mul_mem (h2 hb) (H.mul_mem (H.inv_mem (h1 _)) (H.mul_mem (h2 hb') (h1 G.toContact)))

include Q in
/-- **At most three numbers.** -/
theorem dim_le_three {n : ℕ} (C : Coord Q.X n) : n ≤ 3 := by
  by_contra hn
  have h4 : 4 ≤ n := by omega
  have hU := Q.unlinked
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
  obtain ⟨L, hL, L1, L2, -⟩ := exists_controlled Q C ha hb
  set w := (Q.G ha).w
  have hw : W.Sharp w := (Q.G ha).w_sharp
  let R : W.V → W.V := fun x =>
    (Q.G hb).turn ((Q.G ha).turn ((Q.G hb).turn ((Q.G ha).turn x)))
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
  have hc : Q.X.c = (1/2 : ℝ) • w + (1/2 : ℝ) • Q.X.opp w := by module
  have hcK := Exact.c_mem (X := Q.X)
  have Lc : ∀ x, L (W.prod x Q.X.c) =
      (1/2 : ℝ) • W.prod x w + (1/2 : ℝ) • W.prod (R x) (Q.X.opp w) := fun x => by
    conv_lhs => rw [hc]
    rw [map_add, map_smul, map_smul, map_add, map_smul, map_smul, L1, L2]
  let v : ℝ → Fin 4 → W.V := fun t j => C.pt 1 (t • e j)
  have hv : ∀ t j, (t = 1 ∨ t = -1) → W.Sharp (v t j) := fun t j ht =>
    C.sharp_pt (by rcases ht with rfl | rfl <;> simp [hen])
  have Lv : ∀ t j, j = 2 ∨ j = 3 → L (W.prod (v t j) Q.X.c) = W.prod (v t j) Q.X.c := by
    intro t j hj
    rw [Lc, R2 t j hj]
    conv_rhs => rw [hc]
    rw [map_add, map_smul, map_smul]
  have k1 : ∀ t j (ht : t = 1 ∨ t = -1), j = 2 ∨ j = 3 → ∀ x ∈ W.Ω _, margL x = v t j →
      margL (L x) = v t j := fun t j ht hj =>
    keeps_of_center (X := Q.X) hU hL (hv t j ht) (Lv t j hj)
  have hLs : ∀ x, L.symm x ∈ W.Ω _ ↔ x ∈ W.Ω _ := fun x => by rw [← hL]; simp
  have k2 : ∀ t j (ht : t = 1 ∨ t = -1), j = 2 ∨ j = 3 → ∀ x ∈ W.Ω _, margL x = v t j →
      margL (L.symm x) = v t j := fun t j ht hj =>
    keeps_of_center (X := Q.X) hU hLs (hv t j ht)
      (by rw [LinearEquiv.symm_apply_eq]; exact (Lv t j hj).symm)
  have spl : ∀ t j (ht : t = 1 ∨ t = -1), j = 2 ∨ j = 3 → ∀ y,
      L (W.prod (v t j) y) = W.prod (v t j) (U L (v t j) y) := fun t j ht hj y =>
    U_split hL hU (hv t j ht) (k1 t j ht hj) y
  have cv : ∀ j, Q.X.c = (1/2 : ℝ) • v 1 j + (1/2 : ℝ) • v (-1) j := fun j =>
    C.ext (by simp [v, Q.X.u_c]; norm_num) (by simp [v])
  -- hence the centre stays a product
  let S := U L (v 1 2)
  have ctr : ∀ y, L (W.prod Q.X.c y) = W.prod Q.X.c (S y) := by
    intro y
    have e1 : ∀ j, j = 2 ∨ j = 3 → L (W.prod Q.X.c y) =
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
    have rd : ∀ t j, W.val (Q.X.e (C.pt 1 (e 2))) (v t j) = (1 + if j = 2 then t else 0) / 2 :=
      fun t j => by
        rw [C.val_e (Q.G q2) q2 hU]
        simp [v, real_inner_smul_left, he]
    have h5 := h2.symm.trans h3
    have h6 := congrArg (W.condL (Q.X.e (C.pt 1 (e 2)))) h5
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
      refine Q.X.yes_only hq _ (W.condL_one_mem ((hL _).2 (W.prod_mem hx hy))) ?_
      refine Exact.eq_one_of_c (X := Q.X) (φ := W.val (Q.X.e q) ∘ₗ margR ∘ₗ L.toLinearMap ∘ₗ
        (W.prod (s := W.cell) (t := W.cell)).flip y) (fun x hx => val_le_one _
          (W.condL_one_mem ((hL _).2 (W.prod_mem hx hy)))) ?_ hx
      change W.val (Q.X.e q) (margR (L (W.prod Q.X.c y))) = 1
      rw [ctr, margR_prod hcK, hSy, Q.X.yes hq]
    obtain ⟨σ, -, h2⟩ := hU.right ((hL _).2 (W.prod_mem hx hy)) hq h1
    exact ⟨σ, h2⟩
  have Sc : S Q.X.c = Q.X.c := by
    have h1 := ctr Q.X.c
    have h2 := congrArg margR h1
    rw [margR_prod hcK, Lc] at h2
    rw [← h2, map_add, map_smul, map_smul, margR_prod hcK,
      margR_prod (C.mem_K.2 ⟨by rw [uR, Q.X.u_c], by
        rw [vR]; simp⟩)]
    exact hc.symm
  have hSy' : S (Q.X.opp y) = Q.X.opp (C.pt 1 p) := by
    rw [map_sub, map_smul, Sc, hSy]
  have hx0 := (C.sharp_pt (hen 0)).1
  obtain ⟨ζ, h1⟩ := out y hy _ hs1 hSy _ hx0
  obtain ⟨ζ', h2⟩ := out _ (Exact.opp_mem (X := Q.X) hy) _ (Q.X.opp_sharp hs1) hSy' _ hx0
  have h3 : L (W.prod (C.pt 1 (e 0)) Q.X.c) =
      (1/2 : ℝ) • W.prod ζ (C.pt 1 p) + (1/2 : ℝ) • W.prod ζ' (Q.X.opp (C.pt 1 p)) := by
    have : Q.X.c = (1/2 : ℝ) • y + (1/2 : ℝ) • Q.X.opp y := by module
    nth_rewrite 1 [this]
    rw [map_add, map_smul, map_smul, map_add, map_smul, map_smul, h1, h2]
  rw [Lc] at h3
  -- compare the parts along `w`
  have rw1 : ∀ x, W.val (Q.X.e w) x = (W.u _ x + inner ℝ (C.vec x) (C.vec w)) / 2 :=
    C.val_e (Q.G hw) hw hU
  have h4 := congrArg (fun t => (2 : ℝ) • W.condR (Q.X.e w) t - W.condR (W.one _) t) h3
  simp only [map_add, map_smul, W.condR_prod, W.val_one, rw1, C.opp_pt, C.u_pt, C.vec_pt, hpw,
    inner_neg_left] at h4
  have hww : inner ℝ (C.vec w) (C.vec w) = (1 : ℝ) := by
    rw [real_inner_self_eq_norm_sq, C.norm_sharp hw]; norm_num
  have uw := W.Ω_unit hw.1
  have uw' := W.Ω_unit (Q.X.opp_sharp hw).1
  rw [uw', C.vec_opp, inner_neg_left, hww, uw] at h4
  have h5 := congrArg C.vec h4
  simp only [map_add, map_sub, map_smul, C.vec_pt, R0] at h5
  have h6 := congrArg (fun t => inner ℝ t (e 0)) h5
  simp only [inner_add_left, inner_sub_left, real_inner_smul_left, inner_neg_left, he] at h6
  norm_num at h6
  linarith


end Pair
end N3
end World
end OIBridge.Cells
