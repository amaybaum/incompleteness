/-
  FinCap2.lean -- record-local kernel file of unit FINCAP-2 (#914).

  Which finiteness each of T1, T3 and T6b consumes, and whose: the visible alphabet's (posit (xv)),
  the hidden sector's, or the total substratum's. Targets of the unit plan: G0 (entropy off finite
  alphabets), N1 (stochastic inverse on any carrier), N3 (memory capacity), N5 (rooted recurrence
  with a finitely supported hidden prior), and the fallback forms of N2 and N4.

  Check: plain `lean` (v4.33.0) from `verification/lean-mathlib`, with `LEAN_PATH` set to the built
  OIBridge and Mathlib library directories and to an olean of FINCAP-MIN's `FinCapMin.lean`
  (`comp/verdicts.py` builds it).
-/
import FinCapMin
import OIBridge.HiddenMemory

open Finset Real

namespace FinCap2

open FinCapMin

/-! ## 1. Shared constructions -/

section Transport

/-- Transport of a permutation of `α` along an embedding `α ↪ X`, extended by the identity. -/
noncomputable def transport {α X : Type*} (e : α ↪ X) (pm : Equiv.Perm α) : Equiv.Perm X := by
  classical
  exact Equiv.Perm.ofSubtype
    ((Equiv.ofInjective e e.injective).symm.trans (pm.trans (Equiv.ofInjective e e.injective)))

theorem transport_apply {α X : Type*} (e : α ↪ X) (pm : Equiv.Perm α) (a : α) :
    transport e pm (e a) = e (pm a) := by
  classical
  unfold transport
  rw [Equiv.Perm.ofSubtype_apply_of_mem _ (Set.mem_range_self a)]
  simp [Equiv.ofInjective_symm_apply]

/-- The shift along an embedded copy of `ℤ`. -/
noncomputable def zsh {X : Type*} (e : ℤ ↪ X) : Equiv.Perm X := transport e (Equiv.addRight 1)

theorem zsh_pow {X : Type*} (e : ℤ ↪ X) (t : ℕ) (n : ℤ) : (zsh e ^ t) (e n) = e (n + t) := by
  induction t generalizing n with
  | zero => simp
  | succ t ih =>
      rw [pow_succ, Equiv.Perm.mul_apply, zsh, transport_apply, Equiv.coe_addRight,
        ← zsh, ih]
      push_cast; ring_nf

/-- An embedded copy of `ℤ` in an infinite type. -/
noncomputable def zemb (X : Type*) [Infinite X] : ℤ ↪ X :=
  Equiv.intEquivNat.toEmbedding.trans (Infinite.natEmbedding X)

end Transport

/-! ## 2. N1: the stochastic-inverse step on any carrier -/

section N1

variable {ι : Type*} [DecidableEq ι]

/-- `AB = I`, as absolutely convergent sums. -/
def RInv (A B : ι → ι → ℝ) : Prop := ∀ i j, ∑' k, A i k * B k j = if i = j then 1 else 0

/-- `A` is a permutation matrix. -/
def IsPerm (A : ι → ι → ℝ) : Prop := ∃ σ : Equiv.Perm ι, ∀ i j, A i j = if σ i = j then 1 else 0

/-- Every column of `A` sums to one. -/
def ColStoch (A : ι → ι → ℝ) : Prop := ∀ j, HasSum (fun i => A i j) 1

theorem hasSum_one_ne_zero {f : ι → ℝ} (h : HasSum f 1) : ∃ i, f i ≠ 0 := by
  by_contra hc; push Not at hc
  rw [show f = 0 from funext hc] at h
  exact zero_ne_one (hasSum_zero.unique h)

/-- Under `AB = I`, the rows of `B` that row `i` of `A` uses are `e_i`. -/
theorem brow {A B : ι → ι → ℝ} (hA : RowStoch A) (hB : RowStoch B) (hAB : RInv A B) :
    ∀ i k, A i k ≠ 0 → ∀ j, B k j = if i = j then 1 else 0 := fun i k hk =>
  point_of_one (hB k).1 (hB k).2 (mix_point (hA i).1 (hA i).2 hB (by simpa using hAB i i) k hk)

/-- Under `AB = I`, the rows of `A` have disjoint supports. -/
theorem disjoint_rows {A B : ι → ι → ℝ} (hA : RowStoch A) (hB : RowStoch B) (hAB : RInv A B)
    {i i' k : ι} (h : A i k ≠ 0) (h' : A i' k ≠ 0) : i = i' := by
  have h1 := brow hA hB hAB i k h i
  have h2 := brow hA hB hAB i' k h' i
  rw [if_pos rfl] at h1
  rw [h1] at h2
  by_contra hne
  rw [if_neg (Ne.symm hne)] at h2
  exact one_ne_zero h2

/-- A row-stochastic `A` whose rows are point masses `e_{τ k}`-indexed by a bijection is a
permutation. -/
theorem perm_of_rows {A : ι → ι → ℝ} (τ : ι → ι) (hτ : Function.Bijective τ)
    (hrow : ∀ k j, A (τ k) j = if k = j then 1 else 0) : IsPerm A := by
  let e := Equiv.ofBijective τ hτ
  refine ⟨e.symm, fun i j => ?_⟩
  have h : τ (e.symm i) = i := e.apply_symm_apply i
  calc A i j = A (τ (e.symm i)) j := by rw [h]
    _ = _ := hrow _ j

/-- **N1, column sums ⇒ permutation (new).** On any carrier, stochastic `A`, `B` with `AB = I`
and every column of `A` summing to one make `A` a permutation matrix. -/
theorem n1_perm_of_col {A B : ι → ι → ℝ} (hA : RowStoch A) (hB : RowStoch B) (hAB : RInv A B)
    (hc : ColStoch A) : IsPerm A := by
  choose τ hτ using fun k => hasSum_one_ne_zero (hc k)
  have hone : ∀ k, A (τ k) k = 1 := fun k =>
    (hasSum_single (τ k) (fun i hi => by
      by_contra h; exact hi (disjoint_rows hA hB hAB h (hτ k)))).unique (hc k)
  have hrow : ∀ k j, A (τ k) j = if k = j then 1 else 0 := fun k =>
    point_of_one (hA (τ k)).1 (hA (τ k)).2 (hone k)
  refine perm_of_rows τ ⟨fun k k' h => ?_, fun i => ?_⟩ hrow
  · have := hrow k k'
    rw [h, hone k'] at this
    by_contra hne
    rw [if_neg hne] at this
    exact one_ne_zero this
  · obtain ⟨k, hk⟩ := hasSum_one_ne_zero (hA i).2
    exact ⟨k, disjoint_rows hA hB hAB (hτ k) hk⟩

/-- **N1, permutation ⇒ column sums (new).** -/
theorem n1_col_of_perm {A : ι → ι → ℝ} (h : IsPerm A) : ColStoch A := by
  obtain ⟨σ, hσ⟩ := h
  intro j
  convert hasSum_ite_eq (σ.symm j) (1 : ℝ) using 1
  funext i
  simp only [hσ, ← Equiv.eq_symm_apply]

/-- **N1, permutation ⇒ `BA = I` (new).** -/
theorem n1_BA_of_perm {A B : ι → ι → ℝ} (hAB : RInv A B) (h : IsPerm A) :
    ∀ k l, ∑' j, B k j * A j l = if k = l then 1 else 0 := by
  obtain ⟨σ, hσ⟩ := h
  have hB : ∀ k j, B k j = if σ.symm k = j then 1 else 0 := fun k j => by
    have := hAB (σ.symm k) j
    rw [tsum_eq_single k (fun m hm => by
      rw [hσ, Equiv.apply_symm_apply, if_neg (Ne.symm hm), zero_mul]),
      hσ, Equiv.apply_symm_apply, if_pos rfl, one_mul] at this
    exact this
  intro k l
  rw [tsum_eq_single (σ.symm k) (fun j hj => by rw [hB, if_neg (Ne.symm hj), zero_mul]), hB,
    if_pos rfl, one_mul, hσ, Equiv.apply_symm_apply]

/-- **N1 (T1 on any carrier).** For stochastic `A`, `B` with `AB = I`: `A` is a permutation matrix
exactly when every column of `A` sums to one, and exactly when `BA = I`. Directions:
`n1_perm_of_col`, `n1_col_of_perm`, `n1_BA_of_perm`, and `FinCapMin.t1_two_sided` (reused). -/
theorem n1 {A B : ι → ι → ℝ} (hA : RowStoch A) (hB : RowStoch B) (hAB : RInv A B) :
    (IsPerm A ↔ ColStoch A) ∧
      (IsPerm A ↔ ∀ k l, ∑' j, B k j * A j l = if k = l then 1 else 0) :=
  ⟨⟨n1_col_of_perm, n1_perm_of_col hA hB hAB⟩,
    ⟨n1_BA_of_perm hAB, fun hBA => t1_two_sided hA hB hAB hBA⟩⟩

end N1

/-! ### N1b: the uniform-hidden rooted maps of a bijection with finite `H` -/

section N1b

open OIBridge.CausalReadback

/-- A finite combination of point masses on an arbitrary carrier has the total weight as its sum. -/
theorem hasSum_points {V H : Type*} [Fintype H] [DecidableEq V] (f : H → V) (c : H → ℝ) :
    HasSum (fun y => ∑ h, if f h = y then c h else 0) (∑ h, c h) := by
  refine hasSum_sum fun h _ => ?_
  convert hasSum_ite_eq (f h) (c h) using 1
  funext y
  by_cases hy : f h = y
  · simp [hy]
  · simp [hy, Ne.symm hy]

/-- Counting the fibre of `y` from `x` equals counting the fibre of `x` from `y` under the inverse. -/
theorem fibre_swap {V H : Type*} [Fintype H] [DecidableEq V] (ψ : Equiv.Perm (V × H)) (x y : V)
    (c : ℝ) : (∑ h, if (ψ (x, h)).1 = y then c else 0) =
      ∑ h, if (ψ.symm (y, h)).1 = x then c else 0 := by
  classical
  rw [Finset.sum_ite, Finset.sum_ite, Finset.sum_const_zero, Finset.sum_const_zero,
    Finset.sum_const, Finset.sum_const]
  congr 2
  refine Finset.card_nbij' (fun h => (ψ (x, h)).2) (fun h => (ψ.symm (y, h)).2) ?_ ?_ ?_ ?_
  · intro h hh
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq] at hh ⊢
    rw [← hh]; simp
  · intro h hh
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq] at hh ⊢
    rw [← hh]; simp
  · intro h hh
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq] at hh
    have : ψ.symm (y, (ψ (x, h)).2) = (x, h) := by rw [← hh]; simp
    simp [this]
  · intro h hh
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq] at hh
    have : ψ (x, (ψ.symm (y, h)).2) = (y, h) := by rw [← hh]; simp
    simp [this]

