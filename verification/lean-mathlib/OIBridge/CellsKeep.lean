import OIBridge.CellsLaw
import OIBridge.CellsReals

/-! # Coordinates of half turns, and laws that keep a sharp first cell -/

namespace OIBridge.Cells
namespace World
open Module
variable {W : World}
namespace Setting
variable (S : W.Setting)

/-- independent preparation of basis vectors -/
noncomputable abbrev d (i j : Fin 4) : W.P := W.prod (S.bs i) (S.bs j)

theorem fin4 (i : Fin 4) : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by fin_cases i <;> simp

/-- the value of the product question with coefficients `a`, `b` -/
noncomputable def E (a b : Fin 4 → ℝ) : W.P →ₗ[ℝ] ℝ := ∑ i, ∑ j, (a i * b j) • S.t i j

theorem E_apply (a b x) : S.E a b x = ∑ i, ∑ j, a i * b j * S.t i j x := by
  simp [E, LinearMap.sum_apply]

theorem E_prod (a b) (x y : W.V) :
    S.E a b (W.prod x y) = (∑ i, a i * S.co i x) * ∑ j, b j * S.co j y := by
  simp only [E_apply, t_prod, Fin.sum_univ_four]; ring

theorem E_left (a b) (i) (y : W.V) : S.E a b (W.prod (S.bs i) y) = a i * ∑ j, b j * S.co j y := by
  rw [E_prod]; congr 1; simp [S.co_bs]

theorem E_d (a b) (i j) : S.E a b (S.d i j) = a i * b j := by
  rw [E_left]; congr 1; simp [S.co_bs]

theorem E_pos {x : W.P} (hx : x ∈ W.Ω _) (a b : Fin 4 → ℝ) (ha0 : a 0 = 1) (hb0 : b 0 = 1)
    (ha : a 1 ^ 2 + a 2 ^ 2 + a 3 ^ 2 = 1) (hb : b 1 ^ 2 + b 2 ^ 2 + b 3 ^ 2 = 1) : 0 ≤ S.E a b x := by
  rw [E_apply]; exact S.t_pos hx a b ha0 hb0 ha hb

/-- the sharp state with direction `(x, y, z)` -/
theorem sharp3 {x y z : ℝ} (h : x ^ 2 + y ^ 2 + z ^ 2 = 1) :
    W.Sharp (S.bs 0 + x • S.bs 1 + y • S.bs 2 + z • S.bs 3) := by
  have h1 : ‖(!₂[x, y, z] : EuclideanSpace ℝ (Fin 3))‖ = 1 := by
    rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_three, h]
  have h2 : S.bs 0 + x • S.bs 1 + y • S.bs 2 + z • S.bs 3 = S.st !₂[x, y, z] := S.co_ext fun j => by
    simp only [map_add, map_smul, S.co_bs]
    have e : ∀ (i : Fin 3) (v), S.co i.succ (S.st v) = v i := fun i v => by
      change (S.C.vec (S.C.pt 1 v)) i = _; rw [S.C.vec_pt]
    rcases fin4 j with rfl | rfl | rfl | rfl
    · simp [co]
    · refine Eq.trans ?_ (e 0 _).symm; simp
    · refine Eq.trans ?_ (e 1 _).symm; simp
    · refine Eq.trans ?_ (e 2 _).symm; simp
  rw [h2]; exact S.C.sharp_pt h1

theorem opp_bs {x y z : ℝ} : S.Q.X.opp (S.bs 0 + x • S.bs 1 + y • S.bs 2 + z • S.bs 3) =
    S.bs 0 + (-x) • S.bs 1 + (-y) • S.bs 2 + (-z) • S.bs 3 := by
  change (2 : ℝ) • S.bs 0 - _ = _; module

/-- the half turn in coordinates -/
theorem co_turn {x y z : ℝ} (h : W.Sharp (S.bs 0 + x • S.bs 1 + y • S.bs 2 + z • S.bs 3)) (v : W.V) :
    (S.Q.G h).turn v = S.co 0 v • S.bs 0
      + (2 * (x * S.co 1 v + y * S.co 2 v + z * S.co 3 v) * x - S.co 1 v) • S.bs 1
      + (2 * (x * S.co 1 v + y * S.co 2 v + z * S.co 3 v) * y - S.co 2 v) • S.bs 2
      + (2 * (x * S.co 1 v + y * S.co 2 v + z * S.co 3 v) * z - S.co 3 v) • S.bs 3 := by
  set a := S.bs 0 + x • S.bs 1 + y • S.bs 2 + z • S.bs 3 with ha
  have ca : ∀ j, S.co j a = if j = 0 then 1 else if j = 1 then x else if j = 2 then y else z := fun j => by
    simp only [ha, map_add, map_smul, S.co_bs]; fin_cases j <;> simp
  have hin : inner ℝ (S.C.vec v) (S.C.vec a) = x * S.co 1 v + y * S.co 2 v + z * S.co 3 v := by
    rw [PiLp.inner_apply, Fin.sum_univ_three]
    have e : ∀ (i : Fin 3) (v : W.V), (S.C.vec v) i = S.co i.succ v := fun _ _ => rfl
    simp only [e, ca]; simp [show Fin.succ (1 : Fin 3) = 2 from rfl, show Fin.succ (2 : Fin 3) = 3 from rfl]
  refine S.co_ext fun j => ?_
  simp only [map_add, map_smul, S.co_bs]
  have ht : ∀ i : Fin 3, S.co i.succ ((S.Q.G h).turn v) =
      2 * (x * S.co 1 v + y * S.co 2 v + z * S.co 3 v) * S.co i.succ a - S.co i.succ v := fun i => by
    have := congrArg (fun w : EuclideanSpace ℝ (Fin 3) => w i) (S.C.vec_turn (S.Q.G h) h S.Q.unlinked v)
    rw [hin] at this; exact this
  rcases fin4 j with rfl | rfl | rfl | rfl
  · simp; exact Coord.u_turn (S.Q.G h) h S.Q.unlinked v
  · refine (ht 0).trans ?_; rw [ca]; simp
  · refine (ht 1).trans ?_; rw [ca]; simp
  · refine (ht 2).trans ?_; rw [ca]; simp

