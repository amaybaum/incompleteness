import Mathlib
import OIBridge.SecondOrderCircuit
import OIBridge.SubstratumInterfaceAudit
import OIBridge.FiniteEntropy

/-!
# Q-CON (#1794): kernel statements

Kernel part of the unit plan `PLAN.md` in the parent directory (section 7, step 3): the supporting
lemmas L1 (coset preparation and the linear recording criterion), L2 (pair form, with the slice
witness and the free-target closure at full symmetry) and S1 (product laws), and the two-step
identity behind the period-`P ≥ 4` construction of `RESULT.md` section 4.3.

Read as statements about OI's substratum, the native instances are conditional on posit-ledger
items (viii), (x) and (xiii), as in the observer-foundations record. The constraint law H-CON is a
hypothesis of the paper results that use these lemmas, not adopted here. No premise is changed.
-/

namespace QCon

open Finset
open OIBridge.SecondOrderCircuit (leap curOf)
open OIBridge.SubstratumInterfaceAudit (waveF dir)
open OIBridge.FiniteEntropy (entropy marg)

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-! ## L1: preparation and recording under a constraint law -/

section L1

variable {X Y Z : Type*} [AddCommGroup X] [AddCommGroup Y] [AddCommGroup Z]

/-- L1, general form. Under the law on the coset `x₀ + K`, an additive readout `g` is constant
iff `g` vanishes on `K`. -/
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

