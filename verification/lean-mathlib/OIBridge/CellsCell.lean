import OIBridge.CellsBasic
import OIBridge.CellsConvex

/-! # Steps 1 to 3: contacts on sharp cells, and half turns -/

namespace OIBridge.Cells
namespace World
variable {W : World}

theorem val_le_one {s} (r : W.Read s) {x} (hx : x ∈ W.Ω s) : W.val r x ≤ 1 := by
  have := W.val_nonneg (W.compl r) hx
  rw [W.val_compl, LinearMap.sub_apply, W.Ω_unit hx] at this
  linarith

/-- Two linear maps that agree on states are equal. -/
theorem ext_states {s} {F : Type*} [AddCommGroup F] [Module ℝ F] {f g : W.E s →ₗ[ℝ] F}
    (h : ∀ x ∈ W.Ω s, f x = g x) : f = g :=
  LinearMap.ext_on (W.Ω_span s) h

namespace Exact
variable (X : W.Exact)

/-- the opposite state -/
noncomputable abbrev opp (a : W.V) : W.V := (2 : ℝ) • X.c - a

theorem opp_opp (a : W.V) : X.opp (X.opp a) = a := by simp [opp]

include X in
theorem exists_ne : ∃ x ∈ W.K, ∃ y ∈ W.K, x ≠ y := by
  by_contra h
  push Not at h
  obtain ⟨x, hx⟩ := W.Ω_nonempty W.cell
  exact X.not_segment x x (by
    rw [segment_same]; ext y; exact ⟨fun hy => h y hy x hx, fun hy => by rw [hy]; exact hx⟩)

include X in
theorem exists_sharp : ∃ a, W.Sharp a := by
  obtain ⟨x, hx, y, hy, hne⟩ := X.exists_ne
  obtain ⟨b, hb, hb', -⟩ := exists_frontier_ray (W.Ω_compact _) hy hx hne
  exact ⟨b, hb, hb'⟩

variable {X}

theorem c_mem : X.c ∈ W.K := by
  obtain ⟨a, ha⟩ := X.exists_sharp
  have := W.Ω_convex W.cell ha.1 (X.opp_sharp ha).1 (a := 1/2) (b := 1/2)
    (by norm_num) (by norm_num) (by norm_num)
  convert this using 1; module

theorem val_c {a} (ha : W.Sharp a) : W.val (X.e a) X.c = 1 / 2 := by
  have h1 := X.yes ha
  have h2 := X.no ha
  simp only [map_sub, map_smul, smul_eq_mul, h1] at h2
  linarith

