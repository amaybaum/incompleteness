import OIBridge.CellsChain

/-! # Laws of a pair that extend to a row of cells -/

namespace OIBridge.Cells
namespace World
open Module
variable {W : World}
namespace Setting
variable (S : W.Setting)

/-- the first two of `n + 3` cells, given results on the others -/
noncomputable def red (n) (q : W.Read (W.chain n)) :
    W.E (W.comp W.cell (W.comp W.cell (W.chain n))) →ₗ[ℝ] W.P :=
  W.condR q ∘ₗ S.Z.assoc.symm.toLinearMap

theorem cond_red (n) (r : W.Read W.cell) (q : W.Read (W.chain n)) (x) :
    W.condR r (S.red n q x) = W.condR (W.joint r q) x := by
  have := S.Z.assoc_cond r q (S.Z.assoc.symm x)
  rw [LinearEquiv.apply_symm_apply] at this; exact this.symm

theorem val_red (n) (e r : W.Read W.cell) (q : Fin (n + 1) → W.Read W.cell) (x) :
    W.val e (W.condR r (S.red n (W.jr n q) x)) =
      W.val (W.jr (n + 2) (Fin.cons e (Fin.cons r q))) x := by
  rw [S.cond_red]; exact (W.val_joint _ _ _).symm

include S in
theorem pair_sep {x y : W.P} (h : ∀ e r : W.Read W.cell, W.val e (W.condR r x) = W.val e (W.condR r y)) :
    x = y := S.jr_sep 1 x y fun r => by
  exact (W.val_joint (r 0) (r 1) x).trans ((h _ _).trans (W.val_joint (r 0) (r 1) y).symm)

/-- The laws of a pair that keep the state set, for a free pair and for the first two cells of any
longer row. -/
def Law : Subgroup (W.P ≃ₗ[ℝ] W.P) where
  carrier := {Φ | (∀ x, Φ x ∈ W.Ω _ ↔ x ∈ W.Ω _) ∧ ∀ n,
    ∃ Ψ : W.E (W.comp W.cell (W.comp W.cell (W.chain n))) ≃ₗ[ℝ] W.E (W.comp W.cell (W.comp W.cell (W.chain n))),
      (∀ x, Ψ x ∈ W.Ω _ ↔ x ∈ W.Ω _) ∧
      ∀ q x, S.red n (W.jr n q) (Ψ x) = Φ (S.red n (W.jr n q) x)}
  mul_mem' := by
    rintro Φ₁ Φ₂ ⟨h1, k1⟩ ⟨h2, k2⟩
    refine ⟨fun x => (h1 _).trans (h2 x), fun n => ?_⟩
    obtain ⟨Ψ₁, a1, b1⟩ := k1 n
    obtain ⟨Ψ₂, a2, b2⟩ := k2 n
    exact ⟨Ψ₂.trans Ψ₁, fun x => (a1 _).trans (a2 x), fun q x => by
      rw [LinearEquiv.trans_apply, b1, b2]; rfl⟩
  one_mem' := ⟨fun _ => Iff.rfl, fun n => ⟨LinearEquiv.refl ℝ _, fun _ => Iff.rfl, fun _ _ => rfl⟩⟩
  inv_mem' := by
    rintro Φ ⟨h, k⟩
    have e : ∀ x, Φ (Φ⁻¹ x) = x := fun x => LinearEquiv.apply_symm_apply Φ x
    refine ⟨fun x => by rw [← h, e], fun n => ?_⟩
    obtain ⟨Ψ, a, b⟩ := k n
    refine ⟨Ψ.symm, fun x => by rw [← a, LinearEquiv.apply_symm_apply], fun q x => ?_⟩
    apply Φ.injective
    rw [e, ← b, LinearEquiv.apply_symm_apply]

theorem contact_law (G : W.Contact) : G.g ∈ S.Law := by
  refine ⟨G.g_mem, fun n => ⟨(S.Z.assoc.symm.trans (G.ext _)).trans S.Z.assoc, fun x => ?_, fun q x => ?_⟩⟩
  · simp only [LinearEquiv.trans_apply]
    rw [S.Z.assoc_mem, G.ext_mem, ← S.Z.assoc_mem, LinearEquiv.apply_symm_apply]
  · simp only [LinearEquiv.trans_apply, red, LinearMap.comp_apply, LinearEquiv.coe_coe,
      LinearEquiv.symm_apply_apply]
    exact G.natural _ _ (jr_local _ _) _

theorem turnP_law {a : W.V} (ha : W.Sharp a) : turnP S.Q ha ∈ S.Law := by
  refine ⟨turnP_mem S.Q ha, fun n => ⟨turnL S.Q ha (n + 1), turnL_mem S.Q ha (n + 1), fun q x => ?_⟩⟩
  refine pair_ext S.Q fun r => ?_
  rw [turnP_cond, S.cond_red, S.cond_red]
  exact turnL_cond S.Q ha (n + 1) x (.joint r _ (.cell r) (jr_local _ _))

/-- the two cells of a pair exchanged -/
noncomputable def sw : W.P ≃ₗ[ℝ] W.P := S.Z.relabel 1 (Equiv.swap 0 1)

theorem sw_val (e r : W.Read W.cell) (x) :
    W.val e (W.condR r (S.sw x)) = W.val r (W.condR e x) := by
  have h := S.Z.relabel_val 1 (Equiv.swap 0 1) ![e, r] x
  have h1 : ∀ (r : Fin 2 → W.Read W.cell) (x : W.P), W.val (W.jr 1 r) x = W.val (r 0) (W.condR (r 1) x) :=
    fun r x => W.val_joint (r 0) (r 1) x
  have h2 := (h1 ![e, r] (S.sw x)).symm.trans (h.trans (h1 _ x))
  simpa using h2

