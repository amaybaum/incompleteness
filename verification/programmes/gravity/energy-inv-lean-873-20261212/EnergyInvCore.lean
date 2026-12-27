import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.MonoidAlgebra.MapDomain
import Mathlib.Algebra.MonoidAlgebra.NoZeroDivisors
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# ENERGY-INV algebraic core: no translation eigen-patterns of the dual map

Module 1 of the #873 Workstream B plan (ENERGY-INV D2 and D4).

`AddMonoidAlgebra K (Fin d → ℤ)` is the Laurent polynomial ring `K[x₁^{±1}, …, x_d^{±1}]`;
`mono y` is the monomial `x^y`, and `e j` is the `j`-th unit vector of `ℤ^d`.
`axisA α = α ∑_j (x_j + x_j⁻¹)`, and `Fhat α = !![0, -1; 1, axisA α]` is the dual map
`F̂(a, b) = (-b, a + A b)` acting on dual patterns `κ : Fin 2 → K[ℤ^d]` by `mulVec`.

Main results.
* `Fhat_det` (A-1), `Fhat_mulVec_injective` (A-2).
* `coeff_trace_pow_axis` (A-3): the trace of `F̂ⁿ`, `n ≥ 1`, has coefficient `αⁿ` at
  `±n e_j`.
* `trace_eq_of_eigenpattern` (A-4): a determinant-one matrix over a domain with a nonzero
  eigen-pattern of eigenvalue `x^y` has trace `x^y + x^{-y}`.
* `no_eigenpattern_domain` (A-5, D2 over any integral domain, `d ≥ 2`, `α ≠ 0`),
  `no_eigenpattern_prime` (A-5p, `K = ZMod p`).
* `no_eigenpattern_zmod` (A-6, D4: `ZMod q`, `α` a unit), by reduction of a `p`-torsion multiple.
* `no_finite_orbit_zmod` (A-7): `F̂ⁿκ ≠ x^y F̂ᵐκ` for `m < n` and `κ ≠ 0`.
* Controls `control_C1` (d = 1), `control_C2` (α = 0), `control_C3` (q = 6, α = 2).

These are statements about Laurent polynomial matrices. They do not mention densities, totals or
energy, and they do not identify any quantity with a physical energy.
-/

noncomputable section

open Matrix AddMonoidAlgebra

namespace EnergyInvCore

variable {K : Type*} [CommRing K] {d n : ℕ}

/-! ## Objects -/

/-- The monomial `x^y`. -/
def mono (y : Fin d → ℤ) : AddMonoidAlgebra K (Fin d → ℤ) := single y 1

/-- The `j`-th unit vector of `ℤ^d`. -/
def e (j : Fin d) : Fin d → ℤ := Pi.single j 1

/-- `A = α ∑_j (x_j + x_j⁻¹)`. -/
def axisA (α : K) : AddMonoidAlgebra K (Fin d → ℤ) :=
  ∑ j, (single (e j) α + single (-e j) α)

/-- The dual map `F̂ = [[0, -1], [1, A]]`. -/
def Fhat (α : K) : Matrix (Fin 2) (Fin 2) (AddMonoidAlgebra K (Fin d → ℤ)) :=
  !![0, -1; 1, axisA α]

/-- The inverse of `F̂`. -/
def FhatInv (α : K) : Matrix (Fin 2) (Fin 2) (AddMonoidAlgebra K (Fin d → ℤ)) :=
  !![axisA α, 1; -1, 0]

lemma e_apply (j k : Fin d) : e j k = if k = j then 1 else 0 := by
  simp [e, Pi.single_apply]

lemma smul_e_apply (c : ℤ) (j k : Fin d) : (c • e j) k = if k = j then c else 0 := by
  simp [e, Pi.single_apply]

lemma mono_neg_mul_mono (y : Fin d → ℤ) :
    (mono (-y) : AddMonoidAlgebra K (Fin d → ℤ)) * mono y = 1 := by
  simp [mono, single_mul_single, one_def]

/-! ## A-1, A-2 -/

/-- A-1: `det F̂ = 1`. -/
theorem Fhat_det (α : K) : (Fhat (d := d) α).det = 1 := by
  simp [Fhat, det_fin_two_of]

lemma FhatInv_mul (α : K) : FhatInv (d := d) α * Fhat α = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [FhatInv, Fhat, Matrix.mul_apply, Fin.sum_univ_two]

lemma Fhat_mul_inv (α : K) : Fhat (d := d) α * FhatInv α = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [FhatInv, Fhat, Matrix.mul_apply, Fin.sum_univ_two]

/-- A-2: `F̂` acts injectively on dual patterns. -/
theorem Fhat_mulVec_injective (α : K) : Function.Injective (Fhat (d := d) α).mulVec := by
  intro u v huv
  have h := congrArg (FhatInv (d := d) α).mulVec huv
  simpa [mulVec_mulVec, FhatInv_mul] using h

