import TheoremG

/-!
# Theorem G (L4): posterior line form, one-leaf corners, bridges and the original setting

Extends `TheoremG` with
* `posterior_line`: the image of `(Z, X)` on a cell is the plane or a line `ζ Z + ξ X = k` whose
  combination lies in `W ⊔ span D`;
* `pFix_leaf`, `nonadaptive_corners`, `optimal_gain_eq`;
* the transported form `trans ω` on functionals, the H1-bridge (`h1_bridge`, `trans_alt`,
  `reciprocal_of_symplectic`) and `prior_uniform`;
* `theorem_G_original`, stated on `V = V_S × V_E` with `ω = ω_S + ω_E`.
-/

namespace TheoremG

open Finset Module Proto

set_option autoImplicit false
set_option linter.unusedSectionVars false

variable {K : Type} [Field K] [Fintype K] [DecidableEq K]
variable {V : Type} [AddCommGroup V] [Module K V] [Fintype V] [DecidableEq V]

section Abstract

variable (β : Dual K V →ₗ[K] Dual K V →ₗ[K] K)

/-- The posterior of `(Z, X)` in a cell is uniform (`posterior_form`) on the plane or on a line
`ζ Z + ξ X = k`, and in the line case `ζ Z + ξ X ∈ W ⊔ span D` with `W` the leaf span of `x`. -/
theorem posterior_line (Z X : Dual K V) (hZX : β Z X ≠ 0) (D : Finset (Dual K V))
    (c : Dual K V → K) (hDD : ∀ d ∈ D, ∀ d' ∈ D, β d d' = 0)
    (hDZX : ∀ d ∈ D, β Z d = 0 ∧ β d Z = 0 ∧ β X d = 0 ∧ β d X = 0)
    (P : Proto K V) (hR : Reciprocal β P)
    (hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P) {x : V} (hx : x ∈ supp D c) :
    (cell D c P x).image (LinearMap.prod Z X) = univ ∨
      ∃ ζ ξ k : K, (ζ, ξ) ≠ (0, 0) ∧
        ζ • Z + ξ • X ∈ leafOf P x ⊔ Submodule.span K (D : Set (Dual K V)) ∧
        (cell D c P x).image (LinearMap.prod Z X) =
          univ.filter (fun z : K × K => ζ * z.1 + ξ * z.2 = k) := by
  classical
  set φ : V →ₗ[K] (K × K) := LinearMap.prod Z X with hφ
  obtain ⟨G, hG⟩ := leafOf_fg P x
  have e := cell_eq_solutions D c P hBC hx G hG
  let U : Submodule K V := ⨅ g ∈ G ∪ D, LinearMap.ker g
  have hcellU : ∀ y, y ∈ cell D c P x ↔ y - x ∈ U := by
    intro y
    rw [e]
    simp only [U, Submodule.mem_iInf, LinearMap.mem_ker, map_sub, sub_eq_zero]
  set S : Submodule K (K × K) := U.map φ
  have hI : ∀ z, z ∈ (cell D c P x).image φ ↔ z - φ x ∈ S := by
    intro z
    constructor
    · intro hz
      obtain ⟨y, hy, rfl⟩ := mem_image.1 hz
      exact ⟨y - x, (hcellU y).1 hy, by simp [map_sub]⟩
    · intro hz
      obtain ⟨u, hu, hu'⟩ := Submodule.mem_map.1 hz
      refine mem_image.2 ⟨x + u, (hcellU _).2 (by simpa using hu), ?_⟩
      rw [map_add, hu']; abel
  have hle : finrank K S ≤ 2 := by
    have := Submodule.finrank_le S
    rwa [Module.finrank_prod, Module.finrank_self] at this
  have hne : finrank K S ≠ 0 := by
    intro h0
    have hbot : S = ⊥ := Submodule.finrank_eq_zero.1 h0
    apply not_both_fixed β Z X hZX D c hDD hDZX P hR hBC hx
    have hk : ∀ y ∈ cell D c P x, φ y = φ x := by
      intro y hy
      have hm : φ (y - x) ∈ S := Submodule.mem_map_of_mem ((hcellU y).1 hy)
      rw [hbot, Submodule.mem_bot, map_sub, sub_eq_zero] at hm
      exact hm
    refine ⟨fun y hy => ?_, fun y hy => ?_⟩
    · have := congrArg Prod.fst (hk y hy); simpa [hφ] using this
    · have := congrArg Prod.snd (hk y hy); simpa [hφ] using this
  rcases (by omega : finrank K S = 1 ∨ finrank K S = 2) with h1 | h2
  · right
    obtain ⟨v, hv0, hspan⟩ := finrank_eq_one_iff'.1 h1
    set s : K × K := (v : K × K) with hs
    have hs0 : s ≠ 0 := by
      intro h; apply hv0; ext1; simpa [hs] using h
    have key : ∀ w : K × K, w ∈ S ↔ s.2 * w.1 + -s.1 * w.2 = 0 := by
      intro w
      constructor
      · intro hw
        obtain ⟨a, ha⟩ := hspan ⟨w, hw⟩
        have hw' : a • s = w := by
          have := congrArg Subtype.val ha; simpa [hs] using this
        rw [← hw']; simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring
      · intro hw
        by_cases h1s : s.1 = 0
        · have h2s : s.2 ≠ 0 := by
            intro h2; apply hs0; exact Prod.ext h1s h2
          have hw1 : w.1 = 0 := by
            have : s.2 * w.1 = 0 := by rw [h1s] at hw; simpa using hw
            exact (mul_eq_zero.1 this).resolve_left h2s
          have : w = (w.2 / s.2) • s := by
            refine Prod.ext ?_ ?_
            · simp [h1s, hw1]
            · simp only [Prod.smul_snd, smul_eq_mul]; field_simp
          rw [this]; exact S.smul_mem _ v.2
        · have : w = (w.1 / s.1) • s := by
            refine Prod.ext ?_ ?_
            · simp only [Prod.smul_fst, smul_eq_mul]; field_simp
            · simp only [Prod.smul_snd, smul_eq_mul]; field_simp
              linear_combination (-1 : K) * hw
          rw [this]; exact S.smul_mem _ v.2
    refine ⟨s.2, -s.1, s.2 * Z x + -s.1 * X x, ?_, ?_, ?_⟩
    · intro h
      apply hs0
      have h' := Prod.ext_iff.1 h
      exact Prod.ext (by simpa using h'.2) (by simpa using h'.1)
    · rw [← fixed_iff_mem D c P hBC hx]
      intro y hy
      have hm : φ (y - x) ∈ S := Submodule.mem_map_of_mem ((hcellU y).1 hy)
      rw [key] at hm
      simp only [hφ, map_sub, LinearMap.prod_apply, Function.prod_apply, Prod.fst_sub, Prod.snd_sub] at hm
      simp only [LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]
      linear_combination hm
    · ext z
      rw [hI, key]
      simp only [hφ, mem_filter, mem_univ, true_and, LinearMap.prod_apply, Function.prod_apply,
        Prod.fst_sub, Prod.snd_sub]
      constructor <;> intro h <;> linear_combination h
  · left
    have hS : S = ⊤ := Submodule.eq_top_of_finrank_eq (by
      rw [h2, Module.finrank_prod, Module.finrank_self])
    ext z
    simp [hI, hS]

open Classical in
/-- At a one-leaf protocol the weight of the cells fixing `l` is `1` or `0`. -/
theorem pFix_leaf (D : Finset (Dual K V)) (c : Dual K V → K) (hN : (supp D c).Nonempty)
    (L : V →ₗ[K] V) (b : V) (rec : List (Dual K V)) (l : Dual K V) :
    pFix D c (leaf L b rec) l =
      if l ∈ leafSpan L rec ⊔ Submodule.span K (D : Set (Dual K V)) then 1 else 0 := by
  have hn : ((supp D c).card : ℝ) ≠ 0 := by exact_mod_cast hN.card_pos.ne'
  unfold pFix
  split_ifs with h
  · rw [filter_true_of_mem (fun x hx => (fixed_iff_mem D c (leaf L b rec) trivial hx l).2 h)]
    exact div_self hn
  · rw [filter_false_of_mem (fun x hx hf => h ((fixed_iff_mem D c (leaf L b rec) trivial hx l).1 hf))]
    simp

/-- A one-leaf (non-adaptive) protocol has optimal gains `(1, 0)`, `(0, 1)` or `(0, 0)`. -/
theorem nonadaptive_corners (Z X : Dual K V) (hZX : β Z X ≠ 0) (D : Finset (Dual K V))
    (c : Dual K V → K) (hN : (supp D c).Nonempty) (hDD : ∀ d ∈ D, ∀ d' ∈ D, β d d' = 0)
    (hDZX : ∀ d ∈ D, β Z d = 0 ∧ β d Z = 0 ∧ β X d = 0 ∧ β d X = 0)
    (L : V →ₗ[K] V) (b : V) (rec : List (Dual K V)) (hR : Reciprocal β (leaf L b rec)) :
    (pFix D c (leaf L b rec) Z = 1 ∧ pFix D c (leaf L b rec) X = 0) ∨
      (pFix D c (leaf L b rec) Z = 0 ∧ pFix D c (leaf L b rec) X = 1) ∨
      (pFix D c (leaf L b rec) Z = 0 ∧ pFix D c (leaf L b rec) X = 0) := by
  rw [pFix_leaf D c hN, pFix_leaf D c hN]
  obtain ⟨x, hx⟩ := hN
  by_cases hz : Z ∈ leafSpan L rec ⊔ Submodule.span K (D : Set (Dual K V)) <;>
    by_cases hxm : X ∈ leafSpan L rec ⊔ Submodule.span K (D : Set (Dual K V))
  · exact absurd ⟨(fixed_iff_mem D c (leaf L b rec) trivial hx Z).2 hz,
      (fixed_iff_mem D c (leaf L b rec) trivial hx X).2 hxm⟩
      (not_both_fixed β Z X hZX D c hDD hDZX _ hR trivial hx)
  · simp [hz, hxm]
  · simp [hz, hxm]
  · simp [hz, hxm]

/-- `g_l = p_l` in gain form: the optimal decoder attains `p_l`, and no decoder exceeds it. -/
theorem optimal_gain_eq (D : Finset (Dual K V)) (c : Dual K V → K) (P : Proto K V)
    (hN : (supp D c).Nonempty) (hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P)
    (l : Dual K V) :
    (∃ g, gain (K := K) (succ D c P l g) = pFix D c P l) ∧
      ∀ g, gain (K := K) (succ D c P l g) ≤ pFix D c P l :=
  ⟨gain_opt D c P hN hBC l, gain_le D c P hN hBC l⟩

/-- The prior law of `(Z, X)` on `N` is uniform on `K²` when `β` is alternating. -/
theorem prior_uniform (hβ : ∀ f, β f f = 0) (Z X : Dual K V) (hZX : β Z X ≠ 0)
    (D : Finset (Dual K V)) (c : Dual K V → K) (hN : (supp D c).Nonempty)
    (hDD : ∀ d ∈ D, ∀ d' ∈ D, β d d' = 0)
    (hDZX : ∀ d ∈ D, β Z d = 0 ∧ β d Z = 0 ∧ β X d = 0 ∧ β d X = 0) (z : K × K) :
    ((supp D c).filter (fun y => LinearMap.prod Z X y = z)).card * Fintype.card K ^ 2 =
      (supp D c).card := by
  classical
  set P0 : Proto K V := leaf LinearMap.id 0 [] with hP0
  have hR0 : Reciprocal β P0 := ⟨fun f g => by simp, by simp⟩
  have hcell : ∀ x, cell D c P0 x = supp D c := by
    intro x; ext y; simp [cell, hP0, run]
  obtain ⟨x, hx⟩ := hN
  have hXZ : β X Z = -β Z X := by
    have h := hβ (Z + X)
    simp only [map_add, LinearMap.add_apply, hβ Z, hβ X] at h
    linear_combination h
  rcases posterior_line β Z X hZX D c hDD hDZX P0 hR0 trivial hx with hU | ⟨ζ, ξ, k, hne, hmem, _⟩
  · have hpf := (posterior_form β Z X hZX D c hDD hDZX P0 hR0 trivial hx).2 z
      (by rw [hU]; exact mem_univ z)
    rw [hU, hcell, card_univ, Fintype.card_prod, ← sq] at hpf
    exact hpf
  · exfalso
    have hlf : leafOf P0 x = ⊥ := by
      simp [hP0, leafOf, leafSpan]
    rw [hlf, bot_sup_eq] at hmem
    have h1 := OICopy1.span_pairing_zero β (s := (D : Set (Dual K V))) (t := {X})
      (by rintro d hd _ rfl; exact (hDZX d hd).2.2.2) _ hmem X (Submodule.mem_span_singleton_self X)
    have h2 := OICopy1.span_pairing_zero β (s := (D : Set (Dual K V))) (t := {Z})
      (by rintro d hd _ rfl; exact (hDZX d hd).2.1) _ hmem Z (Submodule.mem_span_singleton_self Z)
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, hβ X,
      hβ Z, hXZ] at h1 h2
    apply hne
    refine Prod.ext ?_ ?_
    · simpa [hZX] using h1
    · simpa [hZX] using h2

end Abstract

/-! ### The transported form and the H1-bridge -/

section Transport

variable {W : Type} [AddCommGroup W] [Module K W] [FiniteDimensional K W]

/-- `f ↦ f♯`, the vector with `ω f♯ · = f`. -/
noncomputable def sharp (ω : LinearMap.BilinForm K W) (hω : ω.Nondegenerate) :
    Dual K W ≃ₗ[K] W :=
  (ω.toDual hω).symm

/-- The symplectic form transported to linear functionals, `β f g = ω f♯ g♯`. -/
noncomputable def trans (ω : LinearMap.BilinForm K W) (hω : ω.Nondegenerate) :
    Dual K W →ₗ[K] Dual K W →ₗ[K] K :=
  ω.compl₁₂ (sharp ω hω).toLinearMap (sharp ω hω).toLinearMap

theorem sharp_apply (ω : LinearMap.BilinForm K W) (hω : ω.Nondegenerate) (f : Dual K W) (v : W) :
    ω (sharp ω hω f) v = f v :=
  LinearMap.BilinForm.apply_toDual_symm_apply (hB := hω) f v

theorem trans_apply (ω : LinearMap.BilinForm K W) (hω : ω.Nondegenerate) (f g : Dual K W) :
    trans ω hω f g = f (sharp ω hω g) := by
  simp only [trans, LinearMap.compl₁₂_apply, LinearEquiv.coe_coe]
  exact sharp_apply ω hω f _

theorem sharp_eq (ω : LinearMap.BilinForm K W) (hω : ω.Nondegenerate) (f : Dual K W) (w : W)
    (h : ∀ v, ω w v = f v) : sharp ω hω f = w := by
  unfold sharp
  rw [LinearEquiv.symm_apply_eq]
  refine LinearMap.ext fun v => ?_
  rw [LinearMap.BilinForm.toDual_def]; exact (h v).symm

/-- The transported form of an alternating form is alternating. -/
theorem trans_alt (ω : LinearMap.BilinForm K W) (hω : ω.Nondegenerate) (halt : ∀ u, ω u u = 0)
    (f : Dual K W) : trans ω hω f f = 0 := by
  simp [trans, LinearMap.compl₁₂_apply, halt]

/-- **H1-bridge.** A linear map preserving the nondegenerate form `ω` preserves the transported
form on functionals: `β (f ∘ L) (g ∘ L) = β f g`. -/
theorem h1_bridge (ω : LinearMap.BilinForm K W) (hω : ω.Nondegenerate) (L : W →ₗ[K] W)
    (hL : ∀ u v, ω (L u) (L v) = ω u v) (f g : Dual K W) :
    trans ω hω (f.comp L) (g.comp L) = trans ω hω f g := by
  have hinj : Function.Injective L := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro u hu
    exact hω.1 u fun v => by rw [← hL, hu]; simp
  obtain ⟨w, hw⟩ := LinearMap.injective_iff_surjective.1 hinj (sharp ω hω g)
  have hs : sharp ω hω (g.comp L) = w :=
    sharp_eq ω hω _ w fun v => by rw [← hL, hw, sharp_apply]; rfl
  rw [trans_apply, trans_apply, hs, LinearMap.comp_apply, hw]

theorem pairwise_all {α : Type} (R : α → α → Prop) (hs : ∀ a b, R a b → R b a) (hr : ∀ a, R a a) :
    ∀ l : List α, l.Pairwise R → ∀ a ∈ l, ∀ b ∈ l, R a b := by
  intro l
  induction l with
  | nil => simp
  | cons x l ih =>
    intro hp a ha b hb
    rw [List.pairwise_cons] at hp
    rcases List.mem_cons.1 ha with h1 | h1 <;> rcases List.mem_cons.1 hb with h2 | h2
    · subst h1 h2; exact hr _
    · subst h1; exact hp.1 b h2
    · subst h2; exact hs _ _ (hp.1 a h1)
    · exact ih hp.2 a h1 b h2

theorem trans_symm_zero (ω : LinearMap.BilinForm K W) (hω : ω.Nondegenerate)
    (halt : ∀ u, ω u u = 0) (f g : Dual K W) (h : trans ω hω f g = 0) : trans ω hω g f = 0 := by
  have e := trans_alt ω hω halt (f + g)
  simp only [map_add, LinearMap.add_apply, trans_alt ω hω halt f, trans_alt ω hω halt g, h,
    zero_add, add_zero] at e
  exact e

/-- (H1) and (H4) in the source's terms: at every leaf the linear part of the branch map preserves
`ω`, and the recorded functionals pairwise commute (distinct list positions). -/
def Symplectic (ω : LinearMap.BilinForm K W) (hω : ω.Nondegenerate) : Proto K W → Prop
  | leaf L _ rs => (∀ u v, ω (L u) (L v) = ω u v) ∧
      rs.Pairwise (fun r r' => trans ω hω r r' = 0)
  | node _ _ _ _ next => ∀ v, Symplectic ω hω (next v)

theorem reciprocal_of_symplectic (ω : LinearMap.BilinForm K W) (hω : ω.Nondegenerate)
    (halt : ∀ u, ω u u = 0) (P : Proto K W) (hP : Symplectic ω hω P) :
    Reciprocal (trans ω hω) P := by
  induction P with
  | leaf L b rs =>
    have hP' : (∀ u v, ω (L u) (L v) = ω u v) ∧ rs.Pairwise (fun r r' => trans ω hω r r' = 0) :=
      hP
    exact ⟨h1_bridge ω hω L hP'.1, pairwise_all _ (trans_symm_zero ω hω halt)
      (trans_alt ω hω halt) rs hP'.2⟩
  | node m L b f next ih =>
    exact fun v => ih v ((show ∀ v, Symplectic ω hω (next v) from hP) v)

end Transport

/-! ### The original setting: `V = V_S × V_E`, `ω = ω_S + ω_E` -/

section Original

variable {E : Type} [AddCommGroup E] [Module K E] [Fintype E] [DecidableEq E]
  [FiniteDimensional K E]

/-- `ω_S` on `V_S = K × K` with coefficient `κ`: `ω_S s t = κ (s₁ t₂ − s₂ t₁)`. The transported
bracket of the coordinates is `−κ⁻¹` (`bracket_ZX`). -/
def omegaS (κ : K) : LinearMap.BilinForm K (K × K) :=
  LinearMap.mk₂ K (fun s t => κ * (s.1 * t.2 - s.2 * t.1))
    (by intros; simp only [Prod.fst_add, Prod.snd_add]; ring)
    (by intros; simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring)
    (by intros; simp only [Prod.fst_add, Prod.snd_add]; ring)
    (by intros; simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring)

/-- `ω = ω_S + ω_E` on `V_S × V_E`. -/
def omegaV (κ : K) (ωE : LinearMap.BilinForm K E) : LinearMap.BilinForm K ((K × K) × E) :=
  (omegaS κ).compl₁₂ (LinearMap.fst K (K × K) E) (LinearMap.fst K (K × K) E) +
    ωE.compl₁₂ (LinearMap.snd K (K × K) E) (LinearMap.snd K (K × K) E)

theorem omegaS_apply (κ : K) (s t : K × K) : omegaS κ s t = κ * (s.1 * t.2 - s.2 * t.1) := rfl

theorem omegaV_apply (κ : K) (ωE : LinearMap.BilinForm K E) (u v : (K × K) × E) :
    omegaV κ ωE u v = κ * (u.1.1 * v.1.2 - u.1.2 * v.1.1) + ωE u.2 v.2 := by
  simp [omegaV, omegaS_apply]

theorem omegaS_nondeg {κ : K} (hκ : κ ≠ 0) : (omegaS κ).Nondegenerate := by
  refine ⟨fun s hs => ?_, fun t ht => ?_⟩
  · have h1 := hs (0, 1); have h2 := hs (1, 0)
    simp only [omegaS_apply] at h1 h2
    refine Prod.ext ?_ ?_
    · simpa [hκ] using h1
    · simpa [hκ] using h2
  · have h1 := ht (0, 1); have h2 := ht (1, 0)
    simp only [omegaS_apply] at h1 h2
    refine Prod.ext ?_ ?_
    · simpa [hκ] using h1
    · simpa [hκ] using h2

theorem omegaV_nondeg {κ : K} (hκ : κ ≠ 0) {ωE : LinearMap.BilinForm K E}
    (hωE : ωE.Nondegenerate) : (omegaV κ ωE).Nondegenerate := by
  refine ⟨fun u hu => ?_, fun u hu => ?_⟩
  · refine Prod.ext ((omegaS_nondeg hκ).1 u.1 fun t => ?_) (hωE.1 u.2 fun e => ?_)
    · have := hu (t, 0); rw [omegaV_apply] at this; simpa [omegaS_apply] using this
    · have := hu (0, e); rw [omegaV_apply] at this; simpa using this
  · refine Prod.ext ((omegaS_nondeg hκ).2 u.1 fun t => ?_) (hωE.2 u.2 fun e => ?_)
    · have := hu (t, 0); rw [omegaV_apply] at this; simpa [omegaS_apply] using this
    · have := hu (0, e); rw [omegaV_apply] at this; simpa using this

theorem omegaV_alt (κ : K) {ωE : LinearMap.BilinForm K E} (haE : ∀ e, ωE e e = 0)
    (u : (K × K) × E) : omegaV κ ωE u u = 0 := by
  rw [omegaV_apply, haE]; ring

/-- `Z`: the second coordinate of `V_S`, extended by zero. -/
def ZS : Dual K ((K × K) × E) := (LinearMap.snd K K K).comp (LinearMap.fst K (K × K) E)
/-- `X`: the first coordinate of `V_S`, extended by zero. -/
def XS : Dual K ((K × K) × E) := (LinearMap.fst K K K).comp (LinearMap.fst K (K × K) E)
/-- A functional on `V_E` extended by zero. -/
def extE (d : Dual K E) : Dual K ((K × K) × E) := d.comp (LinearMap.snd K (K × K) E)
/-- `D` extended by zero. -/
def extD (D : Finset (Dual K E)) : Finset (Dual K ((K × K) × E)) := D.image extE
/-- The values `c` read through the inclusion of `V_E`. -/
def extc (c : Dual K E → K) : Dual K ((K × K) × E) → K :=
  fun f => c (f.comp (LinearMap.inr K (K × K) E))

variable {κ : K} (hκ : κ ≠ 0) {ωE : LinearMap.BilinForm K E} (hωE : ωE.Nondegenerate)

theorem sharp_extE (d : Dual K E) :
    sharp (omegaV κ ωE) (omegaV_nondeg hκ hωE) (extE d) = (0, sharp ωE hωE d) :=
  sharp_eq _ _ _ _ fun v => by rw [omegaV_apply, sharp_apply]; simp [extE]

theorem sharp_ZS : sharp (omegaV κ ωE) (omegaV_nondeg hκ hωE) (ZS (E := E)) = ((κ⁻¹, 0), 0) :=
  sharp_eq _ _ _ _ fun v => by rw [omegaV_apply]; simp [ZS]; field_simp

theorem sharp_XS : sharp (omegaV κ ωE) (omegaV_nondeg hκ hωE) (XS (E := E)) = ((0, -κ⁻¹), 0) :=
  sharp_eq _ _ _ _ fun v => by rw [omegaV_apply]; simp [XS]; field_simp

/-- **H3-bridge.** Functionals on `V_E` commute with `Z` and `X`, and commute among themselves
exactly as under `ω_E`. -/
theorem h3_bridge (d d' : Dual K E) :
    trans (omegaV κ ωE) (omegaV_nondeg hκ hωE) ZS (extE d) = 0 ∧
    trans (omegaV κ ωE) (omegaV_nondeg hκ hωE) (extE d) ZS = 0 ∧
    trans (omegaV κ ωE) (omegaV_nondeg hκ hωE) XS (extE d) = 0 ∧
    trans (omegaV κ ωE) (omegaV_nondeg hκ hωE) (extE d) XS = 0 ∧
    trans (omegaV κ ωE) (omegaV_nondeg hκ hωE) (extE d) (extE d') = trans ωE hωE d d' := by
  simp only [trans_apply, sharp_extE hκ hωE, sharp_ZS hκ hωE, sharp_XS hκ hωE]
  simp [ZS, XS, extE]

theorem bracket_ZX :
    trans (omegaV κ ωE) (omegaV_nondeg hκ hωE) (ZS (E := E)) XS = -κ⁻¹ := by
  rw [trans_apply, sharp_XS hκ hωE]; simp [ZS]

theorem supp_extD (D : Finset (Dual K E)) (c : Dual K E → K) (y : (K × K) × E) :
    y ∈ supp (extD D) (extc c) ↔ ∀ d ∈ D, d y.2 = c d := by
  have h : ∀ d : Dual K E,
      (d.comp (LinearMap.snd K (K × K) E)).comp (LinearMap.inr K (K × K) E) = d := fun d =>
    LinearMap.ext fun e => by simp
  simp [supp, extD, extc, extE, h]

/-- **Theorem G in the source's setting.** `V = V_S × V_E` with `V_S = K²`, `ω = ω_S + ω_E` where
`ω_S` has coefficient `κ ≠ 0`, so that `ω(Z, X) = −κ⁻¹` ranges over every nonzero value, and `ω_E` is
nondegenerate and alternating; `Z`, `X` are the coordinates
of `V_S`; `D` is a set of functionals on `V_E` that pairwise commute under `ω_E`; the prior is
uniform on `V_S × {e | d e = c d, d ∈ D}`, assumed nonempty; every leaf map is affine with linear
part preserving `ω`, and the recorded functionals pairwise commute; the branch clause holds.
Then the prior law of `(Z, X)` is uniform; in every cell the posterior of `(Z, X)` is uniform on
the plane or on a line `ζ Z + ξ X = k` with `ζ Z + ξ X` in the leaf span plus `span D`; the optimal
gains are `p_Z` and `p_X`, and no decoder exceeds them; `p_Z + p_X ≤ 1`; and `g_Z + g_X ≤ 1` for
every pair of decoders. -/
theorem theorem_G_original (haE : ∀ e, ωE e e = 0) (D : Finset (Dual K E))
    (hD : (D : Set (Dual K E)).Pairwise (fun d d' => trans ωE hωE d d' = 0))
    (c : Dual K E → K) (hN : ∃ e : E, ∀ d ∈ D, d e = c d)
    (P : Proto K ((K × K) × E)) (hP : Symplectic (omegaV κ ωE) (omegaV_nondeg hκ hωE) P)
    (hBC : BranchClause (Submodule.span K ((extD D : Finset _) : Set (Dual K ((K × K) × E)))) P) :
    (∀ z : K × K, ((supp (extD D) (extc c)).filter
        (fun y => LinearMap.prod ZS XS y = z)).card * Fintype.card K ^ 2 =
        (supp (extD D) (extc c)).card) ∧
    (∀ x ∈ supp (extD D) (extc c),
      ((((cell (extD D) (extc c) P x).image (LinearMap.prod ZS XS)).card = Fintype.card K ∨
        ((cell (extD D) (extc c) P x).image (LinearMap.prod ZS XS)).card = Fintype.card K ^ 2) ∧
      ∀ z ∈ (cell (extD D) (extc c) P x).image (LinearMap.prod ZS XS),
        ((cell (extD D) (extc c) P x).filter (fun y => LinearMap.prod ZS XS y = z)).card *
          ((cell (extD D) (extc c) P x).image (LinearMap.prod ZS XS)).card =
          (cell (extD D) (extc c) P x).card) ∧
      ((cell (extD D) (extc c) P x).image (LinearMap.prod ZS XS) = univ ∨
        ∃ ζ ξ k : K, (ζ, ξ) ≠ (0, 0) ∧
          ζ • ZS + ξ • XS ∈ leafOf P x ⊔
            Submodule.span K ((extD D : Finset _) : Set (Dual K ((K × K) × E))) ∧
          (cell (extD D) (extc c) P x).image (LinearMap.prod ZS XS) =
            univ.filter (fun z : K × K => ζ * z.1 + ξ * z.2 = k))) ∧
    (∃ g, gain (K := K) (succ (extD D) (extc c) P ZS g) = pFix (extD D) (extc c) P ZS) ∧
    (∀ g, gain (K := K) (succ (extD D) (extc c) P ZS g) ≤ pFix (extD D) (extc c) P ZS) ∧
    (∃ g, gain (K := K) (succ (extD D) (extc c) P XS g) = pFix (extD D) (extc c) P XS) ∧
    (∀ g, gain (K := K) (succ (extD D) (extc c) P XS g) ≤ pFix (extD D) (extc c) P XS) ∧
    pFix (extD D) (extc c) P ZS + pFix (extD D) (extc c) P XS ≤ 1 ∧
    ∀ g g' : List K → K, gain (K := K) (succ (extD D) (extc c) P ZS g) +
      gain (K := K) (succ (extD D) (extc c) P XS g') ≤ 1 := by
  set ω := omegaV κ ωE
  set hω := omegaV_nondeg hκ hωE
  set β := trans ω hω
  have halt : ∀ u, ω u u = 0 := omegaV_alt κ haE
  have hβ : ∀ f, β f f = 0 := trans_alt ω hω halt
  have hZX : β ZS XS ≠ 0 := by
    rw [bracket_ZX hκ hωE]; exact neg_ne_zero.2 (inv_ne_zero hκ)
  have hDD : ∀ d ∈ extD D, ∀ d' ∈ extD D, β d d' = 0 := by
    intro d hd d' hd'
    obtain ⟨d0, hd0, rfl⟩ := mem_image.1 hd
    obtain ⟨d1, hd1, rfl⟩ := mem_image.1 hd'
    rw [(h3_bridge hκ hωE d0 d1).2.2.2.2]
    by_cases h : d0 = d1
    · rw [h]; exact trans_alt ωE hωE haE d1
    · exact hD hd0 hd1 h
  have hDZX : ∀ d ∈ extD D, β ZS d = 0 ∧ β d ZS = 0 ∧ β XS d = 0 ∧ β d XS = 0 := by
    intro d hd
    obtain ⟨d0, -, rfl⟩ := mem_image.1 hd
    obtain ⟨h1, h2, h3, h4, -⟩ := h3_bridge hκ hωE d0 d0
    exact ⟨h1, h2, h3, h4⟩
  have hR : Reciprocal β P := reciprocal_of_symplectic ω hω halt P hP
  have hN' : (supp (extD D) (extc c)).Nonempty := by
    obtain ⟨e, he⟩ := hN
    exact ⟨((0, 0), e), (supp_extD D c _).2 he⟩
  exact ⟨prior_uniform β hβ ZS XS hZX _ _ hN' hDD hDZX,
    fun x hx => ⟨posterior_form β ZS XS hZX _ _ hDD hDZX P hR hBC hx,
      posterior_line β ZS XS hZX _ _ hDD hDZX P hR hBC hx⟩,
    gain_opt _ _ P hN' hBC ZS, gain_le _ _ P hN' hBC ZS,
    gain_opt _ _ P hN' hBC XS, gain_le _ _ P hN' hBC XS,
    pFix_add_le β ZS XS hZX _ _ hDD hDZX P hR hBC,
    theorem_G β ZS XS hZX _ _ hN' hDD hDZX P hR hBC⟩

end Original

end TheoremG

#print axioms TheoremG.posterior_line
#print axioms TheoremG.pFix_leaf
#print axioms TheoremG.nonadaptive_corners
#print axioms TheoremG.optimal_gain_eq
#print axioms TheoremG.prior_uniform
#print axioms TheoremG.h1_bridge
#print axioms TheoremG.trans_alt
#print axioms TheoremG.reciprocal_of_symplectic
#print axioms TheoremG.h3_bridge
#print axioms TheoremG.bracket_ZX
#print axioms TheoremG.theorem_G_original