theorem opp_mem {x} (hx : x ∈ W.K) : X.opp x ∈ W.K := by
  by_cases h : x = X.c
  · subst h; convert c_mem (X := X) using 1; module
  obtain ⟨b, hb, hb', t, ht, ht1, hxt⟩ := exists_frontier_ray (W.Ω_compact _) (c_mem (X := X)) hx h
  have := W.Ω_convex W.cell (c_mem (X := X)) (X.opp_sharp ⟨hb, hb'⟩).1 (a := 1 - t) (b := t)
    (by linarith) ht.le (by ring)
  convert this using 1; rw [hxt]; module

/-- A linear functional that is at most `1` on the body and is `1` at the centre is `1`. -/
theorem eq_one_of_c {φ : W.V →ₗ[ℝ] ℝ} (h : ∀ x ∈ W.K, φ x ≤ 1) (hc : φ X.c = 1) {x} (hx : x ∈ W.K) :
    φ x = 1 := by
  have h1 := h x hx
  have h2 := h _ (opp_mem (X := X) hx)
  simp only [opp, map_sub, map_smul, smul_eq_mul, hc] at h2
  linarith

theorem eq_zero_of_c {φ : W.V →ₗ[ℝ] ℝ} (h : ∀ x ∈ W.K, 0 ≤ φ x) (hc : φ X.c = 0) {x} (hx : x ∈ W.K) :
    φ x = 0 := by
  have h1 := h x hx
  have h2 := h _ (opp_mem (X := X) hx)
  simp only [opp, map_sub, map_smul, smul_eq_mul, hc] at h2
  linarith

/-- A state in which some reading says "no" with certainty, although it does not always, is sharp. -/
theorem sharp_of_zero {φ : W.V →ₗ[ℝ] ℝ} (h : ∀ x ∈ W.K, 0 ≤ φ x) (hc : 0 < φ X.c) {x} (hx : x ∈ W.K)
    (h0 : φ x = 0) : W.Sharp x := by
  refine ⟨hx, mem_frontier_of_stop hx (c_mem (X := X)) fun ε hε hin => ?_⟩
  have := h _ hin
  simp only [map_add, map_smul, map_sub, smul_eq_mul, h0] at this
  nlinarith [mul_pos hε hc]

include X in
/-- The body has no segment in its boundary. -/
theorem zero_unique {φ : W.V →ₗ[ℝ] ℝ} (h : ∀ x ∈ W.K, 0 ≤ φ x) (hc : 0 < φ X.c) {x y} (hx : x ∈ W.K)
    (hy : y ∈ W.K) (hx0 : φ x = 0) (hy0 : φ y = 0) : x = y := by
  obtain ⟨m, hm⟩ : ∃ m : W.V, m = (1/2 : ℝ) • x + (1/2 : ℝ) • y := ⟨_, rfl⟩
  have hmK : m ∈ W.K := hm ▸ W.Ω_convex W.cell hx hy (by norm_num) (by norm_num) (by norm_num)
  have hms : W.Sharp m := sharp_of_zero (X := X) h hc hmK (by rw [hm]; simp [hx0, hy0])
  have h1 := X.yes hms
  have hx1 := val_le_one (X.e m) hx
  have hy1 := val_le_one (X.e m) hy
  have h2 : W.val (X.e m) m = (1/2) * W.val (X.e m) x + (1/2) * W.val (X.e m) y := by
    have := congrArg (W.val (X.e m)) hm
    simpa using this
  rw [X.yes_only hms x hx (by linarith), ← X.yes_only hms y hy (by linarith)]

/-- A symmetry of the body fixes the centre. -/
theorem sym_c (T : W.V ≃ₗ[ℝ] W.V) (hT : ∀ x, T x ∈ W.K ↔ x ∈ W.K) : T X.c = X.c := by
  refine centre_unique (W.Ω_compact W.cell).isBounded (c_mem (X := X)) (fun x hx => opp_mem hx) ?_
  intro x hx
  have h1 : T.symm x ∈ W.K := by rw [← hT]; simpa using hx
  have h2 := (hT _).2 (opp_mem (X := X) h1)
  simpa [opp] using h2

theorem sym_opp (T : W.V ≃ₗ[ℝ] W.V) (hT : ∀ x, T x ∈ W.K ↔ x ∈ W.K) (x : W.V) :
    T (X.opp x) = X.opp (T x) := by
  simp [opp, sym_c (X := X) T hT]

include X in
theorem sym_sharp (T : W.V ≃ₗ[ℝ] W.V) (hT : ∀ x, T x ∈ W.K ↔ x ∈ W.K) {a} (ha : W.Sharp a) :
    W.Sharp (T a) := by
  have hs : ∀ x, T.symm x ∈ W.K ↔ x ∈ W.K := fun x => by rw [← hT]; simp
  have hne : 0 < (W.val (W.compl (X.e a)) ∘ₗ T.symm.toLinearMap) X.c := by
    have := sym_c (X := X) T.symm hs
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, this, W.val_compl, LinearMap.sub_apply,
      val_c ha, W.Ω_unit (c_mem (X := X))]
    norm_num
  refine sharp_of_zero (X := X) (φ := W.val (W.compl (X.e a)) ∘ₗ T.symm.toLinearMap) ?_ hne
    ((hT a).2 ha.1) ?_
  · intro x hx; exact W.val_nonneg _ ((hs x).2 hx)
  · simp [W.val_compl, X.yes ha, W.Ω_unit ha.1]

