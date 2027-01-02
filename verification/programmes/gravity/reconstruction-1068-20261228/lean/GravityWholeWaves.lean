import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Finsupp.Basic
import Mathlib.Tactic

/-!
# Whole-number second-order wave rules carry no waves in two or more dimensions

Rule on `ℤ^d`: `x_{t+1}(n) = ∑ₛ aₛ x_t(n+s) - x_{t-1}(n)` with finitely many whole numbers `aₛ`.
Sources: C6/PROOFS.md ("Finite core"), K2/CHECK-C6.md, K2/REPORT-D11.md section 1.
-/

open Filter

namespace GravityWholeWaves

variable {d : ℕ}

/-- `e^{ik·s}`. -/
noncomputable def ex (k : Fin d → ℝ) (s : Fin d → ℤ) : ℂ :=
  Complex.exp (Complex.I * ∑ i, (k i : ℂ) * (s i : ℂ))

/-- `∑ₛ aₛ e^{ik·s}`. -/
noncomputable def hat (a : (Fin d → ℤ) →₀ ℤ) (k : Fin d → ℝ) : ℂ :=
  ∑ s ∈ a.support, (a s : ℂ) * ex k s

/-! ### (a) Sum of squares, by averaging over a finite grid -/

lemma sum_exp {N : ℕ} (hN : 0 < N) {r : ℤ} (hr : |r| < N) :
    ∑ x : Fin N, Complex.exp (Complex.I * (((2 * Real.pi * (x : ℕ) / N : ℝ) : ℂ) * r))
      = if r = 0 then (N : ℂ) else 0 := by
  have hN' : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  split_ifs with h
  · simp [h]
  set w := Complex.exp (2 * Real.pi * Complex.I * r / N) with hw
  have e : ∀ x : Fin N, Complex.exp (Complex.I * (((2 * Real.pi * (x : ℕ) / N : ℝ) : ℂ) * r))
      = w ^ (x : ℕ) := fun x => by
    rw [hw, ← Complex.exp_nat_mul]; congr 1; push_cast; ring
  have wN : w ^ N = 1 := by
    rw [hw, ← Complex.exp_nat_mul, Complex.exp_eq_one_iff]
    exact ⟨r, by field_simp⟩
  have w1 : w ≠ 1 := by
    rw [hw, Ne, Complex.exp_eq_one_iff]
    rintro ⟨n, hn⟩
    have h2 : (2 * Real.pi * Complex.I : ℂ) ≠ 0 := Complex.two_pi_I_ne_zero
    have h3 : (r : ℂ) = n * N := by
      field_simp at hn
      linear_combination hn
    have h4 : r = n * N := by exact_mod_cast h3
    have hn0 : n ≠ 0 := by rintro rfl; exact h (by simpa using h4)
    rw [h4, abs_mul, Nat.abs_cast] at hr
    have : 1 ≤ |n| := Int.one_le_abs hn0
    nlinarith
  simp only [e]
  rw [Fin.sum_univ_eq_sum_range (fun i => w ^ i) N, geom_sum_eq w1, wN, sub_self, zero_div]

/-- The grid point `2π j / N`. -/
noncomputable def grid (N : ℕ) (j : Fin d → Fin N) : Fin d → ℝ :=
  fun i => 2 * Real.pi * ((j i : ℕ) : ℝ) / N