/-- The linear recording criterion (plan section 7, step 2). On the coset `x₀ + K`, the additive
quantity `h` is a function of the additive readout `g` iff `h` vanishes on `K ∩ ker g`. -/
theorem coset_factor_iff (g : X →+ Y) (h : X →+ Z) (K : AddSubgroup X) (x₀ : X) :
    (∃ G : Y → Z, ∀ k ∈ K, h (x₀ + k) = G (g (x₀ + k))) ↔
      ∀ k ∈ K, g k = 0 → h k = 0 := by
  classical
  constructor
  · rintro ⟨G, hG⟩ k hk hgk
    have h1 := hG k hk
    have h0 := hG 0 K.zero_mem
    rw [add_zero] at h0
    rw [map_add, map_add, hgk, add_zero, ← h0] at h1
    exact add_left_cancel (h1.trans (add_zero _).symm)
  · intro hK
    refine ⟨fun y => if hy : ∃ k ∈ K, g (x₀ + k) = y then h (x₀ + hy.choose) else 0, ?_⟩
    intro k hk
    have hex : ∃ k' ∈ K, g (x₀ + k') = g (x₀ + k) := ⟨k, hk, rfl⟩
    simp only [dif_pos hex]
    have hk' := hex.choose_spec.1
    have hg' := hex.choose_spec.2
    generalize hex.choose = k' at hk' hg' ⊢
    rw [map_add, map_add] at hg'
    have hz : g (k' - k) = 0 := by
      rw [map_sub, add_left_cancel hg', sub_self]
    have hh := hK _ (K.sub_mem hk' hk) hz
    rw [map_sub, sub_eq_zero] at hh
    rw [map_add, map_add, hh]

end L1

section Native

variable {ι Q : Type} [AddCommGroup Q]

/-- The one-step map of ledger item (xiii) with additive `F`, as an additive map. -/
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

theorem coe_leapHom (F : (ι → Q) →+ (ι → Q)) : ⇑(leapHom F) = leap ⇑F := rfl

/-- The same map as an additive endomorphism, so that its powers are its iterates. -/
def leapEnd (F : (ι → Q) →+ (ι → Q)) : AddMonoid.End (ι → Q × Q) := leapHom F

/-- `R`'s pairs after `t` steps, as an additive readout. -/
def regionAt (F : (ι → Q) →+ (ι → Q)) (R : Finset ι) (t : ℕ) : (ι → Q × Q) →+ (R → Q × Q) :=
  (AddMonoidHom.pi fun i : R => Pi.evalAddMonoidHom (fun _ : ι => Q × Q) i.1).comp
    (leapEnd F ^ t)

theorem regionAt_apply (F : (ι → Q) →+ (ι → Q)) (R : Finset ι) (t : ℕ) (x : ι → Q × Q) :
    regionAt F R t x = fun i : R => (leap ⇑F)^[t] x i := by
  funext i
  have h : ⇑(leapEnd F ^ t) = (leap ⇑F)^[t] := by
    rw [AddMonoid.End.coe_pow]; rfl
  show (leapEnd F ^ t) x i.1 = _
  rw [h]

/-- L1, native form. Under the uniform law on `x₀ + K`, `R` is prepared at `t` (its pairs take one
value) iff every `k ∈ K` evolves to zero on `R`: `M_{t,R}(K) = 0`. -/
theorem region_prep_coset (F : (ι → Q) →+ (ι → Q)) (R : Finset ι) (t : ℕ)
    (K : AddSubgroup (ι → Q × Q)) (x₀ : ι → Q × Q) :
    (∃ y : R → Q × Q, ∀ k ∈ K, (fun i : R => (leap ⇑F)^[t] (x₀ + k) i) = y) ↔
      ∀ k ∈ K, ∀ i ∈ R, (leap ⇑F)^[t] k i = 0 := by
  have := coset_const_iff (regionAt F R t) K x₀
  simp only [regionAt_apply] at this
  rw [this]
  refine forall₂_congr fun k _ => ?_
  constructor
  · intro h i hi
    exact congrFun h ⟨i, hi⟩
  · intro h
    funext i
    exact h i.1 i.2

end Native

/-! ## L2: translation-invariant laws (pair form), and its limits -/

section L2

variable {ι V : Type*} [AddGroup ι]

/-- Translation of a configuration: `(shift a x) i = x (i + a)`. -/
def shift (a : ι) (x : ι → V) : ι → V := fun i => x (i + a)

/-- L2, set form. If a set of configurations is closed under every translation, the update is
injective and commutes with translations, and one site's value at `t` is the same on the whole
set, then the set has at most one element. -/
theorem invariant_prepared_subsingleton (φ : (ι → V) → (ι → V)) (hφ : Function.Injective φ)
    (hcomm : ∀ a, Function.Commute φ (shift a)) (S : Set (ι → V))
    (hS : ∀ a, ∀ x ∈ S, shift a x ∈ S) (t : ℕ) (i : ι) (c : V)
    (hprep : ∀ x ∈ S, φ^[t] x i = c) : S.Subsingleton := by
  have hall : ∀ x ∈ S, ∀ j, φ^[t] x j = c := by
    intro x hx j
    have h1 := hprep _ (hS (-i + j) x hx)
    rw [(hcomm (-i + j)).iterate_left t x] at h1
    simpa [shift, add_neg_cancel_left] using h1
  intro x hx y hy
  exact (hφ.iterate t) (funext fun j => (hall x hx j).trans (hall y hy j).symm)

/-- L2, law form. Under a translation-invariant law, a site whose value at `t` is a point mass
makes the law a point mass: its support has at most one configuration, so no region is free. -/
theorem invariant_law_prepared_point (φ : (ι → V) → (ι → V)) (hφ : Function.Injective φ)
    (hcomm : ∀ a, Function.Commute φ (shift a)) (μ : (ι → V) → ℝ)
    (hμ : ∀ a x, μ (shift a x) = μ x) (t : ℕ) (i : ι) (c : V)
    (hprep : ∀ x, μ x ≠ 0 → φ^[t] x i = c) : {x | μ x ≠ 0}.Subsingleton :=
  invariant_prepared_subsingleton φ hφ hcomm {x | μ x ≠ 0}
    (fun a x hx => by simpa [hμ a x] using hx) t i c hprep

end L2

section L2Native

variable {ι Q : Type} [AddCommGroup ι] [AddCommGroup Q]

/-- The update of item (xiii) commutes with translations when `F` does. -/
theorem leap_commute_shift (F : (ι → Q) → (ι → Q)) (hF : ∀ a c, F (shift a c) = shift a (F c))
    (a : ι) : Function.Commute (leap F) (shift a) := by
  intro x
  funext i
  have hc : curOf (shift a x) = shift a (curOf x) := rfl
  simp only [OIBridge.SecondOrderCircuit.leap_apply, shift, hc, hF]

/-- The selected rule's `F` commutes with translations. -/
theorem waveF_shift (d L q : ℕ) (α : ZMod q) (a : Fin d → ZMod L)
    (c : (Fin d → ZMod L) → ZMod q) :
    waveF d L q α (shift a c) = shift a (waveF d L q α c) := by
  funext i
  simp only [waveF, shift, add_right_comm]

/-- L2 for the selected rule: under a translation-invariant law, a site whose pair is a point mass
at any time makes the initial law a single configuration. -/
theorem wave_invariant_law_point (d L q : ℕ) (μ : ((Fin d → ZMod L) → ZMod q × ZMod q) → ℝ)
    (hμ : ∀ a x, μ (shift a x) = μ x) (t : ℕ) (i : Fin d → ZMod L) (c : ZMod q × ZMod q)
    (hprep : ∀ x, μ x ≠ 0 → (leap (waveF d L q 1))^[t] x i = c) :
    {x | μ x ≠ 0}.Subsingleton :=
  invariant_law_prepared_point _ (OIBridge.SecondOrderCircuit.leapEquiv (waveF d L q 1)).injective
    (leap_commute_shift _ (waveF_shift d L q 1)) μ hμ t i c hprep

/-- L2 fails for slices. Under any law supported on `{previous = F(current)}`, which is
translation-invariant when `F` is, every current value is `0` after one step, while the previous
slot after one step is the initial current value. -/
theorem slice_witness (F : (ι → Q) → (ι → Q)) (x : ι → Q × Q)
    (hx : ∀ i, (x i).1 = F (curOf x) i) (i : ι) :
    (leap F x i).2 = 0 ∧ (leap F x i).1 = (x i).2 := by
  simp [OIBridge.SecondOrderCircuit.leap_apply, hx i]

theorem slice_witness_invariant (F : (ι → Q) → (ι → Q))
    (hF : ∀ a c, F (shift a c) = shift a (F c)) (a : ι) (x : ι → Q × Q)
    (hx : ∀ i, (x i).1 = F (curOf x) i) : ∀ i, (shift a x i).1 = F (curOf (shift a x)) i := by
  intro i
  have hc : curOf (shift a x) = shift a (curOf x) := rfl
  rw [hc, hF]
  exact hx (i + a)

/-- With a free target, full translation symmetry leaves no constraint: a translation-invariant
subgroup that contains every configuration supported on one site contains every configuration. -/
theorem invariant_free_site_top [Fintype ι] [DecidableEq ι] (K : AddSubgroup (ι → Q × Q))
    (hK : ∀ a, ∀ x ∈ K, shift a x ∈ K) (j : ι) (hj : ∀ v, Pi.single j v ∈ K) : K = ⊤ := by
  refine eq_top_iff.2 fun x _ => ?_
  have hsingle : ∀ j' v, Pi.single j' v ∈ K := by
    intro j' v
    have := hK (j - j') _ (hj v)
    convert this using 1
    funext i
    simp only [shift, Pi.single_apply]
    congr 1
    exact propext ⟨fun h => by rw [h]; abel, fun h => by
      have := congrArg (· - (j - j')) h
      simpa using this⟩
  rw [← Finset.univ_sum_single x]
  exact K.sum_mem fun j' _ => hsingle j' (x j')

/-- Hence, under a 1-periodic coset law with a free target, no site's current value is prepared
at any time: the update is a bijection. -/
theorem invariant_free_site_no_slice [Fintype ι] [DecidableEq ι] [Nontrivial Q]
    (F : (ι → Q) → (ι → Q)) (K : AddSubgroup (ι → Q × Q))
    (hK : ∀ a, ∀ x ∈ K, shift a x ∈ K) (j : ι) (hj : ∀ v, Pi.single j v ∈ K)
    (t : ℕ) (i : ι) (x₀ : ι → Q × Q) :
    ¬ ∃ c, ∀ k ∈ K, ((leap F)^[t] (x₀ + k) i).2 = c := by
  rintro ⟨c, hc⟩
  have htop := invariant_free_site_top K hK j hj
  have hsurj : Function.Surjective ((leap F)^[t]) :=
    (OIBridge.SecondOrderCircuit.leapEquiv F).surjective.iterate t
  obtain ⟨c', hc'⟩ := exists_ne c
  obtain ⟨z, hz⟩ := hsurj (fun _ => (0, c'))
  have := hc (z - x₀) (htop ▸ AddSubgroup.mem_top _)
  rw [add_sub_cancel, hz] at this
  exact hc' this

end L2Native

/-! ## S1: product laws -/

section S1

variable {A B Y : Type*} [Fintype A] [Fintype B] [DecidableEq Y]

/-- S1, mode form. Under a product law `α ⊗ β`, if the readout is injective in the `A`-slots for
every value of the rest, no readout value has probability above a bound `m` on `α`. -/
theorem mode_bound (α : A → ℝ) (β : B → ℝ) (hα : ∀ a, 0 ≤ α a) (hβ : ∀ b, 0 ≤ β b)
    (hβ1 : ∑ b, β b = 1) (m : ℝ) (hm0 : 0 ≤ m) (hm : ∀ a, α a ≤ m) (g : A → B → Y)
    (hg : ∀ b, Function.Injective fun a => g a b) (y : Y) :
    ∑ ab ∈ univ.filter (fun ab : A × B => g ab.1 ab.2 = y), α ab.1 * β ab.2 ≤ m := by
  classical
  rw [Finset.sum_filter, Fintype.sum_prod_type_right]
  calc ∑ b, ∑ a, (if g a b = y then α a * β b else 0) ≤ ∑ b, m * β b := by
        refine Finset.sum_le_sum fun b _ => ?_
        rw [← Finset.sum_filter]
        set s := univ.filter (fun a => g a b = y)
        rcases s.eq_empty_or_nonempty with hs | ⟨a0, ha0⟩
        · rw [hs, Finset.sum_empty]
          exact mul_nonneg hm0 (hβ b)
        · have hsub : s ⊆ {a0} := by
            intro a ha
            rw [Finset.mem_singleton]
            exact hg b ((Finset.mem_filter.1 ha).2.trans (Finset.mem_filter.1 ha0).2.symm)
          calc ∑ a ∈ s, α a * β b ≤ ∑ a ∈ {a0}, α a * β b :=
                Finset.sum_le_sum_of_subset_of_nonneg hsub
                  (fun _ _ _ => mul_nonneg (hα _) (hβ b))
            _ = α a0 * β b := Finset.sum_singleton _ _
            _ ≤ m * β b := mul_le_mul_of_nonneg_right (hm a0) (hβ b)
    _ = m := by rw [← Finset.mul_sum, hβ1, mul_one]

/-- A product of slot laws is bounded by the product of the slot maxima. -/
theorem prod_law_le {J Q : Type*} [Fintype J] (αj : J → Q → ℝ) (hα : ∀ j v, 0 ≤ αj j v)
    (mj : J → ℝ) (hm : ∀ j v, αj j v ≤ mj j) (a : J → Q) :
    ∏ j, αj j (a j) ≤ ∏ j, mj j :=
  Finset.prod_le_prod (fun j _ => hα j (a j)) (fun j _ => hm j (a j))

variable [DecidableEq A] [DecidableEq B]

theorem entropy_prod (α : A → ℝ) (β : B → ℝ) (hα1 : ∑ a, α a = 1) (hβ1 : ∑ b, β b = 1) :
    entropy (fun ab : A × B => α ab.1 * β ab.2) = entropy α + entropy β := by
  simp only [entropy, Fintype.sum_prod_type, Real.negMulLog_mul, Finset.sum_add_distrib,
    ← Finset.mul_sum, ← Finset.sum_mul, hβ1, hα1, one_mul]

theorem marg_snd_prod (α : A → ℝ) (β : B → ℝ) (hα1 : ∑ a, α a = 1) (b : B) :
    marg (fun ab : A × B => α ab.1 * β ab.2) Prod.snd b = β b := by
  simp only [marg, Finset.sum_filter, Fintype.sum_prod_type]
  simp [← Finset.sum_mul, hα1]

/-- S1, departure form. Under a product law `α ⊗ β`, a readout injective in the `A`-slots for
every value of the rest has entropy at least that of `α`; with at most `|A|` readout values its
departure from the uniform law is at most that of `α`. -/
theorem departure_bound (α : A → ℝ) (β : B → ℝ) (hα : ∀ a, 0 ≤ α a) (hβ : ∀ b, 0 ≤ β b)
    (hα1 : ∑ a, α a = 1) (hβ1 : ∑ b, β b = 1) [Fintype Y] (g : A → B → Y)
    (hg : ∀ b, Function.Injective fun a => g a b) :
    entropy α ≤ entropy (marg (fun ab : A × B => α ab.1 * β ab.2) fun ab => g ab.1 ab.2) := by
  set w := fun ab : A × B => α ab.1 * β ab.2
  have hw : ∀ s, 0 ≤ w s := fun s => mul_nonneg (hα _) (hβ _)
  have htot : ∑ s, w s = 1 := by
    simp only [w, Fintype.sum_prod_type, ← Finset.mul_sum, hβ1, mul_one, hα1]
  have hinj : Function.Injective fun ab : A × B => (g ab.1 ab.2, ab.2) := by
    rintro ⟨a, b⟩ ⟨a', b'⟩ h
    simp only [Prod.mk.injEq] at h
    obtain ⟨h1, rfl⟩ := h
    exact Prod.ext (hg b h1) rfl
  have hpair := OIBridge.FiniteEntropy.entropy_pair_le_add w hw htot
    (fun ab => g ab.1 ab.2) Prod.snd
  rw [OIBridge.FiniteEntropy.entropy_marg_of_injective hinj, entropy_prod α β hα1 hβ1] at hpair
  have hsnd : marg w Prod.snd = β := funext (marg_snd_prod α β hα1)
  rw [hsnd] at hpair
  linarith

end S1

/-! ## The two-step identity behind the period-`P ≥ 4` construction (RESULT.md section 4.3) -/

section Ring

theorem ring_leap_apply (L q : ℕ) (y : (Fin 1 → ZMod L) → ZMod q × ZMod q) (m : Fin 1 → ZMod L) :
    leap (waveF 1 L q 1) y m =
      ((y m).2, (y (m + fun _ => 1)).2 + (y (m + fun _ => -1)).2 - (y m).1) := by
  rw [OIBridge.SecondOrderCircuit.leap_apply]
  congr 1
  congr 1
  show waveF 1 L q 1 (curOf y) m = (y (m + fun _ => 1)).2 + (y (m + fun _ => -1)).2
  simp only [waveF, one_mul, Fintype.sum_prod_type, Fin.sum_univ_one, Fintype.sum_bool, dir]
  simp only [if_true, Bool.false_eq_true, if_false]
  congr 2 <;> funext k <;> fin_cases k <;> simp

/-- With the holder's current value `0`, its previous value equal to the current value of its
left neighbour, and its right neighbour's current value and both neighbours' previous values `0`,
the holder's pair is `(0, 0)` after one step and its current value after two steps is the sum of
the initial current values at distance two. -/
theorem holder_two_step (L q : ℕ) (x : (Fin 1 → ZMod L) → ZMod q × ZMod q) (r : Fin 1 → ZMod L)
    (hc : (x r).2 = 0) (hp : (x r).1 = (x (r + fun _ => -1)).2)
    (hc1 : (x (r + fun _ => 1)).2 = 0) (hp1 : (x (r + fun _ => 1)).1 = 0)
    (hpm : (x (r + fun _ => -1)).1 = 0) :
    leap (waveF 1 L q 1) x r = (0, 0) ∧
      ((leap (waveF 1 L q 1))^[2] x r).2 =
        (x (r + fun _ => 2)).2 + (x (r + fun _ => -2)).2 := by
  have e1 : (r + (fun _ => (1 : ZMod L)) + fun _ => -1) = r := by
    funext k; simp
  have e2 : (r + (fun _ => (-1 : ZMod L)) + fun _ => 1) = r := by
    funext k; simp
  have e3 : (r + (fun _ => (1 : ZMod L)) + fun _ => 1) = r + fun _ => 2 := by
    funext k; simp only [Pi.add_apply]; ring
  have e4 : (r + (fun _ => (-1 : ZMod L)) + fun _ => -1) = r + fun _ => -2 := by
    funext k; simp only [Pi.add_apply]; ring
  refine ⟨?_, ?_⟩
  · rw [ring_leap_apply, hc, hc1, hp]
    simp
  · rw [Function.iterate_succ_apply', Function.iterate_one, ring_leap_apply, ring_leap_apply,
      ring_leap_apply, ring_leap_apply]
    simp only [e1, e2, e3, e4, hc, hp1, hpm]
    ring

end Ring

end QCon

#print axioms QCon.coset_const_iff
#print axioms QCon.coset_factor_iff
#print axioms QCon.region_prep_coset
#print axioms QCon.invariant_prepared_subsingleton
#print axioms QCon.invariant_law_prepared_point
#print axioms QCon.wave_invariant_law_point
#print axioms QCon.slice_witness
#print axioms QCon.slice_witness_invariant
#print axioms QCon.invariant_free_site_top
#print axioms QCon.invariant_free_site_no_slice
#print axioms QCon.mode_bound
#print axioms QCon.prod_law_le
#print axioms QCon.entropy_prod
#print axioms QCon.departure_bound
#print axioms QCon.holder_two_step
