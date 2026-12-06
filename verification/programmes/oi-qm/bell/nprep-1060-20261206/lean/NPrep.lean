import Mathlib

/-!
# NPREP-1060: kernel statements

Kernel part of the unit plan `PLAN.md` in the parent directory (section 7). Mathlib only; the
lemmas reused from research branches are restated and re-proved here (plan section 3).

* `chsh_pointwise`: restated from `OIBridge.Compose868.chsh_pointwise` (on `main`).
* `leap`, `leapHom`, `leap_iterate_add`: the second-order update of ledger item (xiii) with an
  additive `F`, restated from `OIBridge.SecondOrderCircuit.leap` (on `main`); every region state it
  produces is an additive function of the initial state (the herald classification).
* `coset_const_iff`, `region_prep_coset`: restated from the Q-CON branch (`QCon`), re-proved.
* `fibre_coset`, `fibre_card`: conditioning a coset law on the value of an additive record gives a
  coset law, and all nonempty fibres have the size of `K ⊓ ker ρ` (N-PREP laws; a herald that is
  any function of the record selects their equal-weight mixture).
* `ns_iff`: complete-record no-signalling of a coset law is the algebraic condition used below.
* `weighted_local_model`, `weighted_chsh_le_two`: kick settings, a weight invariant under the
  no-signalling witnesses; specialised to `coset_chsh_le_two` (single coset law) and
  `herald_chsh_le_two` (herald-selected law whose components, the complete-record refinements,
  do not signal).
* `c3_*`: the countercontrol C3 (non-affine `ZMod 4` coupling, no-signalling marginals, CHSH 3).

No premise of the framework is added or changed.
-/

namespace NPrep1060

open Finset

set_option autoImplicit false

/-! ## CHSH, pointwise -/

theorem chsh_pointwise {a₀ a₁ b₀ b₁ : ℝ} (ha₀ : |a₀| ≤ 1) (ha₁ : |a₁| ≤ 1) (hb₀ : |b₀| ≤ 1)
    (hb₁ : |b₁| ≤ 1) : |a₀ * b₀ + a₀ * b₁ + a₁ * b₀ - a₁ * b₁| ≤ 2 := by
  have h : a₀ * b₀ + a₀ * b₁ + a₁ * b₀ - a₁ * b₁ = a₀ * (b₀ + b₁) + a₁ * (b₀ - b₁) := by ring
  rw [h]
  calc |a₀ * (b₀ + b₁) + a₁ * (b₀ - b₁)|
      ≤ |a₀ * (b₀ + b₁)| + |a₁ * (b₀ - b₁)| := abs_add_le _ _
    _ = |a₀| * |b₀ + b₁| + |a₁| * |b₀ - b₁| := by rw [abs_mul, abs_mul]
    _ ≤ 1 * |b₀ + b₁| + 1 * |b₀ - b₁| :=
        add_le_add (mul_le_mul_of_nonneg_right ha₀ (abs_nonneg _))
          (mul_le_mul_of_nonneg_right ha₁ (abs_nonneg _))
    _ ≤ 2 := by
        rw [one_mul, one_mul]
        rw [abs_le] at hb₀ hb₁
        rcases abs_cases (b₀ + b₁) with ⟨h1, _⟩ | ⟨h1, _⟩ <;>
          rcases abs_cases (b₀ - b₁) with ⟨h2, _⟩ | ⟨h2, _⟩ <;>
          rw [h1, h2] <;> linarith [hb₀.1, hb₀.2, hb₁.1, hb₁.2]

/-! ## The additive update: every native record is additive in the initial state -/

section Update

variable {ι Q : Type} [AddCommGroup Q]

/-- The current-slice component (as `OIBridge.SecondOrderCircuit.curOf`). -/
def curOf (x : ι → Q × Q) : ι → Q := fun i => (x i).2

/-- The one-step map of ledger item (xiii) (as `OIBridge.SecondOrderCircuit.leap`). -/
def leap (F : (ι → Q) → (ι → Q)) (x : ι → Q × Q) : ι → Q × Q :=
  fun i => ((x i).2, F (curOf x) i - (x i).1)

