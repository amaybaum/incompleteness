import OIBridge.CellsTable

/-! # Laws on a row of cells, and three cells exclude the mirrored law -/

namespace OIBridge.Cells
namespace World
open Module
variable {W : World}
namespace Setting
variable (S : W.Setting)

/-- the numbers of a row of cells -/
noncomputable def T (n : ℕ) (f : Fin (n + 1) → Fin 4) : W.E (W.chain n) →ₗ[ℝ] ℝ := S.F n fun i => S.co (f i)

theorem T_ext (n) {x y : W.E (W.chain n)} (h : ∀ f, S.T n f x = S.T n f y) : x = y := by
  have h1 : (LinearMap.applyₗ x).compMultilinearMap (S.F n) = (LinearMap.applyₗ y).compMultilinearMap (S.F n) := by
    have B : ∀ (φ : Dual ℝ W.V), φ = ∑ k, φ (S.bs k) • S.co k := fun φ => LinearMap.ext fun v => by
      conv_lhs => rw [S.eta v]
      simp [mul_comm]
    ext φ
    change S.F n φ x = S.F n φ y
    rw [show φ = fun i => ∑ k, φ i (S.bs k) • S.co k from funext fun i => B _]
    rw [MultilinearMap.map_sum, LinearMap.sum_apply, LinearMap.sum_apply]
    refine Finset.sum_congr rfl fun f _ => ?_
    rw [MultilinearMap.map_smul_univ, LinearMap.smul_apply, LinearMap.smul_apply]
    exact congrArg _ (h f)
  exact S.F_sep n x y fun φ => congrArg (fun f => f φ) h1

theorem pair_eta (p : W.P) : p = ∑ k, ∑ l, S.t k l p • S.d k l := S.t_ext fun i j => by
  simp only [map_sum, map_smul, t_prod, S.co_bs, smul_eq_mul]
  simp

theorem cond_cL (n) (φ : Dual ℝ W.V) (q : W.Read (W.chain n)) (x) :
    W.condR q (S.cL φ x) = S.cL φ (S.red n q x) := by
  rw [← sub_eq_zero]
  refine cell_fixed S.Q.X fun r => ?_
  rw [map_sub, ← W.val_joint, S.val_cL, S.val_cL, S.cond_red, sub_self]

/-- the first two cells read by functionals, the others by readings -/
theorem F_two (n) (φ ψ : Dual ℝ W.V) (r : Fin (n + 1) → W.Read W.cell)
    (x : W.E (W.comp W.cell (W.comp W.cell (W.chain n)))) :
    S.F (n + 2) (Fin.cons φ (Fin.cons ψ fun i => W.val (r i))) x = ψ (S.cL φ (S.red n (W.jr n r) x)) := by
  have h1 : S.F (n + 2) (Fin.cons φ (Fin.cons ψ fun i => W.val (r i))) x =
      S.F (n + 1) (Fin.cons ψ fun i => W.val (r i)) (S.cL φ x) := rfl
  exact h1.trans <| (S.F_first n ψ r _).trans (congrArg ψ (S.cond_cL n φ _ x))

/-- a law of the first two cells inside a row, as an invertible map of the row -/
structure RowLaw (n : ℕ) (Φ : W.P ≃ₗ[ℝ] W.P) (Ψ : W.E (W.chain (n + 2)) ≃ₗ[ℝ] W.E (W.chain (n + 2))) : Prop where
  mem : ∀ x, Ψ x ∈ W.Ω _ ↔ x ∈ W.Ω _
  act : ∀ i j (g : Fin (n + 1) → Fin 4) x, S.T (n + 2) (Fin.cons i (Fin.cons j g)) (Ψ x) =
    ∑ k, ∑ l, S.t i j (Φ (S.d k l)) * S.T (n + 2) (Fin.cons k (Fin.cons l g)) x