lemma grid_sum {N : ℕ} (hN : 0 < N) {s s' : Fin d → ℤ} (h : ∀ i, |s i - s' i| < N) :
    ∑ j : Fin d → Fin N, ex (grid N j) s * (starRingEnd ℂ) (ex (grid N j) s')
      = if s = s' then (N : ℂ) ^ d else 0 := by
  have e : ∀ j : Fin d → Fin N, ex (grid N j) s * (starRingEnd ℂ) (ex (grid N j) s')
      = ∏ i, Complex.exp (Complex.I * (((2 * Real.pi * ((j i : ℕ) : ℝ) / N : ℝ) : ℂ)
        * ((s i - s' i : ℤ) : ℂ))) := by
    intro j
    rw [ex, ex, ← Complex.exp_conj, ← Complex.exp_add, ← Complex.exp_sum]
    congr 1
    rw [map_mul, map_sum, Complex.conj_I, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_mul, Complex.conj_ofReal, map_intCast, grid]
    push_cast; ring
  simp only [e]
  have p := Finset.prod_univ_sum (fun _ : Fin d => (Finset.univ : Finset (Fin N)))
    (fun i x => Complex.exp (Complex.I * (((2 * Real.pi * ((x : ℕ) : ℝ) / N : ℝ) : ℂ)
      * ((s i - s' i : ℤ) : ℂ))))
  rw [Fintype.piFinset_univ] at p
  rw [← p, Finset.prod_congr rfl fun i _ => sum_exp hN (h i)]
  split_ifs with hs
  · subst hs; simp
  · obtain ⟨i, hi⟩ := Function.ne_iff.1 hs
    exact Finset.prod_eq_zero (Finset.mem_univ i) (if_neg (sub_ne_zero.2 hi))

/-- **(a)** If `|∑ₛ aₛ e^{ik·s}| ≤ K` for all real `k`, then `∑ₛ aₛ² ≤ K²`; `a` has finite support
on `ℤ^d`, any `d`.  For whole `aₛ` it follows that at most `K²` of them are nonzero. -/
theorem sum_sq_le (a : (Fin d → ℤ) →₀ ℤ) {K : ℝ} (h : ∀ k, ‖hat a k‖ ≤ K) :
    ∑ s ∈ a.support, (a s : ℝ) ^ 2 ≤ K ^ 2 := by
  obtain ⟨N, hN, hs⟩ : ∃ N : ℕ, 0 < N ∧ ∀ s ∈ a.support, ∀ s' ∈ a.support, ∀ i,
      |s i - s' i| < N := by
    refine ⟨1 + ∑ s ∈ a.support, ∑ s' ∈ a.support, ∑ i, (s i - s' i).natAbs, by omega, ?_⟩
    intro s hs s' hs' i
    have h1 : (s i - s' i).natAbs ≤ ∑ i, (s i - s' i).natAbs :=
      Finset.single_le_sum (f := fun i => (s i - s' i).natAbs) (fun _ _ => Nat.zero_le _)
        (Finset.mem_univ i)
    have h2 : ∑ i, (s i - s' i).natAbs ≤ ∑ s' ∈ a.support, ∑ i, (s i - s' i).natAbs :=
      Finset.single_le_sum (f := fun s' : Fin d → ℤ => ∑ i, (s i - s' i).natAbs)
        (fun _ _ => Nat.zero_le _) hs'
    have h3 := Finset.single_le_sum
      (f := fun s : Fin d → ℤ => ∑ s' ∈ a.support, ∑ i, (s i - s' i).natAbs)
      (fun _ _ => Nat.zero_le _) hs
    rw [Int.abs_eq_natAbs]
    exact_mod_cast (by omega : (s i - s' i).natAbs < _)
  have key : ∑ j : Fin d → Fin N, ‖hat a (grid N j)‖ ^ 2
      = (N : ℝ) ^ d * ∑ s ∈ a.support, (a s : ℝ) ^ 2 := by
    have : ((∑ j : Fin d → Fin N, ‖hat a (grid N j)‖ ^ 2 : ℝ) : ℂ)
        = (((N : ℝ) ^ d * ∑ s ∈ a.support, (a s : ℝ) ^ 2 : ℝ) : ℂ) := by
      push_cast
      calc ∑ j : Fin d → Fin N, (‖hat a (grid N j)‖ : ℂ) ^ 2
          = ∑ j : Fin d → Fin N, ∑ s ∈ a.support, ∑ s' ∈ a.support,
              ((a s : ℂ) * a s') * (ex (grid N j) s * (starRingEnd ℂ) (ex (grid N j) s')) := by
            refine Finset.sum_congr rfl fun j _ => ?_
            rw [← Complex.mul_conj', hat, map_sum, Finset.sum_mul_sum]
            refine Finset.sum_congr rfl fun s _ => Finset.sum_congr rfl fun s' _ => ?_
            rw [map_mul, map_intCast]; ring
        _ = ∑ s ∈ a.support, ∑ s' ∈ a.support, ((a s : ℂ) * a s')
              * (if s = s' then (N : ℂ) ^ d else 0) := by
            rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun s h1 => ?_
            rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun s' h2 => ?_
            rw [← Finset.mul_sum, grid_sum hN (hs s h1 s' h2)]
        _ = _ := by
            rw [Finset.mul_sum]
            refine Finset.sum_congr rfl fun s h1 => ?_
            rw [Finset.sum_eq_single_of_mem s h1 fun s' _ hne => by rw [if_neg hne.symm, mul_zero],
              if_pos rfl]
            ring
    exact_mod_cast this
  have up : ∑ j : Fin d → Fin N, ‖hat a (grid N j)‖ ^ 2 ≤ (N : ℝ) ^ d * K ^ 2 := by
    refine (Finset.sum_le_sum fun j _ => pow_le_pow_left₀ (norm_nonneg _) (h _) 2).trans ?_
    simp
  rw [key] at up
  exact le_of_mul_le_mul_left up (by positivity)

/-! ### (b) Cube-symmetric whole-number coefficients -/

/-- Unchanged under all permutations and sign changes of the axes. -/
structure CubeSymmetric (a : (Fin d → ℤ) →₀ ℤ) : Prop where
  perm : ∀ (σ : Equiv.Perm (Fin d)) s, a (s ∘ σ) = a s
  flip : ∀ i s, a (Function.update s i (-s i)) = a s

lemma no_four (a : (Fin d → ℤ) →₀ ℤ) (h : ∀ k, ‖hat a k‖ ≤ 2) {c : ℤ} (hc : c ≠ 0)
    {p q r s : Fin d → ℤ} (hp : a p = c) (hq : a q = c) (hr : a r = c) (hs : a s = c)
    (pq : p ≠ q) (pr : p ≠ r) (ps : p ≠ s) (qr : q ≠ r) (qs : q ≠ s) (rs : r ≠ s) : False := by
  classical
  have h4 : ∑ u ∈ a.support, a u ^ 2 ≤ 4 := by
    have := sum_sq_le a h
    norm_num at this
    exact_mod_cast this
  set T : Finset (Fin d → ℤ) := {p, q, r, s} with hT
  have sT : ∀ f : (Fin d → ℤ) → ℤ, ∑ u ∈ T, f u = f p + (f q + (f r + f s)) := by
    intro f
    rw [hT, Finset.sum_insert (by simp [pq, pr, ps]), Finset.sum_insert (by simp [qr, qs]),
      Finset.sum_insert (by simp [rs]), Finset.sum_singleton]
  have sub : T ⊆ a.support := by
    intro u hu
    rw [Finsupp.mem_support_iff]
    simp only [hT, Finset.mem_insert, Finset.mem_singleton] at hu
    rcases hu with rfl | rfl | rfl | rfl <;> simp [*]
  have c1 : 1 ≤ c ^ 2 := by have := sq_nonneg c; have := pow_ne_zero 2 hc; omega
  have split := Finset.sum_sdiff (f := fun u => a u ^ 2) sub
  rw [sT, hp, hq, hr, hs] at split
  have nn : 0 ≤ ∑ u ∈ a.support \ T, a u ^ 2 := Finset.sum_nonneg fun u _ => sq_nonneg _
  have z : ∑ u ∈ a.support \ T, a u ^ 2 = 0 := by omega
  have z' := (Finset.sum_eq_zero_iff_of_nonneg fun u _ => sq_nonneg (a u)).1 z
  have tot : ∑ u ∈ a.support, a u = 4 * c := by
    rw [← Finset.sum_sdiff sub, sT, hp, hq, hr, hs,
      Finset.sum_eq_zero fun u hu => pow_eq_zero_iff two_ne_zero |>.1 (z' u hu)]
    ring
  have h0 := h 0
  have e : hat a 0 = ((4 * c : ℤ) : ℂ) := by
    rw [← tot]; simp [hat, ex]
  rw [e, Complex.norm_intCast] at h0
  have h1 : |4 * c| ≤ 2 := by exact_mod_cast h0
  have := Int.one_le_abs hc
  rw [abs_mul] at h1
  norm_num at h1
  omega

/-- **(b)** Two or more dimensions; `aₛ` whole, finitely many nonzero, unchanged under all
permutations and sign changes of the axes; `|∑ₛ aₛ e^{ik·s}| ≤ 2` for all real `k`.  Then `aₛ = 0`
for every `s ≠ 0`.
Whole numbers are essential: `aₛ = 1/3` on the six neighbours in three dimensions obeys the bound
(`one_third_ok`) and is the unrounded OI wave rule.  In one dimension `a₁ = a₋₁ = 1` obeys it too. -/
theorem only_centre (hd : 2 ≤ d) (a : (Fin d → ℤ) →₀ ℤ) (sym : CubeSymmetric a)
    (h : ∀ k, ‖hat a k‖ ≤ 2) (s : Fin d → ℤ) (hs : s ≠ 0) : a s = 0 := by
  by_contra hc
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hs
  rw [Pi.zero_apply] at hi
  have : Nontrivial (Fin d) := Fin.nontrivial_iff_two_le.2 hd
  obtain ⟨j, hj⟩ := exists_ne i
  have far : ∀ {u v : Fin d → ℤ}, (u i ≠ v i ∨ u j ≠ v j) → u ≠ v := by
    rintro u v h rfl; simp at h
  by_cases h0 : s j = 0
  · set u := s ∘ Equiv.swap i j with hu
    have ui : u i = 0 := by simp [hu, h0]
    have uj : u j = s i := by simp [hu]
    refine no_four a h hc (p := s) (q := Function.update s i (-s i)) (r := u)
      (s := Function.update u j (-u j)) rfl (sym.flip i s) (sym.perm _ s)
      ((sym.flip j u).trans (sym.perm _ s)) ?_ ?_ ?_ ?_ ?_ ?_ <;> apply far <;>
      simp only [Function.update_self, Function.update_of_ne hj, Function.update_of_ne hj.symm,
        ui, uj, h0] <;> omega
  · set u := Function.update s i (-s i) with hu
    have ui : u i = -s i := by simp [hu]
    have uj : u j = s j := by simp [hu, Function.update_of_ne hj]
    refine no_four a h hc (p := s) (q := u) (r := Function.update s j (-s j))
      (s := Function.update u j (-u j)) rfl (sym.flip i s) (sym.flip j s)
      ((sym.flip j u).trans (sym.flip i s)) ?_ ?_ ?_ ?_ ?_ ?_ <;> apply far <;>
      simp only [Function.update_self, Function.update_of_ne hj.symm, ui, uj] <;> omega

/-- The contrast: coefficients `1/3` on the six neighbours in three dimensions give
`(2/3)(cos k₀ + cos k₁ + cos k₂)`, which is at most 2 in size. -/
theorem one_third_ok (k : Fin 3 → ℝ) : |∑ j, (1 / 3 : ℝ) * (2 * Real.cos (k j))| ≤ 2 := by
  rw [Fin.sum_univ_three, abs_le]
  constructor <;> linarith [Real.cos_le_one (k 0), Real.cos_le_one (k 1), Real.cos_le_one (k 2),
    Real.neg_one_le_cos (k 0), Real.neg_one_le_cos (k 1), Real.neg_one_le_cos (k 2)]

/-! ### (c) Meaning -/

/-- `x` follows the rule `x_{t+1}(n) = ∑ₛ aₛ x_t(n+s) - x_{t-1}(n)`. -/
def Solves (a : (Fin d → ℤ) →₀ ℤ) (x : ℕ → (Fin d → ℤ) → ℂ) : Prop :=
  ∀ t n, x (t + 2) n = ∑ s ∈ a.support, (a s : ℂ) * x (t + 1) (n + s) - x t n

/-- **A growing wave.**  If `|∑ₛ aₛ e^{ik·s}| > 2` for some real `k`, the rule has a solution whose
size is `ρ^t` at every cell, with `ρ > 1`; so its start is bounded. -/
theorem growing_wave (a : (Fin d → ℤ) →₀ ℤ) {k : Fin d → ℝ} (h : 2 < ‖hat a k‖) :
    ∃ ρ : ℝ, 1 < ρ ∧ ∃ x, Solves a x ∧ ∀ t n, ‖x t n‖ = ρ ^ t := by
  obtain ⟨w, hw⟩ := IsAlgClosed.exists_pow_nat_eq (hat a k ^ 2 - 4) two_pos
  obtain ⟨z, hz, hz1⟩ : ∃ z : ℂ, z ^ 2 = hat a k * z - 1 ∧ 1 < ‖z‖ := by
    by_contra hn
    push Not at hn
    have h1 := hn ((hat a k + w) / 2) (by linear_combination hw / 4)
    have h2 := hn ((hat a k - w) / 2) (by linear_combination hw / 4)
    have h3 := norm_add_le ((hat a k + w) / 2) ((hat a k - w) / 2)
    rw [show (hat a k + w) / 2 + (hat a k - w) / 2 = hat a k by ring] at h3
    linarith
  have add : ∀ n s, ex k (n + s) = ex k n * ex k s := fun n s => by
    rw [ex, ex, ex, ← Complex.exp_add, ← mul_add, ← Finset.sum_add_distrib]
    congr 2
    exact Finset.sum_congr rfl fun i _ => by rw [Pi.add_apply]; push_cast; ring
  refine ⟨‖z‖, hz1, fun t n => z ^ t * ex k n, fun t n => ?_, fun t n => ?_⟩
  · have e : ∑ s ∈ a.support, (a s : ℂ) * (z ^ (t + 1) * ex k (n + s))
        = z ^ (t + 1) * ex k n * hat a k := by
      rw [hat, Finset.mul_sum]
      exact Finset.sum_congr rfl fun s _ => by rw [add]; ring
    simp only [e]
    linear_combination z ^ t * ex k n * hz
  · have : ‖ex k n‖ = 1 := by
      have e : Complex.I * ∑ i, (k i : ℂ) * (n i : ℂ)
          = ((∑ i, k i * n i : ℝ) : ℂ) * Complex.I := by push_cast; ring
      rw [ex, e, Complex.norm_exp_ofReal_mul_I]
    rw [norm_mul, norm_pow, this, mul_one]

/-- No exponential growth from a bounded start: such a solution stays below `B r^t` for every
`r > 1`, with some `B` depending on `r`.  (Growth like a power of `t` is not excluded.) -/
def NoGrowingWaves (a : (Fin d → ℤ) →₀ ℤ) : Prop :=
  ∀ x, Solves a x → (∃ B, ∀ n, ‖x 0 n‖ ≤ B ∧ ‖x 1 n‖ ≤ B) →
    ∀ r : ℝ, 1 < r → ∃ B, ∀ t n, ‖x t n‖ ≤ B * r ^ t

/-- **Nothing moves.**  Two or more dimensions; a rule `x_{t+1} = ∑ₛ aₛ x_t(·+s) - x_{t-1}` with
finitely many whole `aₛ`, cube-symmetric, without growing waves.  Then every solution obeys
`x_{t+1}(n) = a₀ x_t(n) - x_{t-1}(n)`, with `|a₀| ≤ 2`: each cell goes on its own.
Solutions are complex here; real and imaginary parts solve the rule separately.
**Not covered:** rules of other form (more numbers per cell, first order), coefficients that aren't
whole, rounded or other nonlinear rules, one dimension, rules without cube symmetry.  Not stated:
that a *whole-number* start grows when the bound fails. -/
theorem nothing_moves (hd : 2 ≤ d) (a : (Fin d → ℤ) →₀ ℤ) (sym : CubeSymmetric a)
    (h : NoGrowingWaves a) :
    |a 0| ≤ 2 ∧ ∀ x, Solves a x → ∀ t n, x (t + 2) n = a 0 * x (t + 1) n - x t n := by
  have b : ∀ k, ‖hat a k‖ ≤ 2 := by
    intro k
    by_contra hk
    obtain ⟨ρ, hρ, x, hx, hn⟩ := growing_wave a (not_le.1 hk)
    have hr : 1 < √ρ := Real.lt_sqrt_of_sq_lt (by simpa using hρ)
    obtain ⟨B, hB⟩ := h x hx ⟨ρ, fun n => by rw [hn, hn]; simp [hρ.le]⟩ _ hr
    obtain ⟨t, ht⟩ := pow_unbounded_of_one_lt B hr
    have h1 := hB t 0
    have p : 0 < √ρ ^ t := by positivity
    have e : ρ ^ t = √ρ ^ t * √ρ ^ t := by
      rw [← mul_pow, Real.mul_self_sqrt (by linarith)]
    rw [hn, e] at h1
    exact absurd (le_of_mul_le_mul_right h1 p) (not_le.2 ht)
  have z := only_centre hd a sym b
  have red : ∀ f : (Fin d → ℤ) → ℂ, ∑ s ∈ a.support, (a s : ℂ) * f s = a 0 * f 0 := by
    intro f
    refine Finset.sum_eq_single 0 (fun s _ hs => by rw [z s hs]; simp) fun h0 => ?_
    rw [Finsupp.notMem_support_iff.1 h0]; simp
  constructor
  · have h0 := b 0
    rw [hat, red] at h0
    simp only [ex, Pi.zero_apply, Complex.ofReal_zero, zero_mul, Finset.sum_const_zero, mul_zero,
      Complex.exp_zero, mul_one, Complex.norm_intCast] at h0
    exact_mod_cast h0
  · intro x hx t n
    rw [hx t n, red fun s => x (t + 1) (n + s), add_zero]

/-- The hypotheses of `only_centre` can be met: `a₀ = 2`, i.e. `x_{t+1} = 2 x_t - x_{t-1}`. -/
example : CubeSymmetric (Finsupp.single (0 : Fin 3 → ℤ) (2 : ℤ)) ∧
    ∀ k, ‖hat (Finsupp.single (0 : Fin 3 → ℤ) (2 : ℤ)) k‖ ≤ 2 := by
  refine ⟨⟨fun σ s => ?_, fun i s => ?_⟩, fun k => ?_⟩
  · have : 0 = s ∘ σ ↔ 0 = s := ⟨fun h => by
      funext i; simpa using congrFun h (σ.symm i), fun h => by rw [← h]; rfl⟩
    simp only [Finsupp.single_apply, this]
  · have : 0 = Function.update s i (-s i) ↔ 0 = s := by
      constructor
      · intro h; funext j
        by_cases hj : j = i
        · have := congrFun h i; subst hj; simp at this; exact this.symm
        · simpa [hj] using congrFun h j
      · rintro rfl; simp
    simp only [Finsupp.single_apply, this]
  · have e := Finsupp.sum_single_index (a := (0 : Fin 3 → ℤ)) (b := (2 : ℤ))
      (h := fun s c => (c : ℂ) * ex k s) (by simp)
    change ‖(Finsupp.single (0 : Fin 3 → ℤ) (2 : ℤ)).sum fun s c => (c : ℂ) * ex k s‖ ≤ 2
    rw [e]; simp [ex]

/-- The hypotheses of `nothing_moves` can be met: `a = 0`, i.e. `x_{t+1} = -x_{t-1}`. -/
example : CubeSymmetric (0 : (Fin 3 → ℤ) →₀ ℤ) ∧ NoGrowingWaves (0 : (Fin 3 → ℤ) →₀ ℤ) := by
  refine ⟨⟨fun _ _ => rfl, fun _ _ => rfl⟩, fun x hx ⟨B, hB⟩ r hr => ⟨B, fun t n => ?_⟩⟩
  have h1 : ∀ t, ‖x t n‖ ≤ B ∧ ‖x (t + 1) n‖ ≤ B := by
    intro t
    induction t with
    | zero => exact hB n
    | succ t ih => exact ⟨ih.2, by rw [hx t n]; simpa using ih.1⟩
  have h2 : 0 ≤ B := (norm_nonneg _).trans (h1 0).1
  exact (h1 t).1.trans (le_mul_of_one_le_right h2 (one_le_pow₀ hr.le))

end GravityWholeWaves

#print axioms GravityWholeWaves.sum_sq_le
#print axioms GravityWholeWaves.only_centre
#print axioms GravityWholeWaves.one_third_ok
#print axioms GravityWholeWaves.growing_wave
#print axioms GravityWholeWaves.nothing_moves