/-- **A law that leaves a sharp cell with a neutral partner alone acts on the partner only.** -/
theorem keep_law {L : W.P ≃ₗ[ℝ] W.P} (hL : ∀ x, L x ∈ W.Ω _ ↔ x ∈ W.Ω _) {b : W.V} (hb : W.Sharp b)
    (h : L (W.prod b (S.bs 0)) = W.prod b (S.bs 0)) :
    ∃ T : W.V ≃ₗ[ℝ] W.V, (∀ x, T x ∈ W.K ↔ x ∈ W.K) ∧ ∀ y, L (W.prod b y) = W.prod b (T y) := by
  have hU := S.Q.unlinked
  have hLs : ∀ x, L.symm x ∈ W.Ω _ ↔ x ∈ W.Ω _ := fun x => by rw [← hL]; simp
  have k1 := keeps_of_center (X := S.Q.X) hU hL hb h
  have k2 := keeps_of_center (X := S.Q.X) hU hLs hb (by rw [LinearEquiv.symm_apply_eq]; exact h.symm)
  have e1 := U_symm_U hL hU hb k1
  have e2 : ∀ y, U L b (U L.symm b y) = y := fun y => by
    simpa using U_symm_U (g := L.symm) hLs hU hb k2 y
  refine ⟨LinearEquiv.ofLinearMap (U L b) (U L.symm b) (LinearMap.ext e2) (LinearMap.ext e1), fun x => ?_,
    fun y => U_split hL hU hb k1 y⟩
  refine ⟨fun hx => ?_, fun hx => U_mem hL hb.1 hx⟩
  have := U_mem hLs hb.1 hx
  change U L.symm b (U L b x) ∈ _ at this
  rwa [e1] at this

section sym
variable {T : W.V ≃ₗ[ℝ] W.V} (hT : ∀ x, T x ∈ W.K ↔ x ∈ W.K)
include hT

theorem sym_bs0 : T (S.bs 0) = S.bs 0 := Exact.sym_c (X := S.Q.X) T hT

theorem sym_co0 (x) : S.co 0 (T x) = S.co 0 x := Coord.sym_u T hT x

theorem sym_dot (x y : W.V) :
    S.co 1 (T x) * S.co 1 (T y) + S.co 2 (T x) * S.co 2 (T y) + S.co 3 (T x) * S.co 3 (T y) =
      S.co 1 x * S.co 1 y + S.co 2 x * S.co 2 y + S.co 3 x * S.co 3 y := by
  have h := S.C.sym_inner T hT x y
  rw [PiLp.inner_apply, PiLp.inner_apply, Fin.sum_univ_three, Fin.sum_univ_three] at h
  have e : ∀ x y : W.V, inner ℝ (S.C.vec x 0) (S.C.vec y 0) + inner ℝ (S.C.vec x 1) (S.C.vec y 1) +
      inner ℝ (S.C.vec x 2) (S.C.vec y 2) =
      S.co 1 y * S.co 1 x + S.co 2 y * S.co 2 x + S.co 3 y * S.co 3 x := fun x y => rfl
  rw [e, e] at h; linarith

end sym

