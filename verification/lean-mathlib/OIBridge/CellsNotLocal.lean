import OIBridge.CellsGradual
import OIBridge.CellsQWorld

/-! # No whole of local parts with free choices supplies these cells

`LocalPair x`: the answers of the two cells of a pair come from a common hidden state, one of finitely many. Each cell's answer
depends only on the hidden state, its own question and local chance, and the hidden state does not depend
on the questions chosen.

* `prod_local`: separately prepared cells are of this kind.
* `bits_not_local`: if the cells are quantum bits in the sense of `AreBits`, some pair is not.
* `gradual_not_local`, `facts_not_local`: so no world of this kind satisfies the hypotheses of
  `bits_of_gradual`, or those of `two_facts_rules`. This is Bell's theorem, applied to the reconstruction. -/
namespace OIBridge.Cells
open Matrix
open scoped ComplexOrder

namespace World
variable {W : World}

/-- the answers of the two cells come from a common hidden state, one of finitely many, that is independent of the questions -/
def LocalPair (x : W.P) : Prop :=
  ∃ (Λ : Type) (_ : Fintype Λ) (p : Λ → ℝ) (f g : W.Read W.cell → Λ → ℝ),
    (∀ l, 0 ≤ p l) ∧ ∑ l, p l = 1 ∧ (∀ r l, 0 ≤ f r l ∧ f r l ≤ 1) ∧ (∀ r l, 0 ≤ g r l ∧ g r l ≤ 1) ∧
    (∀ l, f (W.one _) l = 1) ∧ (∀ l, g (W.one _) l = 1) ∧
    ∀ r q, W.val (W.joint r q) x = ∑ l, p l * (f r l * g q l)

/-- **Control.** Separately prepared cells are local. -/
theorem prod_local {x y : W.V} (hx : x ∈ W.K) (hy : y ∈ W.K) : LocalPair (W.prod x y) := by
  have b : ∀ (r : W.Read W.cell) {z}, z ∈ W.K → 0 ≤ W.val r z ∧ W.val r z ≤ 1 := fun r z hz => by
    refine ⟨W.val_nonneg r hz, ?_⟩
    have := W.val_nonneg (W.compl r) hz
    rw [W.val_compl, LinearMap.sub_apply, W.Ω_unit hz] at this; linarith
  refine ⟨Unit, inferInstance, fun _ => 1, fun r _ => W.val r x, fun r _ => W.val r y, fun _ => zero_le_one,
    by simp, fun r _ => b r hx, fun r _ => b r hy, fun _ => (by rw [W.val_one, W.Ω_unit hx] : W.val (W.one _) x = 1),
    fun _ => (by rw [W.val_one, W.Ω_unit hy] : W.val (W.one _) y = 1), fun r q => ?_⟩
  rw [W.val_joint, W.condR_prod, map_smul]; simp [mul_comm]

theorem ch_point {a n r b : ℝ} (ha : 0 ≤ a ∧ a ≤ 1) (hn : 0 ≤ n ∧ n ≤ 1) (hr : 0 ≤ r ∧ r ≤ 1)
    (hb : 0 ≤ b ∧ b ≤ 1) : a * r + a * b + n * b - n * r ≤ a * 1 + 1 * b := by
  rcases le_total 1 (r + b) with h | h <;> rcases le_total r b with h' | h' <;>
    nlinarith [mul_nonneg ha.1 (sub_nonneg.2 h), mul_nonneg (sub_nonneg.2 ha.2) (sub_nonneg.2 h),
      mul_nonneg hn.1 (sub_nonneg.2 h'), mul_nonneg (sub_nonneg.2 hn.2) (sub_nonneg.2 h')]