theorem comp_cons2 {n} (i j : Fin 4) (g : Fin (n + 1) → Fin 4) :
    (fun m => S.co ((Fin.cons i (Fin.cons j g) : Fin (n + 3) → Fin 4) m)) =
      (Fin.cons (S.co i) (Fin.cons (S.co j) fun m => S.co (g m)) : Fin (n + 3) → Dual ℝ W.V) := by
  funext m
  refine Fin.cases ?_ (fun m => Fin.cases ?_ (fun m => ?_) m) m <;> simp

theorem exists_row {Φ : W.P ≃ₗ[ℝ] W.P} (h : Φ ∈ S.Law) (n : ℕ) : ∃ Ψ, S.RowLaw n Φ Ψ := by
  obtain ⟨Ψ, a, b⟩ := h.2 n
  refine ⟨Ψ, a, fun i j g x => ?_⟩
  let sl : ∀ (φ ψ : Dual ℝ W.V), MultilinearMap ℝ (fun _ : Fin (n + 1) => Dual ℝ W.V)
      (Dual ℝ (W.E (W.chain (n + 2)))) := fun φ ψ => ((S.F (n + 2)).curryLeft φ).curryLeft ψ
  have hsl : ∀ φ ψ ρ, sl φ ψ ρ = S.F (n + 2) (Fin.cons φ (Fin.cons ψ ρ)) := fun _ _ _ => rfl
  have key : (LinearMap.applyₗ (M := W.E (W.chain (n + 2))) (M₂ := ℝ) (Ψ x)).compMultilinearMap (sl (S.co i) (S.co j)) =
      ∑ k, ∑ l, S.t i j (Φ (S.d k l)) • (LinearMap.applyₗ (M := W.E (W.chain (n + 2))) (M₂ := ℝ) x).compMultilinearMap (sl (S.co k) (S.co l)) := by
    refine S.mult_ext fun r => ?_
    simp only [sum_apply, smul_apply, LinearMap.compMultilinearMap_apply,
      LinearMap.applyₗ_apply_apply, hsl]
    refine ((S.F_two n _ _ r (Ψ x)).trans (congrArg (fun z => S.co j (S.cL (S.co i) z)) (b r x))).trans ?_
    change S.t i j (Φ (S.red n (W.jr n r) x)) = _
    conv_lhs => rw [S.pair_eta (S.red n (W.jr n r) x)]
    simp only [map_sum, map_smul]
    refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => ?_
    rw [smul_eq_mul, smul_eq_mul, mul_comm]
    exact congrArg _ (S.F_two n _ _ r x).symm
  have := congrArg (fun f => f fun m => S.co (g m)) key
  simp only [sum_apply, smul_apply, LinearMap.compMultilinearMap_apply,
      LinearMap.applyₗ_apply_apply, hsl, smul_eq_mul] at this
  simp only [T, comp_cons2]
  exact this

theorem T_relabel (n) (σ : Equiv.Perm (Fin (n + 1))) (f : Fin (n + 1) → Fin 4) (x) :
    S.T n f (S.Z.relabel n σ x) = S.T n (fun i => f (σ i)) x := S.F_relabel n σ _ x

/-- Product questions are non-negative. -/
theorem F_pos : ∀ n (φ : Fin (n + 1) → Dual ℝ W.V), (∀ i, ∃ (c : ℝ) (r : W.Read W.cell), 0 ≤ c ∧ φ i = c • W.val r) →
    ∀ x ∈ W.Ω (W.chain n), 0 ≤ S.F n φ x := by
  intro n φ h x hx
  choose c r hc hr using h
  rw [show φ = fun i => c i • W.val (r i) from funext hr, MultilinearMap.map_smul_univ, LinearMap.smul_apply, S.F_val]
  exact mul_nonneg (Finset.prod_nonneg fun i _ => hc i) (W.val_nonneg _ hx)