end Exact

/-! ### A law of the pair on a sharp cell -/

section Pair
variable {X : W.Exact} (g : W.P ≃ₗ[ℝ] W.P) (hg : ∀ x, g x ∈ W.Ω _ ↔ x ∈ W.Ω _)

/-- first cell and second cell of a pair by themselves -/
abbrev margL {s t} : W.E (W.comp s t) →ₗ[ℝ] W.E s := W.condR (W.one _)
abbrev margR {s t} : W.E (W.comp s t) →ₗ[ℝ] W.E t := W.condL (W.one _)

theorem margL_prod {s t} (x : W.E s) {y : W.E t} (hy : y ∈ W.Ω t) : margL (W.prod x y) = x := by
  rw [margL, W.condR_prod, W.val_one, W.Ω_unit hy, one_smul]

theorem margR_prod {s t} {x : W.E s} (hx : x ∈ W.Ω s) (y : W.E t) : margR (W.prod x y) = y := by
  rw [margR, W.condL_prod, W.val_one, W.Ω_unit hx, one_smul]

/-- what the law does to the partner when the cell is in `b` -/
noncomputable def U (b : W.V) : W.V →ₗ[ℝ] W.V := margR ∘ₗ g.toLinearMap ∘ₗ W.prod b

variable {g} in
include hg in
theorem U_split (hU : W.Unlinked) {b : W.V} (hb : W.Sharp b)
    (hk : ∀ x ∈ W.Ω _, margL x = b → margL (g x) = b) (y : W.V) :
    g (W.prod b y) = W.prod b (U g b y) := by
  have : g.toLinearMap ∘ₗ W.prod b = W.prod b ∘ₗ U g b := by
    refine ext_states fun y hy => ?_
    have h1 : g (W.prod b y) ∈ W.Ω _ := (hg _).2 (W.prod_mem hb.1 hy)
    obtain ⟨ρ, hρ, h2⟩ := hU.left h1 hb (hk _ (W.prod_mem hb.1 hy) (margL_prod _ hy))
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, U]
    rw [h2, margR_prod hb.1]
  exact LinearMap.congr_fun this y

variable {g} in
include hg in
theorem U_mem {b y : W.V} (hb : b ∈ W.K) (hy : y ∈ W.K) : U g b y ∈ W.K :=
  W.condL_one_mem ((hg _).2 (W.prod_mem hb hy))

variable {g} in
include hg in
theorem U_symm_U (hU : W.Unlinked) {b : W.V} (hb : W.Sharp b)
    (hk : ∀ x ∈ W.Ω _, margL x = b → margL (g x) = b) (y : W.V) : U g.symm b (U g b y) = y := by
  have := U_split hg hU hb hk y
  simp only [U, LinearMap.comp_apply, LinearEquiv.coe_coe] at this ⊢
  rw [← this, LinearEquiv.symm_apply_apply, margR_prod hb.1]

end Pair

namespace Record
variable {X : W.Exact} {a : W.V} (G : Record X a)

theorem symm_mem (x) : G.g.symm x ∈ W.Ω _ ↔ x ∈ W.Ω _ := by rw [← G.g_mem]; simp

theorem keeps_symm {x} (hx : x ∈ W.Ω (W.comp W.cell W.cell)) :
    W.val (X.e a) (margL (G.g.symm x)) = W.val (X.e a) (margL x) := by
  have := G.keeps _ ((G.symm_mem x).2 hx)
  simpa using this.symm

variable (ha : W.Sharp a)
include ha

