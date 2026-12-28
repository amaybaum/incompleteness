import Mathlib.Analysis.Convex.Combination
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Tactic

/-! # An undoable decision about a record leaves no finite list of complete states: the core

`K` is the body of states of one cell, `a` and `a'` the two states with a certain answer to a question
`e`, `n` and `n'` two states with the same even mixture: `n = (a + a') / 2 + v`, `n' = (a + a') / 2 - v`.
A *filter* `F y` is what happens to a cell `x` when a decision about its record is taken by a control cell
in state `y`, and two readings on the control and on the recorder come out right. It is linear in `y` and
in `x`, and it takes states to multiples of states. `Filters` lists its values, with a number `p`; the
note `A-decide` derives them from an undoable record and an undoable decision.

* `run`: repeated filters.
* `no_corner`: states `a + (p/2)^k a' + 2 p^k v`, up to a factor, belong to `K` for every `k`.
* `not_finite_hull`: `K` is not the convex hull of finitely many states. -/
namespace OIBridge.Decide
open Set
variable {V : Type*} [AddCommGroup V] [Module ℝ V]

/-- the values of the filters of an undoable decision -/
structure Filters (K : Set V) (e u : V →ₗ[ℝ] ℝ) (a a' v : V) (p : ℝ) where
  F : V →ₗ[ℝ] V →ₗ[ℝ] V
  /-- states go to multiples of states -/
  pos : ∀ y ∈ K, ∀ x ∈ K, ∃ t : ℝ, 0 ≤ t ∧ ∃ z ∈ K, F y x = t • z
  /-- total probability -/
  unit : ∀ x ∈ K, u x = 1
  chance : ∀ x ∈ K, 0 ≤ e x ∧ e x ≤ 1
  /-- the certain answers belong to one state each -/
  yes : e a = 1
  no : e a' = 0
  yes_only : ∀ x ∈ K, e x = 1 → x = a
  ua : a ∈ K
  ua' : a' ∈ K
  n_mem : (1 / 2 : ℝ) • (a + a') + v ∈ K
  n'_mem : (1 / 2 : ℝ) • (a + a') - v ∈ K
  half : e v = 0
  ne : v ≠ 0
  hp : 0 < p
  n_a : F ((1 / 2 : ℝ) • (a + a') + v) a = a
  n_a' : F ((1 / 2 : ℝ) • (a + a') + v) a' = (p / 2) • a'
  n_v : F ((1 / 2 : ℝ) • (a + a') + v) v = p • v

variable {K : Set V} {e u : V →ₗ[ℝ] ℝ} {a a' v : V} {p : ℝ}

theorem Filters.run (f : Filters K e u a a' v p) (k : ℕ) : ∃ t : ℝ, 0 ≤ t ∧ ∃ z ∈ K,
    (1 / 2 : ℝ) • a + (1 / 2 * (p / 2) ^ k) • a' + p ^ k • v = t • z := by
  induction k with
  | zero => exact ⟨1, zero_le_one, _, f.n_mem, by simp only [pow_zero, mul_one, one_smul]; module⟩
  | succ k ih =>
    obtain ⟨t, ht, z, hz, e1⟩ := ih
    obtain ⟨s, hs, w, hw, e2⟩ := f.pos _ f.n_mem z hz
    refine ⟨t * s, mul_nonneg ht hs, w, hw, ?_⟩
    have ga := f.n_a
    have ga' := f.n_a'
    have gv := f.n_v
    generalize f.F ((1 / 2 : ℝ) • (a + a') + v) = G at ga ga' gv e2
    have h := congrArg G e1
    simp only [map_add, map_smul, ga, ga', gv, e2, smul_smul] at h
    rw [← h]
    congr 2 <;> ring_nf

/-- **States that come close to `a` from the side.** -/
theorem Filters.no_corner (f : Filters K e u a a' v p) (k : ℕ) :
    (1 + (p / 2) ^ k)⁻¹ • (a + (p / 2) ^ k • a' + (2 * p ^ k) • v) ∈ K := by
  obtain ⟨t, ht, z, hz, h⟩ := f.run k
  have hq : 0 < (p / 2) ^ k := pow_pos (by linarith [f.hp]) k
  have huv : u v = 0 := by
    have h1 := f.unit _ f.n_mem
    rw [map_add, map_smul, map_add, f.unit _ f.ua, f.unit _ f.ua', smul_eq_mul] at h1
    linarith
  have ht' : t = 1 / 2 + 1 / 2 * (p / 2) ^ k := by
    have := congrArg u h
    simp only [map_add, map_smul, smul_eq_mul, f.unit _ f.ua, f.unit _ f.ua', huv, f.unit z hz] at this
    linarith
  convert hz using 1
  have h2 : (1 + (p / 2) ^ k) • z = a + (p / 2) ^ k • a' + (2 * p ^ k) • v := by
    calc (1 + (p / 2) ^ k) • z = (2 : ℝ) • (t • z) := by rw [ht', smul_smul]; congr 1; ring
      _ = _ := by rw [← h]; module
  rw [← h2, smul_smul, inv_mul_cancel₀ (by positivity), one_smul]

/-- **No finite list.** The body of states is not the set of mixtures of finitely many states. -/
theorem Filters.not_finite_hull (f : Filters K e u a a' v p) (S : Finset V) : K ≠ convexHull ℝ (S : Set V) := by
  classical
  intro hK
  have hS : ∀ s ∈ S, s ∈ K := fun s hs => hK ▸ subset_convexHull ℝ _ hs
  -- a linear functional that sees `v`
  obtain ⟨φ, hφ⟩ : ∃ φ : V →ₗ[ℝ] ℝ, φ v ≠ 0 := by
    by_contra h; push Not at h
    exact f.ne ((Module.forall_dual_apply_eq_zero_iff ℝ v).1 h)
  -- on every corner the sideways distance is at most `C` times the chance of "no"
  obtain ⟨C, hC0, hC⟩ : ∃ C : ℝ, 0 ≤ C ∧ ∀ s ∈ S, |φ (s - a)| ≤ C * (1 - e s) := by
    refine ⟨∑ s ∈ S, |φ (s - a)| / (1 - e s), Finset.sum_nonneg fun s hs =>
      div_nonneg (abs_nonneg _) (by linarith [(f.chance s (hS s hs)).2]), fun s hs => ?_⟩
    by_cases h1 : e s = 1
    · rw [f.yes_only s (hS s hs) h1]; simp [f.yes]
    · have h2 : 0 < 1 - e s := by
        have := (f.chance s (hS s hs)).2
        exact sub_pos.2 (lt_of_le_of_ne this h1)
      rw [← div_le_iff₀ h2]
      exact Finset.single_le_sum (f := fun s => |φ (s - a)| / (1 - e s)) (fun x hx =>
        div_nonneg (abs_nonneg _) (by linarith [(f.chance x (hS x hx)).2])) hs
  have hall : ∀ x ∈ K, |φ (x - a)| ≤ C * (1 - e x) := by
    intro x hx
    rw [hK] at hx
    have hc : Convex ℝ {x | |φ (x - a)| ≤ C * (1 - e x)} := by
      intro x hx y hy s t hs ht hst
      simp only [mem_ofPred_eq] at hx hy ⊢
      have h1 : φ (s • x + t • y - a) = s * φ (x - a) + t * φ (y - a) := by
        have : s • x + t • y - a = s • (x - a) + t • (y - a) := by
          have h' : a = (s + t) • a := by rw [hst, one_smul]
          conv_lhs => rw [h']
          module
        rw [this, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
      have h2 : C * (1 - e (s • x + t • y)) = s * (C * (1 - e x)) + t * (C * (1 - e y)) := by
        rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
        have h' : t = 1 - s := by linarith
        rw [h']; ring
      rw [h1, h2]
      refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
      · rw [abs_mul, abs_of_nonneg hs]; exact mul_le_mul_of_nonneg_left hx hs
      · rw [abs_mul, abs_of_nonneg ht]; exact mul_le_mul_of_nonneg_left hy ht
    exact convexHull_min hC hc hx
  -- the states near `a` break this bound
  have key : ∀ k : ℕ, 2 * |φ v| ≤ (C + |φ (a' - a)|) * (1 / 2 : ℝ) ^ k := by
    intro k
    have hq : 0 < (p / 2) ^ k := pow_pos (by linarith [f.hp]) k
    have h := hall _ (f.no_corner k)
    have e1 : (1 + (p / 2) ^ k)⁻¹ • (a + (p / 2) ^ k • a' + (2 * p ^ k) • v) - a =
        (1 + (p / 2) ^ k)⁻¹ • ((p / 2) ^ k • (a' - a) + (2 * p ^ k) • v) := by
      have h' : a = (1 + (p / 2) ^ k)⁻¹ • ((1 + (p / 2) ^ k) • a) := by
        rw [smul_smul, inv_mul_cancel₀ (by positivity), one_smul]
      conv_lhs => rw [sub_eq_add_neg]; arg 2; rw [h']
      module
    have e2 : 1 - e ((1 + (p / 2) ^ k)⁻¹ • (a + (p / 2) ^ k • a' + (2 * p ^ k) • v)) = (1 + (p / 2) ^ k)⁻¹ * (p / 2) ^ k := by
      simp only [map_add, map_smul, smul_eq_mul, f.yes, f.no, f.half]
      field_simp; ring
    rw [e1, e2, map_smul, smul_eq_mul, abs_mul, abs_of_pos (inv_pos.2 (by positivity : (0 : ℝ) < 1 + (p / 2) ^ k)),
      mul_left_comm] at h
    have h3 := le_of_mul_le_mul_left h (inv_pos.2 (by positivity : (0 : ℝ) < 1 + (p / 2) ^ k))
    rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul] at h3
    have hpk : 0 < p ^ k := pow_pos f.hp k
    have h4 : 2 * p ^ k * |φ v| - (p / 2) ^ k * |φ (a' - a)| ≤ |(p / 2) ^ k * φ (a' - a) + 2 * p ^ k * φ v| := by
      have := abs_sub_abs_le_abs_sub (2 * p ^ k * φ v) (-((p / 2) ^ k * φ (a' - a)))
      rw [abs_neg, abs_mul (2 * p ^ k), abs_mul ((p / 2) ^ k), abs_of_pos (by positivity : 0 < 2 * p ^ k), abs_of_pos hq, sub_neg_eq_add, add_comm (2 * p ^ k * φ v)] at this
      exact this
    have h5 : (p / 2) ^ k = p ^ k * (1 / 2) ^ k := by rw [← mul_pow]; congr 1; ring
    rw [h5] at h3 h4
    have h6 : p ^ k * (2 * |φ v|) ≤ p ^ k * ((C + |φ (a' - a)|) * (1 / 2 : ℝ) ^ k) := by nlinarith
    exact le_of_mul_le_mul_left h6 hpk
  have lim : Filter.Tendsto (fun k : ℕ => (C + |φ (a' - a)|) * (1 / 2 : ℝ) ^ k) Filter.atTop (nhds 0) := by
    have := (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num) (by norm_num)).const_mul (C + |φ (a' - a)|)
    simpa using this
  have := ge_of_tendsto' lim key
  exact hφ (abs_eq_zero.1 (le_antisymm (by linarith) (abs_nonneg _)))

end OIBridge.Decide

#print axioms OIBridge.Decide.Filters.no_corner
#print axioms OIBridge.Decide.Filters.not_finite_hull