theorem rootedMap_pow {V H : Type*} [DecidableEq V] [Fintype H] (R : RootedRealization V H)
    (t : ℕ) (a j : V) :
    rootedMap R t a j = ∑ h, if ((R.step ^ t) (a, h)).1 = j then R.prior h else 0 := by
  simp only [rootedMap, Equiv.Perm.iterate_eq_pow]

/-- **N1b, rows.** Every rooted map is row-stochastic on an arbitrary visible carrier. -/
theorem n1b_row {V H : Type*} [DecidableEq V] [Fintype H] (R : RootedRealization V H) (t : ℕ) :
    RowStoch (rootedMap R t) := fun a =>
  ⟨fun j => by
    rw [rootedMap_pow]
    exact Finset.sum_nonneg fun h _ => by split_ifs; exacts [R.prior_nonneg h, le_rfl],
   by
    have := hasSum_points (fun h => ((R.step ^ t) (a, h)).1) R.prior
    rw [R.prior_sum] at this
    convert this using 1
    funext j; exact rootedMap_pow R t a j⟩

/-- **N1b, columns.** Under a uniform hidden prior, every rooted map of a bijection with finite `H`
is column-stochastic on an arbitrary visible carrier. -/
theorem n1b_col {V H : Type*} [DecidableEq V] [Fintype H] (R : RootedRealization V H)
    (hu : ∀ h h', R.prior h = R.prior h') (t : ℕ) : ColStoch (rootedMap R t) := by
  intro y
  obtain ⟨c, hc⟩ : ∃ c, ∀ h, R.prior h = c := by
    by_cases hH : Nonempty H
    · obtain ⟨h0⟩ := hH; exact ⟨R.prior h0, fun h => hu h h0⟩
    · exact ⟨0, fun h => absurd ⟨h⟩ hH⟩
  have := hasSum_points (fun h => ((R.step ^ t).symm (y, h)).1) (fun _ => c)
  rw [show (∑ _h : H, c) = 1 by rw [← R.prior_sum]; simp [hc]] at this
  convert this using 1
  funext x
  rw [rootedMap_pow, ← fibre_swap (R.step ^ t) x y c]
  simp [hc]