theorem keep_yes (x) (hx : x ∈ W.Ω _) (h : margL x = a) : margL (G.g x) = a :=
  X.yes_only ha _ (W.condR_one_mem ((G.g_mem x).2 hx)) (by
    rw [G.keeps x hx]; exact (congrArg _ h).trans (X.yes ha))

theorem keep_no (x) (hx : x ∈ W.Ω _) (h : margL x = X.opp a) : margL (G.g x) = X.opp a :=
  X.no_only ha _ (W.condR_one_mem ((G.g_mem x).2 hx)) (by
    rw [G.keeps x hx]; exact (congrArg _ h).trans (X.no ha))

theorem keep_yes' (x) (hx : x ∈ W.Ω _) (h : margL x = a) : margL (G.g.symm x) = a :=
  X.yes_only ha _ (W.condR_one_mem ((G.symm_mem x).2 hx)) (by
    rw [G.keeps_symm hx, h, X.yes ha])

theorem keep_no' (x) (hx : x ∈ W.Ω _) (h : margL x = X.opp a) : margL (G.g.symm x) = X.opp a :=
  X.no_only ha _ (W.condR_one_mem ((G.symm_mem x).2 hx)) (by
    rw [G.keeps_symm hx, h]; exact X.no ha)

/-- Step 1: `U` for the sharp state `a`, as a symmetry of the body. -/
noncomputable def Ua (hU : W.Unlinked) : W.V ≃ₗ[ℝ] W.V :=
  LinearEquiv.ofLinearMap (U G.g a) (U G.g.symm a)
    (LinearMap.ext fun y => by
      simpa using U_symm_U (g := G.g.symm) G.symm_mem hU ha (G.keep_yes' ha) y)
    (LinearMap.ext fun y => by simpa using U_symm_U G.g_mem hU ha (G.keep_yes ha) y)

/-- Step 1: `U′` for the opposite state. -/
noncomputable def Ub (hU : W.Unlinked) : W.V ≃ₗ[ℝ] W.V :=
  LinearEquiv.ofLinearMap (U G.g (X.opp a)) (U G.g.symm (X.opp a))
    (LinearMap.ext fun y => by
      simpa using U_symm_U (g := G.g.symm) G.symm_mem hU (X.opp_sharp ha) (G.keep_no' ha) y)
    (LinearMap.ext fun y => by simpa using U_symm_U G.g_mem hU (X.opp_sharp ha) (G.keep_no ha) y)

theorem Ua_mem (hU : W.Unlinked) (x) : G.Ua ha hU x ∈ W.K ↔ x ∈ W.K :=
  ⟨fun h => by
    have := U_mem (g := G.g.symm) G.symm_mem ha.1 h
    have h2 := U_symm_U G.g_mem hU ha (G.keep_yes ha) x
    change U G.g.symm a (U G.g a x) ∈ W.K at this
    rwa [h2] at this, fun h => U_mem G.g_mem ha.1 h⟩

theorem Ub_mem (hU : W.Unlinked) (x) : G.Ub ha hU x ∈ W.K ↔ x ∈ W.K :=
  ⟨fun h => by
    have := U_mem (g := G.g.symm) G.symm_mem (X.opp_sharp ha).1 h
    have h2 := U_symm_U G.g_mem hU (X.opp_sharp ha) (G.keep_no ha) x
    change U G.g.symm (X.opp a) (U G.g (X.opp a) x) ∈ W.K at this
    rwa [h2] at this, fun h => U_mem G.g_mem (X.opp_sharp ha).1 h⟩

theorem g_a (hU : W.Unlinked) (y : W.V) : G.g (W.prod a y) = W.prod a (G.Ua ha hU y) :=
  U_split G.g_mem hU ha (G.keep_yes ha) y

theorem g_b (hU : W.Unlinked) (y : W.V) :
    G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (G.Ub ha hU y) :=
  U_split G.g_mem hU (X.opp_sharp ha) (G.keep_no ha) y

end Record
end World
end OIBridge.Cells