/-- **No share of the partner is left free of the cell.** If a law turns a direction `i` of the cell
into a perfect correlation with axis 3 of the partner, a direction `j` of the partner leaves only
in correlation with the cell. -/
theorem free_part {Φ : W.P ≃ₗ[ℝ] W.P} (hΦ : ∀ x, Φ x ∈ W.Ω _ ↔ x ∈ W.Ω _) (h00 : Φ (S.d 0 0) = S.d 0 0)
    {i j k l : Fin 4} (hi : i ≠ 0) (hj : j ≠ 0) (hk : k ≠ 0) (hl : l ≠ 0) (hkl : l ≠ k)
    (hq : Φ (S.d i 0) = S.d k 3) {p p' : W.V}
    (hy : Φ (S.d 0 j) = W.prod (S.bs 0) p + W.prod (S.bs l) p') (h0 : S.co 0 p = 0) (h3 : S.co 3 p = 0) :
    p = 0 := by
  have unit : ∀ i : Fin 4, i ≠ 0 → ∀ s : ℝ, (s = 1 ∨ s = -1) → S.bs 0 + s • S.bs i ∈ W.K := by
    intro i hi s hs
    have hs2 : s ^ 2 = 1 := by rcases hs with rfl | rfl <;> norm_num
    rcases fin4 i with rfl | rfl | rfl | rfl
    · exact absurd rfl hi
    · simpa using (S.sharp3 (x := s) (y := 0) (z := 0) (by simpa using hs2)).1
    · simpa using (S.sharp3 (x := 0) (y := s) (z := 0) (by simpa using hs2)).1
    · simpa using (S.sharp3 (x := 0) (y := 0) (z := s) (by simpa using hs2)).1
  let A : ℝ → Fin 4 → ℝ := fun τ n => if n = 0 then 1 else if n = k then τ else 0
  have hA : ∀ τ : ℝ, (τ = 1 ∨ τ = -1) → A τ 1 ^ 2 + A τ 2 ^ 2 + A τ 3 ^ 2 = 1 := by
    intro τ hτ
    have hs2 : τ ^ 2 = 1 := by rcases hτ with rfl | rfl <;> norm_num
    rcases fin4 k with rfl | rfl | rfl | rfl
    · exact absurd rfl hk
    all_goals simp [A, hs2]
  let M := Φ (S.d i j)
  have main : ∀ q τ σ : ℝ, (q = 1 ∨ q = -1) → (τ = 1 ∨ τ = -1) → (σ = 1 ∨ σ = -1) →
      ∀ b : Fin 4 → ℝ, b 0 = 1 → b 1 ^ 2 + b 2 ^ 2 + b 3 ^ 2 = 1 →
      0 ≤ 1 + q * τ * b 3 + σ * (b 1 * S.co 1 p + b 2 * S.co 2 p) +
        q * σ * ((S.t 0 0 M + b 1 * S.t 0 1 M + b 2 * S.t 0 2 M + b 3 * S.t 0 3 M) +
          τ * (S.t k 0 M + b 1 * S.t k 1 M + b 2 * S.t k 2 M + b 3 * S.t k 3 M)) := by
    intro q τ σ hq' hτ hσ b hb0 hb
    have h1 := S.E_pos ((hΦ _).2 (W.prod_mem (unit i hi q hq') (unit j hj σ hσ))) (A τ) b (by simp [A]) hb0 (hA τ hτ) hb
    have h2 : Φ (W.prod (S.bs 0 + q • S.bs i) (S.bs 0 + σ • S.bs j)) =
        S.d 0 0 + q • S.d k 3 + σ • (W.prod (S.bs 0) p + W.prod (S.bs l) p') + (q * σ) • M := by
      rw [← h00, ← hq, ← hy]
      simp only [M, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply]
      module
    rw [h2] at h1
    simp only [map_add, map_smul, E_left, smul_eq_mul, S.co_bs, mul_ite, mul_one, mul_zero,
      Finset.sum_ite_eq', Finset.mem_univ, if_true] at h1
    have hA0 : A τ 0 = 1 := by simp [A]
    have hAk : A τ k = τ := by simp [A, hk]
    have hAl : A τ l = 0 := by simp [A, hl, hkl]
    have hEM : S.E (A τ) b M = (S.t 0 0 M + b 1 * S.t 0 1 M + b 2 * S.t 0 2 M + b 3 * S.t 0 3 M) +
          τ * (S.t k 0 M + b 1 * S.t k 1 M + b 2 * S.t k 2 M + b 3 * S.t k 3 M) := by
      rw [E_apply]
      rcases fin4 k with rfl | rfl | rfl | rfl
      · exact absurd rfl hk
      all_goals simp [A, Fin.sum_univ_four, hb0]; ring
    rw [hEM, hA0, hAk, hAl, hb0, Fin.sum_univ_four (fun j => b j * S.co j p), h0, h3] at h1
    linarith
  have h12 := no_free_part (p1 := S.co 1 p) (p2 := S.co 2 p) (x0 := S.t k 0 M) (x1 := S.t k 1 M)
    (x2 := S.t k 2 M) (x3 := S.t k 3 M) fun ρ σ hρ hσ b1 b2 b3 hb => by
      have e1 := main 1 ρ σ (.inl rfl) hρ hσ ![1, b1, b2, b3] rfl hb
      have e2 := main (-1) (-ρ) σ (.inr rfl) (by rcases hρ with rfl | rfl <;> simp) hσ ![1, b1, b2, b3] rfl hb
      simp only [Matrix.cons_val_one, Matrix.cons_val] at e1 e2
      linarith
  refine S.co_ext fun j => ?_
  rw [map_zero]
  rcases fin4 j with rfl | rfl | rfl | rfl
  exacts [h0, h12.1, h12.2, h3]

end Setting
end World
end OIBridge.Cells
