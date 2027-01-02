import ClosureFull
/-! LX: the class of sums of products meets all hypotheses of FX's `ClosureFull.strong` and `no_partner` (and F2's `strong`), (second part: `Model145.lean`). -/
open Finset
namespace ClosureFull
/-- sums of products: D i j = Σ over k of star (f k i) * f k j -/
def Sums (ι : Type) [Fintype ι] (D : ι → ι → ℂ) : Prop := ∃ (K : Type) (_ : Fintype K) (f : K → ι → ℂ), ∀ i j, D i j = ∑ k, star (f k i) * f k j
theorem sums_closed : Closed Sums where
  herm := by
    rintro ι _ D ⟨K, _, f, h⟩ i j; rw [h, h, star_sum]; exact sum_congr rfl fun k _ => by rw [star_mul', star_star, mul_comm]
  pos := by
    rintro ι _ _ D ⟨K, _, f, h⟩ E
    have l : B D (ind E) (ind E) = ∑ i, ∑ j, ∑ k, (ind E i : ℂ) * (star (f k i) * f k j) * ind E j := by simp only [B, h, mul_sum, sum_mul]
    have e : B D (ind E) (ind E) = ∑ k, star (∑ i, (ind E i : ℂ) * f k i) * ∑ i, (ind E i : ℂ) * f k i := by
      rw [l]; simp only [star_sum, sum_mul_sum]
      symm; rw [sum_comm]; refine sum_congr rfl fun i _ => ?_
      rw [sum_comm]; refine sum_congr rfl fun j _ => sum_congr rfl fun k _ => ?_
      simp only [star_mul', Complex.star_def, Complex.conj_ofReal]; ring
    rw [e, Complex.re_sum]; refine sum_nonneg fun k _ => ?_
    rw [Complex.star_def, mul_comm, Complex.mul_conj, Complex.ofReal_re]; exact Complex.normSq_nonneg _
  comp := by
    rintro ι κ _ _ D W ⟨K, _, f, h⟩ ⟨L, _, g, l⟩
    refine ⟨K × L, inferInstance, fun q p => f q.1 p.1 * g q.2 p.2, fun p q => ?_⟩
    simp only [tens, h, l, sum_mul_sum, Fintype.sum_prod_type, star_mul']
    exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
theorem sums_eq {ι : Type} [Fintype ι] {D E : ι → ι → ℂ} (h : ∀ i j, D i j = E i j) (e : Sums ι E) : Sums ι D := by
  obtain ⟨K, i, f, k⟩ := e; exact ⟨K, i, f, fun a b => by rw [h, k]⟩
theorem sums_sq {ι : Type} [Fintype ι] (c : ℝ) (hc : 0 ≤ c) (g : ι → ℝ) : Sums ι fun i j => ((c * (g i * g j) : ℝ) : ℂ) :=
  ⟨Unit, inferInstance, fun _ i => ((√c * g i : ℝ) : ℂ), fun i j => by
    simp only [univ_unique, sum_singleton]; rw [Complex.star_def, Complex.conj_ofReal, ← Complex.ofReal_mul]; congr 1
    linear_combination (-(g i * g j)) * Real.mul_self_sqrt hc⟩
theorem sums_add {ι : Type} [Fintype ι] {D E : ι → ι → ℂ} (d : Sums ι D) (e : Sums ι E) : Sums ι fun i j => D i j + E i j := by
  obtain ⟨K, _, f, k⟩ := d; obtain ⟨L, _, g, l⟩ := e
  exact ⟨K ⊕ L, inferInstance, Sum.elim f g, fun i j => by simp only [k, l, Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr]⟩
def pm (b : Bool) : ℂ := if b then 1 else -1
/-- the class contains a case of destructive interference: two ways with amplitudes 1 and -1 -/
theorem sums_dark : Sums Bool (fun i j => star (pm i) * pm j) ∧ Disjoint ({true} : Finset Bool) {false} ∧ Dark (fun i j => star (pm i) * pm j) {true} {false} :=
  ⟨⟨Unit, inferInstance, fun _ => pm, fun i j => by simp⟩, by decide, by simp [Dark, B, ind, pm]⟩
end ClosureFull
#print axioms ClosureFull.sums_closed
#print axioms ClosureFull.sums_dark
