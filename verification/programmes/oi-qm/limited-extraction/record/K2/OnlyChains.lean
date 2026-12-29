import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Fin.VecNotation

/-! # Why only chains (W1/THICK.md, section B: B1, B2 and B4) -/

namespace OnlyChains
set_option linter.unusedSectionVars false
open Matrix Finset

/-! ## B1. A bounded whole-number law on a finite body is exactly periodic -/

section B1
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- `M` is a square matrix of whole numbers, one step of the law. Assumed: different whole-number
states have different successors, and EVERY whole-number start stays bounded for ever.
Then some power of `M` is the identity. -/
theorem periodic (M : Matrix ι ι ℤ) (one : Function.Injective fun v : ι → ℤ => M *ᵥ v)
    (bdd : ∀ v : ι → ℤ, ∃ C : ℤ, ∀ n i, |((M ^ n) *ᵥ v) i| ≤ C) :
    ∃ r, 0 < r ∧ M ^ r = 1 := by
  choose C hC using fun j : ι => bdd (Pi.single j 1)
  have ent : ∀ n i j, (M ^ n) i j ∈ Set.Icc (-(C j)) (C j) := by
    intro n i j
    have := hC j n i
    rw [Matrix.mulVec_single_one] at this
    exact abs_le.mp this
  have fin : (Set.range fun n : ℕ => M ^ n).Finite := by
    apply Set.Finite.subset (s := {A : Matrix ι ι ℤ | ∀ i, A i ∈ {r : ι → ℤ | ∀ j, r j ∈ Set.Icc (-(C j)) (C j)}})
    · exact Set.Finite.pi' fun i => Set.Finite.pi' fun j => Set.finite_Icc _ _
    · rintro _ ⟨n, rfl⟩ i j
      exact ent n i j
  have ninj : ¬ Function.Injective fun n : ℕ => M ^ n := fun h =>
    Set.infinite_range_of_injective h fin
  have key : ∀ a b : ℕ, a < b → M ^ a = M ^ b → ∃ r, 0 < r ∧ M ^ r = 1 := by
    intro a b hab h
    refine ⟨b - a, by omega, ?_⟩
    have inj : ∀ n : ℕ, Function.Injective fun v : ι → ℤ => (M ^ n) *ᵥ v := by
      intro n
      induction n with
      | zero => intro v w h; simpa using h
      | succ n ih =>
        intro v w h
        apply one
        apply ih
        simpa [pow_succ, Matrix.mulVec_mulVec] using h
    apply Matrix.ext_of_mulVec_single
    intro i
    apply inj a
    simp only [Matrix.mulVec_mulVec]
    rw [← pow_add, Nat.add_sub_cancel' hab.le, ← h, mul_one]
  simp only [Function.Injective, not_forall] at ninj
  obtain ⟨a, b, h, ne⟩ := ninj
  rcases Nat.lt_or_gt_of_ne ne with hab | hab
  · exact key a b hab h
  · exact key b a hab h.symm

/-- Then the sum of squares over one period is a conserved energy, zero only at rest. -/
theorem positive_energy (M : Matrix ι ι ℤ) (r : ℕ) (hr : 0 < r) (h : M ^ r = 1) :
    ∃ en : (ι → ℤ) → ℤ, (∀ v, en (M *ᵥ v) = en v) ∧ ∀ v, v ≠ 0 → 0 < en v := by
  refine ⟨fun v => ∑ t ∈ range r, ∑ i, ((M ^ t) *ᵥ v) i ^ 2, fun v => ?_, fun v hv => ?_⟩
  · have a := Finset.sum_range_succ (fun t => ∑ i, ((M ^ t) *ᵥ v) i ^ 2) r
    have b := Finset.sum_range_succ' (fun t => ∑ i, ((M ^ t) *ᵥ v) i ^ 2) r
    simp only [h, pow_zero] at a b
    simp only [Matrix.mulVec_mulVec, ← pow_succ]
    linarith
  · obtain ⟨i, hi⟩ := Function.ne_iff.mp hv
    apply Finset.sum_pos' (fun t _ => Finset.sum_nonneg fun i _ => sq_nonneg _)
    refine ⟨0, mem_range.mpr hr, ?_⟩
    apply Finset.sum_pos' (fun i _ => sq_nonneg _)
    refine ⟨i, mem_univ i, ?_⟩
    simp only [pow_zero, Matrix.one_mulVec]
    have : v i ≠ 0 := hi
    positivity
end B1

/-- The hypotheses can be met: one stretch of a chain of three with its momentum, period 3. -/
theorem example_periodic : (!![0, -1; 1, -1] : Matrix (Fin 2) (Fin 2) ℤ) ^ 3 = 1 := by decide

/-- Control 1: one-to-one but not bounded, and no power is the identity. -/
theorem control_unbounded :
    (Function.Injective fun v : Fin 2 → ℤ => !![1, 1; 0, 1] *ᵥ v) ∧
    ∀ r, 0 < r → (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ) ^ r ≠ 1 := by
  constructor
  · intro v w h
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] at h0 h1
    ext i; fin_cases i <;> simp <;> linarith
  · intro r hr h
    have p : ∀ n : ℕ, (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ) ^ n = !![1, (n : ℤ); 0, 1] := by
      intro n
      induction n with
      | zero => ext i j; fin_cases i <;> fin_cases j <;> simp
      | succ n ih =>
        rw [pow_succ, ih]
        ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
        ring
    rw [p] at h
    have := congrFun (congrFun h 0) 1
    simp at this
    omega