/-- the question for direction `± k` -/
theorem axis_read (k : Fin 4) (hk : k ≠ 0) (s : ℝ) (hs : s = 1 ∨ s = -1) :
    ∃ (c : ℝ) (r : W.Read W.cell), 0 ≤ c ∧ S.co 0 + s • S.co k = c • W.val r := by
  obtain ⟨k, rfl⟩ := Fin.exists_succ_eq.2 hk
  rcases hs with rfl | rfl
  · refine ⟨2, S.rd k.succ, by norm_num, LinearMap.ext fun x => ?_⟩
    simp only [LinearMap.add_apply, LinearMap.smul_apply, S.val_rd, smul_eq_mul]; ring
  · refine ⟨2, W.compl (S.rd k.succ), by norm_num, LinearMap.ext fun x => ?_⟩
    simp only [LinearMap.add_apply, LinearMap.smul_apply, W.val_compl, LinearMap.sub_apply, S.val_rd, smul_eq_mul]
    change _ = 2 * (S.co 0 x - _); ring

/-- **Three cells exclude the mirrored law.** -/
theorem no_mirror {K : W.P ≃ₗ[ℝ] W.P} (hK : K ∈ S.Law) (h : S.Table (-1) K) : False := by
  obtain ⟨Ψ, hΨ⟩ := S.exists_row hK 0
  let c3 : Fin 4 → Fin 4 → Fin 4 → Fin 3 → Fin 4 := fun i j k => Fin.cons i (Fin.cons j fun _ => k)
  let N : Fin 4 → Fin 4 → Fin 4 → W.E (W.chain 2) → ℝ := fun i j k x => S.T 2 (c3 i j k) x
  have hN : ∀ i j k x, N i j k (Ψ x) = ∑ a, ∑ b, S.t i j (K (S.d a b)) * N a b k x := fun i j k x =>
    hΨ.act i j (fun _ => k) x
  let s := S.Z.relabel 2 (Equiv.swap 0 1)
  let c := S.Z.relabel 2 (Equiv.swap 1 2)
  have hs : ∀ i j k x, N i j k (s x) = N j i k x := fun i j k x => by
    refine (S.T_relabel 2 _ _ x).trans ?_
    congr 2; funext m; fin_cases m <;> rfl
  have hc : ∀ i j k x, N i j k (c x) = N i k j x := fun i j k x => by
    refine (S.T_relabel 2 _ _ x).trans ?_
    congr 2; funext m; fin_cases m <;> rfl
  have b1 := S.sharp3 (x := 1) (y := 0) (z := 0) (by norm_num)
  have b2 := S.sharp3 (x := 0) (y := 1) (z := 0) (by norm_num)
  set v1 := S.bs 0 + (1:ℝ) • S.bs 1 + (0:ℝ) • S.bs 2 + (0:ℝ) • S.bs 3
  set v2 := S.bs 0 + (0:ℝ) • S.bs 1 + (1:ℝ) • S.bs 2 + (0:ℝ) • S.bs 3
  let x0 : W.E (W.chain 2) := W.prod v2 (W.prod v1 v1)
  have hx0 : x0 ∈ W.Ω _ := W.prod_mem b2.1 (W.prod_mem b1.1 b1.1)
  have N0 : ∀ i j k, N i j k x0 = S.co i v2 * (S.co j v1 * S.co k v1) := fun i j k => by
    have e1 : S.cL (S.co i) (W.prod v2 (W.prod v1 v1)) = S.co i v2 • W.prod v1 v1 := S.cL_prod _ _ _
    have e2 : N i j k x0 = S.co k (S.cL (S.co j) (S.cL (S.co i) (W.prod v2 (W.prod v1 v1)))) := rfl
    rw [e2, e1, map_smul, S.cL_prod]; simp
  let y := Ψ (c (s (Ψ (c (Ψ x0)))))
  have hy : y ∈ W.Ω _ := by
    simp only [y, s, c]
    rw [hΨ.mem, S.Z.relabel_mem, S.Z.relabel_mem, hΨ.mem, S.Z.relabel_mem, hΨ.mem]; exact hx0
  have hp := S.F_pos 2 ![S.co 0 + (1:ℝ) • S.co 2, S.co 0 + (-1:ℝ) • S.co 2, S.co 0 + (-1:ℝ) • S.co 2] (by
    intro i; fin_cases i
    · exact S.axis_read 2 (by decide) 1 (.inl rfl)
    · exact S.axis_read 2 (by decide) (-1) (.inr rfl)
    · exact S.axis_read 2 (by decide) (-1) (.inr rfl)) y hy
  have he : S.F 2 ![S.co 0 + (1:ℝ) • S.co 2, S.co 0 + (-1:ℝ) • S.co 2, S.co 0 + (-1:ℝ) • S.co 2] y =
      N 0 0 0 y + N 2 0 0 y - N 0 2 0 y - N 0 0 2 y - N 2 2 0 y - N 2 0 2 y + N 0 2 2 y + N 2 2 2 y := by
    generalize y = y
    let y' : W.E (W.comp W.cell (W.comp W.cell W.cell)) := y
    have g : ∀ i j k, N i j k y = S.co k (S.cL (S.co j) (S.cL (S.co i) y')) := fun _ _ _ => rfl
    have g' : ∀ φ : Fin 3 → Dual ℝ W.V, S.F 2 φ y = φ 2 (S.cL (φ 1) (S.cL (φ 0) y')) := fun _ => rfl
    rw [g']
    simp only [g, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, map_add, map_smul,
      LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]
    ring
  rw [he] at hp
  obtain ⟨⟨h00, h03, h10, h13, h20, h30, h23, h33, h01, h02, h11, h12⟩, hqy⟩ := h
  have h21 := hqy 2 1 (.inl rfl) (.inl rfl)
  have h22 := hqy 2 2 (.inl rfl) (.inr rfl)
  have h31 := hqy 3 1 (.inr rfl) (.inl rfl)
  have h32 := hqy 3 2 (.inr rfl) (.inr rfl)
  have R : ∀ x k, N 0 0 k (Ψ x) = N 0 0 k x ∧ N 0 1 k (Ψ x) = N 1 2 k x ∧ N 0 2 k (Ψ x) = -N 1 1 k x ∧
      N 0 3 k (Ψ x) = N 0 3 k x ∧ N 1 0 k (Ψ x) = N 1 0 k x ∧ N 1 1 k (Ψ x) = N 0 2 k x ∧
      N 1 2 k (Ψ x) = -N 0 1 k x ∧ N 1 3 k (Ψ x) = N 1 3 k x ∧ N 2 0 k (Ψ x) = -N 3 3 k x ∧
      N 2 1 k (Ψ x) = N 2 1 k x ∧ N 2 2 k (Ψ x) = N 2 2 k x ∧ N 2 3 k (Ψ x) = -N 3 0 k x ∧
      N 3 0 k (Ψ x) = N 2 3 k x ∧ N 3 1 k (Ψ x) = N 3 1 k x ∧ N 3 2 k (Ψ x) = N 3 2 k x ∧
      N 3 3 k (Ψ x) = N 2 0 k x := by
    intro x k
    simp only [hN, Fin.sum_univ_four, h00, h03, h10, h13, h20, h30, h23, h33, h01, h02, h11, h12, h21, h22, h31, h32,
      map_neg, map_smul, t_prod, S.co_bs, Fin.reduceEq, reduceIte, smul_eq_mul]
    norm_num
  simp only [y, hs, hc, R, N0] at hp
  simp only [v1, v2, map_add, map_smul, S.co_bs, Fin.reduceEq, reduceIte, smul_eq_mul] at hp
  norm_num at hp

/-- **The two-cell law of the first two cells of a row, with nothing left open.** -/
theorem exists_final : ∃ K ∈ S.Law, S.Table 1 K := by
  obtain ⟨κ, hκ, K, hK, h⟩ := S.exists_table
  rcases hκ with rfl | rfl
  · exact ⟨K, hK, h⟩
  · exact (S.no_mirror hK h).elim

end Setting
end World
end OIBridge.Cells
#print axioms OIBridge.Cells.World.Setting.exists_final
