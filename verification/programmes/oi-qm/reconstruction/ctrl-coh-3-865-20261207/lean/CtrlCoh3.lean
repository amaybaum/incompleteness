/-
CTRL-COH-3 (#865): an infinite carrier without point-mass preparations.

Unreviewed draft. The `law_push` proof is an unreviewed repair; the kernel results stand only as
reported by the controls KB5 in the result record.

Kernel statements for the plan's targets B0, B2 (forward direction), B3, B4 (X1, finite form),
B5a (the counting step) and B5b(i). Finite forms work on a finite carrier with the uniform law;
the passage to the infinite carrier is stated on paper in RESULT.md. B3 is stated for an
arbitrary carrier and an arbitrary family of tests.

H-SEL (unit-local hypothesis, not a premise of the framework) enters only through the budget
hypothesis `budgetOK` of section B0 and through the density bound `C` of sections B2 and B4.
-/
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Module.Pi
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Data.Set.Finite.Basic
import Mathlib.FieldTheory.Finite.Basic

namespace OIBridge.CtrlCoh3

open Finset

/-! ## B0: the selection budget excludes point masses (finite form)

A preparation procedure, in the coin form of the plan's class: index `i` (a branch of the
procedure, chosen with weight `v i`), a bijection `g i` (the available word applied in that
branch) and a selection set `B i` (the branch's selection event, pulled back to the seed). The
seed is the uniform law on `X`. The prepared law is the law of kept runs. -/

section Budget

variable {X : Type*} [Fintype X] [DecidableEq X] {ι : Type*} [Fintype ι]

/-- Unnormalized kept mass: `Z = ∑ v i * #(B i)`; the selection probability is
`Z / (#X * ∑ v)`. -/
def keptMass (v : ι → ℝ) (B : ι → Finset X) : ℝ := ∑ i, v i * (#(B i) : ℝ)

/-- Kept weight at configuration `x` after the branch's word. -/
def keptAt (v : ι → ℝ) (g : ι → Equiv.Perm X) (B : ι → Finset X) (x : X) : ℝ :=
  ∑ i, v i * (if (g i).symm x ∈ B i then 1 else 0)

/-- The prepared law (law of kept runs). -/
noncomputable def law (v : ι → ℝ) (g : ι → Equiv.Perm X) (B : ι → Finset X) (x : X) : ℝ :=
  keptAt v g B x / keptMass v B

/-- H-SEL in finite form: selection probability at least `1 / Q` (`Q = q ^ R`). -/
def budgetOK (Q : ℝ) (v : ι → ℝ) (B : ι → Finset X) : Prop :=
  (∑ i, v i) * Fintype.card X ≤ Q * keptMass v B

theorem keptAt_le (v : ι → ℝ) (hv : ∀ i, 0 ≤ v i) (g : ι → Equiv.Perm X) (B : ι → Finset X)
    (x : X) : keptAt v g B x ≤ ∑ i, v i := by
  unfold keptAt
  refine Finset.sum_le_sum fun i _ => ?_
  split_ifs <;> nlinarith [hv i]

theorem keptAt_nonneg (v : ι → ℝ) (hv : ∀ i, 0 ≤ v i) (g : ι → Equiv.Perm X)
    (B : ι → Finset X) (x : X) : 0 ≤ keptAt v g B x := by
  unfold keptAt
  refine Finset.sum_nonneg fun i _ => ?_
  split_ifs <;> nlinarith [hv i]

/-- Total kept weight equals the kept mass: the prepared law is a probability law. -/
theorem sum_keptAt (v : ι → ℝ) (g : ι → Equiv.Perm X) (B : ι → Finset X) :
    ∑ x, keptAt v g B x = keptMass v B := by
  unfold keptAt keptMass
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Finset.mul_sum]
  congr 1
  rw [← Equiv.sum_comp (g i)]
  simp [Finset.sum_boole]

theorem law_sum_one (v : ι → ℝ) (g : ι → Equiv.Perm X) (B : ι → Finset X)
    (hZ : 0 < keptMass v B) : ∑ x, law v g B x = 1 := by
  unfold law
  rw [← Finset.sum_div, sum_keptAt]
  exact div_self hZ.ne'

theorem card_pos_of_keptMass (v : ι → ℝ) (B : ι → Finset X) (hZ : 0 < keptMass v B) :
    (0 : ℝ) < Fintype.card X := by
  rcases Nat.eq_zero_or_pos (Fintype.card X) with h | h
  · exfalso
    have he : IsEmpty X := Fintype.card_eq_zero_iff.1 h
    have hB : ∀ i, #(B i) = 0 := fun i => by
      rw [Finset.card_eq_zero]; exact Finset.eq_empty_of_isEmpty _
    simp [keptMass, hB] at hZ
  · exact_mod_cast h

/-- **B0 (finite form).** Under the selection budget every prepared law gives each
configuration mass at most `Q / #X`; with `#X = q ^ N` and `Q = q ^ R` this is `q ^ (R - N)`. -/
theorem budget_mass_le (Q : ℝ) (v : ι → ℝ) (hv : ∀ i, 0 ≤ v i) (g : ι → Equiv.Perm X)
    (B : ι → Finset X) (hZ : 0 < keptMass v B) (hb : budgetOK Q v B) (x : X) :
    law v g B x ≤ Q / Fintype.card X := by
  have hX : (0 : ℝ) < Fintype.card X := card_pos_of_keptMass v B hZ
  unfold law
  rw [div_le_div_iff₀ hZ hX]
  calc keptAt v g B x * Fintype.card X ≤ (∑ i, v i) * Fintype.card X :=
        mul_le_mul_of_nonneg_right (keptAt_le v hv g B x) hX.le
    _ ≤ Q * keptMass v B := hb

/-- No point-mass preparation: if `Q < #X` every prepared law has all masses below 1. -/
theorem budget_no_point_mass (Q : ℝ) (hQ : Q < Fintype.card X) (v : ι → ℝ) (hv : ∀ i, 0 ≤ v i)
    (g : ι → Equiv.Perm X) (B : ι → Finset X) (hZ : 0 < keptMass v B) (hb : budgetOK Q v B)
    (x : X) : law v g B x < 1 := by
  have hX : (0 : ℝ) < Fintype.card X := card_pos_of_keptMass v B hZ
  calc law v g B x ≤ Q / Fintype.card X := budget_mass_le Q v hv g B hZ hb x
    _ < 1 := (div_lt_one hX).2 hQ

/-- Operation closure, pushforward: applying an available word `h` after the procedure gives
the procedure with words `h * g i`; selection sets and budget are unchanged. -/
theorem law_push (v : ι → ℝ) (g : ι → Equiv.Perm X) (B : ι → Finset X) (h : Equiv.Perm X)
    (x : X) : law v (fun i => h * g i) B x = law v g B (h.symm x) := by
  unfold law keptAt
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  rfl

/-- Selection sets after conditioning the prepared state on `A`. -/
def condSets (g : ι → Equiv.Perm X) (B : ι → Finset X) (A : Finset X) : ι → Finset X :=
  fun i => (B i).filter fun y => g i y ∈ A

theorem keptMass_cond (v : ι → ℝ) (g : ι → Equiv.Perm X) (B : ι → Finset X) (A : Finset X) :
    keptMass v (condSets g B A) = ∑ x ∈ A, keptAt v g B x := by
  unfold keptMass keptAt condSets
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Finset.mul_sum]
  congr 1
  rw [Finset.sum_ite, Finset.sum_const_zero, add_zero, Finset.sum_const, nsmul_eq_mul, mul_one]
  norm_cast
  refine Finset.card_bij (fun x _ => g i x) ?_ ?_ ?_
  · intro x hx
    simp only [Finset.mem_filter] at hx ⊢
    exact ⟨hx.2, by simpa using hx.1⟩
  · intro a _ b _ h
    exact (g i).injective h
  · intro y hy
    simp only [Finset.mem_filter] at hy
    refine ⟨(g i).symm y, ?_, by simp⟩
    simp only [Finset.mem_filter, Equiv.apply_symm_apply]
    exact ⟨hy.2, hy.1⟩

