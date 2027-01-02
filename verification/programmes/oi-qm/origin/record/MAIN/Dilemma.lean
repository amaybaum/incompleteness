import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.CharP.Basic
/-! Second-order law on a graph: `next i = P i (neighbours of i) - before i`, digits in a field with `p` values.
`P i` only contains neighbours of `i` (no self-term). Pairing kept = influences are mutual:
`∂ P i / ∂ x j = ∂ P j / ∂ x i`. If neighbours never share a neighbour (cubic lattice, any graph without triangles),
every monomial of every `P i` has degree at most 1: the law is linear (affine). -/
namespace Dilemma
open MvPolynomial Finsupp
variable {ι : Type*} [DecidableEq ι] {p : ℕ} [Fact p.Prime]

theorem coeff_der (P : MvPolynomial ι (ZMod p)) (j : ι) (m : ι →₀ ℕ) :
    coeff m (pderiv j P) = (m j + 1 : ℕ) * coeff (m + single j 1) P := by
  induction P using MvPolynomial.induction_on' with
  | monomial u a =>
    rw [pderiv_monomial, coeff_monomial, coeff_monomial]
    by_cases h : u = m + single j 1
    · subst h; simp [mul_comm]
    · rw [if_neg h, mul_zero]
      by_cases h0 : u j = 0
      · simp [h0]
      · rw [if_neg]
        intro e; apply h
        rw [← e]; ext k
        by_cases hk : j = k
        · subst hk; simp; omega
        · simp [hk]
  | add P Q hP hQ => simp only [map_add, coeff_add, hP, hQ, mul_add]

theorem mutual_forces_linear (N : ι → Set ι) (P : ι → MvPolynomial ι (ZMod p))
    (local_ : ∀ (i : ι) (m : ι →₀ ℕ), coeff m (P i) ≠ 0 → ∀ k, m k ≠ 0 → k ∈ N i)
    (reduced : ∀ (i : ι) (m : ι →₀ ℕ), coeff m (P i) ≠ 0 → ∀ k, m k < p)
    (recip : ∀ i j, pderiv j (P i) = pderiv i (P j))
    (noTriangle : ∀ i j k, j ∈ N i → k ∈ N i → k ∉ N j) :
    ∀ (i : ι) (m : ι →₀ ℕ), coeff m (P i) ≠ 0 → ∀ j k : ι, m j ≠ 0 → (m - single j 1 : ι →₀ ℕ) k = 0 := by
  intro i m hm j k hj
  by_contra hk
  have hji : j ∈ N i := local_ i m hm j hj
  have hkm : m k ≠ 0 := by
    intro h; apply hk; simp [h]
  have hki : k ∈ N i := local_ i m hm k hkm
  have back : (m - single j 1 + single j 1 : ι →₀ ℕ) = m := by
    ext l; by_cases h : j = l
    · subst h; simp; omega
    · simp [h]
  have h1 := coeff_der (P i) j (m - single j 1)
  rw [back] at h1
  have e : (m - single j 1 : ι →₀ ℕ) j + 1 = m j := by simp; omega
  have ne : coeff (m - single j 1) (pderiv j (P i)) ≠ 0 := by
    rw [h1, e]
    refine mul_ne_zero ?_ hm
    intro z
    rw [ZMod.natCast_eq_zero_iff] at z
    exact absurd (Nat.le_of_dvd (by omega) z) (by have := reduced i m hm j; omega)
  rw [recip i j, coeff_der] at ne
  have h2 := right_ne_zero_of_mul ne
  refine noTriangle i j k hji hki (local_ j _ h2 k ?_)
  rw [Finsupp.add_apply]; omega

/-- the same in plain form: `P i` is a constant plus multiples of single neighbours -/
theorem linear_form (N : ι → Set ι) (P : ι → MvPolynomial ι (ZMod p))
    (local_ : ∀ (i : ι) (m : ι →₀ ℕ), coeff m (P i) ≠ 0 → ∀ k, m k ≠ 0 → k ∈ N i)
    (reduced : ∀ (i : ι) (m : ι →₀ ℕ), coeff m (P i) ≠ 0 → ∀ k, m k < p)
    (recip : ∀ i j, pderiv j (P i) = pderiv i (P j))
    (noTriangle : ∀ i j k, j ∈ N i → k ∈ N i → k ∉ N j) (i : ι) (m : ι →₀ ℕ) (hm : coeff m (P i) ≠ 0) :
    m = 0 ∨ ∃ j ∈ N i, m = single j 1 := by
  by_cases h : m = 0
  · exact .inl h
  · obtain ⟨j, hj⟩ := Finsupp.ne_iff.mp h
    have hj : m j ≠ 0 := by simpa using hj
    refine .inr ⟨j, local_ i m hm j hj, ?_⟩
    ext k
    have := mutual_forces_linear N P local_ reduced recip noTriangle i m hm j k hj
    rw [Finsupp.tsub_apply] at this
    by_cases hk : j = k
    · subst hk; simp at this ⊢; omega
    · simp [hk] at this ⊢; omega

/-- **Control: with triangles it fails.** Three sites, all neighbours: `P i` = product of the two others. -/
theorem control_triangle : ∀ i j : Fin 3,
    pderiv j ((![X 1 * X 2, X 0 * X 2, X 0 * X 1] : Fin 3 → MvPolynomial (Fin 3) (ZMod p)) i)
      = pderiv i ((![X 1 * X 2, X 0 * X 2, X 0 * X 1] : Fin 3 → MvPolynomial (Fin 3) (ZMod p)) j) := by
  intro i j; fin_cases i <;> fin_cases j <;> simp [pderiv_X]
end Dilemma
#print axioms Dilemma.mutual_forces_linear
#print axioms Dilemma.linear_form
#print axioms Dilemma.coeff_der
#print axioms Dilemma.control_triangle