theorem sw_prod (x y : W.V) : S.sw (W.prod x y) = W.prod y x := S.pair_sep fun e r => by
  rw [S.sw_val, W.condR_prod, W.condR_prod, map_smul, map_smul, smul_eq_mul, smul_eq_mul, mul_comm]

theorem sw_law : S.sw ∈ S.Law := by
  refine ⟨S.Z.relabel_mem 1 _, fun n => ⟨S.Z.relabel (n + 2) (Equiv.swap 0 1), S.Z.relabel_mem (n + 2) _,
    fun q x => S.pair_sep fun e r => ?_⟩⟩
  rw [S.sw_val, S.val_red, S.val_red]
  refine (S.Z.relabel_val (n + 2) (Equiv.swap 0 1) _ x).trans ?_
  congr 2

/-- the half turn of the second cell -/
noncomputable def turn2 {a : W.V} (ha : W.Sharp a) : W.P ≃ₗ[ℝ] W.P := S.sw * turnP S.Q ha * S.sw

theorem turn2_law {a : W.V} (ha : W.Sharp a) : S.turn2 ha ∈ S.Law :=
  mul_mem (mul_mem S.sw_law (S.turnP_law ha)) S.sw_law

theorem turn2_prod {a : W.V} (ha : W.Sharp a) (x y : W.V) :
    S.turn2 ha (W.prod x y) = W.prod x ((S.Q.G ha).turn y) := by
  simp only [turn2, LinearEquiv.mul_apply, sw_prod, turnP_prod]

/-- the sixteen numbers of a pair -/
noncomputable def t (i j : Fin 4) : W.P →ₗ[ℝ] ℝ := S.co j ∘ₗ S.cL (S.co i)

theorem cL_prod {R : W.Sys} (φ : Dual ℝ W.V) (x : W.V) (y : W.E R) : S.cL φ (W.prod x y) = φ x • y := by
  conv_rhs => rw [S.dual_eta φ]
  simp [cL, W.condL_prod, Finset.sum_smul, smul_smul]

theorem t_prod (i j) (x y : W.V) : S.t i j (W.prod x y) = S.co i x * S.co j y := by
  simp [t, S.cL_prod]

theorem t_ext {x y : W.P} (h : ∀ i j, S.t i j x = S.t i j y) : x = y := by
  have h1 : ∀ i, S.cL (S.co i) x = S.cL (S.co i) y := fun i => S.co_ext fun j => h i j
  refine pair_ext S.Q fun r => S.co_ext fun i => ?_
  rw [← S.val_cL, ← S.val_cL, h1]

/-- Non-negative on product questions. -/
theorem t_pos {x : W.P} (hx : x ∈ W.Ω _) (a b : Fin 4 → ℝ) (ha0 : a 0 = 1) (hb0 : b 0 = 1)
    (ha : a 1 ^ 2 + a 2 ^ 2 + a 3 ^ 2 = 1) (hb : b 1 ^ 2 + b 2 ^ 2 + b 3 ^ 2 = 1) :
    0 ≤ ∑ i, ∑ j, a i * b j * S.t i j x := by
  have nrm : ∀ a : Fin 4 → ℝ, a 1 ^ 2 + a 2 ^ 2 + a 3 ^ 2 = 1 → ‖(!₂[a 1, a 2, a 3] : EuclideanSpace ℝ (Fin 3))‖ = 1 := by
    intro a ha
    rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_three, ha]
  have hv : ∀ a : Fin 4 → ℝ, a 0 = 1 → a 1 ^ 2 + a 2 ^ 2 + a 3 ^ 2 = 1 →
      W.val (S.Q.X.e (S.st !₂[a 1, a 2, a 3])) = (1/2 : ℝ) • ∑ i, a i • S.co i := fun a h0 ha => by
    ext x
    rw [S.val_st (nrm a ha)]
    simp [Fin.sum_univ_four, h0]; ring
  have h1 : 0 ≤ W.val (S.Q.X.e (S.st !₂[b 1, b 2, b 3])) (W.condL (S.Q.X.e (S.st !₂[a 1, a 2, a 3])) x) := by
    obtain ⟨p, hp, y, hy, e⟩ := W.condL_mem (S.Q.X.e (S.st !₂[a 1, a 2, a 3])) hx
    rw [e, map_smul]; exact mul_nonneg hp (W.val_nonneg _ hy)
  have h3 := S.cL_val (n := 0) (S.Q.X.e (S.st !₂[a 1, a 2, a 3])) x
  have h1 := h1.trans_eq (congrArg (W.val (S.Q.X.e (S.st !₂[b 1, b 2, b 3]))) h3.symm)
  rw [hv a ha0 ha, hv b hb0 hb] at h1
  have h2 : ∑ i, ∑ j, a i * b j * S.t i j x =
      4 * ((1/2 : ℝ) • ∑ i, b i • S.co i : Dual ℝ W.V) (S.cL ((1/2 : ℝ) • ∑ i, a i • S.co i) x) := by
    simp only [t, Fin.sum_univ_four, map_smul, map_add, LinearMap.add_apply, LinearMap.smul_apply,
      LinearMap.comp_apply, smul_eq_mul]
    ring
  rw [h2]; exact mul_nonneg (by norm_num) h1

end Setting
end World
end OIBridge.Cells