/-- Operation closure, conditioning: conditioning the prepared law on `A` is the procedure with
selection sets `condSets g B A`, whose kept mass is the prepared mass of `A`. -/
theorem law_cond (v : ι → ℝ) (g : ι → Equiv.Perm X) (B : ι → Finset X) (A : Finset X)
    (hZ : 0 < keptMass v B) (x : X) :
    law v g (condSets g B A) x =
      (if x ∈ A then law v g B x else 0) / ∑ y ∈ A, law v g B y := by
  have hk : keptAt v g (condSets g B A) x = if x ∈ A then keptAt v g B x else 0 := by
    unfold keptAt condSets
    split_ifs with hx
    · refine Finset.sum_congr rfl fun i _ => ?_
      simp [Finset.mem_filter, hx]
    · refine Finset.sum_eq_zero fun i _ => ?_
      simp [Finset.mem_filter, hx]
  unfold law
  rw [hk, keptMass_cond, ← Finset.sum_div]
  split_ifs
  · rw [div_div_div_cancel_right₀ hZ.ne']
  · simp

theorem sum_scaled (v : ι → ℝ) (B : ι → Finset X) (lam : ℝ) (hZ : 0 < keptMass v B) :
    ∑ i, lam * v i / keptMass v B * (#(B i) : ℝ) = lam := by
  have e : ∑ i, lam * v i / keptMass v B * (#(B i) : ℝ) =
      lam / keptMass v B * keptMass v B := by
    unfold keptMass
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => by ring
  rw [e, div_mul_cancel₀ _ hZ.ne']

/-- Operation closure, mixtures: a finite mixture of two prepared laws is a prepared law of the
combined procedure, and the budget holds for it when it holds for both. -/
theorem law_mix {κ : Type*} [Fintype κ] (v : ι → ℝ) (g : ι → Equiv.Perm X)
    (B : ι → Finset X) (v' : κ → ℝ) (g' : κ → Equiv.Perm X) (B' : κ → Finset X) (lam : ℝ)
    (hZ : 0 < keptMass v B) (hZ' : 0 < keptMass v' B') (x : X) :
    law (Sum.elim (fun i => lam * v i / keptMass v B)
          (fun j => (1 - lam) * v' j / keptMass v' B')) (Sum.elim g g') (Sum.elim B B') x =
      lam * law v g B x + (1 - lam) * law v' g' B' x := by
  have e1 : keptMass (Sum.elim (fun i => lam * v i / keptMass v B)
      (fun j => (1 - lam) * v' j / keptMass v' B')) (Sum.elim B B') =
      (∑ i, lam * v i / keptMass v B * (#(B i) : ℝ)) +
        ∑ j, (1 - lam) * v' j / keptMass v' B' * (#(B' j) : ℝ) :=
    Fintype.sum_sum_type _
  have e2 : keptAt (Sum.elim (fun i => lam * v i / keptMass v B)
      (fun j => (1 - lam) * v' j / keptMass v' B')) (Sum.elim g g') (Sum.elim B B') x =
      (∑ i, lam * v i / keptMass v B * (if (g i).symm x ∈ B i then (1 : ℝ) else 0)) +
        ∑ j, (1 - lam) * v' j / keptMass v' B' * (if (g' j).symm x ∈ B' j then (1 : ℝ) else 0) :=
    Fintype.sum_sum_type _
  have hm : keptMass (Sum.elim (fun i => lam * v i / keptMass v B)
      (fun j => (1 - lam) * v' j / keptMass v' B')) (Sum.elim B B') = 1 := by
    rw [e1, sum_scaled v B lam hZ, sum_scaled v' B' (1 - lam) hZ']; ring
  show keptAt _ _ _ x / keptMass _ _ = lam * (keptAt v g B x / keptMass v B) +
    (1 - lam) * (keptAt v' g' B' x / keptMass v' B')
  rw [hm, div_one, e2]
  unfold keptAt
  rw [Finset.sum_div, Finset.sum_div, Finset.mul_sum, Finset.mul_sum]
  congr 1 <;> exact Finset.sum_congr rfl fun i _ => by ring

theorem budget_mix {κ : Type*} [Fintype κ] (Q : ℝ) (v : ι → ℝ) (B : ι → Finset X)
    (v' : κ → ℝ) (B' : κ → Finset X) (lam : ℝ) (h0 : 0 ≤ lam) (h1 : lam ≤ 1)
    (hZ : 0 < keptMass v B) (hZ' : 0 < keptMass v' B') (hb : budgetOK Q v B)
    (hb' : budgetOK Q v' B') :
    budgetOK Q (Sum.elim (fun i => lam * v i / keptMass v B)
      (fun j => (1 - lam) * v' j / keptMass v' B')) (Sum.elim B B') := by
  have e1 : keptMass (Sum.elim (fun i => lam * v i / keptMass v B)
      (fun j => (1 - lam) * v' j / keptMass v' B')) (Sum.elim B B') =
      (∑ i, lam * v i / keptMass v B * (#(B i) : ℝ)) +
        ∑ j, (1 - lam) * v' j / keptMass v' B' * (#(B' j) : ℝ) :=
    Fintype.sum_sum_type _
  have e3 : ∑ x, (Sum.elim (fun i => lam * v i / keptMass v B)
      (fun j => (1 - lam) * v' j / keptMass v' B')) x =
      (∑ i, lam * v i / keptMass v B) + ∑ j, (1 - lam) * v' j / keptMass v' B' :=
    Fintype.sum_sum_type _
  have s1 : ∑ i, lam * v i / keptMass v B = lam * (∑ i, v i) / keptMass v B := by
    rw [Finset.mul_sum, Finset.sum_div]
  have s2 : ∑ j, (1 - lam) * v' j / keptMass v' B' = (1 - lam) * (∑ j, v' j) / keptMass v' B' := by
    rw [Finset.mul_sum, Finset.sum_div]
  unfold budgetOK at *
  rw [e1, sum_scaled v B lam hZ, sum_scaled v' B' (1 - lam) hZ', e3, s1, s2]
  have a1 : (∑ i, v i) * Fintype.card X / keptMass v B ≤ Q := by
    rw [div_le_iff₀ hZ]; linarith
  have a2 : (∑ j, v' j) * Fintype.card X / keptMass v' B' ≤ Q := by
    rw [div_le_iff₀ hZ']; linarith
  have key : (lam * (∑ i, v i) / keptMass v B + (1 - lam) * (∑ j, v' j) / keptMass v' B') *
      (Fintype.card X : ℝ) = lam * ((∑ i, v i) * Fintype.card X / keptMass v B) +
      (1 - lam) * ((∑ j, v' j) * Fintype.card X / keptMass v' B') := by ring
  rw [key]
  nlinarith [mul_le_mul_of_nonneg_left a1 h0, mul_le_mul_of_nonneg_left a2 (sub_nonneg.2 h1)]

end Budget

/-! ## B2, forward direction: rare action is operationally small -/

section RareAction

variable {X : Type*} [Fintype X] [DecidableEq X]

/-- **B2 (→), finite form.** For a law `μ` with masses at most `C` (B0 gives `C = q^R / #X`),
a bijection `g` and a test event `T`, the change of the test probability is at most
`C * #(Mov g)`. -/
theorem rare_action_bound (μ : X → ℝ) (C : ℝ) (h0 : ∀ x, 0 ≤ μ x) (hC : ∀ x, μ x ≤ C)
    (g : X → X) (T : Finset X) :
    |∑ x, μ x * ((if g x ∈ T then 1 else 0) - (if x ∈ T then 1 else 0))| ≤
      C * #(univ.filter fun x => g x ≠ x) := by
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  rw [Finset.card_filter, Nat.cast_sum, Finset.mul_sum]
  refine Finset.sum_le_sum fun x _ => ?_
  by_cases hx : g x = x
  · simp [hx]
  · rw [if_pos hx, Nat.cast_one, mul_one, abs_mul, abs_of_nonneg (h0 x)]
    have : |((if g x ∈ T then (1 : ℝ) else 0) - (if x ∈ T then 1 else 0))| ≤ 1 := by
      split_ifs <;> norm_num
    nlinarith [h0 x, hC x, abs_nonneg ((if g x ∈ T then (1 : ℝ) else 0) -
      (if x ∈ T then 1 else 0))]

end RareAction

/-! ## B3: with point masses the identity is isolated (any carrier, any tests) -/

section PointMass

variable {X : Type*}

/-- Values `|Pr(t | g δ_x) - Pr(t | δ_x)|` over point masses `δ_x` and tests `T`. -/
def dptValues (Tests : Set (Set X)) (g : X → X) : Set ℝ :=
  {r | ∃ x, ∃ T ∈ Tests, r = |(Set.indicator T 1 (g x) : ℝ) - Set.indicator T 1 x|}

/-- The point-mass distance from the identity. -/
noncomputable def dpt (Tests : Set (Set X)) (g : X → X) : ℝ := sSup (dptValues Tests g)

theorem dptValues_subset (Tests : Set (Set X)) (g : X → X) :
    dptValues Tests g ⊆ {0, 1} := by
  rintro r ⟨x, T, _, rfl⟩
  by_cases h1 : g x ∈ T <;> by_cases h2 : x ∈ T <;> simp [Set.indicator_of_mem,
    Set.indicator_of_notMem, h1, h2]

/-- **B3.** For every carrier, every family of tests and every map `g`, the point-mass distance
`d_pt(g, id)` is `1` when some point mass and some test distinguish `g` from the identity, and
`0` otherwise. -/
theorem dpt_isolated (Tests : Set (Set X)) (g : X → X) :
    ((∃ x, ∃ T ∈ Tests, ¬ (g x ∈ T ↔ x ∈ T)) → dpt Tests g = 1) ∧
    ((¬ ∃ x, ∃ T ∈ Tests, ¬ (g x ∈ T ↔ x ∈ T)) → dpt Tests g = 0) := by
  constructor
  · rintro ⟨x, T, hT, hd⟩
    apply IsGreatest.csSup_eq
    refine ⟨⟨x, T, hT, ?_⟩, fun r hr => ?_⟩
    · by_cases h1 : g x ∈ T <;> by_cases h2 : x ∈ T
      · exact absurd (iff_of_true h1 h2) hd
      · simp [Set.indicator_of_mem, Set.indicator_of_notMem, h1, h2]
      · simp [Set.indicator_of_mem, Set.indicator_of_notMem, h1, h2]
      · exact absurd (iff_of_false h1 h2) hd
    · rcases dptValues_subset Tests g hr with h | h <;> simp_all
  · intro hn
    have hsub : dptValues Tests g ⊆ {0} := by
      rintro r ⟨x, T, hT, rfl⟩
      have : (g x ∈ T ↔ x ∈ T) := by
        by_contra h; exact hn ⟨x, T, hT, h⟩
      by_cases h2 : x ∈ T
      · simp [Set.indicator_of_mem, h2, this.2 h2]
      · have h1 : g x ∉ T := fun h => h2 (this.1 h)
        simp [Set.indicator_of_notMem, h1, h2]
    unfold dpt
    rcases (dptValues Tests g).eq_empty_or_nonempty with he | hne
    · rw [he, Real.sSup_empty]
    · have : dptValues Tests g = {0} := Set.Subset.antisymm hsub
        (by rcases hne with ⟨r, hr⟩; have := hsub hr; simp at this; subst this;
            simpa using hr)
      rw [this, csSup_singleton]

end PointMass

/-! ## B4, X1 (finite form): a rare finitary action -/

section RareFlip

variable (q k : ℕ) [NeZero q]

/-- `g_k`: increment cell `0` when cells `1, …, k` are all `0`. -/
def gk : Equiv.Perm (Fin (k + 1) → ZMod q) where
  toFun x := if (∀ i : Fin (k + 1), i ≠ 0 → x i = 0) then Function.update x 0 (x 0 + 1) else x
  invFun x := if (∀ i : Fin (k + 1), i ≠ 0 → x i = 0) then Function.update x 0 (x 0 - 1) else x
  left_inv x := by
    by_cases h : ∀ i : Fin (k + 1), i ≠ 0 → x i = 0
    · have h' : ∀ i : Fin (k + 1), i ≠ 0 → Function.update x 0 (x 0 + 1) i = 0 :=
        fun i hi => by rw [Function.update_of_ne hi]; exact h i hi
      simp only [if_pos h, if_pos h']
      ext i
      by_cases hi : i = 0
      · subst hi; simp
      · simp [Function.update_of_ne hi]
    · simp only [if_neg h]
  right_inv x := by
    by_cases h : ∀ i : Fin (k + 1), i ≠ 0 → x i = 0
    · have h' : ∀ i : Fin (k + 1), i ≠ 0 → Function.update x 0 (x 0 - 1) i = 0 :=
        fun i hi => by rw [Function.update_of_ne hi]; exact h i hi
      simp only [if_pos h, if_pos h']
      ext i
      by_cases hi : i = 0
      · subst hi; simp
      · simp [Function.update_of_ne hi]
    · simp only [if_neg h]

/-- `g_k` moves at most `q` of the `q ^ (k+1)` configurations: `π(Mov g_k) ≤ q ^ (-k)`. -/
theorem gk_mov_card :
    #(univ.filter fun x : Fin (k + 1) → ZMod q => gk q k x ≠ x) ≤ q := by
  have hsub : ∀ x ∈ univ.filter (fun x : Fin (k + 1) → ZMod q => gk q k x ≠ x),
      ∀ i : Fin (k + 1), i ≠ 0 → x i = 0 := by
    intro x hx
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx
    by_contra h
    exact hx (by simp [gk, if_neg h])
  calc #(univ.filter fun x : Fin (k + 1) → ZMod q => gk q k x ≠ x)
      ≤ #(univ : Finset (ZMod q)) := by
        refine Finset.card_le_card_of_injOn (fun x => x 0) (fun _ _ => Finset.mem_univ _) ?_
        intro x hx y hy hxy
        ext i
        by_cases hi : i = 0
        · subst hi; exact hxy
        · rw [hsub x hx i hi, hsub y hy i hi]
    _ = q := by simp [ZMod.card]

/-- **B4 (X1), finite form, bound.** For any law with masses at most `Q / q ^ (k+1)` (B0), the
change of any test probability under `g_k` is at most `Q / q ^ k`. -/
theorem gk_distance_le (Q : ℝ) (hQ : 0 ≤ Q) (μ : (Fin (k + 1) → ZMod q) → ℝ)
    (h0 : ∀ x, 0 ≤ μ x) (hC : ∀ x, μ x ≤ Q / (q : ℝ) ^ (k + 1))
    (T : Finset (Fin (k + 1) → ZMod q)) :
    |∑ x, μ x * ((if gk q k x ∈ T then 1 else 0) - (if x ∈ T then 1 else 0))| ≤
      Q / (q : ℝ) ^ k := by
  have hq : (0 : ℝ) < q := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne q)
  refine (rare_action_bound μ _ h0 hC (gk q k) T).trans ?_
  have hc : (#(univ.filter fun x : Fin (k + 1) → ZMod q => gk q k x ≠ x) : ℝ) ≤ q := by
    exact_mod_cast gk_mov_card q k
  calc Q / (q : ℝ) ^ (k + 1) * #(univ.filter fun x : Fin (k + 1) → ZMod q => gk q k x ≠ x)
      ≤ Q / (q : ℝ) ^ (k + 1) * q :=
        mul_le_mul_of_nonneg_left hc (div_nonneg hQ (pow_nonneg hq.le _))
    _ = Q / (q : ℝ) ^ k := by
        rw [pow_succ]; field_simp

/-- **B4 (X1), finite form, distinctness.** Prepared on `x 0 = 0` (one record cell, selection
probability `1/q`), the test `x 0 = 0` has probability `1` before `g_k` and strictly less
after it. -/
theorem gk_distinct [Fact (1 < q)] :
    #((univ.filter fun x : Fin (k + 1) → ZMod q => x 0 = 0).filter fun x => gk q k x 0 = 0) <
      #(univ.filter fun x : Fin (k + 1) → ZMod q => x 0 = 0) := by
  apply Finset.card_lt_card
  refine ⟨Finset.filter_subset _ _, fun h => ?_⟩
  have h0 : (0 : Fin (k + 1) → ZMod q) ∈ univ.filter fun x : Fin (k + 1) → ZMod q => x 0 = 0 := by
    simp
  have := h h0
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at this
  have h1 : (1 : ZMod q) ≠ 0 := one_ne_zero
  simp [gk, h1] at this

end RareFlip

/-! ## B5a: the counting step of the affine obstruction -/

section Translation

/-- Translation lemma. If translating by multiples of `u` preserves `F` and shifts the value of
`D` by `t * c` with `c ≠ 0`, then at most a `1 / #K` fraction of `F` has `D = 0`. -/
theorem translation_count {K V : Type*} [Field K] [Fintype K] [DecidableEq K] [AddCommGroup V]
    [Module K V] [DecidableEq V] (F : Finset V) (u : V)
    (hF : ∀ x ∈ F, ∀ t : K, x + t • u ∈ F) (D : V → K) (c : K) (hc : c ≠ 0)
    (hD : ∀ x (t : K), D (x + t • u) = D x + t * c) :
    Fintype.card K * #(F.filter fun x => D x = 0) ≤ #F := by
  set S := F.filter fun x => D x = 0
  have hdisj : ((univ : Finset K) : Set K).PairwiseDisjoint fun t => S.image (· + t • u) := by
    intro t₁ _ t₂ _ hne
    refine Finset.disjoint_left.2 fun y hy₁ hy₂ => hne ?_
    obtain ⟨x₁, hx₁, rfl⟩ := Finset.mem_image.1 hy₁
    obtain ⟨x₂, hx₂, he⟩ := Finset.mem_image.1 hy₂
    have e1 := hD x₁ t₁
    have e2 := hD x₂ t₂
    rw [← he] at e1
    simp only [S, Finset.mem_filter] at hx₁ hx₂
    rw [hx₁.2] at e1
    rw [hx₂.2, e1] at e2
    simpa [hc] using e2
  have hsub : (univ : Finset K).biUnion (fun t => S.image (· + t • u)) ⊆ F := by
    intro y hy
    obtain ⟨t, _, hy⟩ := Finset.mem_biUnion.1 hy
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hy
    exact hF x (Finset.mem_filter.1 hx).1 t
  have hcard := Finset.card_le_card hsub
  rw [Finset.card_biUnion hdisj] at hcard
  simp only [Finset.card_image_of_injective _ (add_left_injective _), Finset.sum_const,
    Finset.card_univ, smul_eq_mul] at hcard
  exact hcard

/-- **B5a, counting step.** On `F_p^ι` with the uniform law, condition on the record cell
`x j = a`. If the change `D` of cell `j` under a realized map is affine with a nonzero
coefficient at a cell `s ≠ j`, the realized map keeps cell `j` at `a` on at most a `1/p`
fraction of the conditioned configurations. -/
theorem affine_cond_count {p : ℕ} [Fact p.Prime] {ι : Type*} [Fintype ι] [DecidableEq ι]
    (cf : ι → ZMod p) (c0 : ZMod p) (j s : ι) (hsj : s ≠ j) (hs : cf s ≠ 0) (a : ZMod p) :
    p * #((univ.filter fun x : ι → ZMod p => x j = a).filter
        fun x => ∑ i, cf i * x i + c0 = 0) ≤
      #(univ.filter fun x : ι → ZMod p => x j = a) := by
  have h := translation_count (K := ZMod p) (univ.filter fun x : ι → ZMod p => x j = a)
    (Pi.single s 1) ?_ (fun x => ∑ i, cf i * x i + c0) (cf s) hs ?_
  · simpa [ZMod.card] using h
  · intro x hx t
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx ⊢
    simp [Pi.single_apply, hsj.symm, hx]
  · intro x t
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, mul_add, Finset.sum_add_distrib]
    simp [Pi.single_apply, Finset.sum_ite_eq', mul_comm]
    ring

/-- **B5a, the remaining case.** If the change of cell `j` depends on cell `j` alone,
`D = c * x j + c0`, and is not identically zero, some record value `a` makes it nonzero on the
whole conditioned set. -/
theorem affine_single_cell {p : ℕ} [Fact p.Prime] (c c0 : ZMod p) (h : c ≠ 0 ∨ c0 ≠ 0) :
    ∃ a : ZMod p, c * a + c0 ≠ 0 := by
  by_cases hc : c = 0
  · exact ⟨0, by simpa [hc] using h.resolve_left (by simpa using hc)⟩
  · refine ⟨(1 - c0) / c, ?_⟩
    rw [mul_div_cancel₀ _ hc]
    simp

end Translation

/-! ## B5b(i): finitely many realized maps per φ-count -/

section Words

variable {M : Type*} [Monoid M] (φ : M) (G : Set M)

/-- Realized words with exactly `k` native steps: `h_k φ h_(k-1) ⋯ φ h_0`, `h_i ∈ G`. -/
def wordsAt : ℕ → Set M
  | 0 => G
  | k + 1 => (fun p : M × M => p.1 * φ * p.2) '' (G ×ˢ wordsAt k)

/-- **B5b(i).** With a finite intervention set, each φ-count carries finitely many realized
maps; so a sequence of realized maps witnessing X1 has unbounded φ-count. -/
theorem wordsAt_finite (hG : G.Finite) : ∀ k, (wordsAt φ G k).Finite
  | 0 => hG
  | k + 1 => ((hG.prod (wordsAt_finite hG k)).image _)

theorem wordsUpTo_finite (hG : G.Finite) (K : ℕ) :
    (⋃ k ∈ Finset.range (K + 1), wordsAt φ G k).Finite :=
  Set.Finite.biUnion (Finset.finite_toSet _) fun k _ => wordsAt_finite φ G hG k

end Words

end OIBridge.CtrlCoh3

#print axioms OIBridge.CtrlCoh3.budget_mass_le
#print axioms OIBridge.CtrlCoh3.budget_no_point_mass
#print axioms OIBridge.CtrlCoh3.law_sum_one
#print axioms OIBridge.CtrlCoh3.law_push
#print axioms OIBridge.CtrlCoh3.law_cond
#print axioms OIBridge.CtrlCoh3.law_mix
#print axioms OIBridge.CtrlCoh3.budget_mix
#print axioms OIBridge.CtrlCoh3.rare_action_bound
#print axioms OIBridge.CtrlCoh3.dpt_isolated
#print axioms OIBridge.CtrlCoh3.gk_mov_card
#print axioms OIBridge.CtrlCoh3.gk_distance_le
#print axioms OIBridge.CtrlCoh3.gk_distinct
#print axioms OIBridge.CtrlCoh3.translation_count
#print axioms OIBridge.CtrlCoh3.affine_cond_count
#print axioms OIBridge.CtrlCoh3.affine_single_cell
#print axioms OIBridge.CtrlCoh3.wordsAt_finite
#print axioms OIBridge.CtrlCoh3.wordsUpTo_finite
