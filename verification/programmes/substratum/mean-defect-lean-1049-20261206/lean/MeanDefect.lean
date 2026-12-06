import Mathlib

/-!
# Mean defect of integer update rules under independent two-point offsets

Record MEAN-DEFECT-LEAN (#1049). A rule is a function `F : Finset ι → K` of the set of raised
coordinates (equivalently of a `0/1` pattern on the coordinates `s`). Each coordinate `j` is
raised independently with probability `f j`; `mom s F f` is the first moment of the rule.

* Target 1: the first moment is a multilinear integer polynomial (`momPoly`, `aeval_momPoly`,
  `degreeOf_momPoly_le`);
  mean-linearity on a two-value grid of fractions, or on all fractions, holds iff the rule is
  affine on the cube (`meanLinear_grid_iff_affine`, `meanLinear_all_iff_affine`); the weights of
  a mean-linear integer rule are integers (`weights_int_of_meanLinear`), so no integer rule is
  mean-linear with a weight `1/d`, `d ≥ 2` (`no_meanLinear_inv`).
* Target 2: at a common fraction `x` the first moment is the polynomial `diagPoly`; it equals the
  target `c + (n/d) x` identically iff the rule is layer balanced (`diag_eq_target_iff`), already
  when it holds on any infinite set (`layerBalanced_of_infinite`); a rule constant on the one-hot
  patterns is never layer balanced for `d ≥ 2` (`not_layerBalanced_oneHot`); otherwise the
  defect vanishes at no more than `n` fractions (`card_zeroSet_le`). At first order in the
  profile gradient every integer rule has slope `g` with `g 0 ∈ ℤ`, so `g ≠ 1/d` and
  `g x = 1/d` at no more than `n - 1` fractions (`mom_split`, `slope_diag_ne_inv`). Control:
  `asym_diag`, a non-symmetric layer-balanced rule.
* Target 3: for `R_q`, `roundG s = ⌊(s+1)/3⌋`, the residual is `-(2/(3√3)) Im ω^s`
  (`residual_eq`); under independent integer offsets with any finitely supported laws the mean
  residual is `-(2/(3√3)) Im ∏ j, ν̂ j ω` (`meanResidual_eq`), so it vanishes iff that product is
  real (`meanResidual_eq_zero_iff`). Control: direct enumeration (`enumResidual_quarter`,
  `enumResidual_half`) against the formula (`residueFormula_quarter`, `residueFormula_half`).
* Target 4: on any finite graph with neighbourhoods `N i`, for the two-time rule
  `y(t+1) = G(∑_{N i} y(t)) - y(t-1)` with `G(n_i k - S) = 2k - G(S)`, an initial law invariant
  under `y ↦ k - y` gives zero mean residual (`meanResidual_persist`) and zero mean block error
  for any linear block map fixing constants and block update doubling them
  (`meanBlockError_persist`) at every step; `R_q` meets the hypothesis on every graph of degree
  six (`roundG_refl`, `meanResidual_persist_Rq`). The mechanism is `mean_antisymm_iterate`.
* Target 5 (step 2): for independent initial slices, `E ω^{S_i(2)} = Φ_i · conj H_i` with
  `Φ_i = E ω^{∑_{N i} G(S_j(1))}` and `H_i = E ω^{S_i(0)}` (`step2_char`); the step-2 mean
  residual is `-(2/(3√3)) Im (Φ_i conj H_i)` (`step2_meanResidual`), which splits as
  `-Re Φ · ρ₁ - (2/(3√3)) Im Φ · Re H` with `ρ₁` the step-1 mean residual (`step2_decomp`).
-/

open Finset

namespace MeanDefect

variable {ι K : Type*} [DecidableEq ι] [Field K]

/-- Weight of the offset pattern `S` on the coordinates `s`, for independent fractions `f`. -/
def wt (s S : Finset ι) (f : ι → K) : K := ∏ j ∈ s, if j ∈ S then f j else 1 - f j

/-- First moment of `F` under independent two-point offsets on the coordinates `s`. -/
def mom (s : Finset ι) (F : Finset ι → K) (f : ι → K) : K :=
  ∑ S ∈ s.powerset, wt s S f * F S

lemma wt_insert_of_subset {a : ι} {s S : Finset ι} (ha : a ∉ s) (hS : S ⊆ s) (f : ι → K) :
    wt (insert a s) S f = (1 - f a) * wt s S f := by
  have haS : a ∉ S := fun h => ha (hS h)
  simp [wt, prod_insert ha, haS]

lemma wt_insert_insert {a : ι} {s S : Finset ι} (ha : a ∉ s) (f : ι → K) :
    wt (insert a s) (insert a S) f = f a * wt s S f := by
  unfold wt
  rw [prod_insert ha]
  simp only [mem_insert, true_or, if_true]
  congr 1
  refine prod_congr rfl fun j hj => ?_
  have hja : j ≠ a := fun h => ha (h ▸ hj)
  simp [hja]

lemma mom_insert {a : ι} {s : Finset ι} (ha : a ∉ s) (F : Finset ι → K) (f : ι → K) :
    mom (insert a s) F f =
      (1 - f a) * mom s F f + f a * mom s (fun S => F (insert a S)) f := by
  unfold mom
  rw [sum_powerset_insert ha, mul_sum, mul_sum]
  congr 1
  · refine sum_congr rfl fun S hS => ?_
    rw [wt_insert_of_subset ha (mem_powerset.mp hS)]; ring
  · refine sum_congr rfl fun S _ => ?_
    rw [wt_insert_insert ha]; ring

lemma mom_update {a : ι} {s : Finset ι} (ha : a ∉ s) (F : Finset ι → K) (f : ι → K) (x : K) :
    mom s F (Function.update f a x) = mom s F f := by
  unfold mom wt
  refine sum_congr rfl fun S _ => ?_
  congr 1
  refine prod_congr rfl fun j hj => ?_
  have hja : j ≠ a := fun h => ha (h ▸ hj)
  simp [Function.update_of_ne hja]

lemma mom_congr {s : Finset ι} {F G : Finset ι → K} (h : ∀ S ⊆ s, F S = G S) (f : ι → K) :
    mom s F f = mom s G f := by
  unfold mom
  exact sum_congr rfl fun S hS => by rw [h S (mem_powerset.mp hS)]

/-- Affine rules on the cube are mean-linear for every choice of fractions. -/
theorem mom_affine (w : ι → K) (s : Finset ι) (c : K) (f : ι → K) :
    mom s (fun S => c + ∑ j ∈ S, w j) f = c + ∑ j ∈ s, w j * f j := by
  induction s using Finset.induction_on generalizing c with
  | empty => simp [mom, wt]
  | insert a s ha ih =>
    rw [mom_insert ha]
    have h2 : mom s (fun S => c + ∑ j ∈ insert a S, w j) f
        = mom s (fun S => (c + w a) + ∑ j ∈ S, w j) f := by
      refine mom_congr (fun S hS => ?_) f
      have haS : a ∉ S := fun h => ha (hS h)
      rw [sum_insert haS]; ring
    rw [h2, ih, ih, sum_insert ha]; ring

/-- Target 1, main direction: mean-linearity on a two-value grid of fractions forces the
rule to be affine on the cube. Two distinct fractions per coordinate suffice. -/
theorem affine_of_meanLinear (p q : ι → K) (hpq : ∀ j, p j ≠ q j) (w : ι → K) :
    ∀ (s : Finset ι) (F : Finset ι → K) (c : K),
      (∀ f : ι → K, (∀ j, f j = p j ∨ f j = q j) → mom s F f = c + ∑ j ∈ s, w j * f j) →
      ∀ S ⊆ s, F S = c + ∑ j ∈ S, w j := by
  intro s
  induction s using Finset.induction_on with
  | empty =>
    intro F c H S hS
    have hS0 : S = ∅ := subset_empty.mp hS
    have := H p (fun j => Or.inl rfl)
    simpa [mom, wt, hS0] using this
  | insert a s ha ih =>
    intro F c H
    set F' : Finset ι → K := fun S => F (insert a S) with hF'
    have key : ∀ f : ι → K, (∀ j, f j = p j ∨ f j = q j) →
        mom s F f = c + ∑ j ∈ s, w j * f j ∧
        mom s F' f = (c + w a) + ∑ j ∈ s, w j * f j := by
      intro f hf
      have gp : ∀ j, Function.update f a (p a) j = p j ∨ Function.update f a (p a) j = q j := by
        intro j; by_cases hj : j = a
        · subst hj; simp
        · simp [Function.update_of_ne hj, hf j]
      have gq : ∀ j, Function.update f a (q a) j = p j ∨ Function.update f a (q a) j = q j := by
        intro j; by_cases hj : j = a
        · subst hj; simp
        · simp [Function.update_of_ne hj, hf j]
      have hsum : ∀ x : K, ∑ j ∈ s, w j * Function.update f a x j = ∑ j ∈ s, w j * f j := by
        intro x
        refine sum_congr rfl fun j hj => ?_
        have hja : j ≠ a := fun h => ha (h ▸ hj)
        simp [Function.update_of_ne hja]
      have E1 := H _ gp
      have E2 := H _ gq
      rw [mom_insert ha, mom_update ha, mom_update ha, sum_insert ha, hsum] at E1 E2
      simp only [Function.update_self] at E1 E2
      set X := mom s F f
      set Y := mom s F' f
      set L := ∑ j ∈ s, w j * f j
      have h3 : (q a - p a) * (Y - X - w a) = 0 := by linear_combination E2 - E1
      have hne : q a - p a ≠ 0 := sub_ne_zero.mpr (hpq a).symm
      have hY : Y = X + w a := by
        have := (mul_eq_zero.mp h3).resolve_left hne
        linear_combination this
      have hX : X = c + L := by linear_combination E1 - p a * (hY)
      exact ⟨hX, by rw [hY, hX]; ring⟩
    have IH1 := ih F c (fun f hf => (key f hf).1)
    have IH2 := ih F' (c + w a) (fun f hf => (key f hf).2)
    intro S hS
    by_cases haS : a ∈ S
    · have hsub : S.erase a ⊆ s := by
        intro j hj
        have hj' := mem_erase.mp hj
        rcases mem_insert.mp (hS hj'.2) with h | h
        · exact absurd h hj'.1
        · exact h
      have := IH2 (S.erase a) hsub
      simp only [hF', insert_erase haS] at this
      rw [this, ← add_sum_erase S w haS]; ring
    · exact IH1 S (fun j hj => by
        rcases mem_insert.mp (hS hj) with h | h
        · exact absurd (h ▸ hj) haS
        · exact h)

/-- Target 1 as an equivalence: mean-linearity on a two-value grid of fractions, mean-linearity
for all fractions, and affinity on the cube are the same condition. -/
theorem meanLinear_grid_iff_affine (p q : ι → K) (hpq : ∀ j, p j ≠ q j) (w : ι → K)
    (s : Finset ι) (F : Finset ι → K) (c : K) :
    (∀ f : ι → K, (∀ j, f j = p j ∨ f j = q j) → mom s F f = c + ∑ j ∈ s, w j * f j) ↔
      (∀ S ⊆ s, F S = c + ∑ j ∈ S, w j) := by
  constructor
  · exact affine_of_meanLinear p q hpq w s F c
  · intro h f _
    rw [mom_congr h f, mom_affine]

theorem meanLinear_all_iff_affine (w : ι → K) (s : Finset ι) (F : Finset ι → K) (c : K) :
    (∀ f : ι → K, mom s F f = c + ∑ j ∈ s, w j * f j) ↔ (∀ S ⊆ s, F S = c + ∑ j ∈ S, w j) := by
  constructor
  · intro h
    exact affine_of_meanLinear (fun _ => (0 : K)) (fun _ => 1) (fun _ => zero_ne_one) w s F c
      (fun f _ => h f)
  · intro h f
    rw [mom_congr h f, mom_affine]

/-- Integer rules: the weights of a mean-linear integer rule are integers. -/
theorem weights_int_of_meanLinear (p q : ι → K) (hpq : ∀ j, p j ≠ q j) (w : ι → K)
    (s : Finset ι) (G : Finset ι → ℤ) (c : K)
    (H : ∀ f : ι → K, (∀ j, f j = p j ∨ f j = q j) →
      mom s (fun S => (G S : K)) f = c + ∑ j ∈ s, w j * f j) :
    ∀ j ∈ s, w j = ((G {j} - G ∅ : ℤ) : K) := by
  intro j hj
  have h := affine_of_meanLinear p q hpq w s _ c H
  have h0 := h ∅ (empty_subset _)
  have h1 := h {j} (singleton_subset_iff.mpr hj)
  simp only [sum_empty, add_zero, sum_singleton] at h0 h1
  push_cast
  rw [h1, h0]; ring

/-- Target 1, obstruction: no integer rule is mean-linear with a weight `1/d`, `d ≥ 2`,
on any two-value grid of fractions. -/
theorem no_meanLinear_inv (d : ℕ) (hd : 2 ≤ d) (p q : ι → ℚ) (hpq : ∀ j, p j ≠ q j)
    (s : Finset ι) (G : Finset ι → ℤ) (c : ℚ) (j₀ : ι) (hj₀ : j₀ ∈ s) (w : ι → ℚ)
    (hw : w j₀ = 1 / d) :
    ¬ (∀ f : ι → ℚ, (∀ j, f j = p j ∨ f j = q j) →
        mom s (fun S => (G S : ℚ)) f = c + ∑ j ∈ s, w j * f j) := by
  intro H
  have h := weights_int_of_meanLinear p q hpq w s G c H j₀ hj₀
  rw [hw] at h
  set z : ℤ := G {j₀} - G ∅
  have hdpos : (0 : ℚ) < d := by exact_mod_cast (by omega : 0 < d)
  have hlt : (1 : ℚ) / d < 1 := by
    rw [div_lt_one hdpos]; exact_mod_cast (by omega : 1 < d)
  have hpos : (0 : ℚ) < 1 / d := by positivity
  rw [h] at hlt hpos
  have h1 : z < 1 := by exact_mod_cast hlt
  have h2 : 0 < z := by exact_mod_cast hpos
  omega

/-- The first moment of an integer rule is the evaluation of a polynomial with integer
coefficients, one factor `X j` or `1 - X j` per coordinate in each term. -/
noncomputable def momPoly (s : Finset ι) (G : Finset ι → ℤ) : MvPolynomial ι ℤ :=
  ∑ S ∈ s.powerset, MvPolynomial.C (G S) *
    ∏ j ∈ s, if j ∈ S then MvPolynomial.X j else 1 - MvPolynomial.X j

theorem aeval_momPoly (s : Finset ι) (G : Finset ι → ℤ) (f : ι → K) :
    MvPolynomial.aeval f (momPoly s G) = mom s (fun S => (G S : K)) f := by
  simp only [momPoly, mom, wt, map_sum, map_mul, map_prod, eq_intCast]
  refine sum_congr rfl fun S _ => ?_
  rw [map_intCast, mul_comm]
  congr 1
  refine prod_congr rfl fun j _ => ?_
  split_ifs <;> simp

/-- The first-moment polynomial is multilinear: degree at most one in each variable. -/
theorem degreeOf_momPoly_le (s : Finset ι) (G : Finset ι → ℤ) (i : ι) :
    (momPoly s G).degreeOf i ≤ 1 := by
  unfold momPoly
  refine (MvPolynomial.degreeOf_sum_le _ _ _).trans (Finset.sup_le fun S _ => ?_)
  refine (MvPolynomial.degreeOf_C_mul_le _ _ _).trans ?_
  refine (MvPolynomial.degreeOf_prod_le _ _ _).trans ?_
  have hf : ∀ j, (if j ∈ S then MvPolynomial.X j else 1 - MvPolynomial.X j :
      MvPolynomial ι ℤ).degreeOf i ≤ if i = j then 1 else 0 := by
    intro j
    have hX : (MvPolynomial.X j : MvPolynomial ι ℤ).degreeOf i = if i = j then 1 else 0 :=
      MvPolynomial.degreeOf_X i j
    split_ifs with h1 h2 h2
    · rw [hX, if_pos h2]
    · rw [hX, if_neg h2]
    · refine (MvPolynomial.degreeOf_sub_le _ _ _).trans ?_
      rw [MvPolynomial.degreeOf_one, hX, if_pos h2]; simp
    · refine (MvPolynomial.degreeOf_sub_le _ _ _).trans ?_
      rw [MvPolynomial.degreeOf_one, hX, if_neg h2]; simp
  refine (sum_le_sum fun j _ => hf j).trans ?_
  rw [sum_ite_eq]
  split_ifs <;> simp

/-! ## Target 2: the diagonal dichotomy (common fraction `x` at every coordinate) -/

section Diagonal

open Polynomial

/-- The diagonal first moment (common fraction `X` at every coordinate) as a polynomial. -/
noncomputable def diagPoly (s : Finset ι) (F : Finset ι → ℚ) : ℚ[X] :=
  ∑ S ∈ s.powerset, C (F S) * X ^ S.card * (1 - X) ^ (s.card - S.card)

/-- Layer sums: the sum of the rule's outputs over patterns with `k` raised coordinates. -/
def layer (s : Finset ι) (F : Finset ι → ℚ) (k : ℕ) : ℚ := ∑ S ∈ s.powersetCard k, F S

lemma wt_const {s S : Finset ι} (hS : S ⊆ s) (x : ℚ) :
    wt s S (fun _ => x) = x ^ S.card * (1 - x) ^ (s.card - S.card) := by
  unfold wt
  rw [prod_ite, prod_const, prod_const, filter_mem_eq_inter, inter_eq_right.mpr hS,
    filter_notMem_eq_sdiff, card_sdiff_of_subset hS]

theorem eval_diagPoly (s : Finset ι) (F : Finset ι → ℚ) (x : ℚ) :
    (diagPoly s F).eval x = mom s F (fun _ => x) := by
  unfold diagPoly mom
  rw [eval_finsetSum]
  refine sum_congr rfl fun S hS => ?_
  rw [wt_const (mem_powerset.mp hS)]
  simp; ring

theorem diagPoly_layers (s : Finset ι) (F : Finset ι → ℚ) :
    diagPoly s F = ∑ k ∈ range (s.card + 1),
      C (layer s F k) * X ^ k * (1 - X) ^ (s.card - k) := by
  unfold diagPoly layer
  rw [← sum_fiberwise_of_maps_to (g := Finset.card) (t := range (s.card + 1))
    (fun S hS => mem_range.mpr (Nat.lt_succ_of_le (card_le_card (mem_powerset.mp hS))))]
  refine sum_congr rfl fun k _ => ?_
  rw [map_sum, sum_mul, sum_mul, powersetCard_eq_filter]
  refine sum_congr rfl fun S hS => ?_
  rw [(mem_filter.mp hS).2]

lemma term_bern (n k : ℕ) (a : ℚ) (hk : k ≤ n) :
    C a * X ^ k * (1 - X) ^ (n - k) = (a / (n.choose k)) • bernsteinPolynomial ℚ n k := by
  have hc : ((n.choose k : ℕ) : ℚ) ≠ 0 := by exact_mod_cast (Nat.choose_pos hk).ne'
  rw [bernsteinPolynomial, smul_eq_C_mul]
  have : (C (a / (n.choose k : ℚ)) * ((n.choose k : ℕ) : ℚ[X])) = C a := by
    rw [← C_eq_natCast, ← C_mul, div_mul_cancel₀ _ hc]
  rw [← this]; ring

/-- The target `c + (n/d) X`, written in the Bernstein basis of degree `n`. -/
lemma target_bern (n d : ℕ) (hn : 0 < n) (c : ℚ) :
    C c + C ((n : ℚ) / d) * X =
      ∑ k ∈ range (n + 1), (c + (k : ℚ) / d) • bernsteinPolynomial ℚ n k := by
  simp only [add_smul, sum_add_distrib]
  rw [← smul_sum, bernsteinPolynomial.sum, smul_eq_C_mul, mul_one]
  congr 1
  have h := bernsteinPolynomial.sum_smul (R := ℚ) n
  have : ∑ k ∈ range (n + 1), ((k : ℚ) / d) • bernsteinPolynomial ℚ n k
      = (1 / (d : ℚ)) • ∑ k ∈ range (n + 1), k • bernsteinPolynomial ℚ n k := by
    rw [smul_sum]
    refine sum_congr rfl fun k _ => ?_
    rw [← Nat.cast_smul_eq_nsmul ℚ, smul_smul]; ring_nf
  rw [this, h, ← Nat.cast_smul_eq_nsmul ℚ, smul_smul, smul_eq_C_mul]
  ring_nf

/-- Target 2, diagonal dichotomy: the diagonal first moment equals the target
`c + (n/d) x` identically iff every layer sum is `choose n k * (c + k/d)`. -/
theorem diag_eq_target_iff (s : Finset ι) (F : Finset ι → ℚ) (d : ℕ) (hn : 0 < s.card)
    (c : ℚ) :
    diagPoly s F = C c + C ((s.card : ℚ) / d) * X ↔
      ∀ k ≤ s.card, layer s F k = (s.card.choose k) * (c + (k : ℚ) / d) := by
  set n := s.card
  have hD : diagPoly s F - (C c + C ((n : ℚ) / d) * X) =
      ∑ k : Fin (n + 1), (layer s F k / (n.choose k) - (c + (k : ℚ) / d)) •
        bernsteinPolynomial ℚ n k := by
    rw [diagPoly_layers, target_bern n d hn c, ← sum_sub_distrib, ← Fin.sum_univ_eq_sum_range
      (fun k => C (layer s F k) * X ^ k * (1 - X) ^ (n - k) -
        (c + (k : ℚ) / d) • bernsteinPolynomial ℚ n k)]
    refine sum_congr rfl fun k _ => ?_
    rw [term_bern n k _ (Nat.lt_succ_iff.mp k.2), sub_smul]
  constructor
  · intro h k hk
    have h0 : ∑ k : Fin (n + 1), (layer s F k / (n.choose k) - (c + (k : ℚ) / d)) •
        bernsteinPolynomial ℚ n k = 0 := by rw [← hD, h, sub_self]
    have := (Fintype.linearIndependent_iff.mp (bernsteinPolynomial.linearIndependent n)) _ h0
      ⟨k, Nat.lt_succ_of_le hk⟩
    have hc : ((n.choose k : ℕ) : ℚ) ≠ 0 := by exact_mod_cast (Nat.choose_pos hk).ne'
    simp only at this
    field_simp at this
    linear_combination this
  · intro h
    rw [← sub_eq_zero, hD]
    refine sum_eq_zero fun k _ => ?_
    have hk : (k : ℕ) ≤ n := Nat.lt_succ_iff.mp k.2
    have hc : ((n.choose k : ℕ) : ℚ) ≠ 0 := by exact_mod_cast (Nat.choose_pos hk).ne'
    rw [h k hk, mul_div_cancel_left₀ _ hc, sub_self, zero_smul]

/-- Vanishing on an infinite set of common fractions already forces layer balance. -/
theorem layerBalanced_of_infinite (s : Finset ι) (F : Finset ι → ℚ) (d : ℕ) (hn : 0 < s.card)
    (c : ℚ) (A : Set ℚ) (hA : A.Infinite)
    (H : ∀ x ∈ A, mom s F (fun _ => x) = c + (s.card : ℚ) / d * x) :
    ∀ k ≤ s.card, layer s F k = (s.card.choose k) * (c + (k : ℚ) / d) := by
  rw [← diag_eq_target_iff s F d hn c, ← sub_eq_zero]
  apply eq_zero_of_infinite_isRoot
  refine hA.mono fun x hx => ?_
  simp [IsRoot, eval_diagPoly, H x hx]

/-- Rules constant on the one-hot patterns (every `O_h`-symmetric rule) are never layer
balanced for `d ≥ 2`, whatever the constant `c`. -/
theorem not_layerBalanced_oneHot (s : Finset ι) (G : Finset ι → ℤ) (d : ℕ) (hd : 2 ≤ d)
    (hn : 0 < s.card) (c : ℚ) (g1 : ℤ) (hG : ∀ j ∈ s, G {j} = g1) :
    ¬ ∀ k ≤ s.card, layer s (fun S => (G S : ℚ)) k = (s.card.choose k) * (c + (k : ℚ) / d) := by
  intro H
  have h0 := H 0 (Nat.zero_le _)
  have h1 := H 1 hn
  simp only [layer, powersetCard_zero, sum_singleton, Nat.choose_zero_right, Nat.cast_one,
    one_mul, Nat.cast_zero, zero_div, add_zero] at h0
  simp only [layer, powersetCard_one, sum_map, Function.Embedding.coeFn_mk,
    Nat.choose_one_right, Nat.cast_one] at h1
  rw [sum_congr rfl (fun j hj => by rw [hG j hj]), sum_const, nsmul_eq_mul] at h1
  have hnq : (s.card : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  have hrel : ((g1 - G ∅ : ℤ) : ℚ) = 1 / d := by
    push_cast
    have := mul_left_cancel₀ hnq h1
    rw [this, h0]; ring
  set z : ℤ := g1 - G ∅
  have hdpos : (0 : ℚ) < d := by exact_mod_cast (by omega : 0 < d)
  have hlt : (1 : ℚ) / d < 1 := by rw [div_lt_one hdpos]; exact_mod_cast (by omega : 1 < d)
  have hpos : (0 : ℚ) < 1 / d := by positivity
  rw [← hrel] at hlt hpos
  have : z < 1 := by exact_mod_cast hlt
  have : 0 < z := by exact_mod_cast hpos
  omega


lemma natDegree_diagPoly_le (s : Finset ι) (F : Finset ι → ℚ) :
    (diagPoly s F).natDegree ≤ s.card := by
  unfold diagPoly
  refine natDegree_sum_le_of_forall_le _ _ fun S hS => ?_
  have hS' : S.card ≤ s.card := card_le_card (mem_powerset.mp hS)
  refine (natDegree_mul_le).trans ?_
  have ha := natDegree_C_mul_X_pow_le (F S) S.card
  have h1 : (1 - X : ℚ[X]).natDegree ≤ 1 := by compute_degree
  have hb := natDegree_pow_le_of_le (s.card - S.card) h1
  omega

/-- Zero-set bound: a rule that is not layer balanced has a diagonal defect vanishing at
no more than `n` common fractions. -/
theorem card_zeroSet_le (s : Finset ι) (F : Finset ι → ℚ) (d : ℕ) (hn : 0 < s.card) (c : ℚ)
    (hnb : ¬ ∀ k ≤ s.card, layer s F k = (s.card.choose k) * (c + (k : ℚ) / d))
    (Z : Finset ℚ) (hZ : ∀ x ∈ Z, mom s F (fun _ => x) = c + (s.card : ℚ) / d * x) :
    Z.card ≤ s.card := by
  set p := diagPoly s F - (C c + C ((s.card : ℚ) / d) * X) with hp
  have hp0 : p ≠ 0 := fun h => hnb ((diag_eq_target_iff s F d hn c).mp (sub_eq_zero.mp h))
  have hdeg : p.natDegree ≤ s.card := by
    refine (natDegree_sub_le _ _).trans (max_le (natDegree_diagPoly_le s F) ?_)
    have : (C c + C ((s.card : ℚ) / d) * X).natDegree ≤ 1 := by compute_degree
    omega
  refine le_trans (card_le_degree_of_subset_roots ?_) hdeg
  intro x hx
  rw [mem_roots hp0, IsRoot, hp, eval_sub, eval_diagPoly, hZ x hx]
  simp

/-- Slope of the first moment in coordinate `j`: the first moment is affine in `f j`
with this coefficient, which does not depend on `f j`. -/
def slope (s : Finset ι) (j : ι) (F : Finset ι → ℚ) (f : ι → ℚ) : ℚ :=
  mom (s.erase j) (fun S => F (insert j S) - F S) f

theorem mom_split (s : Finset ι) (j : ι) (hj : j ∈ s) (F : Finset ι → ℚ) (f : ι → ℚ) :
    mom s F f = mom (s.erase j) F f + f j * slope s j F f := by
  have h := mom_insert (notMem_erase j s) F f
  rw [insert_erase hj] at h
  rw [h, slope]
  unfold mom
  rw [mul_sum, mul_sum, mul_sum, ← sum_add_distrib, ← sum_add_distrib]
  refine sum_congr rfl fun S _ => ?_
  ring

theorem slope_update (s : Finset ι) (j : ι) (F : Finset ι → ℚ) (f : ι → ℚ) (x : ℚ) :
    slope s j F (Function.update f j x) = slope s j F f :=
  mom_update (notMem_erase j s) _ f x

lemma eval_zero_diagPoly (s : Finset ι) (F : Finset ι → ℚ) : (diagPoly s F).eval 0 = F ∅ := by
  unfold diagPoly
  rw [eval_finsetSum, sum_eq_single ∅]
  · simp
  · intro S _ hS
    have : S.card ≠ 0 := fun h => hS (card_eq_zero.mp h)
    simp [zero_pow this]
  · intro h; exact absurd (empty_mem_powerset s) h

/-- First order in the profile gradient, for every integer rule: along the diagonal the
slope in coordinate `j` is a polynomial `g` of degree at most `n - 1` whose value at `0` is
the integer `G {j} - G ∅`; so `g ≠ 1/d` for `d ≥ 2`, and `g x = 1/d` holds for at most
`n - 1` common fractions `x`. -/
theorem slope_diag_ne_inv (s : Finset ι) (j : ι) (hj : j ∈ s) (G : Finset ι → ℤ) (d : ℕ)
    (hd : 2 ≤ d) :
    let g := diagPoly (s.erase j) (fun S => (G (insert j S) : ℚ) - G S)
    (∀ x, g.eval x = slope s j (fun S => (G S : ℚ)) (fun _ => x)) ∧
      g.eval 0 = ((G {j} - G ∅ : ℤ) : ℚ) ∧ g ≠ C (1 / (d : ℚ)) ∧
      ∀ Z : Finset ℚ, (∀ x ∈ Z, slope s j (fun S => (G S : ℚ)) (fun _ => x) = 1 / d) →
        Z.card ≤ s.card - 1 := by
  intro g
  have hev : ∀ x, g.eval x = slope s j (fun S => (G S : ℚ)) (fun _ => x) := fun x =>
    eval_diagPoly _ _ x
  have h0 : g.eval 0 = ((G {j} - G ∅ : ℤ) : ℚ) := by
    simp only [g, eval_zero_diagPoly]; push_cast; rfl
  have hint : ∀ z : ℤ, (z : ℚ) ≠ 1 / d := by
    intro z hz
    have hdpos : (0 : ℚ) < d := by exact_mod_cast (by omega : 0 < d)
    have hlt : (1 : ℚ) / d < 1 := by rw [div_lt_one hdpos]; exact_mod_cast (by omega : 1 < d)
    have hpos : (0 : ℚ) < 1 / d := by positivity
    rw [← hz] at hlt hpos
    have : z < 1 := by exact_mod_cast hlt
    have : 0 < z := by exact_mod_cast hpos
    omega
  have hne : g ≠ C (1 / (d : ℚ)) := by
    intro h
    have := congrArg (eval 0) h
    rw [h0, eval_C] at this
    exact hint _ this
  refine ⟨hev, h0, hne, fun Z hZ => ?_⟩
  have hp0 : g - C (1 / (d : ℚ)) ≠ 0 := sub_ne_zero.mpr hne
  have hdeg : (g - C (1 / (d : ℚ))).natDegree ≤ s.card - 1 := by
    refine (natDegree_sub_le _ _).trans (max_le ?_ (by simp))
    have := natDegree_diagPoly_le (s.erase j) (fun S => (G (insert j S) : ℚ) - G S)
    rwa [card_erase_of_mem hj] at this
  refine le_trans (card_le_degree_of_subset_roots ?_) hdeg
  intro x hx
  rw [mem_roots hp0, IsRoot, eval_sub, hev, hZ x hx, eval_C, sub_self]

/-! ### Control: the one-hot hypothesis is necessary

A nonlinear rule on six coordinates (`d = 3`) that is not constant on the one-hot patterns
is layer balanced, so its diagonal first moment equals the target `2x` identically. -/

/-- Indicator of coordinate `i` in the raised set. -/
def bit (i : Fin 6) (S : Finset (Fin 6)) : ℤ := if i ∈ S then 1 else 0

/-- `X₀ + X₁ + (X₂ - X₃)(X₄ - X₅)`. -/
def asym (S : Finset (Fin 6)) : ℤ := bit 0 S + bit 1 S + (bit 2 S - bit 3 S) * (bit 4 S - bit 5 S)

theorem asym_not_oneHot : asym {0} ≠ asym {2} := by decide

theorem asym_layer : ∀ k ∈ range 7, layer (univ : Finset (Fin 6)) (fun S => (asym S : ℚ)) k =
    ((6 : ℕ).choose k) * (0 + (k : ℚ) / 3) := by
  unfold layer asym bit; decide +kernel

theorem asym_diag (x : ℚ) :
    mom (univ : Finset (Fin 6)) (fun S => (asym S : ℚ)) (fun _ => x) = 0 + (6 : ℚ) / 3 * x := by
  have hc : (univ : Finset (Fin 6)).card = 6 := by simp
  have h := (diag_eq_target_iff (univ : Finset (Fin 6)) (fun S => (asym S : ℚ)) 3
    (by rw [hc]; norm_num) 0).mpr (by
      intro k hk
      rw [hc] at hk ⊢
      exact asym_layer k (mem_range.mpr (Nat.lt_succ_of_le hk)))
  have := congrArg (eval x) h
  rw [eval_diagPoly, hc] at this
  rw [this]; simp

end Diagonal

/-! ## Target 3: residue criterion for `R_q` under any product law -/

section Residue

/-- Primitive cube root of unity. -/
noncomputable def ω : ℂ := ⟨-1 / 2, Real.sqrt 3 / 2⟩

lemma sqrt3_sq : Real.sqrt 3 * Real.sqrt 3 = 3 := Real.mul_self_sqrt (by norm_num)

lemma ω_sq : ω ^ 2 = ⟨-1 / 2, -(Real.sqrt 3 / 2)⟩ := by
  apply Complex.ext <;> simp [ω, pow_two] <;> nlinarith [sqrt3_sq]

lemma ω_cube : ω ^ 3 = 1 := by
  rw [pow_succ, ω_sq]
  apply Complex.ext <;> simp [ω] <;> nlinarith [sqrt3_sq]

lemma ω_ne_zero : ω ≠ 0 := by
  intro h; have := congrArg (· ^ 3) h; simp [ω_cube] at this

lemma ω_zpow_emod (s : ℤ) : ω ^ s = ω ^ (s % 3) := by
  have hs : s % 3 + 3 * (s / 3) = s := by omega
  conv_lhs => rw [← hs]
  rw [zpow_add₀ ω_ne_zero, zpow_mul, zpow_ofNat, ω_cube, one_zpow, mul_one]

/-- The rounding rule of `R_q`: `roundG s = ⌊(s + 1) / 3⌋`. -/
def roundG (s : ℤ) : ℤ := (s + 1) / 3

/-- Residual identity: `roundG s - s/3 = -(2/(3√3)) Im ω^s`. -/
theorem residual_eq (s : ℤ) :
    ((roundG s : ℝ) - (s : ℝ) / 3) = -(2 / (3 * Real.sqrt 3)) * (ω ^ s).im := by
  have h3 : Real.sqrt 3 ≠ 0 := by positivity
  rw [ω_zpow_emod]
  have hs : s % 3 + 3 * (s / 3) = s := by omega
  have hr := Int.emod_nonneg s (by norm_num : (3 : ℤ) ≠ 0)
  have hr' := Int.emod_lt_of_pos s (by norm_num : (0 : ℤ) < 3)
  set q := s / 3
  set r := s % 3
  have hG : roundG s = q + (if r = 2 then 1 else 0) := by
    unfold roundG; split_ifs <;> omega
  have hsR : (s : ℝ) = r + 3 * q := by rw [← hs]; push_cast; ring
  interval_cases r
  · rw [hG, hsR]; simp
  · rw [hG, hsR]; simp [ω]; field_simp; ring
  · rw [hG, hsR]; simp only [zpow_ofNat, ω_sq]; simp; field_simp; ring

lemma zpow_sum_ω {ι : Type*} (t : Finset ι) (y : ι → ℤ) :
    ω ^ (∑ j ∈ t, y j) = ∏ j ∈ t, ω ^ y j := by
  classical
  induction t using Finset.induction_on with
  | empty => simp
  | insert a t ha ih => rw [sum_insert ha, prod_insert ha, zpow_add₀ ω_ne_zero, ih]

/-- Target 3, residue criterion: for independent integer offsets `Y j` with finitely supported
laws `ν j` (supports `T j`), the mean residual of `R_q` is
`-(2/(3√3)) Im ∏ j, ν̂ j ω`, with `ν̂ j ω = ∑ y, ν j y ω^y`. -/
theorem meanResidual_eq {ι : Type*} [Fintype ι] [DecidableEq ι] (T : ι → Finset ℤ)
    (ν : ι → ℤ → ℝ) :
    ∑ y ∈ Fintype.piFinset T, (∏ j, ν j (y j)) * ((roundG (∑ j, y j) : ℝ) - (∑ j, y j : ℤ) / 3) =
      -(2 / (3 * Real.sqrt 3)) * (∏ j, ∑ y ∈ T j, (ν j y : ℂ) * ω ^ y).im := by
  rw [prod_univ_sum, Complex.im_sum, mul_sum]
  refine sum_congr rfl fun y _ => ?_
  rw [residual_eq, zpow_sum_ω, prod_mul_distrib, ← Complex.ofReal_prod, Complex.im_ofReal_mul]
  ring

theorem meanResidual_eq_zero_iff {ι : Type*} [Fintype ι] [DecidableEq ι] (T : ι → Finset ℤ)
    (ν : ι → ℤ → ℝ) :
    ∑ y ∈ Fintype.piFinset T, (∏ j, ν j (y j)) * ((roundG (∑ j, y j) : ℝ) - (∑ j, y j : ℤ) / 3) = 0 ↔
      (∏ j, ∑ y ∈ T j, (ν j y : ℂ) * ω ^ y).im = 0 := by
  rw [meanResidual_eq]
  have : (2 / (3 * Real.sqrt 3)) ≠ 0 := by positivity
  constructor
  · intro h; simpa [this] using h
  · intro h; rw [h, mul_zero]


/-! ### Control: `R_q` with six Bernoulli neighbours, evaluated two independent ways -/

/-- Direct enumeration of the first-step mean residual over the `2^6` offset patterns. -/
def enumResidual (f : ℚ) : ℚ :=
  ∑ X : Fin 6 → Fin 2, (∏ j, (if X j = 1 then f else 1 - f)) *
    ((roundG (∑ j, ((X j : ℕ) : ℤ)) : ℚ) - (∑ j, ((X j : ℕ) : ℚ)) / 3)

theorem enumResidual_quarter : enumResidual (1 / 4) = -15 / 512 := by
  unfold enumResidual roundG; decide +kernel

theorem enumResidual_half : enumResidual (1 / 2) = 0 := by
  unfold enumResidual roundG; decide +kernel

/-- The residue formula at `f = 1/4`: `-(2/(3√3)) Im (3/4 + ω/4)^6 = -15/512`. -/
theorem residueFormula_quarter :
    -(2 / (3 * Real.sqrt 3)) * (((3 / 4 : ℂ) + (1 / 4 : ℂ) * ω) ^ 6).im = -15 / 512 := by
  have hz : ((3 / 4 : ℂ) + (1 / 4 : ℂ) * ω) = ⟨5 / 8, Real.sqrt 3 / 8⟩ := by
    apply Complex.ext <;> simp [ω] <;> ring
  have h3 : Real.sqrt 3 ≠ 0 := by positivity
  rw [hz]
  simp [pow_succ, Complex.mul_im, Complex.mul_re]
  field_simp
  ring_nf
  have h2 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h4 : Real.sqrt 3 ^ 4 = 9 := by rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, h2]; norm_num
  have h6 : Real.sqrt 3 ^ 6 = 27 := by rw [show (6 : ℕ) = 2 * 3 from rfl, pow_mul, h2]; norm_num
  simp only [h2, h4, h6]
  ring

theorem residueFormula_half :
    -(2 / (3 * Real.sqrt 3)) * (((1 / 2 : ℂ) + (1 / 2 : ℂ) * ω) ^ 6).im = 0 := by
  have hz : ((1 / 2 : ℂ) + (1 / 2 : ℂ) * ω) = ⟨1 / 4, Real.sqrt 3 / 4⟩ := by
    apply Complex.ext <;> simp [ω] <;> ring
  rw [hz]
  simp [pow_succ, Complex.mul_im, Complex.mul_re]
  ring_nf
  have h2 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h4 : Real.sqrt 3 ^ 4 = 9 := by rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, h2]; norm_num
  have h3 : Real.sqrt 3 ^ 3 = 3 * Real.sqrt 3 := by rw [pow_succ, h2]
  have h5 : Real.sqrt 3 ^ 5 = 9 * Real.sqrt 3 := by rw [pow_succ, h4]
  simp only [h2, h3, h4, h5]
  ring

end Residue

/-! ## Target 4: reflection persistence of the mean residual and mean block error -/

section Reflection

set_option linter.unusedSectionVars false

/-- Antisymmetric observables have zero mean under an involution-invariant finite law. -/
theorem mean_antisymm_eq_zero {σ K M : Type*} [Field K] [CharZero K] [AddCommGroup M]
    [Module K M] (R : σ → σ) (hR : Function.Involutive R) (s : Finset σ)
    (hs : ∀ x ∈ s, R x ∈ s) (w : σ → K) (hw : ∀ x ∈ s, w (R x) = w x) (Ψ : σ → M)
    (hΨ : ∀ x, Ψ (R x) = -Ψ x) :
    ∑ x ∈ s, w x • Ψ x = 0 := by
  have h : ∑ x ∈ s, w x • Ψ x = ∑ x ∈ s, w (R x) • Ψ (R x) :=
    (sum_nbij' R R (fun x hx => hs x hx) (fun x hx => hs x hx) (fun x _ => hR x)
      (fun x _ => hR x) (fun x _ => rfl)).symm
  have h2 : ∑ x ∈ s, w (R x) • Ψ (R x) = -∑ x ∈ s, w x • Ψ x := by
    rw [← sum_neg_distrib]
    exact sum_congr rfl fun x hx => by rw [hw x hx, hΨ x, smul_neg]
  rw [h2] at h
  have h3 : (2 : K) • ∑ x ∈ s, w x • Ψ x = 0 := by
    rw [two_smul]; nth_rewrite 1 [h]; exact neg_add_cancel _
  exact (smul_eq_zero.mp h3).resolve_left two_ne_zero

/-- Persistence: if the dynamics commutes with the involution and the observable is
antisymmetric, its mean vanishes at every step from an invariant initial law. -/
theorem mean_antisymm_iterate {σ K M : Type*} [Field K] [CharZero K] [AddCommGroup M]
    [Module K M] (R : σ → σ) (hR : Function.Involutive R) (step : σ → σ)
    (hcomm : ∀ x, step (R x) = R (step x)) (s : Finset σ)
    (hs : ∀ x ∈ s, R x ∈ s) (w : σ → K) (hw : ∀ x ∈ s, w (R x) = w x) (Ψ : σ → M)
    (hΨ : ∀ x, Ψ (R x) = -Ψ x) (t : ℕ) :
    ∑ x ∈ s, w x • Ψ (step^[t] x) = 0 := by
  have hc : Function.Commute step R := fun x => hcomm x
  refine mean_antisymm_eq_zero R hR s hs w hw (fun x => Ψ (step^[t] x)) fun x => ?_
  rw [(hc.iterate_left t) x, hΨ]

variable {V : Type*} [Fintype V]

/-- One step of the two-time rule `y(t+1) = G(∑_{j ∈ N i} y_j(t)) - y_i(t-1)` on the state
`(y(t-1), y(t))`. -/
def step (N : V → Finset V) (G : ℤ → ℤ) (x : (V → ℤ) × (V → ℤ)) : (V → ℤ) × (V → ℤ) :=
  (x.2, fun i => G (∑ j ∈ N i, x.2 j) - x.1 i)

/-- Reflection `y ↦ k - y` at both times. -/
def refl (k : ℤ) (x : (V → ℤ) × (V → ℤ)) : (V → ℤ) × (V → ℤ) :=
  (fun i => k - x.1 i, fun i => k - x.2 i)

lemma refl_involutive (k : ℤ) : Function.Involutive (refl (V := V) k) := by
  intro x; simp [refl]

lemma step_refl (N : V → Finset V) (G : ℤ → ℤ) (k : ℤ)
    (hG : ∀ i (S : ℤ), G ((N i).card * k - S) = 2 * k - G S) (x : (V → ℤ) × (V → ℤ)) :
    step N G (refl k x) = refl k (step N G x) := by
  simp only [step, refl, Prod.mk.injEq, true_and]
  funext i
  rw [sum_sub_distrib, sum_const, nsmul_eq_mul, hG]; ring

/-- Mean residual at site `i`: `G(S_i) - α_i S_i`, with `S_i` the current neighbour sum. -/
def residual (N : V → Finset V) (G : ℤ → ℤ) (α : V → ℝ) (x : (V → ℤ) × (V → ℤ)) :
    V → ℝ :=
  fun i => (G (∑ j ∈ N i, x.2 j) : ℝ) - α i * (∑ j ∈ N i, x.2 j : ℤ)

lemma residual_refl (N : V → Finset V) (G : ℤ → ℤ) (k : ℤ)
    (hG : ∀ i (S : ℤ), G ((N i).card * k - S) = 2 * k - G S) (α : V → ℝ)
    (hα : ∀ i, ((N i).card : ℝ) * α i = 2) (x : (V → ℤ) × (V → ℤ)) :
    residual N G α (refl k x) = -residual N G α x := by
  funext i
  simp only [residual, refl, Pi.neg_apply]
  rw [sum_sub_distrib, sum_const, nsmul_eq_mul, hG]
  push_cast
  linear_combination (-(k : ℝ)) * hα i

/-- Target 4, mean residual: zero at every step and every site from a reflection-invariant
initial law, for any rule with `G(n_i k - S) = 2k - G(S)` and weights with `n_i α_i = 2`. -/
theorem meanResidual_persist (N : V → Finset V) (G : ℤ → ℤ) (k : ℤ)
    (hG : ∀ i (S : ℤ), G ((N i).card * k - S) = 2 * k - G S) (α : V → ℝ)
    (hα : ∀ i, ((N i).card : ℝ) * α i = 2) (s : Finset ((V → ℤ) × (V → ℤ)))
    (hs : ∀ x ∈ s, refl k x ∈ s) (w : (V → ℤ) × (V → ℤ) → ℝ) (hw : ∀ x ∈ s, w (refl k x) = w x)
    (t : ℕ) :
    ∑ x ∈ s, w x • residual N G α ((step N G)^[t] x) = 0 :=
  mean_antisymm_iterate (refl k) (refl_involutive k) (step N G) (step_refl N G k hG) s hs w hw
    _ (residual_refl N G k hG α hα) t

/-- Block error of the linear surrogate: `P y(t+1) - (L (P y(t)) - P y(t-1))`, for a linear
block map `P` fixing constants and a linear block update `L` doubling them. -/
def blockError {B : Type*} (N : V → Finset V) (G : ℤ → ℤ) (P : (V → ℝ) →ₗ[ℝ] (B → ℝ))
    (L : (B → ℝ) →ₗ[ℝ] (B → ℝ)) (x : (V → ℤ) × (V → ℤ)) : B → ℝ :=
  P (fun i => ((step N G x).2 i : ℝ)) - (L (P (fun i => (x.2 i : ℝ))) - P (fun i => (x.1 i : ℝ)))

lemma blockError_refl {B : Type*} (N : V → Finset V) (G : ℤ → ℤ) (k : ℤ)
    (hG : ∀ i (S : ℤ), G ((N i).card * k - S) = 2 * k - G S) (P : (V → ℝ) →ₗ[ℝ] (B → ℝ))
    (L : (B → ℝ) →ₗ[ℝ] (B → ℝ)) (hP : P (fun _ => 1) = fun _ => 1)
    (hL : L (fun _ => 1) = fun _ => 2) (x : (V → ℤ) × (V → ℤ)) :
    blockError N G P L (refl k x) = -blockError N G P L x := by
  have hc : ∀ y : V → ℤ, (fun i => ((k - y i : ℤ) : ℝ)) =
      (k : ℝ) • (fun _ => (1 : ℝ)) - fun i => (y i : ℝ) := by
    intro y; funext i; simp
  have hstep := step_refl N G k hG x
  unfold blockError
  rw [hstep]
  simp only [refl]
  rw [hc, hc, hc, map_sub, map_sub, map_sub, map_smul, map_smul, hP, map_sub, map_smul, hL]
  funext b
  have hPb : P (fun _ => 1) b = 1 := by rw [hP]
  simp only [Pi.sub_apply, Pi.smul_apply, Pi.neg_apply, smul_eq_mul]
  rw [hPb]
  ring

/-- Target 4, mean block error: zero at every step from a reflection-invariant initial law. -/
theorem meanBlockError_persist {B : Type*} (N : V → Finset V) (G : ℤ → ℤ) (k : ℤ)
    (hG : ∀ i (S : ℤ), G ((N i).card * k - S) = 2 * k - G S) (P : (V → ℝ) →ₗ[ℝ] (B → ℝ))
    (L : (B → ℝ) →ₗ[ℝ] (B → ℝ)) (hP : P (fun _ => 1) = fun _ => 1)
    (hL : L (fun _ => 1) = fun _ => 2) (s : Finset ((V → ℤ) × (V → ℤ)))
    (hs : ∀ x ∈ s, refl k x ∈ s) (w : (V → ℤ) × (V → ℤ) → ℝ) (hw : ∀ x ∈ s, w (refl k x) = w x)
    (t : ℕ) :
    ∑ x ∈ s, w x • blockError N G P L ((step N G)^[t] x) = 0 :=
  mean_antisymm_iterate (refl k) (refl_involutive k) (step N G) (step_refl N G k hG) s hs w hw
    _ (blockError_refl N G k hG P L hP hL) t

/-- `R_q` satisfies the reflection hypothesis on every graph of degree six, for every `k`. -/
theorem roundG_refl (k S : ℤ) : roundG (6 * k - S) = 2 * k - roundG S := by
  unfold roundG; omega

/-- Target 4 for `R_q` on any graph of degree six: the mean residual `G(S_i) - S_i/3`
vanishes at every step and site from a law invariant under `y ↦ k - y`. -/
theorem meanResidual_persist_Rq (N : V → Finset V) (h6 : ∀ i, (N i).card = 6) (k : ℤ)
    (s : Finset ((V → ℤ) × (V → ℤ))) (hs : ∀ x ∈ s, refl k x ∈ s)
    (w : (V → ℤ) × (V → ℤ) → ℝ) (hw : ∀ x ∈ s, w (refl k x) = w x) (t : ℕ) :
    ∑ x ∈ s, w x • residual N roundG (fun _ => 1 / 3) ((step N roundG)^[t] x) = 0 :=
  meanResidual_persist N roundG k (fun i S => by rw [h6 i]; exact roundG_refl k S)
    (fun _ => 1 / 3) (fun i => by rw [h6 i]; norm_num) s hs w hw t

end Reflection

/-! ## Target 5: the step-2 identity for independent slices -/

section Step2

set_option linter.unusedSectionVars false

variable {V : Type*} [Fintype V]

lemma conj_ω : (starRingEnd ℂ) ω = ω⁻¹ := by
  have h : ω * (starRingEnd ℂ) ω = 1 := by
    apply Complex.ext <;> simp [ω] <;> nlinarith [sqrt3_sq]
  exact (eq_inv_of_mul_eq_one_right h)

lemma conj_ω_zpow (n : ℤ) : (starRingEnd ℂ) (ω ^ n) = ω ^ (-n) := by
  rw [map_zpow₀, conj_ω, inv_zpow']

/-- Target 5, step-2 identity: for independent slices `y(0) ~ a`, `y(1) ~ b` (finite supports,
real weights), `E ω^{S_i(2)} = Φ_i · conj (E ω^{S_i(0)})` with
`Φ_i = E ω^{∑_{j ∈ N i} G(S_j(1))}`. -/
theorem step2_char (N : V → Finset V) (G : ℤ → ℤ) (s0 s1 : Finset (V → ℤ))
    (a b : (V → ℤ) → ℝ) (i : V) :
    ∑ u ∈ s0, ∑ v ∈ s1, ((a u * b v : ℝ) : ℂ) * ω ^ (∑ j ∈ N i, (step N G (u, v)).2 j) =
      (∑ v ∈ s1, (b v : ℂ) * ω ^ (∑ j ∈ N i, G (∑ k ∈ N j, v k))) *
        (starRingEnd ℂ) (∑ u ∈ s0, (a u : ℂ) * ω ^ (∑ j ∈ N i, u j)) := by
  rw [map_sum, sum_mul_sum, sum_comm]
  refine sum_congr rfl fun u _ => sum_congr rfl fun v _ => ?_
  simp only [step, sum_sub_distrib, map_mul, Complex.conj_ofReal, conj_ω_zpow]
  rw [sub_eq_add_neg, zpow_add₀ ω_ne_zero]
  push_cast; ring

/-- Step-2 mean residual for independent slices: `-(2/(3√3)) Im (Φ_i · conj H_i)`, with
`H_i = E ω^{S_i(0)}`. -/
theorem step2_meanResidual (N : V → Finset V) (s0 s1 : Finset (V → ℤ))
    (a b : (V → ℤ) → ℝ) (i : V) :
    ∑ u ∈ s0, ∑ v ∈ s1, (a u * b v) *
        ((roundG (∑ j ∈ N i, (step N roundG (u, v)).2 j) : ℝ) -
          ((∑ j ∈ N i, (step N roundG (u, v)).2 j : ℤ) : ℝ) / 3) =
      -(2 / (3 * Real.sqrt 3)) *
        ((∑ v ∈ s1, (b v : ℂ) * ω ^ (∑ j ∈ N i, roundG (∑ k ∈ N j, v k))) *
          (starRingEnd ℂ) (∑ u ∈ s0, (a u : ℂ) * ω ^ (∑ j ∈ N i, u j))).im := by
  rw [← step2_char, Complex.im_sum, mul_sum]
  refine sum_congr rfl fun u _ => ?_
  rw [Complex.im_sum, mul_sum]
  refine sum_congr rfl fun v _ => ?_
  rw [residual_eq, Complex.im_ofReal_mul]; ring

/-- Decomposition behind the step-2 sign change: with `ρ₁ = -(2/(3√3)) Im H` the step-1 mean
residual, `-(2/(3√3)) Im (Φ conj H) = -Re Φ · ρ₁ - (2/(3√3)) Im Φ · Re H`. -/
theorem step2_decomp (Φ H : ℂ) :
    -(2 / (3 * Real.sqrt 3)) * (Φ * (starRingEnd ℂ) H).im =
      -Φ.re * (-(2 / (3 * Real.sqrt 3)) * H.im) - (2 / (3 * Real.sqrt 3)) * Φ.im * H.re := by
  simp [Complex.mul_im]; ring

end Step2

end MeanDefect

#print axioms MeanDefect.aeval_momPoly
#print axioms MeanDefect.degreeOf_momPoly_le
#print axioms MeanDefect.meanLinear_grid_iff_affine
#print axioms MeanDefect.meanLinear_all_iff_affine
#print axioms MeanDefect.weights_int_of_meanLinear
#print axioms MeanDefect.no_meanLinear_inv
#print axioms MeanDefect.diag_eq_target_iff
#print axioms MeanDefect.layerBalanced_of_infinite
#print axioms MeanDefect.not_layerBalanced_oneHot
#print axioms MeanDefect.card_zeroSet_le
#print axioms MeanDefect.mom_split
#print axioms MeanDefect.slope_diag_ne_inv
#print axioms MeanDefect.asym_diag
#print axioms MeanDefect.residual_eq
#print axioms MeanDefect.meanResidual_eq
#print axioms MeanDefect.meanResidual_eq_zero_iff
#print axioms MeanDefect.enumResidual_quarter
#print axioms MeanDefect.residueFormula_quarter
#print axioms MeanDefect.enumResidual_half
#print axioms MeanDefect.residueFormula_half
#print axioms MeanDefect.mean_antisymm_iterate
#print axioms MeanDefect.meanResidual_persist
#print axioms MeanDefect.meanBlockError_persist
#print axioms MeanDefect.meanResidual_persist_Rq
#print axioms MeanDefect.step2_char
#print axioms MeanDefect.step2_meanResidual
#print axioms MeanDefect.step2_decomp