/-- With additive `F` (assumption A5), the update is an additive map. -/
def leapHom (F : (ι → Q) →+ (ι → Q)) : (ι → Q × Q) →+ (ι → Q × Q) where
  toFun := leap ⇑F
  map_zero' := by
    funext i
    refine Prod.ext rfl ?_
    show F (curOf 0) i - (0 : Q × Q).1 = 0
    rw [show curOf (0 : ι → Q × Q) = 0 from rfl, map_zero]
    simp
  map_add' x y := by
    have hc : curOf (x + y) = curOf x + curOf y := rfl
    funext i
    refine Prod.ext rfl ?_
    show F (curOf (x + y)) i - (x i + y i).1 = (F (curOf x) i - (x i).1) + (F (curOf y) i - (y i).1)
    rw [hc, map_add, Pi.add_apply, Prod.fst_add]
    abel

/-- Herald classification, additive class: the complete state of every region after `t` steps is
an additive function of the initial state, so on a coset `x₀ + K` of initial configurations every
record realised by the update is affine. -/
theorem leap_iterate_add (F : (ι → Q) →+ (ι → Q)) (t : ℕ) (x y : ι → Q × Q) :
    (leap ⇑F)^[t] (x + y) = (leap ⇑F)^[t] x + (leap ⇑F)^[t] y := by
  induction t generalizing x y with
  | zero => rfl
  | succ t ih =>
    rw [Function.iterate_succ_apply, Function.iterate_succ_apply, Function.iterate_succ_apply]
    rw [show leap ⇑F (x + y) = leap ⇑F x + leap ⇑F y from (leapHom F).map_add x y, ih]

theorem leap_iterate_zero (F : (ι → Q) →+ (ι → Q)) (t : ℕ) :
    (leap ⇑F)^[t] (0 : ι → Q × Q) = 0 := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [Function.iterate_succ_apply, show leap ⇑F 0 = 0 from (leapHom F).map_zero, ih]

/-- The `t`-step update as an additive map. -/
def leapIter (F : (ι → Q) →+ (ι → Q)) (t : ℕ) : (ι → Q × Q) →+ (ι → Q × Q) where
  toFun := (leap ⇑F)^[t]
  map_zero' := leap_iterate_zero F t
  map_add' := leap_iterate_add F t

/-- The complete state of region `R` after `t` steps, as an additive record. -/
def regionRec (F : (ι → Q) →+ (ι → Q)) (R : Set ι) (t : ℕ) : (ι → Q × Q) →+ (R → Q × Q) :=
  (AddMonoidHom.pi fun i : R => Pi.evalAddMonoidHom (fun _ : ι => Q × Q) i.1).comp (leapIter F t)

theorem regionRec_apply (F : (ι → Q) →+ (ι → Q)) (R : Set ι) (t : ℕ) (x : ι → Q × Q) :
    regionRec F R t x = fun i : R => (leap ⇑F)^[t] x i := rfl

end Update

/-! ## N-PREP laws are coset laws -/

section Coset

variable {X Y : Type*} [AddCommGroup X] [AddCommGroup Y]

/-- Restated from `QCon.coset_const_iff`: under the law on `x₀ + K` an additive readout is
constant iff it vanishes on `K`. -/
theorem coset_const_iff (g : X →+ Y) (K : AddSubgroup X) (x₀ : X) :
    (∃ y, ∀ k ∈ K, g (x₀ + k) = y) ↔ ∀ k ∈ K, g k = 0 := by
  constructor
  · rintro ⟨y, hy⟩ k hk
    have h1 := hy k hk
    have h0 := hy 0 K.zero_mem
    rw [add_zero] at h0
    rw [map_add, ← h0] at h1
    exact add_left_cancel (h1.trans (add_zero _).symm)
  · intro h
    exact ⟨g x₀, fun k hk => by rw [map_add, h k hk, add_zero]⟩