/-- Control 2: bounded but not one-to-one, and no power is the identity. -/
theorem control_not_one_to_one : ∀ r, 0 < r → (0 : Matrix (Fin 1) (Fin 1) ℤ) ^ r ≠ 1 := by
  intro r hr
  rw [zero_pow hr.ne']
  decide

/-! ## B2. Nothing thins out -/

/-- Any cells, any (also non-linear) law `s t`. `en σ x` is the energy of cell `x` in state `σ`:
never negative, at least `c > 0` where the cell is disturbed. The total is `E` at every time.
Then at every time only finitely many cells are disturbed, at most `E / c`. -/
theorem no_thinning {Cell V : Type*} (rest : V) (s : ℕ → Cell → V) (en : (Cell → V) → Cell → ℝ)
    (c E : ℝ) (hc : 0 < c) (nonneg : ∀ σ x, 0 ≤ en σ x) (floor : ∀ σ x, σ x ≠ rest → c ≤ en σ x)
    (total : ∀ t, HasSum (en (s t)) E) (t : ℕ) :
    {x | s t x ≠ rest}.Finite ∧ ({x | s t x ≠ rest}.ncard : ℝ) ≤ E / c := by
  have fs : ∀ F : Finset Cell, (∀ x ∈ F, s t x ≠ rest) → (F.card : ℝ) ≤ E / c := by
    intro F hF
    rw [le_div_iff₀ hc]
    calc (F.card : ℝ) * c = ∑ x ∈ F, c := by simp
      _ ≤ ∑ x ∈ F, en (s t) x := Finset.sum_le_sum fun x hx => floor _ x (hF x hx)
      _ ≤ E := sum_le_hasSum F (fun x _ => nonneg _ x) (total t)
  have fin : {x | s t x ≠ rest}.Finite := by
    by_contra inf
    obtain ⟨F, hF, hc'⟩ := (show Set.Infinite _ from inf).exists_subset_card_eq (⌊E / c⌋₊ + 1)
    have a := fs F fun x hx => hF hx
    have b := Nat.lt_floor_add_one (E / c)
    rw [hc'] at a
    push_cast at a
    linarith
  refine ⟨fin, ?_⟩
  rw [Set.ncard_eq_toFinset_card _ fin]
  exact fs _ fun x hx => by simpa using hx

/-- Control: without the floor `c` the same energy 1 is spread over as many cells as one likes. -/
theorem control_no_floor (n : ℕ) (hn : 0 < n) :
    ∃ e : Fin n → ℝ, (∀ x, 0 < e x) ∧ ∑ x, e x = 1 := by
  refine ⟨fun _ => 1 / n, fun _ => by positivity, ?_⟩
  simp
  field_simp

/-! ## B4. Newton's form: only chains -/

section B4
variable {ι C : Type*} [Fintype ι] [DecidableEq ι] [DecidableEq C]

/-- A motion of the law `u(t+1) + u(t-1) = G u(t)` (`G = 2 - K`, `K` the springs). -/
def Motion (G : Matrix ι ι ℤ) (u : ℕ → ι → ℤ) : Prop :=
  ∀ t i, u (t + 2) i + u t i = (G *ᵥ u (t + 1)) i

/-- The motion with given first two places. -/
def run (G : Matrix ι ι ℤ) (a b : ι → ℤ) : ℕ → ι → ℤ
  | 0 => a
  | 1 => b
  | t + 2 => fun i => (G *ᵥ run G a b (t + 1)) i - run G a b t i

theorem run_motion (G : Matrix ι ι ℤ) (a b : ι → ℤ) : Motion G (run G a b) := by
  intro t i; simp [run]

/-- What is assumed of a body. `comp i` is the direction of displacement (x or y) of the
number `i`; there may be any number of directions, one is allowed. -/
structure Body (G : Matrix ι ι ℤ) (comp : ι → C) : Prop where
  /-- action equals reaction -/
  symm : ∀ i j, G i j = G j i
  /-- EQUAL masses, momentum: `K` vanishes on every common shift of one direction -/
  shift : ∀ i c, ∑ j with comp j = c, G i j = if comp i = c then 2 else 0
  /-- EVERY pair of whole-number places is a legal start, and all its stretches stay bounded -/
  legal : ∀ u, Motion G u → ∀ i j, comp i = comp j → ∃ B : ℤ, ∀ t, |u t i - u t j| ≤ B
  /-- at least two particles -/
  two : ∀ i, ∃ j, j ≠ i ∧ comp j = comp i

/-- `shift` with `symm` is conservation of momentum with equal masses. -/
theorem momentum {G : Matrix ι ι ℤ} {comp : ι → C} (h : Body G comp) (u : ℕ → ι → ℤ)
    (hu : Motion G u) (c : C) (t : ℕ) :
    ∑ i with comp i = c, (u (t + 2) i - u (t + 1) i) = ∑ i with comp i = c, (u (t + 1) i - u t i) := by
  have a : ∑ i with comp i = c, (G *ᵥ u (t + 1)) i = 2 * ∑ i with comp i = c, u (t + 1) i := by
    simp only [Matrix.mulVec, dotProduct]
    rw [Finset.sum_comm, Finset.mul_sum, Finset.sum_filter]
    apply Finset.sum_congr rfl
    intro j _
    rw [← Finset.sum_mul]
    simp only [h.symm _ j]
    rw [h.shift j c]
    split_ifs <;> simp
  have b := Finset.sum_congr rfl fun i (_ : i ∈ univ.filter fun i => comp i = c) => hu t i
  rw [a, Finset.sum_add_distrib] at b
  simp only [Finset.sum_sub_distrib]
  linarith

/-- Growth: a sequence with `a(t+2) + a(t) = μ a(t+1)`, `|μ| ≥ 2`, `a 0 = 0 ≠ a 1` is unbounded. -/
theorem grows (a : ℕ → ℝ) (μ : ℝ) (hμ : 2 ≤ |μ|) (h : ∀ t, a (t + 2) + a t = μ * a (t + 1))
    (h0 : a 0 = 0) (h1 : a 1 ≠ 0) (B : ℝ) : ∃ t, B < |a t| := by
  have p : 0 < |a 1| := abs_pos.mpr h1
  have step : ∀ t, |a t| + |a 1| ≤ |a (t + 1)| := by
    intro t
    induction t with
    | zero => simp [h0]
    | succ t ih =>
      have e : |μ| * |a (t + 1)| ≤ |a (t + 2)| + |a t| := by
        rw [← abs_mul, ← h t]; exact abs_add_le _ _
      nlinarith [abs_nonneg (a (t + 1))]
  have lin : ∀ t : ℕ, (t : ℝ) * |a 1| ≤ |a t| := by
    intro t
    induction t with
    | zero => simp
    | succ t ih => push_cast; linarith [step t]
  obtain ⟨n, hn⟩ := exists_nat_gt (B / |a 1|)
  refine ⟨n, lt_of_lt_of_le ?_ (lin n)⟩
  rwa [div_lt_iff₀ p] at hn

/-- The matrix as real numbers. -/
abbrev re (G : Matrix ι ι ℤ) : Matrix ι ι ℝ := G.map (Int.cast : ℤ → ℝ)

/-- Every value of `G` whose vector isn't a shift lies strictly between -2 and 2. PROVED from the
motion of all starts, not assumed. -/
theorem values {G : Matrix ι ι ℤ} {comp : ι → C} (h : Body G comp) (μ : ℝ) (v : ι → ℝ)
    (hv : re G *ᵥ v = μ • v) (ns : ∃ i j, comp i = comp j ∧ v i ≠ v j) : |μ| < 2 := by
  by_contra big
  push Not at big
  obtain ⟨p, q, pq, ne⟩ := ns
  -- start at rest, then push `p` by +1 and `q` by -1
  set u := run G 0 (Pi.single p 1 - Pi.single q 1) with hu
  have mu : Motion G u := run_motion G _ _
  have u0 : u 0 = 0 := rfl
  have u1 : u 1 = Pi.single p 1 - Pi.single q 1 := rfl
  -- the sum over each class stays 0
  have sum1 : ∀ c, ∑ i with comp i = c, u 1 i = 0 := by
    intro c
    simp only [u1, Pi.sub_apply, Finset.sum_sub_distrib, Finset.sum_filter, Pi.single_apply]
    simp only [← ite_and, and_comm (a := comp _ = c)]
    simp [ite_and, pq]
  have sums : ∀ c t, ∑ i with comp i = c, u t i = 0 ∧ ∑ i with comp i = c, u (t + 1) i = 0 := by
    intro c t
    induction t with
    | zero => exact ⟨by simp [u0], sum1 c⟩
    | succ t ih =>
      have m := momentum h u mu c t
      simp only [Finset.sum_sub_distrib] at m
      exact ⟨ih.2, by linarith [ih.1, ih.2]⟩
  -- so every place stays bounded
  have bd : ∀ i, ∃ B : ℤ, ∀ t, |u t i| ≤ B := by
    intro i
    have : ∀ j, ∃ B : ℤ, comp i = comp j → ∀ t, |u t i - u t j| ≤ B := by
      intro j
      by_cases e : comp i = comp j
      · obtain ⟨B, hB⟩ := h.legal u mu i j e
        exact ⟨B, fun _ => hB⟩
      · exact ⟨0, fun f => absurd f e⟩
    choose B hB using this
    refine ⟨∑ j with comp j = comp i, B j, fun t => ?_⟩
    have card : 1 ≤ ((univ.filter fun j => comp j = comp i).card : ℤ) := by
      exact_mod_cast Finset.card_pos.mpr ⟨i, by simp⟩
    have e : ((univ.filter fun j => comp j = comp i).card : ℤ) * u t i
        = ∑ j with comp j = comp i, (u t i - u t j) := by
      rw [Finset.sum_sub_distrib, (sums (comp i) t).1]; simp
    calc |u t i| ≤ ((univ.filter fun j => comp j = comp i).card : ℤ) * |u t i| := by
          exact le_mul_of_one_le_left (abs_nonneg _) card
      _ = |∑ j with comp j = comp i, (u t i - u t j)| := by
          rw [← e, abs_mul, abs_of_nonneg (zero_le_one.trans card)]
      _ ≤ ∑ j with comp j = comp i, |u t i - u t j| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ _ := Finset.sum_le_sum fun j hj => hB j (by simpa using (Finset.mem_filter.mp hj).2.symm) t
  choose B hB using bd
  -- the coordinate along `v` grows
  have recur : ∀ t, (∑ i, v i * (u (t + 2) i : ℝ)) + ∑ i, v i * (u t i : ℝ)
      = μ * ∑ i, v i * (u (t + 1) i : ℝ) := by
    intro t
    have e : ∀ i, (u (t + 2) i : ℝ) + u t i = ∑ j, (G i j : ℝ) * u (t + 1) j := by
      intro i
      have := mu t i
      simp only [Matrix.mulVec, dotProduct] at this
      exact_mod_cast this
    have ev : ∀ j, ∑ i, (G j i : ℝ) * v i = μ * v j := by
      intro j
      have := congrFun hv j
      simpa [Matrix.mulVec, dotProduct] using this
    rw [← Finset.sum_add_distrib, Finset.mul_sum]
    calc _ = ∑ i, ∑ j, v i * ((G i j : ℝ) * u (t + 1) j) := by
          apply Finset.sum_congr rfl; intro i _; rw [← mul_add, e i, Finset.mul_sum]
      _ = ∑ j, ∑ i, v i * ((G i j : ℝ) * u (t + 1) j) := Finset.sum_comm
      _ = _ := by
          apply Finset.sum_congr rfl; intro j _
          rw [← mul_assoc, ← ev j, Finset.sum_mul]
          apply Finset.sum_congr rfl; intro i _
          rw [h.symm i j]; ring
  obtain ⟨t, ht⟩ := grows (fun t => ∑ i, v i * (u t i : ℝ)) μ big recur (by simp [u0])
    (by
      simp only [u1, Pi.sub_apply, Pi.single_apply]
      push_cast
      simp only [mul_sub, Finset.sum_sub_distrib]
      simpa [sub_eq_zero] using ne) (∑ i, |v i| * B i)
  apply absurd ht
  push Not
  calc |∑ i, v i * (u t i : ℝ)| ≤ ∑ i, |v i * (u t i : ℝ)| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ _ := Finset.sum_le_sum fun i _ => by
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_left (by exact_mod_cast hB i t) (abs_nonneg _)

/-- Every row of `G` has square sum at most 3. -/
theorem row_square {G : Matrix ι ι ℤ} {comp : ι → C} (h : Body G comp) (i : ι) :
    ∑ j, G i j ^ 2 ≤ 3 := by
  have her : (re G).IsHermitian := by
    ext a b; simp [Matrix.conjTranspose_apply, h.symm b a]
  set b := her.eigenvectorBasis with hb
  set l := her.eigenvalues with hl
  have ev : ∀ k, re G *ᵥ (b k).ofLp = l k • (b k).ofLp := her.mulVec_eigenvectorBasis
  -- a vector of the basis is either a class function with value 2, or has |value| < 2
  have shiftval : ∀ k, (∀ p q, comp p = comp q → b k p = b k q) → b k i ≠ 0 → l k = 2 := by
    intro k hk hi
    have e := congrFun (ev k) i
    simp only [Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul, Matrix.map_apply] at e
    have : ∑ j, (G i j : ℝ) * b k j = 2 * b k i := by
      have inner : ∀ c, ∑ j with comp j = c, (G i j : ℝ) * b k j
          = if comp i = c then 2 * b k i else 0 := by
        intro c
        by_cases hc : ∃ j, comp j = c
        · obtain ⟨j0, hj0⟩ := hc
          have : ∑ j with comp j = c, (G i j : ℝ) * b k j = (∑ j with comp j = c, (G i j : ℝ)) * b k j0 := by
            rw [Finset.sum_mul]
            apply Finset.sum_congr rfl
            intro j hj
            rw [hk j j0 (by rw [hj0]; exact (Finset.mem_filter.mp hj).2)]
          rw [this]
          have s := h.shift i c
          have s' : ∑ j with comp j = c, (G i j : ℝ) = if comp i = c then 2 else 0 := by
            exact_mod_cast s
          rw [s']
          split_ifs with g
          · rw [hk j0 i (by rw [hj0, g])]
          · simp
        · have : comp i ≠ c := fun g => hc ⟨i, g⟩
          rw [if_neg this, Finset.filter_eq_empty_iff.mpr (fun j _ g => hc ⟨j, g⟩)]
          simp
      have fib := Finset.sum_fiberwise_of_maps_to (s := univ) (t := univ.image comp) (g := comp)
        (fun j _ => Finset.mem_image_of_mem _ (mem_univ j)) (fun j => (G i j : ℝ) * b k j)
      rw [← fib, Finset.sum_congr rfl fun c _ => inner c]
      simp
    exact mul_right_cancel₀ hi (by linarith)
  have dich : ∀ k, |l k| < 2 ∨ ∀ p q, comp p = comp q → b k p = b k q := by
    intro k
    by_cases c : ∀ p q, comp p = comp q → b k p = b k q
    · exact Or.inr c
    · push Not at c
      exact Or.inl (values h (l k) _ (ev k) c)
  have rowk : ∀ k, inner ℝ (b k) (WithLp.toLp 2 fun j => (G i j : ℝ)) = l k * b k i := by
    intro k
    have e := congrFun (ev k) i
    simp only [Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul, Matrix.map_apply] at e
    rw [← e]
    simp [PiLp.inner_apply]
  have one : ∀ j, inner ℝ (b j) (EuclideanSpace.single i (1 : ℝ)) = b j i := by
    intro j; simp [EuclideanSpace.inner_single_right]
  have rowsum : ∑ j, (G i j : ℝ) ^ 2 = ∑ k, l k ^ 2 * b k i ^ 2 := by
    have := b.sum_sq_norm_inner_right (WithLp.toLp 2 fun j => (G i j : ℝ))
    simp only [rowk, EuclideanSpace.norm_sq_eq] at this
    simp only [Real.norm_eq_abs, sq_abs, mul_pow] at this
    exact this.symm
  have unit : ∑ k, b k i ^ 2 = 1 := by
    have := b.sum_sq_norm_inner_right (EuclideanSpace.single i (1 : ℝ))
    simp only [one] at this
    simpa [Real.norm_eq_abs, sq_abs] using this
  have le4 : ∀ k, l k ^ 2 * b k i ^ 2 ≤ 4 * b k i ^ 2 := by
    intro k
    by_cases z : b k i = 0
    · simp [z]
    have : l k ^ 2 ≤ 4 := by
      rcases dich k with d | d
      · nlinarith [abs_lt.mp d]
      · rw [shiftval k d z]; norm_num
    exact mul_le_mul_of_nonneg_right this (sq_nonneg _)
  have lt4 : ∑ k, l k ^ 2 * b k i ^ 2 < ∑ k, 4 * b k i ^ 2 := by
    apply Finset.sum_lt_sum (fun k _ => le4 k)
    by_contra no
    push Not at no
    -- then `i` is seen only by shifts, but a partner of `i` can't be told from it
    obtain ⟨j, ji, cj⟩ := h.two i
    have orth : ∑ k, b k i * b k j = 0 := by
      have := b.sum_inner_mul_inner (EuclideanSpace.single i (1 : ℝ)) (EuclideanSpace.single j 1)
      simpa [EuclideanSpace.inner_single_left, EuclideanSpace.inner_single_right, ji, ji.symm] using this
    have same : ∀ k, b k i * b k j = b k i ^ 2 := by
      intro k
      by_cases z : b k i = 0
      · simp [z]
      rcases dich k with d | d
      · have p : 0 < b k i ^ 2 := by positivity
        have q : l k ^ 2 < 4 := by nlinarith [abs_lt.mp d]
        have := no k (mem_univ k)
        nlinarith
      · rw [d j i cj]; ring
    rw [Finset.sum_congr rfl fun k _ => same k, unit] at orth
    norm_num at orth
  rw [← Finset.mul_sum, unit, ← rowsum] at lt4
  have : ∑ j, G i j ^ 2 < 4 := by exact_mod_cast (by linarith : ∑ j, (G i j : ℝ) ^ 2 < 4)
  omega

/-- The whole row sums to 2. -/
theorem row_sum {G : Matrix ι ι ℤ} {comp : ι → C} (h : Body G comp) (i : ι) : ∑ j, G i j = 2 := by
  have fib := Finset.sum_fiberwise_of_maps_to (s := univ) (t := univ.image comp) (g := comp)
    (fun j _ => Finset.mem_image_of_mem _ (mem_univ j)) (fun j => G i j)
  rw [← fib, Finset.sum_congr rfl fun c _ => h.shift i c]
  simp

/-- **B4, the rows.** Every row of `G` has exactly two entries 1, both in its own component, and
all other entries are 0. So every particle has two unit springs, or one if it counts itself. -/
theorem only_chains {G : Matrix ι ι ℤ} {comp : ι → C} (h : Body G comp) (i : ι) :
    ∃ j k, j ≠ k ∧ comp j = comp i ∧ comp k = comp i ∧
      ∀ l, G i l = if l = j ∨ l = k then 1 else 0 := by
  have sq := row_square h i
  have su := row_sum h i
  have term : ∀ l, 0 ≤ G i l ^ 2 - G i l := fun l => by
    rcases le_or_gt (G i l) 0 with a | a <;> nlinarith
  have all : ∑ l, (G i l ^ 2 - G i l) ≤ 1 := by rw [Finset.sum_sub_distrib]; linarith
  have bin : ∀ l, G i l = 0 ∨ G i l = 1 := by
    intro l
    have a := (Finset.single_le_sum (fun l _ => term l) (mem_univ l)).trans all
    have lo : -1 < G i l := by nlinarith
    have hi : G i l < 2 := by nlinarith
    omega
  have nn : ∀ l, 0 ≤ G i l := fun l => by rcases bin l with a | a <;> simp [a]
  have own : ∀ l, G i l = 1 → comp l = comp i := by
    intro l hl
    by_contra ne
    have z := h.shift i (comp l)
    rw [if_neg (Ne.symm ne)] at z
    have := (Finset.sum_eq_zero_iff_of_nonneg fun j _ => nn j).mp z l (by simp)
    omega
  have card : (univ.filter fun l => G i l = 1).card = 2 := by
    have : ∑ l, G i l = ((univ.filter fun l => G i l = 1).card : ℤ) := by
      rw [Finset.card_filter]
      push_cast
      apply Finset.sum_congr rfl
      intro l _
      rcases bin l with a | a <;> simp [a]
    rw [su] at this
    exact_mod_cast this.symm
  obtain ⟨j, k, ne, e⟩ := Finset.card_eq_two.mp card
  have mem : ∀ l, G i l = 1 ↔ l = j ∨ l = k := by
    intro l
    have := Finset.ext_iff.mp e l
    simpa using this
  refine ⟨j, k, ne, own j ((mem j).2 (Or.inl rfl)), own k ((mem k).2 (Or.inr rfl)), fun l => ?_⟩
  split_ifs with g
  · exact (mem l).2 g
  · exact (bin l).resolve_right fun f => g ((mem l).1 f)

/-- **B4, connected.** A set of particles that contains every neighbour of its members contains
all of the component of each member. -/
theorem connected {G : Matrix ι ι ℤ} {comp : ι → C} (h : Body G comp) (S : Finset ι)
    (closed : ∀ i ∈ S, ∀ j, G i j ≠ 0 → j ∈ S) (i j : ι) (hi : i ∈ S) (hj : comp i = comp j) :
    j ∈ S := by
  by_contra nj
  have := values h 2 (fun l => if l ∈ S then 1 else 0) (by
    ext a
    simp only [Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul, Matrix.map_apply]
    by_cases ha : a ∈ S
    · have e : ∀ l, (G a l : ℝ) * (if l ∈ S then 1 else 0) = G a l := by
        intro l
        by_cases z : G a l = 0
        · simp [z]
        · simp [closed a ha l z]
      simp only [e, ha, if_true]
      exact_mod_cast (row_sum h a).trans (by norm_num)
    · have e : ∀ l, (G a l : ℝ) * (if l ∈ S then 1 else 0) = 0 := by
        intro l
        by_cases hl : l ∈ S
        · have : G a l = 0 := by
            by_contra z
            exact ha (closed l hl a (by rwa [h.symm l a]))
          simp [this]
        · simp [hl]
      simp [e, ha]) ⟨i, j, hj, by simp [hi, nj]⟩
  norm_num at this

/-- **B4, no even ring.** No motion pattern changes sign along every bond. (A particle that counts
itself, the end of a chain, forbids it too; in a ring it means an odd number.) -/
theorem no_alternation {G : Matrix ι ι ℤ} {comp : ι → C} (h : Body G comp) (σ : ι → ℤ)
    (alt : ∀ i j, G i j ≠ 0 → σ j = -σ i) : ∀ i, σ i = 0 := by
  intro i
  obtain ⟨j, k, _, cj, _, e⟩ := only_chains h i
  have a := alt i j (by simp [e j])
  by_contra z
  have := values h (-2) (fun l => (σ l : ℝ)) (by
    ext a
    simp only [Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul, Matrix.map_apply]
    have e : ∀ l, G a l * σ l = G a l * (-σ a) := by
      intro l
      by_cases z : G a l = 0
      · simp [z]
      · rw [alt a l z]
    have : ∑ l, G a l * σ l = -2 * σ a := by
      rw [Finset.sum_congr rfl fun l _ => e l, ← Finset.sum_mul, row_sum h a]; ring
    exact_mod_cast this) ⟨i, j, cj.symm, by
      have : σ i ≠ σ j := by omega
      exact_mod_cast this⟩
  norm_num at this

end B4

/-! ### Examples and controls -/

/-- The assumptions can be met: two particles and one spring. -/
theorem example_pair : Body (!![1, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) (fun _ => ()) := by
  refine ⟨by intro i j; fin_cases i <;> fin_cases j <;> rfl, ?_, ?_, ?_⟩
  · intro i c; fin_cases i <;> simp [Fin.sum_univ_two]
  · intro u hu i j _
    have d : ∀ t, u (t + 2) 0 - u (t + 2) 1 = -(u t 0 - u t 1) := by
      intro t
      have a := hu t 0
      have b := hu t 1
      simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] at a b
      linarith
    have bd : ∀ t, |u t 0 - u t 1| ≤ max |u 0 0 - u 0 1| |u 1 0 - u 1 1| ∧
        |u (t + 1) 0 - u (t + 1) 1| ≤ max |u 0 0 - u 0 1| |u 1 0 - u 1 1| := by
      intro t
      induction t with
      | zero => exact ⟨le_max_left _ _, le_max_right _ _⟩
      | succ t ih => exact ⟨ih.2, by rw [d t, abs_neg]; exact ih.1⟩
    refine ⟨max |u 0 0 - u 0 1| |u 1 0 - u 1 1|, fun t => ?_⟩
    fin_cases i <;> fin_cases j
    · simp
    · exact (bd t).1
    · rw [abs_sub_comm]; exact (bd t).1
    · simp
  · intro i; fin_cases i
    · exact ⟨1, by decide, rfl⟩
    · exact ⟨0, by decide, rfl⟩

/-- One particle tied to three others by unit springs: `G = 2 - K`. -/
def star : Matrix (Fin 4) (Fin 4) ℤ := !![-1, 1, 1, 1; 1, 1, 0, 0; 1, 0, 1, 0; 1, 0, 0, 1]

/-- Control: the star of three has equal masses, momentum and reaction, but some whole-number start
of it has a stretch that grows without bound. -/
theorem control_star :
    ¬ ∀ u, Motion star u → ∀ i j : Fin 4, ∃ B : ℤ, ∀ t, |u t i - u t j| ≤ B := by
  intro h
  have b : Body star (fun _ => ()) :=
    ⟨by intro i j; fin_cases i <;> fin_cases j <;> rfl,
     by intro i c; fin_cases i <;> simp [star, Fin.sum_univ_four],
     fun u hu i j _ => h u hu i j,
     by
      intro i
      by_cases e : i = 0
      · exact ⟨1, by rw [e]; decide, rfl⟩
      · exact ⟨0, Ne.symm e, rfl⟩⟩
  have := row_square b 0
  revert this
  decide

/-- Control: "EVERY start" is needed. The same star has a start in which it swings for ever with
places in -1, 0, 1. A law that calls only such starts legal is not covered by `only_chains`. -/
theorem control_special_start :
    ∃ u, Motion star u ∧ u 1 ≠ u 0 ∧ ∀ t i, |u t i| ≤ 1 := by
  let a : ℕ → ℤ := fun t => ![0, 1, 1, 0, -1, -1] ⟨t % 6, Nat.mod_lt _ (by norm_num)⟩
  let w : Fin 4 → ℤ := ![0, 1, -1, 0]
  have cyc : ∀ m : ℕ, ∃ r : Fin 6, ∀ k, a (m + k) = a (r + k) := by
    intro m
    refine ⟨⟨m % 6, Nat.mod_lt _ (by norm_num)⟩, fun k => ?_⟩
    simp only [a]
    congr 2
    simp
  have ha : ∀ t, a (t + 2) + a t = a (t + 1) := by
    intro t
    obtain ⟨r, hr⟩ := cyc t
    have h0 := hr 0
    simp only [add_zero] at h0
    rw [hr 2, hr 1, h0]
    clear hr h0
    revert r
    decide
  refine ⟨fun t i => a t * w i, ?_, ?_, ?_⟩
  · intro t i
    have e : (star *ᵥ fun i => a (t + 1) * w i) i = a (t + 1) * w i := by
      fin_cases i <;> simp [star, w, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    rw [e, ← ha t]; ring
  · intro h
    have := congrFun h 1
    revert this
    decide
  · intro t i
    obtain ⟨r, hr⟩ := cyc t
    have h0 := hr 0
    simp only [add_zero] at h0
    simp only [h0]
    clear hr h0
    revert r i
    decide

/-- The closed ring of four. -/
def ring4 : Matrix (Fin 4) (Fin 4) ℤ := !![0, 1, 0, 1; 1, 0, 1, 0; 0, 1, 0, 1; 1, 0, 1, 0]

/-- Control: the ring of four has the right rows, but the start 0, (-1, 1, -1, 1) grows: the row
statement alone doesn't make a body, `no_alternation` is a further restriction. -/
theorem control_ring4 : ∃ u, Motion ring4 u ∧ ∀ t, |u t 0 - u t 1| = 2 * (t : ℤ) := by
  refine ⟨fun t i => (t : ℤ) * (-1) ^ t * ![1, -1, 1, -1] i, ?_, ?_⟩
  · intro t i
    fin_cases i <;> simp [ring4, Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;> ring
  · intro t
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
    have : (t : ℤ) * (-1) ^ t * 1 - (t : ℤ) * (-1) ^ t * -1 = (2 * t) * (-1) ^ t := by ring
    rw [this, abs_mul, abs_pow, abs_neg, abs_one, one_pow, mul_one, abs_of_nonneg (by positivity)]

end OnlyChains

#print axioms OnlyChains.periodic
#print axioms OnlyChains.positive_energy
#print axioms OnlyChains.control_unbounded
#print axioms OnlyChains.control_not_one_to_one
#print axioms OnlyChains.no_thinning
#print axioms OnlyChains.control_no_floor
#print axioms OnlyChains.momentum
#print axioms OnlyChains.values
#print axioms OnlyChains.only_chains
#print axioms OnlyChains.connected
#print axioms OnlyChains.no_alternation
#print axioms OnlyChains.example_pair
#print axioms OnlyChains.control_star
#print axioms OnlyChains.control_special_start
#print axioms OnlyChains.control_ring4