lemma Fhat_pow_mulVec_injective (α : K) (m : ℕ) :
    Function.Injective (Fhat (d := d) α ^ m).mulVec := by
  have hc : Commute (FhatInv (d := d) α) (Fhat α) :=
    (FhatInv_mul α).trans (Fhat_mul_inv α).symm
  have h1 : (FhatInv (d := d) α) ^ m * Fhat α ^ m = 1 := by
    rw [← hc.mul_pow, FhatInv_mul, one_pow]
  intro u v huv
  have h := congrArg ((FhatInv (d := d) α) ^ m).mulVec huv
  simpa [mulVec_mulVec, h1] using h

/-! ## A-3: the monomial count -/

/-- `Top s j k f`: every support point `m` of `f` has `s * m j ≤ k`. -/
def Top (s : ℤ) (j : Fin d) (k : ℤ) (f : AddMonoidAlgebra K (Fin d → ℤ)) : Prop :=
  ∀ m, k < s * m j → f.coeff m = 0

section Top

variable {s : ℤ} {j : Fin d}

lemma top_zero (k : ℤ) : Top (K := K) s j k 0 := fun _ _ => rfl

lemma top_mono {k k' : ℤ} {f : AddMonoidAlgebra K (Fin d → ℤ)} (hk : k ≤ k')
    (hf : Top s j k f) : Top s j k' f :=
  fun m hm => hf m (lt_of_le_of_lt hk hm)

lemma top_add {k : ℤ} {f g : AddMonoidAlgebra K (Fin d → ℤ)} (hf : Top s j k f)
    (hg : Top s j k g) : Top s j k (f + g) := by
  intro m hm
  simp [coeff_add, hf m hm, hg m hm]

lemma top_neg {k : ℤ} {f : AddMonoidAlgebra K (Fin d → ℤ)} (hf : Top s j k f) :
    Top s j k (-f) := by
  intro m hm
  simp [coeff_neg, hf m hm]

lemma top_single (m0 : Fin d → ℤ) (c : K) : Top s j (s * m0 j) (single m0 c) := by
  intro m hm
  rw [coeff_single, Finsupp.single_apply, if_neg]
  rintro rfl
  exact lt_irrefl _ hm

lemma top_one : Top (K := K) s j 0 1 := by
  rw [one_def]
  simpa using top_single (K := K) (s := s) (j := j) 0 1