/-- Restated from `QCon.region_prep_coset`, for the update above: under the law on `x₀ + K`,
region `R`'s complete state at `t` takes one value iff every `k ∈ K` evolves to zero on `R`. -/
theorem region_prep_coset {ι Q : Type} [AddCommGroup Q] (F : (ι → Q) →+ (ι → Q)) (R : Set ι)
    (t : ℕ) (K : AddSubgroup (ι → Q × Q)) (x₀ : ι → Q × Q) :
    (∃ y : R → Q × Q, ∀ k ∈ K, (fun i : R => (leap ⇑F)^[t] (x₀ + k) i) = y) ↔
      ∀ k ∈ K, ∀ i ∈ R, (leap ⇑F)^[t] k i = 0 := by
  have := coset_const_iff (regionRec F R t) K x₀
  simp only [regionRec_apply] at this
  rw [this]
  refine forall₂_congr fun k _ => ?_
  constructor
  · intro h i hi
    exact congrFun h ⟨i, hi⟩
  · intro h
    funext i
    exact h i.1 i.2

/-- N-PREP, step 1: conditioning the law on the coset `c + K` on the value `ρ x₁` of an additive
record `ρ` leaves the coset `x₁ + (K ⊓ ker ρ)`. -/
theorem fibre_coset (ρ : X →+ Y) (K : AddSubgroup X) (c x₁ x : X) (h₁ : x₁ - c ∈ K) :
    (x - c ∈ K ∧ ρ x = ρ x₁) ↔ x - x₁ ∈ K ⊓ ρ.ker := by
  rw [AddSubgroup.mem_inf, AddMonoidHom.mem_ker, map_sub, sub_eq_zero]
  constructor
  · rintro ⟨hx, hρ⟩
    refine ⟨?_, hρ⟩
    have := K.sub_mem hx h₁
    rwa [sub_sub_sub_cancel_right] at this
  · rintro ⟨hx, hρ⟩
    refine ⟨?_, hρ⟩
    have := K.add_mem hx h₁
    rwa [sub_add_sub_cancel] at this

end Coset

noncomputable section

open scoped Classical

section Finite

variable {X Y : Type*} [AddCommGroup X] [Fintype X] [AddCommGroup Y]

/-- Equal weights: every nonempty fibre of an additive record on a coset has the size of
`K ⊓ ker ρ`, so a herald that is any function of the record selects the equal-weight mixture of
the complete record's N-PREP laws. -/
theorem fibre_card (ρ : X →+ Y) (K : AddSubgroup X) (c : X) (k₁ : K) :
    (univ.filter fun k : K => ρ (c + k) = ρ (c + k₁)).card = Fintype.card (K ⊓ ρ.ker : AddSubgroup X) := by
  symm
  rw [← Finset.card_univ]
  refine Finset.card_bij (fun m _ => (⟨(k₁ : X) + m, K.add_mem k₁.2 (AddSubgroup.mem_inf.1 m.2).1⟩ : K))
    ?_ ?_ ?_
  · intro m _
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    have hm := (AddSubgroup.mem_inf.1 m.2).2
    rw [AddMonoidHom.mem_ker] at hm
    rw [← add_assoc, map_add, hm, add_zero]
  · intro m _ m' _ h
    have := congrArg Subtype.val h
    exact Subtype.ext (add_left_cancel this)
  · intro k hk
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk
    refine ⟨⟨(k : X) - k₁, AddSubgroup.mem_inf.2 ⟨K.sub_mem k.2 k₁.2, ?_⟩⟩, Finset.mem_univ _, ?_⟩
    · rw [AddMonoidHom.mem_ker, map_sub]
      rw [map_add, map_add] at hk
      rw [add_left_cancel hk, sub_self]
    · exact Subtype.ext (by simp)

