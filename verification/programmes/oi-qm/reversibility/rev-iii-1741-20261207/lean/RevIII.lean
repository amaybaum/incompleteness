/-
  REV-III (#1741), plan section 5: kernel targets for the reassessment of posit-ledger item (iii).

  * K1 (eventual image). For a map `f` of a finite type, every invariant probability is supported
    on the eventual image `E = ⋂ₙ f^n(X)`; `f` is a bijection of `E`; the uniform law on `E` is
    invariant and has the largest entropy among invariant probabilities.
  * K3 (doubly stochastic marginal). For a forward realization with prior `μ_H`, the one-step
    visible kernel `P_k` of the joint law of `(X_k, X_{k+1})` from `unif_V ⊗ μ_H` is doubly
    stochastic at every `k` iff the visible marginal is uniform at every `k`, iff every rooted map
    `Γ_t` is doubly stochastic (REV-OBS's E1). Countermodel: `P_0` doubly stochastic, `P_1` not.
    Sharpness: the hidden merge and REV-OBS's six-state map are not injective and satisfy both.
  * K0 (inputs the decision rule reads): one row per `Nat` result and per Layer-0 control
    examined, each with a sufficiency proof and a countermodel for the next weaker menu condition.
  * K4: the second-order form's bijectivity, cited.

  Every theorem is stated for finite carriers. A kernel theorem certifies the stated implication,
  not the physical standing of any hypothesis.
-/
import OIBridge.CanonicalMeasure
import OIBridge.Equivalence
import OIBridge.SubstratumInterfaceAudit
import OIBridge.SecondOrderDrive
import InterventionNecessity

namespace OIBridge
namespace RevIII

open Finset Matrix CausalReadback ForwardRootedReturn ForwardChannel ForwardOrder
  InterventionNecessity

set_option linter.unusedSectionVars false

/-! ## K1: the eventual image -/

section K1

variable {X : Type*} [Fintype X] [DecidableEq X]

/-- Invariance of a law under a function, as a pushforward (Lemma 3's form, for any function). -/
def InvF (f : X → X) (p : X → ℝ) : Prop := FiniteEntropy.marg p f = p

/-- For a permutation this is Lemma 3's `Invariant`. -/
theorem invF_iff_invariant (φ : Equiv.Perm X) (p : X → ℝ) :
    InvF (φ : X → X) p ↔ CanonicalMeasure.Invariant φ p := Iff.rfl

open Classical in
/-- The eventual image `⋂ₙ f^n(X)`. -/
noncomputable def evImg (f : X → X) : Finset X :=
  univ.filter fun x => ∀ n : ℕ, x ∈ Set.range f^[n]

theorem mem_evImg (f : X → X) (x : X) : x ∈ evImg f ↔ ∀ n : ℕ, x ∈ Set.range f^[n] := by
  classical
  simp [evImg]

theorem marg_zero_of_not_mem_range (w : X → ℝ) (e : X → X) (y : X) (hy : y ∉ Set.range e) :
    FiniteEntropy.marg w e y = 0 := by
  unfold FiniteEntropy.marg
  refine Finset.sum_eq_zero fun x hx => ?_
  exact absurd ⟨x, (Finset.mem_filter.1 hx).2⟩ hy

theorem inv_iterate {f : X → X} {p : X → ℝ} (h : InvF f p) :
    ∀ n : ℕ, FiniteEntropy.marg p f^[n] = p
  | 0 => by rw [Function.iterate_zero]; exact Equivalence.marg_id p
  | n + 1 => by rw [Function.iterate_succ, ← FiniteEntropy.marg_marg, h, inv_iterate h n]

/-- **K1, support.** An invariant law vanishes off the eventual image. -/
theorem k1_support {f : X → X} {p : X → ℝ} (h : InvF f p) (y : X) (hy : y ∉ evImg f) :
    p y = 0 := by
  rw [mem_evImg] at hy
  push_neg at hy
  obtain ⟨n, hn⟩ := hy
  rw [← inv_iterate h n]
  exact marg_zero_of_not_mem_range p _ y hn

theorem range_iterate_anti (f : X → X) {m n : ℕ} (hmn : n ≤ m) :
    Set.range f^[m] ⊆ Set.range f^[n] := by
  rintro _ ⟨z, rfl⟩
  refine ⟨f^[m - n] z, ?_⟩
  rw [← Function.iterate_add_apply, Nat.add_sub_cancel' hmn]

theorem evImg_mapsTo (f : X → X) (x : X) (hx : x ∈ evImg f) : f x ∈ evImg f := by
  rw [mem_evImg] at hx ⊢
  intro n
  obtain ⟨z, hz⟩ := hx n
  exact ⟨f z, by rw [← hz, ← Function.iterate_succ_apply, Function.iterate_succ_apply']⟩

theorem evImg_surj (f : X → X) (y : X) (hy : y ∈ evImg f) : ∃ x ∈ evImg f, f x = y := by
  by_contra hno
  push_neg at hno
  have hout : ∀ x, f x = y → ∃ n : ℕ, x ∉ Set.range f^[n] := by
    intro x hx
    by_contra hc
    push_neg at hc
    exact hno x ((mem_evImg f x).2 hc) hx
  choose! nx hnx using hout
  obtain ⟨z, hz⟩ := (mem_evImg f y).1 hy (univ.sup nx + 1)
  have hfx : f (f^[univ.sup nx] z) = y := by rw [← hz, Function.iterate_succ_apply']
  exact hnx _ hfx (range_iterate_anti f (Finset.le_sup (Finset.mem_univ _)) ⟨z, rfl⟩)

theorem image_evImg (f : X → X) : (evImg f).image f = evImg f := by
  ext y
  constructor
  · intro hy
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hy
    exact evImg_mapsTo f x hx
  · intro hy
    obtain ⟨x, hx, hfx⟩ := evImg_surj f y hy
    exact Finset.mem_image.2 ⟨x, hx, hfx⟩

theorem evImg_injOn (f : X → X) : Set.InjOn f (evImg f) :=
  Finset.card_image_iff.1 (by rw [image_evImg])

/-- **K1, the restriction.** `f` is a bijection of its eventual image. -/
theorem evImg_bijOn (f : X → X) : Set.BijOn f (evImg f) (evImg f) :=
  ⟨fun x hx => evImg_mapsTo f x hx, evImg_injOn f, fun y hy => by
    obtain ⟨x, hx, hfx⟩ := evImg_surj f y hy
    exact ⟨x, hx, hfx⟩⟩

theorem evImg_nonempty [Nonempty X] (f : X → X) : (evImg f).Nonempty := by
  obtain ⟨x0⟩ := ‹Nonempty X›
  have key : ∀ i j : ℕ, i < j → f^[i] x0 = f^[j] x0 → (evImg f).Nonempty := by
    intro i j hij heq
    refine ⟨f^[i] x0, (mem_evImg f _).2 fun n => ?_⟩
    have hper : Function.IsPeriodicPt f (j - i) (f^[i] x0) := by
      show f^[j - i] (f^[i] x0) = f^[i] x0
      rw [← Function.iterate_add_apply, Nat.sub_add_cancel hij.le]
      exact heq.symm
    have hperN : f^[(j - i) * n] (f^[i] x0) = f^[i] x0 := (hper.mul_const n).eq
    have hn : n ≤ (j - i) * n := Nat.le_mul_of_pos_left n (by omega)
    exact ⟨f^[(j - i) * n - n] (f^[i] x0), by
      rw [← Function.iterate_add_apply, Nat.add_sub_cancel' hn, hperN]⟩
  obtain ⟨i, j, hij, heq⟩ := Finite.exists_ne_map_eq_of_infinite (fun n : ℕ => f^[n] x0)
  rcases lt_or_gt_of_ne hij with h | h
  · exact key i j h heq
  · exact key j i h heq.symm

/-- **K1, the uniform law on `E` is invariant.** -/
theorem k1_unif_invariant (f : X → X) : InvF f (CanonicalMeasure.unif (evImg f)) := by
  funext y
  simp only [FiniteEntropy.marg, CanonicalMeasure.unif]
  by_cases hy : y ∈ evImg f
  · obtain ⟨x0, hx0, hfx0⟩ := evImg_surj f y hy
    rw [if_pos hy, Finset.sum_ite, Finset.sum_const_zero, add_zero, Finset.sum_const,
      nsmul_eq_mul]
    have hs : ((univ.filter fun x => f x = y).filter fun x => x ∈ evImg f) = {x0} := by
      ext x
      simp only [mem_filter, mem_univ, true_and, mem_singleton]
      constructor
      · rintro ⟨hfx, hx⟩
        exact evImg_injOn f hx hx0 (hfx.trans hfx0.symm)
      · rintro rfl
        exact ⟨hfx0, hx0⟩
    rw [hs, card_singleton, Nat.cast_one, one_mul]
  · rw [if_neg hy]
    refine Finset.sum_eq_zero fun x hx => ?_
    rw [if_neg]
    intro hxE
    have hfx : f x = y := (mem_filter.1 hx).2
    exact hy (hfx ▸ evImg_mapsTo f x hxE)

theorem k1_entropy_unif (f : X → X) (hne : (evImg f).Nonempty) :
    FiniteEntropy.entropy (CanonicalMeasure.unif (evImg f)) = Real.log (evImg f).card := by
  have hc : (0 : ℝ) < (evImg f).card := by exact_mod_cast hne.card_pos
  have hterm : ∀ x, Real.negMulLog (CanonicalMeasure.unif (evImg f) x) =
      if x ∈ evImg f then Real.negMulLog ((evImg f).card : ℝ)⁻¹ else 0 := by
    intro x
    simp only [CanonicalMeasure.unif]
    split_ifs <;> simp
  simp only [FiniteEntropy.entropy, hterm]
  rw [Finset.sum_ite_mem, Finset.univ_inter, Finset.sum_const, nsmul_eq_mul, Real.negMulLog,
    Real.log_inv]
  field_simp

/-- **K1, entropy.** Every invariant probability has entropy at most `log |E|`. -/
theorem k1_entropy_le (f : X → X) (p : X → ℝ) (hp : CanonicalMeasure.IsProb p)
    (hinv : InvF f p) : FiniteEntropy.entropy p ≤ Real.log (evImg f).card := by
  have hsupp := k1_support hinv
  have hsum : ∑ x : evImg f, p x = 1 := by
    rw [Finset.sum_coe_sort (evImg f) p, ← hp.2]
    exact Finset.sum_subset (subset_univ _) (fun x _ hx => hsupp x hx)
  have hent : FiniteEntropy.entropy p = ∑ x : evImg f, Real.negMulLog (p x) := by
    rw [Finset.sum_coe_sort (evImg f) (fun x => Real.negMulLog (p x))]
    symm
    exact Finset.sum_subset (subset_univ _) (fun x _ hx => by rw [hsupp x hx, Real.negMulLog_zero])
  have hne : Nonempty (evImg f) := by
    by_contra hc
    rw [not_nonempty_iff] at hc
    rw [Finset.univ_eq_empty, Finset.sum_empty] at hsum
    norm_num at hsum
  rw [hent]
  have := FiniteEntropy.entropy_le_log_card (fun x : evImg f => p x) (fun x => hp.1 x) hsum
  simpa [FiniteEntropy.entropy, Fintype.card_coe] using this

/-- **K1.** For every map of a finite nonempty type: invariant probabilities vanish off the
eventual image; the map is a bijection of it; the uniform law on it is an invariant probability;
and it has the largest entropy among invariant probabilities. -/
theorem k1_eventual_image [Nonempty X] (f : X → X) :
    (∀ p : X → ℝ, InvF f p → ∀ y, y ∉ evImg f → p y = 0) ∧
      Set.BijOn f (evImg f) (evImg f) ∧
      InvF f (CanonicalMeasure.unif (evImg f)) ∧ CanonicalMeasure.IsProb (CanonicalMeasure.unif (evImg f)) ∧
      (∀ p : X → ℝ, CanonicalMeasure.IsProb p → InvF f p →
        FiniteEntropy.entropy p ≤ FiniteEntropy.entropy (CanonicalMeasure.unif (evImg f))) :=
  ⟨fun _ h => k1_support h, evImg_bijOn f, k1_unif_invariant f,
    CanonicalMeasure.unif_isProb _ (evImg_nonempty f), fun p hp hinv => by
      rw [k1_entropy_unif f (evImg_nonempty f)]; exact k1_entropy_le f p hp hinv⟩

/-- **Specialization (control).** For a surjective map (a permutation in particular) the eventual
image is the whole type, so K1's law is Lemma 3's counting measure. -/
theorem evImg_of_surjective (f : X → X) (hf : Function.Surjective f) : evImg f = univ := by
  ext x
  simp only [mem_univ, iff_true, mem_evImg]
  intro n
  exact (hf.iterate n) x

theorem k1_specialization (φ : Equiv.Perm X) :
    CanonicalMeasure.unif (evImg (φ : X → X)) = CanonicalMeasure.unif univ := by
  rw [evImg_of_surjective _ φ.surjective]

end K1

/-! ## K3: the doubly stochastic marginal -/

section K3

variable {V H : Type*} [Fintype V] [DecidableEq V] [Fintype H] [DecidableEq H]

/-- The visible marginal at step `k` of the joint law from `unif_V ⊗ μ_H`, scaled by `|V|`: the
column sum of `Γ_k`. The marginal is uniform iff it equals `1` at every visible value. -/
noncomputable def vm (R : ForwardRootedRealization V H) (k : ℕ) (v : V) : ℝ :=
  ∑ x : V, forwardRootedMap R k x v

/-- The joint weight of `(X_k, X_{k+1}) = (v, v')`, scaled by `|V|`. -/
noncomputable def jt (R : ForwardRootedRealization V H) (k : ℕ) (v v' : V) : ℝ :=
  ∑ x : V, ∑ h : H,
    if (R.step^[k] (x, h)).1 = v ∧ (R.step^[k + 1] (x, h)).1 = v' then R.prior h else 0

/-- The one-step visible kernel at step `k`. -/
noncomputable def P (R : ForwardRootedRealization V H) (k : ℕ) (v v' : V) : ℝ :=
  jt R k v v' / vm R k v

theorem jt_nonneg (R : ForwardRootedRealization V H) (k : ℕ) (v v' : V) : 0 ≤ jt R k v v' :=
  Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun h _ => by
    split
    · exact R.prior_nonneg h
    · exact le_refl 0

theorem jt_row (R : ForwardRootedRealization V H) (k : ℕ) (v : V) :
    ∑ v', jt R k v v' = vm R k v := by
  simp only [jt, vm, forwardRootedMap]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun h _ => ?_
  by_cases hA : (R.step^[k] (x, h)).1 = v <;> simp [hA]

theorem jt_col (R : ForwardRootedRealization V H) (k : ℕ) (v' : V) :
    ∑ v, jt R k v v' = vm R (k + 1) v' := by
  simp only [jt, vm, forwardRootedMap]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun h _ => ?_
  by_cases hB : (R.step^[k + 1] (x, h)).1 = v' <;>
    simp only [hB, and_true, and_false, if_true, if_false, Finset.sum_const_zero,
      Finset.sum_ite_eq, Finset.mem_univ]

theorem vm_zero (R : ForwardRootedRealization V H) (v : V) : vm R 0 v = 1 := by
  simp [vm, forwardRootedMap_zero, Matrix.one_apply]

/-- One step of K3: given a uniform marginal at `k`, `P_k` is doubly stochastic iff the marginal
at `k + 1` is uniform. -/
theorem ds_step (R : ForwardRootedRealization V H) (k : ℕ) (hk : ∀ v, vm R k v = 1) :
    Matrix.of (P R k) ∈ doublyStochastic ℝ V ↔ ∀ v', vm R (k + 1) v' = 1 := by
  have hP : ∀ v v', P R k v v' = jt R k v v' := fun v v' => by simp [P, hk v]
  rw [mem_doublyStochastic_iff_sum]
  simp only [Matrix.of_apply, hP]
  constructor
  · rintro ⟨-, -, hcol⟩ v'
    rw [← jt_col]
    exact hcol v'
  · intro h
    exact ⟨fun v v' => jt_nonneg R k v v', fun v => by rw [jt_row, hk],
      fun v' => by rw [jt_col, h]⟩

/-- **K3** (both directions): `P_k` is doubly stochastic for every `k` iff the visible marginal is
uniform for every `k`. -/
theorem k3 (R : ForwardRootedRealization V H) :
    (∀ k, Matrix.of (P R k) ∈ doublyStochastic ℝ V) ↔ ∀ k v, vm R k v = 1 := by
  constructor
  · intro h k
    induction k with
    | zero => exact vm_zero R
    | succ k ih => exact (ds_step R k ih).1 (h k)
  · intro h k
    exact (ds_step R k (h k)).2 (h (k + 1))

/-- A uniform marginal at every step is REV-OBS's E1: every rooted map `Γ_t` doubly stochastic. -/
theorem unif_iff_E1 (R : ForwardRootedRealization V H) : (∀ k v, vm R k v = 1) ↔ E1 R := by
  constructor
  · intro h t _
    rw [mem_doublyStochastic_iff_sum]
    exact ⟨(forwardRootedMap_isRowStochastic R t).1, (forwardRootedMap_isRowStochastic R t).2,
      h t⟩
  · intro h k v
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · exact vm_zero R v
    · exact (mem_doublyStochastic_iff_sum.1 (h k hk)).2.2 v

/-- **Specialization (control).** A bijection with the uniform prior has `P_k` doubly stochastic
at every step. -/
theorem k3_specialization [Nonempty H] (φ : Equiv.Perm (V × H)) :
    ∀ k, Matrix.of (P (uniformReal (φ : V × H → V × H)) k) ∈ doublyStochastic ℝ V :=
  (k3 _).2 ((unif_iff_E1 _).2 (e1_of_bijective φ))

/-- The visible marginal of the uniform-prior realization, in counts. -/
theorem vm_uniformReal [Nonempty H] (F : V × H → V × H) (k : ℕ) (v : V) :
    vm (uniformReal F) k v =
      (∑ x : V, ((univ.filter fun h : H => (F^[k] (x, h)).1 = v).card : ℝ)) / Fintype.card H := by
  simp only [vm, uniformReal_map, InterventionNecessity.marg, Finset.sum_div]

/-- K3's countermodel: `F(v, h) = (h, 0)` on `Fin 2 × Fin 2`, uniform prior. -/
def cm : Fin 2 × Fin 2 → Fin 2 × Fin 2 := fun z => (z.2, 0)

/-- **K3, countermodel.** `P_0` is doubly stochastic and `P_1` is not: one-step double
stochasticity under the fixed prior does not give it at every step (the step-2 marginal is
`δ_0`). -/
theorem k3_countermodel :
    Matrix.of (P (uniformReal cm) 0) ∈ doublyStochastic ℝ (Fin 2) ∧
      ¬ Matrix.of (P (uniformReal cm) 1) ∈ doublyStochastic ℝ (Fin 2) ∧
      vm (uniformReal cm) 2 0 = 2 := by
  have c1 : ∀ v : Fin 2, (∑ x : Fin 2, (univ.filter fun h : Fin 2 => (cm^[1] (x, h)).1 = v).card) = 2 := by
    decide
  have c2 : (∑ x : Fin 2, (univ.filter fun h : Fin 2 => (cm^[2] (x, h)).1 = 0).card) = 4 := by
    decide
  have h1 : ∀ v, vm (uniformReal cm) 1 v = 1 := by
    intro v
    rw [vm_uniformReal, ← Nat.cast_sum, c1]
    norm_num
  have h2 : vm (uniformReal cm) 2 0 = 2 := by
    rw [vm_uniformReal, ← Nat.cast_sum, c2]
    norm_num
  refine ⟨(ds_step _ 0 (vm_zero _)).2 h1, fun h => ?_, h2⟩
  have := (ds_step _ 1 h1).1 h 0
  rw [h2] at this
  norm_num at this

/-- **K3, sharpness.** REV-OBS's six-state map and the hidden merge are not injective and have
`P_k` doubly stochastic at every step under the uniform prior. -/
theorem k3_sharpness :
    ((∀ k, Matrix.of (P (uniformReal six) k) ∈ doublyStochastic ℝ (Fin 2)) ∧
        ¬ Function.Injective six) ∧
      ((∀ k, Matrix.of (P (uniformReal hidMerge) k) ∈ doublyStochastic ℝ (Fin 2)) ∧
        ¬ Function.Injective hidMerge) :=
  ⟨⟨(k3 _).2 ((unif_iff_E1 _).2 (e1_of_e2 _ six_e2_red_rec.1)),
      fun hi => six_e2_red_rec.2.2.2.2.1 (Finite.injective_iff_bijective.1 hi)⟩,
    ⟨(k3 _).2 ((unif_iff_E1 _).2 (e1_of_e2 _ hidMerge_facts.1)),
      fun hi => hidMerge_facts.2.2.2.2.2.2.1 (Finite.injective_iff_bijective.1 hi)⟩⟩

end K3

/-! ## K0: the inputs the decision rule reads -/

section K0

/-! ### Nat-1: the falsifiability statement of Main §4.5 ("a deterministic bijection")

Sufficiency of G is the statement itself. W2s does not suffice: REV-FR's C3. With a full-support
prior W2s is G (REV-FR's FR-3). -/

theorem k0_nat1_w2s_not_sufficient :
    ∃ R : ForwardRootedRealization (Fin 2) (Fin 2), ReturnsOnSupport R ∧ ¬ Function.Bijective R.step :=
  ⟨c3, c3_support_return_not_bijective.1, c3_support_return_not_bijective.2.1⟩

/-! ### Nat-2 and control S ⇔ D ⇔ Q_fb: the finite-horizon equivalence with forward realizations

Class (D) asks for a bijection; the class of forward deterministic realizations (any function of
`C_V × C_H`) has the same laws. -/

universe u

/-- A finite deterministic system under incomplete observation, with no injectivity asked. -/
structure FwdReal (V : Type u) (K : ℕ) : Type (u + 1) where
  Hid : Type u
  fH : Fintype Hid
  dH : DecidableEq Hid
  step : V × Hid → V × Hid
  init : V × Hid → ℝ

attribute [instance] FwdReal.fH FwdReal.dH

variable {V : Type u} [Fintype V] [DecidableEq V]

def FwdReal.IsLaw {K : ℕ} (R : FwdReal V K) : Prop := (∀ s, 0 ≤ R.init s) ∧ ∑ s, R.init s = 1

def FwdReal.traj {K : ℕ} (R : FwdReal V K) (s : V × R.Hid) : Equivalence.Traj V K :=
  fun k => (R.step^[(k : ℕ)] s).1

noncomputable def FwdReal.law {K : ℕ} (R : FwdReal V K) : Equivalence.Traj V K → ℝ :=
  FiniteEntropy.marg R.init R.traj

def FwdRealizable {K : ℕ} (P : Equivalence.Traj V K → ℝ) : Prop :=
  ∃ R : FwdReal V K, R.IsLaw ∧ R.law = P

theorem fwd_imp_S {K : ℕ} (P : Equivalence.Traj V K → ℝ) (h : FwdRealizable P) :
    Equivalence.Stochastic P := by
  obtain ⟨R, ⟨hn, ht⟩, rfl⟩ := h
  exact ⟨FiniteEntropy.marg_nonneg hn _, by rw [FwdReal.law, FiniteEntropy.sum_marg, ht]⟩

theorem rev_imp_fwd {K : ℕ} (P : Equivalence.Traj V K → ℝ) (h : Equivalence.RevRealizable P) :
    FwdRealizable P := by
  obtain ⟨R, hl, rfl⟩ := h
  exact ⟨⟨R.Hid, R.fH, R.dH, R.step, R.init⟩, hl, rfl⟩

/-- **K0, Nat-2 and the characterization control.** The forward class has exactly the stochastic
laws, hence exactly the laws of (D) and (Q_fb): the law-level equivalence holds with no
injectivity asked of the realizing system. -/
theorem k0_fwd_equivalence {K : ℕ} (P : Equivalence.Traj V K → ℝ) :
    (FwdRealizable P ↔ Equivalence.Stochastic P) ∧
      (FwdRealizable P ↔ Equivalence.RevRealizable P) ∧
      (FwdRealizable P ↔ Equivalence.QfbRealizable P) :=
  ⟨⟨fwd_imp_S P, fun h => rev_imp_fwd P (Equivalence.S_imp_D P h)⟩,
    ⟨fun h => Equivalence.S_imp_D P (fwd_imp_S P h), rev_imp_fwd P⟩,
    ⟨fun h => Equivalence.D_imp_Qfb P (Equivalence.S_imp_D P (fwd_imp_S P h)),
      fun h => rev_imp_fwd P (Equivalence.S_imp_D P (Equivalence.Qfb_imp_S P h))⟩⟩

/-- Specialization (control): a reversible realization read as a forward one has the same law. -/
theorem k0_fwd_specialization {K : ℕ} (R : Equivalence.RevReal V K) :
    (⟨R.Hid, R.fH, R.dH, R.step, R.init⟩ : FwdReal V K).law = R.law := rfl

/-! ### Nat-3 and the measure-selection control (Lemma 3)

On the eventual-image representative, K1 gives the selection with no hypothesis. Lemma 3's literal
clause, the counting measure on the whole carrier, needs G: the hidden merge satisfies FI∞ ∧ W4
(REV-OBS) and the counting measure on `Fin 2 × Fin 2` is not invariant under it. -/

theorem k0_lemma3_literal_countermodel :
    FIInfty (uniformReal hidMerge) ∧ W4 (uniformReal hidMerge) ∧
      ¬ InvF hidMerge (CanonicalMeasure.unif (univ : Finset (Fin 2 × Fin 2))) := by
  refine ⟨hidMerge_facts.2.2.1, hidMerge_facts.2.2.2.1, fun h => ?_⟩
  have hz : FiniteEntropy.marg (CanonicalMeasure.unif (univ : Finset (Fin 2 × Fin 2))) hidMerge
      (0, 1) = 0 :=
    marg_zero_of_not_mem_range _ _ _ (by rintro ⟨z, hz⟩; simp [hidMerge, Prod.ext_iff] at hz)
  rw [h] at hz
  simp [CanonicalMeasure.unif] at hz

/-! ### Control: the doubly stochastic marginal of §3.2 (uniform prior)

G (equal to W2s under the full-support uniform prior, REV-FR FR-3) suffices (`k3_specialization`).
FI∞ ∧ W4 does not: `ds4` below. -/

/-- `(0,0) ↦ (0,0)`, `(0,1) ↦ (1,0)`, `(1,0) ↦ (0,1)`, `(1,1) ↦ (0,1)`. -/
def ds4 : Fin 2 × Fin 2 → Fin 2 × Fin 2 := fun z =>
  if z = (0, 0) then (0, 0) else if z = (0, 1) then (1, 0) else (0, 1)

theorem ds4_iter (t : ℕ) : ds4^[t + 3] = ds4^[t + 1] := by
  induction t with
  | zero => funext z; revert z; decide
  | succ t ih => rw [Function.iterate_succ, ih, ← Function.iterate_succ]

theorem ds4_cases : ∀ t : ℕ, ds4^[t + 1] = ds4 ∨ ds4^[t + 1] = ds4^[2]
  | 0 => Or.inl rfl
  | 1 => Or.inr rfl
  | t + 2 => by
    rw [show t + 2 + 1 = t + 3 by omega, ds4_iter]
    exact ds4_cases t

/-- **K0, doubly stochastic marginal.** `ds4` with the uniform prior satisfies FI∞ and W4, and its
step-1 marginal is not uniform, so some `P_k` is not doubly stochastic. -/
theorem k0_ds_countermodel :
    FIInfty (uniformReal ds4) ∧ W4 (uniformReal ds4) ∧ vm (uniformReal ds4) 1 0 = 3 / 2 ∧
      ¬ ∀ k, Matrix.of (P (uniformReal ds4) k) ∈ doublyStochastic ℝ (Fin 2) := by
  have hFI : FIInfty (uniformReal ds4) := by
    intro t ht g hg
    clear hg
    obtain ⟨s, rfl⟩ : ∃ s, t = s + 1 := ⟨t - 1, by omega⟩
    show Function.Injective (fun x : Fin 2 => ds4^[s + 1] (x, g))
    rcases ds4_cases s with h | h <;> rw [h] <;> revert g <;> decide
  have c2 : ∀ x y : Fin 2, (univ.filter fun h : Fin 2 => (ds4^[2] (x, h)).1 = y).card =
      if x = y then 2 else 0 := by decide
  have hW4 : W4 (uniformReal ds4) := by
    refine ⟨2, by norm_num, ?_⟩
    rw [uniformReal_map]
    ext x y
    simp only [InterventionNecessity.marg, c2, Matrix.one_apply]
    split_ifs <;> norm_num
  have c1 : (∑ x : Fin 2, (univ.filter fun h : Fin 2 => (ds4^[1] (x, h)).1 = 0).card) = 3 := by
    decide
  have hvm : vm (uniformReal ds4) 1 0 = 3 / 2 := by
    rw [vm_uniformReal, ← Nat.cast_sum, c1]
    norm_num
  refine ⟨hFI, hW4, hvm, fun h => ?_⟩
  have := (k3 _).1 h 1 0
  rw [hvm] at this
  norm_num at this

/-! ### Controls: recurrence-scale P-indivisibility (§2.3) and CP-indivisibility (§3.2)

Under FI∞ ∧ W4 the trace-out family is a channel at every positive time and, given a
non-permutation rooted map before the return, has no positive trace-preserving divisor at some
pair within the return time. Without FI∞ the family is not a channel at some time (REV-MIN's
`m2`, which satisfies W4). -/

variable {W H : Type*} [Fintype W] [DecidableEq W] [Fintype H] [DecidableEq H]

theorem k0_cp_indivisible (R : ForwardRootedRealization W H) (hFI : FIInfty R) {n s : ℕ}
    (hsn : s < n) (hn : forwardRootedMap R n = 1)
    (hnp : ¬ ∃ σ : Equiv.Perm W, forwardRootedMap R s = σ.permMatrix ℝ) :
    (∀ t : ℕ, 1 ≤ t → TracePreserving (PhiF R.step (priorC R) t)) ∧
      PIndivisibleWithin n (forwardRootedMap R) ∧
      ∃ t₁ t₂ : ℕ, 0 < t₁ ∧ t₁ < t₂ ∧ t₂ ≤ n ∧
        ¬ PositiveTPDivisor (PhiF R.step (priorC R) t₁) (PhiF R.step (priorC R) t₂) :=
  ⟨(PhiF_traceToPreserving_iff R).2 hFI, fwd_pIndivisible_of_return_nonperm R hsn hn hnp,
    PhiF_cpIndivisible R (fwd_pIndivisible_of_return_nonperm R hsn hn hnp)⟩

theorem k0_cp_countermodel :
    W4 m2 ∧ ¬ ∀ t : ℕ, 1 ≤ t → TracePreserving (PhiF m2.step (priorC m2) t) :=
  ⟨m2_facts.2.1, fun h => m2_facts.2.2.2.2 ((PhiF_traceToPreserving_iff m2).1 h)⟩

end K0

/-! ## K4: the discharge under the second-order form (cited) -/

#check @OIBridge.SubstratumInterfaceAudit.Substratum.a2_every_substratum
#check @OIBridge.SecondOrderDrive.ruleDynamics

/-! ## Axioms -/

#print axioms invF_iff_invariant
#print axioms k1_support
#print axioms evImg_bijOn
#print axioms evImg_nonempty
#print axioms k1_unif_invariant
#print axioms k1_entropy_unif
#print axioms k1_entropy_le
#print axioms k1_eventual_image
#print axioms k1_specialization
#print axioms ds_step
#print axioms k3
#print axioms unif_iff_E1
#print axioms k3_specialization
#print axioms k3_countermodel
#print axioms k3_sharpness
#print axioms k0_nat1_w2s_not_sufficient
#print axioms k0_fwd_equivalence
#print axioms k0_fwd_specialization
#print axioms k0_lemma3_literal_countermodel
#print axioms k0_ds_countermodel
#print axioms k0_cp_indivisible
#print axioms k0_cp_countermodel

end RevIII
end OIBridge