/-- **N1b.** The uniform-hidden rooted maps satisfy N1's column condition, so each `Γ_t` with a
stochastic right inverse is a permutation matrix, with no condition on the visible carrier. -/
theorem n1b {V H : Type*} [DecidableEq V] [Fintype H] (R : RootedRealization V H)
    (hu : ∀ h h', R.prior h = R.prior h') (t : ℕ) {B : V → V → ℝ} (hB : RowStoch B)
    (hAB : RInv (rootedMap R t) B) : IsPerm (rootedMap R t) :=
  n1_perm_of_col (n1b_row R t) hB hAB (n1b_col R hu t)

end N1b

/-! ### N1c: the one-sided form on a fixed carrier -/

section N1c

variable {V : Type*} [DecidableEq V]

/-- On a finite carrier, `AB = I` alone makes `A` a permutation (independent of the kernel
lemma: injectivity of a support selector, then finiteness). -/
theorem n1c_fin [Finite V] {A B : V → V → ℝ} (hA : RowStoch A) (hB : RowStoch B)
    (hAB : RInv A B) : IsPerm A := by
  choose κ hκ using fun i => hasSum_one_ne_zero (hA i).2
  have hinj : Function.Injective κ := fun i i' h =>
    disjoint_rows hA hB hAB (hκ i) (h ▸ hκ i')
  have hsurj := Finite.injective_iff_surjective.1 hinj
  have honly : ∀ i k, A i k ≠ 0 → k = κ i := fun i k hk => by
    obtain ⟨i'', rfl⟩ := hsurj k
    rw [disjoint_rows hA hB hAB (hκ i'') hk]
  have hone : ∀ i, A i (κ i) = 1 := fun i =>
    (hasSum_single (κ i) (fun k hk => by
      by_contra h; exact hk (honly i k h))).unique (hA i).2
  have hrow : ∀ i j, A i j = if κ i = j then 1 else 0 := fun i =>
    point_of_one (hA i).1 (hA i).2 (hone i)
  exact ⟨Equiv.ofBijective κ ⟨hinj, hsurj⟩, hrow⟩

/-- An injective, non-surjective self-map of an infinite type. -/
theorem exists_inj_not_surj [Infinite V] :
    ∃ f : V → V, Function.Injective f ∧ ¬ Function.Surjective f := by
  classical
  let e := Infinite.natEmbedding V
  let f : V → V := Function.extend e (fun n => e (n + 1)) id
  have hfe : ∀ n, f (e n) = e (n + 1) := fun n => e.injective.extend_apply _ _ n
  have hfo : ∀ x, x ∉ Set.range e → f x = x := fun x hx =>
    Function.extend_apply' _ _ _ (fun ⟨n, hn⟩ => hx ⟨n, hn⟩)
  refine ⟨f, fun x y hxy => ?_, fun hs => ?_⟩
  · by_cases hx : x ∈ Set.range e <;> by_cases hy : y ∈ Set.range e
    · obtain ⟨n, rfl⟩ := hx; obtain ⟨m, rfl⟩ := hy
      rw [hfe, hfe] at hxy
      rw [Nat.succ_injective (e.injective hxy)]
    · obtain ⟨n, rfl⟩ := hx
      rw [hfe, hfo y hy] at hxy
      exact absurd ⟨n + 1, hxy⟩ hy
    · obtain ⟨m, rfl⟩ := hy
      rw [hfe, hfo x hx] at hxy
      exact absurd ⟨m + 1, hxy.symm⟩ hx
    · rwa [hfo x hx, hfo y hy] at hxy
  · obtain ⟨x, hx⟩ := hs (e 0)
    by_cases hr : x ∈ Set.range e
    · obtain ⟨n, rfl⟩ := hr
      rw [hfe] at hx
      exact Nat.succ_ne_zero n (e.injective hx)
    · rw [hfo x hr] at hx
      exact hr ⟨0, hx.symm⟩

/-- **N1c.** Every one-sided stochastic pair on `V` has `A` a permutation exactly when `V` is
finite. Directions: `n1c_fin`; for infinite `V`, the deterministic kernel of an injective
non-surjective map with its left inverse. -/
theorem n1c : (∀ A B : V → V → ℝ, RowStoch A → RowStoch B → RInv A B → IsPerm A) ↔ Finite V := by
  refine ⟨fun h => ?_, fun _ A B hA hB hAB => n1c_fin hA hB hAB⟩
  by_contra hfin
  have : Infinite V := not_finite_iff_infinite.1 hfin
  obtain ⟨f, hf, hns⟩ := exists_inj_not_surj (V := V)
  have : Nonempty V := inferInstance
  let g := Function.invFun f
  have pt_row : ∀ (m : V → V) (x : V), (∀ y, (0 : ℝ) ≤ if m x = y then 1 else 0) ∧
      HasSum (fun y => if m x = y then (1 : ℝ) else 0) 1 := fun m x =>
    ⟨fun y => by split_ifs <;> norm_num, by
      convert hasSum_ite_eq (m x) (1 : ℝ) using 1; funext y; simp [eq_comm]⟩
  obtain ⟨σ, hσ⟩ := h (fun x y => if f x = y then 1 else 0) (fun y z => if g y = z then 1 else 0)
    (pt_row f) (pt_row g) (fun x z => by
      dsimp only
      have hg : g (f x) = x := Function.leftInverse_invFun hf x
      rw [tsum_eq_single (f x) (fun y hy => by rw [if_neg (Ne.symm hy), zero_mul]), if_pos rfl,
        one_mul, hg])
  refine hns fun y => ⟨σ.symm y, ?_⟩
  have := hσ (σ.symm y) y
  dsimp only at this
  rw [Equiv.apply_symm_apply, if_pos rfl] at this
  by_contra hne
  rw [if_neg hne] at this
  exact zero_ne_one this

end N1c

/-! ### N1d: the prior cannot be dropped -/

section N1d

open OIBridge.CausalReadback

/-- `(n,0) ↦ (n+1,0)`, `(0,1) ↦ (0,0)`, `(n+1,1) ↦ (n,1)`, with `0 = false`, `1 = true`. -/
def dF (p : ℕ × Bool) : ℕ × Bool :=
  match p.2, p.1 with
  | false, n => (n + 1, false)
  | true, 0 => (0, false)
  | true, n + 1 => (n, true)

def dG (p : ℕ × Bool) : ℕ × Bool :=
  match p.2, p.1 with
  | true, n => (n + 1, true)
  | false, 0 => (0, true)
  | false, n + 1 => (n, false)

def dStep : ℕ × Bool ≃ ℕ × Bool where
  toFun := dF
  invFun := dG
  left_inv := by rintro ⟨_ | n, _ | _⟩ <;> rfl
  right_inv := by rintro ⟨_ | n, _ | _⟩ <;> rfl

/-- The bijection with hidden prior `δ_0`. -/
def dR : RootedRealization ℕ Bool where
  step := dStep
  prior := fun b => if b then 0 else 1
  prior_nonneg := fun b => by cases b <;> norm_num
  prior_sum := by simp

/-- The same bijection with the uniform hidden prior. -/
noncomputable def dU : RootedRealization ℕ Bool where
  step := dStep
  prior := fun _ => 1 / 2
  prior_nonneg := fun _ => by norm_num
  prior_sum := by norm_num

theorem dR_one : rootedMap dR 1 = shiftP := by
  funext n j
  simp [rootedMap, dR, dStep, dF, shiftP, eq_comm]

/-- **N1d.** A bijection of `ℕ × Bool` with finite hidden carrier, under the prior `δ_0`, has
`Γ_1` equal to the shift: stochastic, with a stochastic right inverse, not a permutation, and not
column-stochastic. Under the uniform prior the same bijection's `Γ_1` is column-stochastic. -/
theorem n1d : RowStoch (rootedMap dR 1) ∧
    (∃ B, RowStoch B ∧ RInv (rootedMap dR 1) B) ∧ ¬ IsPerm (rootedMap dR 1) ∧
    ¬ ColStoch (rootedMap dR 1) ∧ ColStoch (rootedMap dU 1) := by
  obtain ⟨hP, hQ, hPQ, hnp⟩ := t1_one_sided_fails
  rw [dR_one]
  refine ⟨hP, ⟨shiftQ, hQ, hPQ⟩, hnp, fun hc => ?_, n1b_col dU (fun _ _ => rfl) 1⟩
  have := hc 0
  rw [show (fun i => shiftP i 0) = 0 from funext fun i => by simp [shiftP]] at this
  exact zero_ne_one (hasSum_zero.unique this)

end N1d

/-! ## 3. N5: rooted recurrence with a finitely supported hidden prior -/

section N5

/-- A rooted realization on `V × H` for arbitrary `H`: a bijection and a finitely supported
hidden prior. -/
structure GRoot (V H : Type*) where
  step : Equiv.Perm (V × H)
  supp : Finset H
  prior : H → ℝ
  nonneg : ∀ h, 0 ≤ prior h
  total : ∑ h ∈ supp, prior h = 1

variable {V H : Type*} [DecidableEq V]

/-- The rooted visible map at time `t`. -/
noncomputable def gMap (R : GRoot V H) (t : ℕ) : V → V → ℝ :=
  fun a j => ∑ h ∈ R.supp, if ((R.step ^ t) (a, h)).1 = j then R.prior h else 0

/-- Temporal periodicity of a family on an arbitrary carrier. -/
def GPer (Γ : ℕ → V → V → ℝ) : Prop := ∃ M : ℕ, 0 < M ∧ ∀ t, Γ (t + M) = Γ t

/-- **N5, ⇐ (finite total substratum).** -/
theorem n5_of_finite [Finite V] [Finite H] (R : GRoot V H) : GPer (gMap R) :=
  ⟨orderOf R.step, orderOf_pos R.step, fun t => by
    funext a j
    simp only [gMap, pow_add, pow_orderOf_eq_one, mul_one]⟩

/-- **N5, ⇐ (one visible point).** -/
theorem n5_of_subsingleton [Subsingleton V] (R : GRoot V H) : GPer (gMap R) :=
  ⟨1, one_pos, fun t => by
    funext a j
    simp only [gMap, Subsingleton.elim _ j, if_true]⟩

theorem prodCongr_pow (σ : Equiv.Perm V) (t : ℕ) (p : V × H) :
    ((σ.prodCongr (Equiv.refl H) : Equiv.Perm (V × H)) ^ t) p = ((σ ^ t) p.1, p.2) := by
  induction t with
  | zero => simp
  | succ t ih => rw [pow_succ', Equiv.Perm.mul_apply, ih, pow_succ']; rfl

/-- **N5, ⇒ (an embedded `ℤ`-counter).** On an infinite visible carrier, with any nonempty hidden
carrier, some realization has no periodic rooted family. -/
theorem n5_ctr_counter [Infinite V] [Nonempty H] : ∃ R : GRoot V H, ¬ GPer (gMap R) := by
  obtain ⟨h0⟩ := ‹Nonempty H›
  let e := zemb V
  let R : GRoot V H := ⟨(zsh e).prodCongr (Equiv.refl H), {h0}, fun _ => 1, fun _ => zero_le_one,
    by simp⟩
  refine ⟨R, fun ⟨M, hM, hper⟩ => ?_⟩
  have := congrFun (congrFun (hper 0) (e 0)) (e M)
  simp only [gMap, R, Finset.sum_singleton, prodCongr_pow, zero_add, zsh_pow] at this
  rw [if_pos (by simp), if_neg (fun h => by
    have := e.injective h; omega)] at this
  exact one_ne_zero this

section Flip

variable [DecidableEq H]

/-- Swap `v₀, v₁` when the hidden coordinate reads `h₀`. -/
def cswap (v₀ v₁ : V) (h₀ : H) : Equiv.Perm (V × H) where
  toFun p := (if p.2 = h₀ then Equiv.swap v₀ v₁ p.1 else p.1, p.2)
  invFun p := (if p.2 = h₀ then Equiv.swap v₀ v₁ p.1 else p.1, p.2)
  left_inv := fun ⟨x, y⟩ => by by_cases h : y = h₀ <;> simp [h]
  right_inv := fun ⟨x, y⟩ => by by_cases h : y = h₀ <;> simp [h]

theorem cswap_apply (v₀ v₁ : V) (h₀ : H) (p : V × H) :
    cswap v₀ v₁ h₀ p = (if p.2 = h₀ then Equiv.swap v₀ v₁ p.1 else p.1, p.2) := rfl

/-- The flip: swap `v₀, v₁` when the hidden counter reads `e 0`, then advance the counter. -/
noncomputable def flip (v₀ v₁ : V) (e : ℤ ↪ H) : Equiv.Perm (V × H) :=
  (cswap v₀ v₁ (e 0)).trans ((Equiv.refl V).prodCongr (zsh e))

theorem flip_e0 (v₀ v₁ x : V) (e : ℤ ↪ H) :
    flip v₀ v₁ e (x, e 0) = (Equiv.swap v₀ v₁ x, e 1) := by
  have := zsh_pow e 1 0
  simp only [pow_one, zero_add, Nat.cast_one] at this
  simp [flip, cswap_apply, this]

theorem flip_ne (v₀ v₁ y : V) (e : ℤ ↪ H) {n : ℤ} (hn : n ≠ 0) :
    flip v₀ v₁ e (y, e n) = (y, e (n + 1)) := by
  have := zsh_pow e 1 n
  simp only [pow_one, Nat.cast_one] at this
  have hne : e n ≠ e 0 := fun h => hn (e.injective h)
  simp [flip, cswap_apply, this, hne]

theorem flip_pow (v₀ v₁ x : V) (e : ℤ ↪ H) (t : ℕ) :
    (flip v₀ v₁ e ^ (t + 1)) (x, e 0) = (Equiv.swap v₀ v₁ x, e ((t : ℤ) + 1)) := by
  induction t with
  | zero => simpa using flip_e0 v₀ v₁ x e
  | succ t ih =>
      rw [pow_succ', Equiv.Perm.mul_apply, ih, flip_ne _ _ _ _ (by omega)]
      push_cast; ring_nf

end Flip

/-- **N5, ⇒ (the flip).** On a finite visible carrier with two points and an infinite hidden
carrier, some realization has no periodic rooted family: `Γ_t` is the swap for `t ≥ 1` and the
identity at `t = 0`. -/
theorem n5_ctr_flip [Infinite H] {v₀ v₁ : V} (hne : v₀ ≠ v₁) :
    ∃ R : GRoot V H, ¬ GPer (gMap R) := by
  classical
  let e := zemb H
  let R : GRoot V H := ⟨flip v₀ v₁ e, {e 0}, fun _ => 1, fun _ => zero_le_one, by simp⟩
  refine ⟨R, fun ⟨M, hM, hper⟩ => ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, M = m + 1 := ⟨M - 1, by omega⟩
  have := congrFun (congrFun (hper 0) v₀) v₁
  simp only [gMap, R, Finset.sum_singleton, zero_add, flip_pow, pow_zero,
    Equiv.Perm.one_apply, Equiv.swap_apply_left, if_pos rfl, if_neg hne] at this
  exact one_ne_zero this

/-- **N5.** Every realization on `V × H` with a finitely supported hidden prior has a periodic
rooted family exactly when `V` is finite and (`H` is finite or `V` has at most one point).
Directions: `n5_of_finite`, `n5_of_subsingleton`; `n5_ctr_counter`, `n5_ctr_flip`. -/
theorem n5 [Nonempty H] :
    (∀ R : GRoot V H, GPer (gMap R)) ↔ Finite V ∧ (Finite H ∨ Subsingleton V) := by
  constructor
  · intro h
    have hV : Finite V := by
      by_contra hV
      have : Infinite V := not_finite_iff_infinite.1 hV
      obtain ⟨R, hR⟩ := n5_ctr_counter (V := V) (H := H)
      exact hR (h R)
    refine ⟨hV, ?_⟩
    by_contra hc
    push Not at hc
    obtain ⟨hH, hS⟩ := hc
    obtain ⟨v₀, v₁, hne⟩ := hS.exists_pair_ne
    obtain ⟨R, hR⟩ := n5_ctr_flip (H := H) hne
    exact hR (h R)
  · rintro ⟨hV, hH | hS⟩ R
    · exact n5_of_finite R
    · exact n5_of_subsingleton R

/-- **Countercontrol.** On `Bool × ℤ` the flip is aperiodic although the visible carrier is
finite. -/
theorem n5_flip_ctrl : Finite Bool ∧ ∃ R : GRoot Bool ℤ, ¬ GPer (gMap R) :=
  ⟨inferInstance, n5_ctr_flip (V := Bool) (H := ℤ) Bool.false_ne_true⟩

end N5

end FinCap2