/-- Wing `A`'s complete-record count under the law on `u + K'`: the number of `k ∈ K'` with
`YA (u + k) = y`. Divided by `|K'|` it is the marginal law. -/
def margCount (K' : AddSubgroup X) (YA : X →+ Y) (u : X) (y : Y) : ℕ :=
  (univ.filter fun k : K' => YA (u + k) = y).card

/-- Complete-record no-signalling of a coset law is exactly the algebraic witness condition:
the marginals at base points `u` and `v` agree iff `YA (u - v) ∈ YA K'`. -/
theorem ns_iff (K' : AddSubgroup X) (YA : X →+ Y) (u v : X) :
    (∀ y, margCount K' YA u y = margCount K' YA v y) ↔ ∃ m ∈ K', YA m = YA (u - v) := by
  constructor
  · intro h
    have h1 : 0 < margCount K' YA v (YA u) := by
      rw [← h]
      exact Finset.card_pos.2 ⟨0, by simp⟩
    obtain ⟨k, hk⟩ := Finset.card_pos.1 h1
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk
    refine ⟨k, k.2, ?_⟩
    rw [map_add] at hk
    rw [map_sub, ← hk, add_sub_cancel_left]
  · rintro ⟨m, hm, hY⟩ y
    unfold margCount
    rw [Finset.card_filter, Finset.card_filter]
    refine Fintype.sum_equiv (Equiv.addRight (⟨m, hm⟩ : K')) _ _ ?_
    intro k
    have : YA (u + k) = YA (v + ((k + ⟨m, hm⟩ : K') : X)) := by
      rw [AddSubgroup.coe_add, map_add, map_add, map_add, hY, map_sub]
      abel
    simp only [Equiv.coe_addRight]
    exact if_congr (by rw [this]) rfl rfl

variable {YA' YB' : Type*} [AddCommGroup YA'] [AddCommGroup YB']

/-- The weighted correlator under kick settings: pre-setting states `c + k`, `k ∈ K`, weight
`w (c + k)` read from the pre-setting state, kicks `κ a` and `λ b` added before the readouts. -/
def corrW (K : AddSubgroup X) (w : X → ℝ) (YA : X →+ YA') (YB : X →+ YB') (qA : YA' → ℝ)
    (qB : YB' → ℝ) (c κ μ : X) : ℝ :=
  ∑ k : K, w (c + k) * (qA (YA (c + κ + μ + k)) * qB (YB (c + κ + μ + k)))

/-- Local model. If the weight is invariant under `K' ≤ K` and the remote kicks' effects on each
wing's complete readout lie in the image of `K'` (complete-record no-signalling of the `K'`-coset
components, `ns_iff`), the correlator is that of local responses `A a k`, `B b k` that take values
of `qA`, `qB`. -/
theorem weighted_local_model (K K' : AddSubgroup X) (hK' : K' ≤ K) (w : X → ℝ)
    (hw : ∀ x, ∀ m ∈ K', w (x + m) = w x) (YA : X →+ YA') (YB : X →+ YB') (qA : YA' → ℝ)
    (qB : YB' → ℝ) (c : X) (κ μ : Fin 2 → X)
    (hA : ∀ b, ∃ m ∈ K', YA m = YA (μ b - μ 0))
    (hB : ∀ a, ∃ n ∈ K', YB n = YB (κ a - κ 0)) :
    ∃ (A : Fin 2 → K → ℝ) (B : Fin 2 → K → ℝ),
      (∀ a k, ∃ y, A a k = qA y) ∧ (∀ b k, ∃ y, B b k = qB y) ∧
      ∀ a b, corrW K w YA YB qA qB c (κ a) (μ b) = ∑ k : K, w (c + k) * (A a k * B b k) := by
  choose m hmK hmY using hA
  choose n hnK hnY using hB
  refine ⟨fun a k => qA (YA (c + κ 0 + μ 0 + k + (κ a - κ 0) - n a)),
    fun b k => qB (YB (c + κ 0 + μ 0 + k + (μ b - μ 0) - m b)),
    fun a k => ⟨_, rfl⟩, fun b k => ⟨_, rfl⟩, ?_⟩
  intro a b
  unfold corrW
  have hs : n a + m b ∈ K := hK' (K'.add_mem (hnK a) (hmK b))
  refine Fintype.sum_equiv (Equiv.addRight (⟨n a + m b, hs⟩ : K)) _ _ ?_
  intro k
  simp only [Equiv.coe_addRight, AddSubgroup.coe_add]
  have hw' : w (c + ((k : X) + (n a + m b))) = w (c + k) := by
    rw [← add_assoc]
    exact hw _ _ (K'.add_mem (hnK a) (hmK b))
  have eA : c + κ 0 + μ 0 + ((k : X) + (n a + m b)) + (κ a - κ 0) - n a =
      (c + κ a + μ b + k) + (m b - (μ b - μ 0)) := by abel
  have eB : c + κ 0 + μ 0 + ((k : X) + (n a + m b)) + (μ b - μ 0) - m b =
      (c + κ a + μ b + k) + (n a - (κ a - κ 0)) := by abel
  have zA : YA (m b - (μ b - μ 0)) = 0 := by rw [map_sub, hmY, sub_self]
  have zB : YB (n a - (κ a - κ 0)) = 0 := by rw [map_sub, hnY, sub_self]
  rw [hw', eA, eB, map_add YA (c + κ a + μ b + k) (m b - (μ b - μ 0)), zA, add_zero,
    map_add YB (c + κ a + μ b + k) (n a - (κ a - κ 0)), zB, add_zero]

/-- The CHSH bound for the weighted correlator: `|S| ≤ 2` times the total weight. -/
theorem weighted_chsh_le_two (K K' : AddSubgroup X) (hK' : K' ≤ K) (w : X → ℝ)
    (hw0 : ∀ x, 0 ≤ w x) (hw : ∀ x, ∀ m ∈ K', w (x + m) = w x) (YA : X →+ YA')
    (YB : X →+ YB') (qA : YA' → ℝ) (qB : YB' → ℝ) (hqA : ∀ y, |qA y| ≤ 1)
    (hqB : ∀ y, |qB y| ≤ 1) (c : X) (κ μ : Fin 2 → X)
    (hA : ∀ b, ∃ m ∈ K', YA m = YA (μ b - μ 0))
    (hB : ∀ a, ∃ n ∈ K', YB n = YB (κ a - κ 0)) :
    |corrW K w YA YB qA qB c (κ 0) (μ 0) + corrW K w YA YB qA qB c (κ 0) (μ 1) +
        corrW K w YA YB qA qB c (κ 1) (μ 0) - corrW K w YA YB qA qB c (κ 1) (μ 1)| ≤
      2 * ∑ k : K, w (c + k) := by
  obtain ⟨A, B, hAv, hBv, hE⟩ :=
    weighted_local_model K K' hK' w hw YA YB qA qB c κ μ hA hB
  have hAb : ∀ a k, |A a k| ≤ 1 := fun a k => by obtain ⟨y, hy⟩ := hAv a k; rw [hy]; exact hqA y
  have hBb : ∀ b k, |B b k| ≤ 1 := fun b k => by obtain ⟨y, hy⟩ := hBv b k; rw [hy]; exact hqB y
  rw [hE, hE, hE, hE, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib,
    Finset.mul_sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun k _ => ?_)
  have h := chsh_pointwise (hAb 0 k) (hAb 1 k) (hBb 0 k) (hBb 1 k)
  have e : w (c + k) * (A 0 k * B 0 k) + w (c + k) * (A 0 k * B 1 k) +
      w (c + k) * (A 1 k * B 0 k) - w (c + k) * (A 1 k * B 1 k) =
      w (c + k) * (A 0 k * B 0 k + A 0 k * B 1 k + A 1 k * B 0 k - A 1 k * B 1 k) := by ring
  rw [e, abs_mul, abs_of_nonneg (hw0 _), mul_comm 2]
  exact mul_le_mul_of_nonneg_left h (hw0 _)

/-- Single coset law (`w = 1`, `K' = K`): with kick settings, a coset law whose complete records
do not signal has `|S| ≤ 2` (times `|K|`). -/
theorem coset_chsh_le_two (K : AddSubgroup X) (YA : X →+ YA') (YB : X →+ YB') (qA : YA' → ℝ)
    (qB : YB' → ℝ) (hqA : ∀ y, |qA y| ≤ 1) (hqB : ∀ y, |qB y| ≤ 1) (c : X) (κ μ : Fin 2 → X)
    (hA : ∀ b, ∃ m ∈ K, YA m = YA (μ b - μ 0))
    (hB : ∀ a, ∃ n ∈ K, YB n = YB (κ a - κ 0)) :
    |corrW K (fun _ => 1) YA YB qA qB c (κ 0) (μ 0) +
        corrW K (fun _ => 1) YA YB qA qB c (κ 0) (μ 1) +
        corrW K (fun _ => 1) YA YB qA qB c (κ 1) (μ 0) -
        corrW K (fun _ => 1) YA YB qA qB c (κ 1) (μ 1)| ≤ 2 * Fintype.card K := by
  have := weighted_chsh_le_two K K le_rfl (fun _ => 1) (fun _ => zero_le_one) (fun _ _ _ => rfl)
    YA YB qA qB hqA hqB c κ μ hA hB
  simpa using this

/-- Herald-selected law. The pre-setting law is uniform on `c + K`; a herald `f` reads the
complete record `ρ` of the pre-setting state (any function of it, affine or not). If the
complete-record refinements (the cosets of `K ⊓ ker ρ`, `fibre_coset`) do not signal in either
wing's complete readout (`ns_iff`), the herald-selected law has `|S| ≤ 2` times its weight. -/
theorem herald_chsh_le_two {R : Type*} [AddCommGroup R] (K : AddSubgroup X) (ρ : X →+ R) (f : R → Bool)
    (YA : X →+ YA') (YB : X →+ YB') (qA : YA' → ℝ) (qB : YB' → ℝ) (hqA : ∀ y, |qA y| ≤ 1)
    (hqB : ∀ y, |qB y| ≤ 1) (c : X) (κ μ : Fin 2 → X)
    (hA : ∀ b, ∃ m ∈ K ⊓ ρ.ker, YA m = YA (μ b - μ 0))
    (hB : ∀ a, ∃ n ∈ K ⊓ ρ.ker, YB n = YB (κ a - κ 0)) :
    let w : X → ℝ := fun x => if f (ρ x) then 1 else 0
    |corrW K w YA YB qA qB c (κ 0) (μ 0) + corrW K w YA YB qA qB c (κ 0) (μ 1) +
        corrW K w YA YB qA qB c (κ 1) (μ 0) - corrW K w YA YB qA qB c (κ 1) (μ 1)| ≤
      2 * ∑ k : K, w (c + k) := by
  intro w
  refine weighted_chsh_le_two K (K ⊓ ρ.ker) inf_le_left w (fun x => ?_) (fun x m hm => ?_)
    YA YB qA qB hqA hqB c κ μ hA hB
  · simp only [w]; split_ifs <;> norm_num
  · have hm' := (AddSubgroup.mem_inf.1 hm).2
    rw [AddMonoidHom.mem_ker] at hm'
    simp only [w, map_add, hm', add_zero]

end Finite

end

/-! ## Countercontrol C3: a non-affine coupling reaches 3 with no-signalling complete records -/

section C3

/-- The non-affine bijection `0 ↦ 0, 1 ↦ 1, 2 ↦ 3, 3 ↦ 2` of `ZMod 4`. -/
def g3 : ZMod 4 → ZMod 4 :=
  Matrix.vecCons 0 (Matrix.vecCons 1 (Matrix.vecCons 3 (Matrix.vecCons 2 Matrix.vecEmpty)))

/-- The outcome function used on both wings. -/
def f3 : ZMod 4 → ℤ :=
  Matrix.vecCons 1 (Matrix.vecCons (-1) (Matrix.vecCons 1 (Matrix.vecCons 1 Matrix.vecEmpty)))

theorem c3_bijective : Function.Bijective g3 := by decide

theorem c3_nonaffine : ∀ u c : ZMod 4, ∃ x, g3 x ≠ u * x + c := by decide

/-- Kicks `d_a = (a, a)` and `e_b = (b, b)`: under `(a, b)` the readout pair is
`(x + a + b, g3 x + a + b)` with `x` uniform. Both marginals are uniform for every shift (`g3` is
a bijection), so the complete records do not signal; the CHSH sum is `12 = 3 · 4`. -/
def e3 (a b : ZMod 4) : ℤ := ∑ x : ZMod 4, f3 (x + a + b) * f3 (g3 x + a + b)

theorem c3_chsh : e3 0 0 + e3 0 1 + e3 1 0 - e3 1 1 = 12 := by decide

end C3

end NPrep1060

#print axioms NPrep1060.chsh_pointwise
#print axioms NPrep1060.leap_iterate_add
#print axioms NPrep1060.region_prep_coset
#print axioms NPrep1060.fibre_coset
#print axioms NPrep1060.fibre_card
#print axioms NPrep1060.ns_iff
#print axioms NPrep1060.weighted_local_model
#print axioms NPrep1060.weighted_chsh_le_two
#print axioms NPrep1060.coset_chsh_le_two
#print axioms NPrep1060.herald_chsh_le_two
#print axioms NPrep1060.c3_bijective
#print axioms NPrep1060.c3_nonaffine
#print axioms NPrep1060.c3_chsh