/-- Bell's inequality for a local pair -/
theorem LocalPair.bell {x : W.P} (h : LocalPair x) (a n r b : W.Read W.cell) :
    W.val (W.joint a r) x + W.val (W.joint a b) x + W.val (W.joint n b) x - W.val (W.joint n r) x ≤
      W.val (W.joint a (W.one _)) x + W.val (W.joint (W.one _) b) x := by
  obtain ⟨Λ, _, p, f, g, hp, -, hf, hg, f1, g1, e⟩ := h
  simp only [e, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  refine Finset.sum_le_sum fun l _ => ?_
  rw [f1, g1]
  nlinarith [mul_le_mul_of_nonneg_left (ch_point (hf a l) (hf n l) (hg r l) (hg b l)) (hp l)]

/-- the state in direction `(c, s)` -/
noncomputable def dir (c s : ℝ) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![((1 + c) / 2 : ℝ), (s / 2 : ℝ); (s / 2 : ℝ), ((1 - c) / 2 : ℝ)]

theorem dir_star (c s : ℝ) : (dir c s)ᴴ = dir c s := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [dir, conjTranspose_apply, Complex.conj_ofReal]

theorem dir_sq {c s : ℝ} (h : c ^ 2 + s ^ 2 = 1) : dir c s * dir c s = dir c s := by
  have h' : ((c ^ 2 + s ^ 2 : ℝ) : ℂ) = 1 := by rw [h]; rfl
  push_cast at h'
  ext i j; fin_cases i <;> fin_cases j <;> simp [dir, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first | (ring; done) | linear_combination (1 / 4 : ℂ) * h'

/-- one factor, as a matrix on lists of length one -/
def one1 (A : Matrix (Fin 2) (Fin 2) ℂ) : Matrix (Fin 1 → Fin 2) (Fin 1 → Fin 2) ℂ := ten fun _ : Fin 1 => A

theorem one1_apply (A) (i j : Fin 1 → Fin 2) : one1 A i j = A (i 0) (j 0) := by simp [one1, ten]
theorem one1_mul (A B) : one1 A * one1 B = one1 (A * B) := ten_mul _ _
theorem one1_star (A) : (one1 A)ᴴ = one1 Aᴴ := ten_star _
theorem one1_trace (A) : (one1 A).trace = A.trace := by rw [one1, ten_trace]; simp
theorem one1_one : one1 1 = 1 := ten_one
theorem one1_inj {A B} (h : one1 A = one1 B) : A = B := by
  ext i j; have := congrFun (congrFun h fun _ => i) fun _ => j
  simpa [one1_apply] using this

theorem psd_of_proj {ι : Type} [Fintype ι] {A : Matrix ι ι ℂ} (h1 : Aᴴ = A) (h2 : A * A = A) : A.PosSemidef := by
  have := posSemidef_conjTranspose_mul_self A
  rwa [h1, h2] at this

/-- two fully linked quantum bits -/
noncomputable def link : Matrix (Fin 2 → Fin 2) (Fin 2 → Fin 2) ℂ := fun i j => if i 0 = i 1 ∧ j 0 = j 1 then 1 / 2 else 0

theorem sum_two (F : (Fin 2 → Fin 2) → ℂ) : ∑ i, F i = F ![0, 0] + F ![0, 1] + F ![1, 0] + F ![1, 1] := by
  rw [← (piFinTwoEquiv fun _ => Fin 2).symm.sum_comp, Fintype.sum_prod_type]
  simp only [Fin.sum_univ_two, piFinTwoEquiv_symm_apply]
  rw [← add_assoc]; rfl

theorem link_state : link.PosSemidef ∧ link.trace = 1 := by
  constructor
  · have hs : linkᴴ = link := by
      ext i j; simp only [link, conjTranspose_apply]
      by_cases h : i 0 = i 1 <;> by_cases h' : j 0 = j 1 <;> simp [h, h']
    refine psd_of_proj hs ?_
    ext i j; rw [Matrix.mul_apply, sum_two]
    by_cases h : i 0 = i 1 <;> by_cases h' : j 0 = j 1 <;> simp [link, h, h'] <;> norm_num
  · simp only [Matrix.trace, Matrix.diag]; rw [sum_two]; simp [link]; norm_num

theorem link_val (A B : Matrix (Fin 2) (Fin 2) ℂ) : (link * ten ![A, B]).trace =
    (A 0 0 * B 0 0 + A 0 1 * B 0 1 + A 1 0 * B 1 0 + A 1 1 * B 1 1) / 2 := by
  simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply]
  rw [sum_two]; simp only [sum_two, link, ten, Fin.prod_univ_two]
  simp; ring

variable {X : W.Exact}