lemma top_mul {k k' : ℤ} {f g : AddMonoidAlgebra K (Fin d → ℤ)} (hf : Top s j k f)
    (hg : Top s j k' g) : Top s j (k + k') (f * g) := by
  classical
  intro m hm
  by_contra hne
  have hmem := support_coeff_mul_subset f g (Finsupp.mem_support_iff.mpr hne)
  obtain ⟨a, ha, b, hb, rfl⟩ := Finset.mem_add.mp hmem
  have ha' : s * a j ≤ k := by
    by_contra h
    exact (Finsupp.mem_support_iff.mp ha) (hf a (lt_of_not_ge h))
  have hb' : s * b j ≤ k' := by
    by_contra h
    exact (Finsupp.mem_support_iff.mp hb) (hg b (lt_of_not_ge h))
  have : s * (a + b) j = s * a j + s * b j := by simp [mul_add]
  linarith

lemma top_sum {ι : Type*} (t : Finset ι) {k : ℤ} (f : ι → AddMonoidAlgebra K (Fin d → ℤ))
    (hf : ∀ i ∈ t, Top s j k (f i)) : Top s j k (∑ i ∈ t, f i) :=
  Finset.sum_induction f (Top s j k) (fun _ _ => top_add) (top_zero k) hf

/-- Entries of `P * F̂`. -/
lemma mul_Fhat_apply (α : K) (P : Matrix (Fin 2) (Fin 2) (AddMonoidAlgebra K (Fin d → ℤ))) :
    (P * Fhat α : Matrix (Fin 2) (Fin 2) _) 0 0 = P 0 1 ∧
    (P * Fhat α : Matrix (Fin 2) (Fin 2) _) 0 1 = -P 0 0 + P 0 1 * axisA α ∧
    (P * Fhat α : Matrix (Fin 2) (Fin 2) _) 1 0 = P 1 1 ∧
    (P * Fhat α : Matrix (Fin 2) (Fin 2) _) 1 1 = -P 1 0 + P 1 1 * axisA α := by
  simp [Fhat, Matrix.mul_apply, Fin.sum_univ_two]

lemma s_mul_smul_e (c : ℤ) : s * (c • e j) j = s * c := by
  simp [e]

variable (hs : s = 1 ∨ s = -1)
include hs

lemma top_axisA (α : K) : Top s j 1 (axisA (d := d) α) := by
  refine top_sum _ _ (fun i _ => top_add ?_ ?_)
  · refine top_mono ?_ (top_single _ _)
    rw [e_apply]; split_ifs <;> rcases hs with rfl | rfl <;> norm_num
  · refine top_mono ?_ (top_single _ _)
    rw [Pi.neg_apply, e_apply]; split_ifs <;> rcases hs with rfl | rfl <;> norm_num

lemma axisA_coeff_eq_zero (α : K) (b : Fin d → ℤ) (hb : s * b j = 1) (hne : b ≠ s • e j) :
    (axisA (d := d) α).coeff b = 0 := by
  classical
  rw [axisA, coeff_sum, Finset.sum_apply']
  refine Finset.sum_eq_zero (fun i _ => ?_)
  rw [coeff_add, Finsupp.add_apply, coeff_single, coeff_single, Finsupp.single_apply,
    Finsupp.single_apply]
  split_ifs with h1 h2 h2
  · exfalso; subst h1
    have := congrFun h2 i; simp [e] at this
  · exfalso; subst h1
    by_cases hij : i = j
    · subst hij; simp [e] at hb; subst hb; simp at hne
    · simp [e, Ne.symm hij] at hb
  · exfalso; subst h2
    by_cases hij : i = j
    · subst hij
      simp [e] at hb
      have : s = -1 := by linarith
      subst this; simp [neg_smul] at hne
    · simp [e, Ne.symm hij] at hb
  · simp

lemma axisA_coeff_axis (α : K) : (axisA (d := d) α).coeff (s • e j) = α := by
  classical
  rw [axisA, coeff_sum, Finset.sum_apply', Finset.sum_eq_single j]
  · rcases hs with rfl | rfl
    · rw [coeff_add, Finsupp.add_apply, coeff_single, coeff_single, Finsupp.single_apply,
        Finsupp.single_apply, if_pos (by simp), if_neg]
      · simp
      · intro h; have := congrFun h j; simp [e] at this
    · rw [coeff_add, Finsupp.add_apply, coeff_single, coeff_single, Finsupp.single_apply,
        Finsupp.single_apply, if_neg, if_pos (by simp)]
      · simp
      · intro h; have := congrFun h j; simp [e] at this
  · intro i _ hij
    rw [coeff_add, Finsupp.add_apply, coeff_single, coeff_single, Finsupp.single_apply,
      Finsupp.single_apply, if_neg, if_neg]
    · simp
    · intro h; have := congrFun h i; simp [e, hij] at this
    · intro h; have := congrFun h i; simp [e, hij] at this
  · simp

/-- The induction for A-3: degree bounds on the entries of `F̂ⁿ` in the direction `s e_j`, and
the extremal coefficient of the `(1,1)` entry. -/
lemma Fhat_pow_top (α : K) (n : ℕ) (hn : 1 ≤ n) :
    Top s j ((n : ℤ) - 2) ((Fhat (d := d) α ^ n) 0 0) ∧
    Top s j ((n : ℤ) - 1) ((Fhat (d := d) α ^ n) 0 1) ∧
    Top s j ((n : ℤ) - 1) ((Fhat (d := d) α ^ n) 1 0) ∧
    Top s j (n : ℤ) ((Fhat (d := d) α ^ n) 1 1) ∧
    ((Fhat (d := d) α ^ n) 1 1).coeff (((n : ℤ) * s) • e j) = α ^ n := by
  have hs2 : s * s = 1 := by rcases hs with rfl | rfl <;> norm_num
  induction n, hn using Nat.le_induction with
  | base =>
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · simpa [Fhat] using top_zero (K := K) (s := s) (j := j) (-1)
    · simpa [Fhat] using top_neg (top_one (K := K) (s := s) (j := j))
    · simpa [Fhat] using top_one (K := K) (s := s) (j := j)
    · simpa [Fhat] using top_axisA hs α
    · simpa [Fhat] using axisA_coeff_axis hs α
  | succ n hn ih =>
    obtain ⟨h00, h01, h10, h11, hc⟩ := ih
    obtain ⟨e00, e01, e10, e11⟩ := mul_Fhat_apply α (Fhat (d := d) α ^ n)
    rw [pow_succ (Fhat (d := d) α) n, e00, e01, e10, e11]
    simp only [Nat.cast_add, Nat.cast_one]
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · exact top_mono (by linarith) h01
    · refine top_add (top_mono (by linarith) (top_neg h00)) ?_
      exact top_mono (by linarith) (top_mul h01 (top_axisA hs α))
    · exact top_mono (by linarith) h11
    · refine top_add (top_mono (by linarith) (top_neg h10)) ?_
      exact top_mono (by linarith) (top_mul h11 (top_axisA hs α))
    · have hpt : (((n : ℤ) + 1) * s) • e j = ((n : ℤ) * s) • e j + s • e j := by
        rw [add_mul, one_mul, add_smul]
      have q1 : s * ((((n : ℤ) + 1) * s) • e j) j = (n : ℤ) + 1 := by
        rw [s_mul_smul_e]; linear_combination ((n : ℤ) + 1) * hs2
      rw [coeff_add, Finsupp.add_apply, coeff_neg, Finsupp.neg_apply,
        h10 ((((n : ℤ) + 1) * s) • e j) (by rw [q1]; linarith), neg_zero, zero_add, hpt]
      have huniq : UniqueAdd ((Fhat (d := d) α ^ n) 1 1).coeff.support
          (axisA (d := d) α).coeff.support (((n : ℤ) * s) • e j) (s • e j) := by
        intro a b ha hb hab
        have ha' : s * a j ≤ n := by
          by_contra h
          exact (Finsupp.mem_support_iff.mp ha) (h11 a (lt_of_not_ge h))
        have hb' : s * b j ≤ 1 := by
          by_contra h
          exact (Finsupp.mem_support_iff.mp hb) (top_axisA hs α b (lt_of_not_ge h))
        have hsum : s * a j + s * b j = n + 1 := by
          have := congrFun hab j
          simp only [Pi.add_apply] at this
          have h2 := s_mul_smul_e (s := s) (j := j) ((n : ℤ) * s)
          have h3 := s_mul_smul_e (s := s) (j := j) s
          rw [← mul_add, this, mul_add, h2, h3]
          linear_combination (n + 1 : ℤ) * hs2
        have hbj : s * b j = 1 := by linarith
        have hb0 : b = s • e j := by
          by_contra hne
          exact (Finsupp.mem_support_iff.mp hb) (axisA_coeff_eq_zero hs α b hbj hne)
        subst hb0
        exact ⟨add_right_cancel hab, rfl⟩
      rw [coeff_mul_add_of_uniqueAdd huniq, hc, axisA_coeff_axis hs α, pow_succ]

lemma coeff_trace_pow (α : K) (n : ℕ) (hn : 1 ≤ n) :
    (Fhat (d := d) α ^ n).trace.coeff (((n : ℤ) * s) • e j) = α ^ n := by
  have hs2 : s * s = 1 := by rcases hs with rfl | rfl <;> norm_num
  obtain ⟨h00, -, -, -, hc⟩ := Fhat_pow_top hs (j := j) α n hn
  have q1 : s * (((n : ℤ) * s) • e j) j = n := by
    rw [s_mul_smul_e]; linear_combination (n : ℤ) * hs2
  rw [trace_fin_two, coeff_add, Finsupp.add_apply, hc,
    h00 (((n : ℤ) * s) • e j) (by rw [q1]; linarith), zero_add]

end Top

/-- A-3: for `n ≥ 1`, the trace of `F̂ⁿ` has coefficient `αⁿ` at `n e_j` and at `-n e_j`. -/
theorem coeff_trace_pow_axis (α : K) (j : Fin d) (hn : 1 ≤ n) :
    (Fhat α ^ n).trace.coeff ((n : ℤ) • e j) = α ^ n ∧
    (Fhat α ^ n).trace.coeff (-((n : ℤ) • e j)) = α ^ n := by
  constructor
  · simpa using coeff_trace_pow (s := 1) (Or.inl rfl) (j := j) α n hn
  · simpa [neg_smul] using coeff_trace_pow (s := -1) (Or.inr rfl) (j := j) α n hn

/-! ## A-4 -/

/-- A-4: over a domain, a determinant-one `2 × 2` matrix with a nonzero eigen-pattern of
eigenvalue `x^y` has trace `x^y + x^{-y}`. -/
theorem trace_eq_of_eigenpattern [IsDomain K] {y : Fin d → ℤ}
    {κ : Fin 2 → AddMonoidAlgebra K (Fin d → ℤ)}
    {M : Matrix (Fin 2) (Fin 2) (AddMonoidAlgebra K (Fin d → ℤ))}
    (hM : M.det = 1) (hκ : κ ≠ 0) (h : M.mulVec κ = mono (K := K) y • κ) :
    M.trace = mono y + mono (-y) := by
  set N := M - mono (K := K) y • (1 : Matrix (Fin 2) (Fin 2) (AddMonoidAlgebra K (Fin d → ℤ)))
    with hNdef
  have hN : N.mulVec κ = 0 := by
    rw [hNdef, sub_mulVec, smul_mulVec, one_mulVec, h, sub_self]
  have hdetκ : N.det • κ = 0 := by
    have h2 := congrArg N.adjugate.mulVec hN
    rwa [mulVec_mulVec, adjugate_mul, smul_mulVec, one_mulVec, mulVec_zero] at h2
  have hdet0 : N.det = 0 := by
    obtain ⟨i, hi⟩ : ∃ i, κ i ≠ 0 := by
      by_contra hc
      push Not at hc
      exact hκ (funext hc)
    have h3 := congrFun hdetκ i
    simp only [Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at h3
    exact (mul_eq_zero.mp h3).resolve_right hi
  rw [det_fin_two] at hdet0 hM
  rw [trace_fin_two]
  simp only [hNdef, Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply_eq,
    Matrix.one_apply_ne (show (0 : Fin 2) ≠ 1 by decide),
    Matrix.one_apply_ne (show (1 : Fin 2) ≠ 0 by decide), smul_eq_mul, mul_one, mul_zero,
    sub_zero] at hdet0
  have hinv := mono_neg_mul_mono (K := K) y
  linear_combination (-mono (-y)) * hdet0 + mono (-y) * hM - (M 0 0 + M 1 1 - mono y) * hinv

/-! ## A-5, A-5p: D2 -/

/-- A-5 (D2, over an integral domain): for `d ≥ 2`, `α ≠ 0` and `n ≥ 1`, no nonzero pattern
satisfies `F̂ⁿκ = x^y κ`. -/
theorem no_eigenpattern_domain [IsDomain K] (hd : 2 ≤ d) {α : K} (hα : α ≠ 0) (hn : 1 ≤ n)
    (y : Fin d → ℤ) (κ : Fin 2 → AddMonoidAlgebra K (Fin d → ℤ))
    (h : (Fhat α ^ n).mulVec κ = mono (K := K) y • κ) : κ = 0 := by
  classical
  by_contra hκ
  have htr := trace_eq_of_eigenpattern (by rw [det_pow, Fhat_det, one_pow]) hκ h
  obtain ⟨j0, j1, hj⟩ : ∃ j0 j1 : Fin d, j1 ≠ j0 :=
    ⟨⟨0, by omega⟩, ⟨1, by omega⟩, by simp [Fin.ext_iff]⟩
  obtain ⟨h1, h2⟩ := coeff_trace_pow_axis α j0 hn
  have h3 := (coeff_trace_pow_axis α j1 hn).1
  rw [htr] at h1 h2 h3
  have hαn : α ^ n ≠ 0 := pow_ne_zero _ hα
  have key : ∀ p, (mono y + mono (-y) : AddMonoidAlgebra K (Fin d → ℤ)).coeff p ≠ 0 →
      p = y ∨ p = -y := by
    intro p hp
    by_contra hc
    push Not at hc
    apply hp
    rw [coeff_add, Finsupp.add_apply, mono, mono, coeff_single, coeff_single,
      Finsupp.single_apply, Finsupp.single_apply, if_neg (Ne.symm hc.1), if_neg (Ne.symm hc.2),
      add_zero]
  have hn' : (1 : ℤ) ≤ n := by exact_mod_cast hn
  have ev : ∀ (c : ℤ) (i k : Fin d), (c • e i) k = if k = i then c else 0 := smul_e_apply
  have hA := key _ (by rw [h1]; exact hαn)
  have hB := key _ (by rw [h2]; exact hαn)
  have hC := key _ (by rw [h3]; exact hαn)
  rcases hA with ha | ha <;> rcases hB with hb | hb <;> rcases hC with hc | hc
  all_goals
    have a0 := congrFun ha j0
    have b0 := congrFun hb j0
    have c0 := congrFun hc j0
    have a1 := congrFun ha j1
    have c1 := congrFun hc j1
    simp [ev, hj, Ne.symm hj] at a0 b0 c0 a1 c1
    omega

/-- A-5p (D2 as stated for a prime alphabet). -/
theorem no_eigenpattern_prime (p : ℕ) [Fact p.Prime] (hd : 2 ≤ d) (α : ZMod p) (hα : α ≠ 0)
    (hn : 1 ≤ n) (y : Fin d → ℤ) (κ : Fin 2 → AddMonoidAlgebra (ZMod p) (Fin d → ℤ))
    (h : (Fhat α ^ n).mulVec κ = mono (K := ZMod p) y • κ) : κ = 0 :=
  no_eigenpattern_domain hd hα hn y κ h

/-! ## A-6: D4 -/

section Reduction

/-- Multiplication by `k` kills `c ∈ ZMod (p * k)` exactly when `c` reduces to zero mod `p`. -/
lemma zmod_key {p k : ℕ} [NeZero (p * k)] (hk : 0 < k) (c : ZMod (p * k)) :
    (k : ZMod (p * k)) * c = 0 ↔ ZMod.castHom (dvd_mul_right p k) (ZMod p) c = 0 := by
  rw [ZMod.castHom_apply, ZMod.cast_eq_val, ZMod.natCast_eq_zero_iff]
  conv_lhs => rw [← ZMod.natCast_zmod_val c, ← Nat.cast_mul, ZMod.natCast_eq_zero_iff]
  rw [mul_comm k, Nat.mul_dvd_mul_iff_right hk]

/-- A coefficient killed by `p` is divisible by `k` in `ZMod (p * k)`. -/
lemma zmod_div {p k : ℕ} [NeZero (p * k)] (hp : 0 < p) (c : ZMod (p * k))
    (hc : (p : ZMod (p * k)) * c = 0) :
    (k : ZMod (p * k)) * ((c.val / k : ℕ) : ZMod (p * k)) = c := by
  have h1 : p * k ∣ p * c.val := by
    rw [← ZMod.natCast_eq_zero_iff, Nat.cast_mul, ZMod.natCast_zmod_val]; exact hc
  have h2 : k ∣ c.val := (Nat.mul_dvd_mul_iff_left hp).mp h1
  rw [← Nat.cast_mul, Nat.mul_div_cancel' h2, ZMod.natCast_zmod_val]

/-- A nonzero pattern over `ZMod q` has a nonzero multiple that is killed by a prime `p ∣ q`
and satisfies the same relation. -/
lemma exists_torsion_multiple (q : ℕ) [NeZero q] (A : Matrix (Fin 2) (Fin 2)
    (AddMonoidAlgebra (ZMod q) (Fin d → ℤ))) (c : AddMonoidAlgebra (ZMod q) (Fin d → ℤ))
    (κ : Fin 2 → AddMonoidAlgebra (ZMod q) (Fin d → ℤ)) (hκ : κ ≠ 0)
    (h : A.mulVec κ = c • κ) :
    ∃ p, p.Prime ∧ p ∣ q ∧ ∃ κ' : Fin 2 → AddMonoidAlgebra (ZMod q) (Fin d → ℤ),
      κ' ≠ 0 ∧ (p : ZMod q) • κ' = 0 ∧ A.mulVec κ' = c • κ' := by
  have hq : q • κ = 0 := by
    rw [← Nat.cast_smul_eq_nsmul (ZMod q), ZMod.natCast_self, zero_smul]
  have hodvd : addOrderOf κ ∣ q := addOrderOf_dvd_of_nsmul_eq_zero hq
  have ho1 : addOrderOf κ ≠ 1 := fun h1 => hκ (AddMonoid.addOrderOf_eq_one_iff.mp h1)
  have ho0 : 0 < addOrderOf κ := Nat.pos_of_dvd_of_pos hodvd (NeZero.pos q)
  obtain ⟨p, hp, hpo⟩ := Nat.exists_prime_and_dvd ho1
  refine ⟨p, hp, hpo.trans hodvd, ((addOrderOf κ / p : ℕ) : ZMod q) • κ, ?_, ?_, ?_⟩
  · rw [Nat.cast_smul_eq_nsmul]
    refine nsmul_ne_zero_of_lt_addOrderOf ?_ (Nat.div_lt_self ho0 hp.one_lt)
    exact (Nat.div_pos (Nat.le_of_dvd ho0 hpo) hp.pos).ne'
  · rw [smul_smul, ← Nat.cast_mul, Nat.mul_div_cancel' hpo, Nat.cast_smul_eq_nsmul,
      addOrderOf_nsmul_eq_zero]
  · rw [mulVec_smul, h, smul_comm]

/-- The `p`-torsion case of A-6. -/
lemma no_eigenpattern_torsion (p k : ℕ) [Fact p.Prime] [NeZero (p * k)] (hd : 2 ≤ d)
    (α : ZMod (p * k)) (hα : IsUnit α) (hn : 1 ≤ n) (y : Fin d → ℤ)
    (κ : Fin 2 → AddMonoidAlgebra (ZMod (p * k)) (Fin d → ℤ))
    (hp : (p : ZMod (p * k)) • κ = 0)
    (h : (Fhat α ^ n).mulVec κ = mono (K := ZMod (p * k)) y • κ) : κ = 0 := by
  classical
  have hpp : p.Prime := Fact.out
  have hk : 0 < k := Nat.pos_of_ne_zero (fun h0 => NeZero.ne (p * k) (by rw [h0, mul_zero]))
  let g : ZMod (p * k) → ZMod (p * k) := fun c => ((c.val / k : ℕ) : ZMod (p * k))
  have hg0 : g 0 = 0 := by simp [g]
  let lam : Fin 2 → AddMonoidAlgebra (ZMod (p * k)) (Fin d → ℤ) :=
    fun i => ofCoeff (Finsupp.mapRange g hg0 (κ i).coeff)
  have hlam : (k : ZMod (p * k)) • lam = κ := by
    funext i
    ext m
    have hc : (p : ZMod (p * k)) * (κ i).coeff m = 0 := by
      have := congrArg (fun v => (v i).coeff m) hp
      simpa [coeff_smul_apply] using this
    simpa [lam, g, coeff_smul_apply] using zmod_div hpp.pos _ hc
  set μ := (Fhat α ^ n).mulVec lam - mono (K := ZMod (p * k)) y • lam with hμ
  have hkμ : (k : ZMod (p * k)) • μ = 0 := by
    rw [hμ, smul_sub, ← mulVec_smul, smul_comm, hlam, h, sub_self]
  let r := AddMonoidAlgebra.mapRingHom (Fin d → ℤ) (ZMod.castHom (dvd_mul_right p k) (ZMod p))
  have hrμ : ∀ i, r (μ i) = 0 := by
    intro i
    ext m
    have := congrArg (fun v => (v i).coeff m) hkμ
    simp only [Pi.smul_apply, coeff_smul_apply, smul_eq_mul, Pi.zero_apply, coeff_zero,
      Finsupp.coe_zero] at this
    simpa [r] using (zmod_key hk _).mp this
  have hFmap : (Fhat (d := d) α).map r = Fhat (ZMod.castHom (dvd_mul_right p k) (ZMod p) α) := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Fhat, axisA, r, map_sum]
  have hrel : (Fhat (ZMod.castHom (dvd_mul_right p k) (ZMod p) α) ^ n).mulVec (r ∘ lam) =
      mono (K := ZMod p) y • (r ∘ lam) := by
    funext i
    have h1 := RingHom.map_mulVec r (Fhat (d := d) α ^ n) lam i
    have h2 : (Fhat (d := d) α ^ n).map r = (Fhat (d := d) α).map r ^ n := by
      simpa using map_pow r.mapMatrix (Fhat (d := d) α) n
    rw [h2, hFmap] at h1
    rw [← h1]
    have h3 : (Fhat α ^ n).mulVec lam i = mono (K := ZMod (p * k)) y * lam i + μ i := by
      simp [hμ]
    rw [h3, map_add, hrμ, add_zero, map_mul]
    simp [r, mono]
  have hᾱ : ZMod.castHom (dvd_mul_right p k) (ZMod p) α ≠ 0 :=
    (hα.map (ZMod.castHom (dvd_mul_right p k) (ZMod p))).ne_zero
  have h0 := no_eigenpattern_prime p hd _ hᾱ hn y (r ∘ lam) hrel
  funext i
  ext m
  have := congrArg (fun v => (v i).coeff m) h0
  simp only [Function.comp_apply, Pi.zero_apply, coeff_zero, Finsupp.coe_zero, r,
    coeff_mapRingHom] at this
  rw [← hlam]
  simpa [coeff_smul_apply] using (zmod_key hk _).mpr this

end Reduction

/-- A-6 (D4): over `ZMod q` with `α` a unit, `d ≥ 2` and `n ≥ 1`, no nonzero pattern satisfies
`F̂ⁿκ = x^y κ`. -/
theorem no_eigenpattern_zmod (q : ℕ) [NeZero q] (hd : 2 ≤ d) (α : ZMod q) (hα : IsUnit α)
    (hn : 1 ≤ n) (y : Fin d → ℤ) (κ : Fin 2 → AddMonoidAlgebra (ZMod q) (Fin d → ℤ))
    (h : (Fhat α ^ n).mulVec κ = mono (K := ZMod q) y • κ) : κ = 0 := by
  by_contra hκ
  obtain ⟨p, hp, hpq, κ', hκ', hpκ', h'⟩ := exists_torsion_multiple q _ _ κ hκ h
  obtain ⟨k, rfl⟩ := hpq
  have : Fact p.Prime := ⟨hp⟩
  exact hκ' (no_eigenpattern_torsion p k hd α hα hn y κ' hpκ' h')

/-! ## A-7 -/

/-- A-7: every `F̂`-orbit of a nonzero translation class is infinite. -/
theorem no_finite_orbit_zmod (q : ℕ) [NeZero q] (hd : 2 ≤ d) (α : ZMod q) (hα : IsUnit α)
    (m n : ℕ) (hmn : m < n) (y : Fin d → ℤ)
    (κ : Fin 2 → AddMonoidAlgebra (ZMod q) (Fin d → ℤ)) (hκ : κ ≠ 0) :
    (Fhat α ^ n).mulVec κ ≠ mono (K := ZMod q) y • (Fhat α ^ m).mulVec κ := by
  intro h
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hmn
  have h' : (Fhat α ^ m).mulVec ((Fhat α ^ (k + 1)).mulVec κ) =
      (Fhat α ^ m).mulVec (mono (K := ZMod q) y • κ) := by
    rw [mulVec_mulVec, ← pow_add, show m + (k + 1) = m + k + 1 by omega, h, mulVec_smul]
  exact hκ (no_eigenpattern_zmod q hd α hα (by omega) y κ
    (Fhat_pow_mulVec_injective α m h'))

/-! ## Controls C-1 to C-3 -/

/-- C-1: for `d = 1` and `α = 1`, `κ = (1, -x)` is a nonzero eigen-pattern, `F̂κ = x κ`.
So `d ≥ 2` is necessary in A-5 and A-6. -/
theorem control_C1 [Nontrivial K] :
    (![1, -mono (e 0)] : Fin 2 → AddMonoidAlgebra K (Fin 1 → ℤ)) ≠ 0 ∧
    (Fhat (d := 1) (1 : K)).mulVec ![1, -mono (e 0)] =
      (mono (e 0) : AddMonoidAlgebra K (Fin 1 → ℤ)) • ![1, -mono (e 0)] := by
  constructor
  · intro h
    have := congrFun h 0
    simp at this
  · have hA : axisA (d := 1) (1 : K) = mono (e 0) + mono (-e 0) := by
      simp [axisA, mono]
    have hinv := mono_neg_mul_mono (K := K) (e (0 : Fin 1))
    funext i
    fin_cases i
    · simp [Fhat, Matrix.mulVec, dotProduct, Fin.sum_univ_two]
    · simp only [Fhat, Matrix.mulVec, dotProduct, Fin.sum_univ_two, hA]
      simp
      linear_combination (-1 : AddMonoidAlgebra K (Fin 1 → ℤ)) * hinv

/-- C-2: for `α = 0`, `F̂⁴ = 1`, so every pattern, in particular every nonzero one, satisfies
the relation with `n = 4`, `y = 0`. So `α ≠ 0` is necessary in A-5. -/
theorem control_C2 :
    Fhat (d := d) (0 : K) ^ 4 = 1 ∧
    ∀ κ : Fin 2 → AddMonoidAlgebra K (Fin d → ℤ),
      (Fhat (0 : K) ^ 4).mulVec κ = mono (K := K) (d := d) 0 • κ := by
  have hA : axisA (d := d) (0 : K) = 0 := by simp [axisA]
  have h2 : Fhat (d := d) (0 : K) ^ 2 = -1 := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [pow_two, Fhat, hA, Matrix.mul_apply, Fin.sum_univ_two]
  have h4 : Fhat (d := d) (0 : K) ^ 4 = 1 := by
    rw [show 4 = 2 * 2 by rfl, pow_mul, h2]; simp
  refine ⟨h4, fun κ => ?_⟩
  rw [h4, one_mulVec, mono, ← one_def, one_smul]

/-- The constant `3 = 3 x⁰` of the Laurent ring over `ZMod 6` in two variables. -/
def three6 : AddMonoidAlgebra (ZMod 6) (Fin 2 → ℤ) := AddMonoidAlgebra.single 0 3

/-- C-3: over `ZMod 6` with `α = 2` (nonzero, not a unit) and `d = 2`, the pattern
`κ = (3, 0)` is nonzero and `F̂²κ = κ`. So "unit" cannot be weakened to "nonzero" in A-6. -/
theorem control_C3 :
    (2 : ZMod 6) ≠ 0 ∧ ¬ IsUnit (2 : ZMod 6) ∧ (![three6, 0] : Fin 2 → _) ≠ 0 ∧
    (Fhat (d := 2) (2 : ZMod 6) ^ 2).mulVec ![three6, 0] =
      mono (K := ZMod 6) (d := 2) 0 • ![three6, 0] := by
  have hu : ∀ u : ZMod 6, 2 * u ≠ 1 := by decide
  have h6 : (2 : ZMod 6) * 3 = 0 := by decide
  have h33 : (3 : ZMod 6) + 3 = 0 := by decide
  have h3A : axisA (d := 2) (2 : ZMod 6) * three6 = 0 := by
    rw [three6, axisA, Finset.sum_mul]
    refine Finset.sum_eq_zero (fun i _ => ?_)
    simp [add_mul, single_mul_single, h6]
  have hneg : -three6 = three6 := by
    rw [three6, neg_eq_iff_add_eq_zero, ← AddMonoidAlgebra.single_add, h33,
      AddMonoidAlgebra.single_zero]
  refine ⟨by decide, fun h => ?_, ?_, ?_⟩
  · obtain ⟨u, hu'⟩ := h.exists_right_inv
    exact hu u hu'
  · intro h
    have h0 := congrFun h 0
    simp only [Matrix.cons_val_zero, Pi.zero_apply, three6, single_eq_zero] at h0
    exact absurd h0 (by decide)
  · have s1 : (Fhat (d := 2) (2 : ZMod 6)).mulVec ![three6, 0] = ![0, three6] := by
      funext i; fin_cases i <;> simp [Fhat, Matrix.mulVec, dotProduct, Fin.sum_univ_two]
    have s2 : (Fhat (d := 2) (2 : ZMod 6)).mulVec ![0, three6] = ![three6, 0] := by
      funext i
      fin_cases i
      · simpa [Fhat, Matrix.mulVec, dotProduct, Fin.sum_univ_two] using hneg
      · simpa [Fhat, Matrix.mulVec, dotProduct, Fin.sum_univ_two] using h3A
    rw [pow_two, ← mulVec_mulVec, s1, s2, mono, ← one_def, one_smul]

end EnergyInvCore

#print axioms EnergyInvCore.Fhat_det
#print axioms EnergyInvCore.Fhat_mulVec_injective
#print axioms EnergyInvCore.coeff_trace_pow_axis
#print axioms EnergyInvCore.trace_eq_of_eigenpattern
#print axioms EnergyInvCore.no_eigenpattern_domain
#print axioms EnergyInvCore.no_eigenpattern_prime
#print axioms EnergyInvCore.no_eigenpattern_zmod
#print axioms EnergyInvCore.no_finite_orbit_zmod
#print axioms EnergyInvCore.control_C1
#print axioms EnergyInvCore.control_C2
#print axioms EnergyInvCore.control_C3
