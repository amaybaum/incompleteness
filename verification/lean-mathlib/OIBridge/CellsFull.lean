import OIBridge.CellsQuarterK

/-! # The remaining four entries of the two-cell law -/

namespace OIBridge.Cells
namespace World
open Module
variable {W : World}
namespace Setting
variable (S : W.Setting)

/-- the rows of the frame of the cell, and of the partner -/
def fr (c s : ℝ) : Fin 4 → Fin 4 → ℝ := ![![1, 0, 0, 0], ![0, 0, -s, c], ![0, 1, 0, 0], ![0, 0, c, s]]
def gr (κ c s : ℝ) : Fin 4 → Fin 4 → ℝ := ![![1, 0, 0, 0], ![0, 0, 0, 1], ![0, -κ * s, κ * c, 0], ![0, c, s, 0]]

variable {S}
variable {κ : ℝ} (hκ : κ = 1 ∨ κ = -1) {K : W.P ≃ₗ[ℝ] W.P} (hK : ∀ x, K x ∈ W.Ω _ ↔ x ∈ W.Ω _) (h : S.Quarter κ K)
include hκ hK h

/-- The image of a product of two directions at right angles to the axes is again of the third
kind only. -/
theorem Quarter.third {c s c' s' : ℝ} (hc : c ^ 2 + s ^ 2 = 1) (hc' : c' ^ 2 + s' ^ 2 = 1) (i j : Fin 4)
    (hij : (i, j) ≠ (3, 3)) :
    S.E (fr c s i) (gr κ c' s' j) (K (W.prod (c • S.bs 2 + s • S.bs 3) (c' • S.bs 1 + s' • S.bs 2))) = 0 := by
  have hκ2 : κ ^ 2 = 1 := by rcases hκ with rfl | rfl <;> norm_num
  set M := K (W.prod (c • S.bs 2 + s • S.bs 3) (c' • S.bs 1 + s' • S.bs 2)) with hM
  have hu : ∀ x : W.P, S.t 0 0 (K x) = S.t 0 0 x := fun x => by
    have hv : ∀ x : W.P, S.t 0 0 x = W.u _ x := fun x => by
      have h1 := S.cL_val (n := 0) (W.one _) x
      change W.u _ (S.cL (W.u _) x) = _
      rw [W.val_one] at h1
      refine (congrArg (W.u _) h1).trans ?_
      have : W.u W.cell ∘ₗ W.condL (t := W.cell) (W.one W.cell) = W.u _ := ext_states fun x hx => by
        rw [LinearMap.comp_apply, W.Ω_unit (W.condL_one_mem hx), W.Ω_unit hx]
      exact LinearMap.congr_fun this x
    rw [hv, hv]
    have : W.u _ ∘ₗ K.toLinearMap = W.u _ := ext_states fun x hx => by
      change W.u _ (K x) = _
      rw [W.Ω_unit ((hK x).2 hx), W.Ω_unit hx]
    exact LinearMap.congr_fun this x
  -- the four inputs `(± q, ± y)`
  have out : ∀ p r : ℝ, p ^ 2 = 1 → r ^ 2 = 1 →
      S.d 0 0 + p • W.prod (c • S.bs 3 - s • S.bs 2) (S.bs 3) +
        r • (κ • W.prod (S.bs 1) (c' • S.bs 2 - s' • S.bs 1)) + (p * r) • M ∈ W.Ω _ := by
    intro p r hp hr
    have h1 := W.prod_mem (S.sharp3 (x := 0) (y := p * c) (z := p * s) (by linear_combination p ^ 2 * hc + hp)).1
      (S.sharp3 (x := r * c') (y := r * s') (z := 0) (by linear_combination r ^ 2 * hc' + hr)).1
    rw [← hK] at h1
    convert h1 using 1
    have e : W.prod (S.bs 0 + (0:ℝ) • S.bs 1 + (p * c) • S.bs 2 + (p * s) • S.bs 3)
        (S.bs 0 + (r * c') • S.bs 1 + (r * s') • S.bs 2 + (0:ℝ) • S.bs 3) =
        S.d 0 0 + p • (c • S.d 2 0 + s • S.d 3 0) + r • (c' • S.d 0 1 + s' • S.d 0 2) +
          (p * r) • W.prod (c • S.bs 2 + s • S.bs 3) (c' • S.bs 1 + s' • S.bs 2) := by
      simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, d]; module
    rw [e, map_add, map_add, map_add, map_smul K (p * r), ← hM]
    simp only [map_add, map_smul, h.h00, h.h20, h.h30, h.h01, h.h02]
    simp only [map_add, map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, d]; module
  let A : (Fin 3 → ℝ) → Fin 4 → ℝ := fun a => ![1, a 1, c * a 2 - s * a 0, s * a 2 + c * a 0]
  let B : (Fin 3 → ℝ) → Fin 4 → ℝ := fun b => ![1, c' * b 2 - κ * s' * b 1, s' * b 2 + κ * c' * b 1, b 0]
  have val : ∀ p r : ℝ, p ^ 2 = 1 → r ^ 2 = 1 → ∀ a b : Fin 3 → ℝ, a 0 ^ 2 + a 1 ^ 2 + a 2 ^ 2 = 1 →
      b 0 ^ 2 + b 1 ^ 2 + b 2 ^ 2 = 1 →
      0 ≤ 1 + p * (a 0 * b 0) + r * (a 1 * b 1) + p * r * S.E (A a) (B b) M := by
    intro p r hp hr a b ha hb
    have h1 := S.E_pos (out p r hp hr) (A a) (B b) rfl rfl
      (by simp only [A, Matrix.cons_val_one, Matrix.cons_val]; linear_combination ha + (a 0 ^ 2 + a 2 ^ 2) * hc)
      (by simp only [B, Matrix.cons_val_one, Matrix.cons_val]
          linear_combination hb + (b 2 ^ 2 + κ ^ 2 * b 1 ^ 2) * hc' + b 1 ^ 2 * hκ2)
    refine h1.trans_eq ?_
    simp only [map_add, map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, E_prod, smul_eq_mul,
      S.co_bs, Fin.sum_univ_four]
    simp only [A, B, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, Fin.reduceEq, reduceIte]
    linear_combination p * a 0 * b 0 * hc + r * a 1 * b 1 * κ ^ 2 * hc' + r * a 1 * b 1 * hκ2
  have haff : ∀ a b, aff (fun i j => S.E (fr c s i) (gr κ c' s' j) M) a b = S.E (A a) (B b) M := by
    intro a b
    simp only [aff, E_apply, Fin.sum_univ_four, fr, gr, A, B, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    ring
  refine third_only (m := fun i j => S.E (fr c s i) (gr κ c' s' j) M) ?_ ?_ ?_ i j hij
  · simp only [E_apply, Fin.sum_univ_four, fr, gr, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    rw [hM, hu, t_prod]; simp [S.co_bs]
  · intro σ hσ a b ha hb
    have hs2 : σ ^ 2 = 1 := by rcases hσ with rfl | rfl <;> norm_num
    rw [haff]
    refine (val σ σ hs2 hs2 a b ha hb).trans_eq ?_
    linear_combination S.E (A a) (B b) M * hs2
  · intro σ hσ a b ha hb
    have hs2 : σ ^ 2 = 1 := by rcases hσ with rfl | rfl <;> norm_num
    rw [haff]
    refine (val σ (-σ) hs2 (by linear_combination hs2) a b ha hb).trans_eq ?_
    linear_combination -S.E (A a) (B b) M * hs2

end Setting
end World
end OIBridge.Cells