/-- **Quantum bits are not local.** Some state of a pair has answers that no finite list of common hidden states gives. -/
theorem bits_not_local (h : AreBits X) : ∃ x ∈ W.Ω (W.comp W.cell W.cell), ¬ LocalPair x := by
  obtain ⟨ρ, eff, inj, im, born, bd, qu⟩ := h
  have b0 : ∀ (r : W.Read W.cell) (x : W.V), (W.val r x : ℂ) = (ρ 0 x * one1 (eff r)).trace := fun r x =>
    (born 0 (fun _ => r) x)
  have b1 : ∀ (r q : W.Read W.cell) (x : W.P), (W.val (W.joint r q) x : ℂ) = (ρ 1 x * ten ![eff r, eff q]).trace :=
    fun r q x => by
      have := born 1 ![r, q] x
      have e : (fun i => eff (![r, q] i)) = ![eff r, eff q] := by funext i; fin_cases i <;> rfl
      rw [e] at this; exact this
  -- the questions in all directions of a plane
  have S : ∀ c s : ℝ, c ^ 2 + s ^ 2 = 1 → ∃ r : W.Read W.cell, eff r = dir c s := by
    intro c s hcs
    have st : ∀ c s : ℝ, c ^ 2 + s ^ 2 = 1 → ∃ x ∈ W.K, ρ 0 x = one1 (dir c s) := fun c s h => by
      have : one1 (dir c s) ∈ ρ 0 '' W.Ω (W.chain 0) := by
        rw [im 0]
        refine ⟨psd_of_proj (by rw [one1_star, dir_star]) (by rw [one1_mul, dir_sq h]), ?_⟩
        rw [one1_trace]; simp [dir, Matrix.trace, Fin.sum_univ_two]; ring
      obtain ⟨x, hx, e⟩ := this; exact ⟨x, hx, e⟩
    obtain ⟨x, hx, ex⟩ := st c s hcs
    obtain ⟨y, hy, ey⟩ := st (-c) (-s) (by rw [neg_sq, neg_sq, hcs])
    have hsh : W.Sharp x := by
      refine ⟨hx, mem_frontier_of_stop hx hy fun ε hε hin => ?_⟩
      have h1 : ρ 0 (x + ε • (x - y)) ∈ ρ 0 '' W.Ω (W.chain 0) := ⟨_, hin, rfl⟩
      rw [im 0] at h1
      have hP : (one1 (dir (-c) (-s))).PosSemidef :=
        psd_of_proj (by rw [one1_star, dir_star]) (by rw [one1_mul, dir_sq (by rw [neg_sq, neg_sq, hcs])])
      have h2 := Qu.trace_nonneg h1.1 hP
      have t : ∀ R : W.V →ₗ[ℝ] Matrix (Fin 1 → Fin 2) (Fin 1 → Fin 2) ℂ, R x = one1 (dir c s) →
          R y = one1 (dir (-c) (-s)) → (R (x + ε • (x - y)) * one1 (dir (-c) (-s))).trace = ((-ε : ℝ) : ℂ) := by
        intro R ex ey
        have h' : ((c ^ 2 + s ^ 2 : ℝ) : ℂ) = 1 := by rw [hcs]; rfl
        push_cast at h'
        rw [map_add, map_smul, map_sub, ex, ey]
        simp only [add_mul, Matrix.smul_mul, sub_mul, one1_mul, trace_add, trace_smul, trace_sub, one1_trace]
        simp [dir, Matrix.trace, Fin.sum_univ_two, Matrix.mul_apply]
        linear_combination (-(1 / 2 : ℂ) - ε) * h'
      have := Complex.zero_le_real.1 (h2.trans_eq (t (ρ 0) ex ey))
      linarith
    exact ⟨X.e x, one1_inj ((qu x hsh).trans ex)⟩
  -- the reading "always yes" has the matrix 1
  have o : ∀ M, M ∈ {D : Matrix (Fin 1 → Fin 2) (Fin 1 → Fin 2) ℂ | D.PosSemidef ∧ D.trace = 1} →
      (M * one1 (eff (W.one _))).trace = 1 := by
    intro M hM
    have hM' : M ∈ ρ 0 '' W.Ω (W.chain 0) := by rw [im 0]; exact hM
    obtain ⟨x, hx, rfl⟩ := hM'
    refine (b0 (W.one _) x).symm.trans ?_
    have : W.val (W.one W.cell) x = 1 := by rw [W.val_one]; exact W.Ω_unit hx
    exact congrArg Complex.ofReal this
  have o' : ∀ c s : ℝ, c ^ 2 + s ^ 2 = 1 → (dir c s * eff (W.one _)).trace = 1 := fun c s h => by
    rw [← one1_trace, ← one1_mul]
    refine o _ ⟨psd_of_proj (by rw [one1_star, dir_star]) (by rw [one1_mul, dir_sq h]), ?_⟩
    rw [one1_trace]; simp [dir, Matrix.trace, Fin.sum_univ_two]; ring
  obtain ⟨x, hx, ex⟩ : ∃ x ∈ W.Ω (W.chain 1), ρ 1 x = link := by
    have : link ∈ ρ 1 '' W.Ω (W.chain 1) := by rw [im 1]; exact link_state
    obtain ⟨x, hx, e⟩ := this; exact ⟨x, hx, e⟩
  refine ⟨x, hx, fun hl => ?_⟩
  obtain ⟨a, ha⟩ := S 1 0 (by norm_num)
  obtain ⟨n, hn⟩ := S 0 1 (by norm_num)
  obtain ⟨r, hr⟩ := S (3 / 5) (-(4 / 5)) (by norm_num)
  obtain ⟨b, hb⟩ := S (3 / 5) (4 / 5) (by norm_num)
  have key := hl.bell a n r b
  have v : ∀ (r q : W.Read W.cell) (t : ℝ), ((eff r) 0 0 * (eff q) 0 0 + (eff r) 0 1 * (eff q) 0 1 +
      (eff r) 1 0 * (eff q) 1 0 + (eff r) 1 1 * (eff q) 1 1) / 2 = (t : ℂ) → W.val (W.joint r q) x = t := fun r q t e => by
    have := b1 r q x
    rw [ex, link_val, e] at this; exact_mod_cast this
  have o1 := o' 1 0 (by norm_num)
  have o2 := o' (3 / 5) (4 / 5) (by norm_num)
  have tr2 : ∀ (c s : ℝ) (E : Matrix (Fin 2) (Fin 2) ℂ), (dir c s * E).trace =
      dir c s 0 0 * E 0 0 + dir c s 0 1 * E 0 1 + dir c s 1 0 * E 1 0 + dir c s 1 1 * E 1 1 := fun c s E => by
    have e : dir c s 1 0 = dir c s 0 1 := rfl
    rw [e]; simp only [Matrix.trace, Matrix.diag, Fin.sum_univ_two, Matrix.mul_apply, e]; ring
  rw [tr2] at o1 o2
  rw [v a r (2 / 5) (by rw [ha, hr]; simp [dir]; norm_num), v a b (2 / 5) (by rw [ha, hb]; simp [dir]; norm_num),
    v n b (9 / 20) (by rw [hn, hb]; simp [dir]; norm_num), v n r (1 / 20) (by rw [hn, hr]; simp [dir]; norm_num),
    v a (W.one _) (1 / 2) (by rw [ha, o1]; norm_num),
    v (W.one _) b (1 / 2) (by
      rw [hb]
      have : ∀ E F : Matrix (Fin 2) (Fin 2) ℂ, (E 0 0 * F 0 0 + E 0 1 * F 0 1 + E 1 0 * F 1 0 + E 1 1 * F 1 1) =
        F 0 0 * E 0 0 + F 0 1 * E 0 1 + F 1 0 * E 1 0 + F 1 1 * E 1 1 := fun E F => by ring
      rw [this, o2]; norm_num)] at key
  norm_num at key

variable {Z : W.Labels}

/-- **No local whole meets the conditions with a gradual record.** -/
theorem gradual_not_local (H : Common W Z) {b : W.V} (hb : W.Sharp b) (g : Record H.X b)
    (hg : Coherent Z g.toContact) (γ : Gradual H.X b g.toContact) (h : CountAlike W Z) :
    ∃ x ∈ W.Ω (W.comp W.cell W.cell), ¬ LocalPair x := bits_not_local (bits_of_gradual H hb g hg γ h).2

/-- **No local whole meets the six conditions.** -/
theorem facts_not_local (H : Common W Z) (hs : StrongLink Z H.X) (h3 : ThreeEven H.X) (h : CountAlike W Z) :
    ∃ x ∈ W.Ω (W.comp W.cell W.cell), ¬ LocalPair x := bits_not_local (two_facts_rules H hs h3 h)

end World
end OIBridge.Cells

#print axioms OIBridge.Cells.World.prod_local
#print axioms OIBridge.Cells.World.bits_not_local
#print axioms OIBridge.Cells.World.gradual_not_local
#print axioms OIBridge.Cells.World.facts_not_local
