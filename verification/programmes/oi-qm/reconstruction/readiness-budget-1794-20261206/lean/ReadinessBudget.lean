import OIBridge.PrepRegressBudget
import OIBridge.RegionTower
import OIBridge.QuasilocalAlgebra
import OIBridge.SecondOrderDrive
import OIBridge.SubstratumInterfaceAudit

/-!
# Readiness budget (#1794)

Kernel statements of the plan `PLAN.md` in the parent directory, section 3. Laws are finite,
sum-form functions `p : α → ℝ`; `relEnt p (unif α) = log |α| − H(p)` is the departure from the
uniform law. A map is balanced when it pushes the uniform law to the uniform law.

Order: definitions; the controls `RB-1`, `RB-3b`, `RB-3b'`, `RB-3c`(i), `RB-4a`; the
countercontrols `X-1` to `X-8`; the targets `RB-2`, `RB-3a`, `RB-3c`(ii)–(iv), `RB-4b`, `RB-4c`,
`RB-6`, `RB-7`. Auxiliary lemmas precede their first use.

Read as statements about OI's substratum, the results are conditional on ledger items (viii) and
(xiii), and for the cone on a coupling graph as in Main §3.3; only the `waveF` instances use (x).
No premise is adopted or changed here.
-/

namespace ReadinessBudget

open OIBridge.PrepRegressBudget OIBridge.FiniteEntropy OIBridge.RegionTower
  OIBridge.QuasilocalAlgebra

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.style.haveILetI false
set_option linter.unusedVariables false

/-- `g` is balanced: it pushes the uniform law to the uniform law. -/
def Balanced {α β : Type*} [Fintype α] [Fintype β] [DecidableEq β] (g : α → β) : Prop :=
  marg (unif α) g = unif β

/-- The uniform law on a nonempty finset `E`: `U(· | E)`. -/
noncomputable def condUnif {α : Type*} [DecidableEq α] (E : Finset α) (a : α) : ℝ :=
  if a ∈ E then (E.card : ℝ)⁻¹ else 0

/-- A law: nonnegative, total mass one. -/
def IsLaw {α : Type*} [Fintype α] (p : α → ℝ) : Prop := (∀ a, 0 ≤ p a) ∧ ∑ a, p a = 1

/-- Readiness: the law of the readout `r` under `p` is a point mass. -/
def ExactlyReady {α β : Type*} [Fintype α] [DecidableEq β] (p : α → ℝ) (r : α → β) : Prop :=
  ∃ y, marg p r = fun z => if z = y then 1 else 0

/-- Q1's record notion (`ObsFound.HoldsRecord`), restated verbatim. -/
def HoldsRecord {S V Z : Type*} (φ : S → S) (o : S → V) (P : Set S) (t : ℕ) (q : S → Z) : Prop :=
  ∃ d : V → Z, ∀ s ∈ P, d (o (φ^[t] s)) = q s

/-- The cone map: `R`'s configuration at `t` as a function of the configuration on
`ball G R t` at `0`, read through any completion `s₀` (independent of `s₀` by
`iterate_dependsOnlyOn_ball`). -/
def coneMap {ι Q : Type} [DecidableEq ι] (φ : (ι → Q) → (ι → Q)) (G : CouplingGraph φ)
    (R : Finset ι) (t : ℕ) (s₀ : ι → Q) : Conf (ball G R t) Q → Conf R Q :=
  fun y => glob R (φ^[t] (patch (ball G R t) s₀ y))

/-! ### Finite-law tools and the controls `RB-1` -/

section Tools

variable {α β γ : Type*} [Fintype α] [Fintype β] [Fintype γ]

theorem marg_eq_sum_ite [DecidableEq β] (w : α → ℝ) (e : α → β) (b : β) :
    marg w e b = ∑ a, if e a = b then w a else 0 := by
  rw [marg, Finset.sum_filter]

theorem le_marg_apply [DecidableEq β] {w : α → ℝ} (hw : ∀ a, 0 ≤ w a) (e : α → β) (a : α) :
    w a ≤ marg w e (e a) := by
  rw [marg]
  exact Finset.single_le_sum (f := w) (fun x _ => hw x)
    (Finset.mem_filter.2 ⟨Finset.mem_univ a, rfl⟩)

theorem marg_eq_zero_of [DecidableEq β] {w : α → ℝ} (hw : ∀ a, 0 ≤ w a) (e : α → β) {b : β}
    (h : marg w e b = 0) (a : α) (ha : e a = b) : w a = 0 := by
  have := le_marg_apply hw e a
  rw [ha, h] at this
  exact le_antisymm this (hw a)

theorem exists_of_marg_ne_zero [DecidableEq β] {w : α → ℝ} {e : α → β} {b : β}
    (h : marg w e b ≠ 0) : ∃ a, e a = b ∧ w a ≠ 0 := by
  by_contra hcon
  push Not at hcon
  apply h
  rw [marg_eq_sum_ite]
  exact Finset.sum_eq_zero fun a _ => by
    by_cases ha : e a = b
    · rw [if_pos ha, hcon a ha]
    · rw [if_neg ha]

theorem isLaw_marg [DecidableEq β] {p : α → ℝ} (hp : IsLaw p) (e : α → β) : IsLaw (marg p e) := by
  classical
  exact ⟨marg_nonneg hp.1 e, by rw [sum_marg]; exact hp.2⟩

theorem nonempty_of_isLaw {p : α → ℝ} (hp : IsLaw p) : Nonempty α := by
  classical
  obtain ⟨s, -⟩ := exists_of_total hp.2
  exact ⟨s⟩

theorem card_pos_of_isLaw {p : α → ℝ} (hp : IsLaw p) : (0 : ℝ) < Fintype.card α := by
  haveI := nonempty_of_isLaw hp
  exact_mod_cast Fintype.card_pos

theorem sum_unif [Nonempty α] : ∑ a, unif α a = 1 := by
  have hc : (Fintype.card α : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp [unif, Finset.sum_const, Finset.card_univ, hc]

theorem isLaw_unif [Nonempty α] : IsLaw (unif α) :=
  ⟨fun _ => inv_nonneg.2 (Nat.cast_nonneg _), sum_unif⟩

/-- Marginal of `unif` counts fibres. -/
theorem marg_unif_apply [DecidableEq β] (g : α → β) (b : β) :
    marg (unif α) g b = ((Finset.univ.filter (fun a => g a = b)).card : ℝ) / Fintype.card α := by
  rw [marg]
  simp [unif, Finset.sum_const, div_eq_mul_inv]

/-- The marginal of a conditioned uniform law counts fibres inside the conditioning set. -/
theorem marg_condUnif_apply [DecidableEq α] [DecidableEq β] (E : Finset α) (g : α → β) (b : β) :
    marg (condUnif E) g b = ((E.filter (fun a => g a = b)).card : ℝ) / E.card := by
  rw [marg_eq_sum_ite]
  simp only [condUnif]
  have : ∀ a, (if g a = b then (if a ∈ E then (E.card : ℝ)⁻¹ else 0) else 0)
      = if a ∈ E.filter (fun a => g a = b) then (E.card : ℝ)⁻¹ else 0 := by
    intro a; by_cases h1 : g a = b <;> by_cases h2 : a ∈ E <;> simp [h1, h2]
  rw [Finset.sum_congr rfl (fun a _ => this a), ← Finset.sum_filter, Finset.filter_mem_eq_inter,
    Finset.univ_inter, Finset.sum_const, nsmul_eq_mul, div_eq_mul_inv]

theorem isLaw_condUnif [DecidableEq α] (E : Finset α) (hE : E.Nonempty) : IsLaw (condUnif E) := by
  refine ⟨fun a => ?_, ?_⟩
  · unfold condUnif; split_ifs <;> positivity
  · simp only [condUnif]
    rw [← Finset.sum_filter, Finset.filter_mem_eq_inter, Finset.univ_inter, Finset.sum_const,
      nsmul_eq_mul]
    have : (E.card : ℝ) ≠ 0 := by exact_mod_cast hE.card_pos.ne'
    field_simp

/-- `RB-1a`: conservation, reused from `PrepRegressBudget`. -/
theorem relEnt_evolve_unif' [DecidableEq α] (φ : Equiv.Perm α) (p : α → ℝ) (t : ℤ) :
    relEnt (evolve φ t p) (unif α) = relEnt p (unif α) :=
  relEnt_evolve_unif φ p t

/-- `RB-1b`. -/
theorem relEnt_nonneg {α : Type*} [Fintype α] (p : α → ℝ) (hp : IsLaw p) : 0 ≤ relEnt p (unif α) := by
  classical
  haveI := nonempty_of_isLaw hp
  rw [relEnt_unif p hp.1 hp.2]
  linarith [entropy_le_log_card p hp.1 hp.2]

/-- `RB-1c`: data processing under a balanced map. -/
theorem relEnt_marg_le {α β : Type*} [Fintype α] [Fintype β] [DecidableEq β] (p : α → ℝ) (g : α → β)
    (hp : IsLaw p) (hg : Balanced g) : relEnt (marg p g) (unif β) ≤ relEnt p (unif α) := by
  classical
  haveI := nonempty_of_isLaw hp
  obtain ⟨a₀⟩ := (inferInstance : Nonempty α)
  haveI : Nonempty β := ⟨g a₀⟩
  have hA : (0 : ℝ) < Fintype.card α := by exact_mod_cast Fintype.card_pos
  have hB : (0 : ℝ) < Fintype.card β := by exact_mod_cast Fintype.card_pos
  set m := marg p g with hm
  have hmlaw := isLaw_marg hp g
  set q : α → ℝ := fun a => unif α a * (m (g a) * Fintype.card β) with hq
  have hqsum : ∑ a, q a = ∑ a, p a := by
    have h := sum_mul_comp (unif α) g (fun b => m b * Fintype.card β)
    simp only [hq]
    rw [h, hg, hp.2]
    simp only [unif]
    rw [show (∑ b, (Fintype.card β : ℝ)⁻¹ * (m b * Fintype.card β)) = ∑ b, m b by
      refine Finset.sum_congr rfl fun b _ => ?_; field_simp, hmlaw.2]
  have hpos : ∀ a, 0 < p a → 0 < q a := by
    intro a ha
    have h1 : p a ≤ m (g a) := le_marg_apply hp.1 g a
    simp only [hq, unif]
    exact mul_pos (inv_pos.2 hA) (mul_pos (lt_of_lt_of_le ha h1) hB)
  have hqn : ∀ a, 0 ≤ q a := by
    intro a; simp only [hq, unif]
    exact mul_nonneg (inv_nonneg.2 hA.le) (mul_nonneg (hmlaw.1 _) hB.le)
  have hgibbs := sum_mul_log_le p q hp.1 hqn hqsum.le hpos
  have hlog : ∀ a, p a * Real.log (q a)
      = p a * Real.log (m (g a)) + p a * (Real.log (Fintype.card β) - Real.log (Fintype.card α)) := by
    intro a
    rcases eq_or_lt_of_le (hp.1 a) with h0 | hpa
    · rw [← h0]; simp
    · have hm' : 0 < m (g a) := lt_of_lt_of_le hpa (le_marg_apply hp.1 g a)
      simp only [hq, unif]
      rw [Real.log_mul (inv_pos.2 hA).ne' (mul_pos hm' hB).ne', Real.log_mul hm'.ne' hB.ne',
        Real.log_inv]
      ring
  rw [Finset.sum_congr rfl (fun a _ => hlog a), Finset.sum_add_distrib, ← Finset.sum_mul, hp.2,
    one_mul, sum_mul_comp p g (fun b => Real.log (m b)), sum_mul_log_eq_neg_entropy,
    sum_mul_log_eq_neg_entropy] at hgibbs
  rw [relEnt_unif m hmlaw.1 hmlaw.2, relEnt_unif p hp.1 hp.2]
  linarith

/-- `RB-1d`. -/
theorem balanced_comp {α β γ : Type*} [Fintype α] [Fintype β] [Fintype γ] [DecidableEq β] [DecidableEq γ]
    (g : α → β) (h : β → γ) (hg : Balanced g) (hh : Balanced h) : Balanced (h ∘ g) := by
  classical
  unfold Balanced at *
  rw [← marg_marg, hg, hh]

/-- `RB-1e`. -/
theorem relEnt_condUnif {α : Type*} [Fintype α] [DecidableEq α] (E : Finset α) (hE : E.Nonempty) :
    relEnt (condUnif E) (unif α) = Real.log (Fintype.card α / E.card) := by
  have hE' : (0 : ℝ) < E.card := by exact_mod_cast hE.card_pos
  simp only [relEnt, condUnif, unif]
  have : ∀ a, (if a ∈ E then (E.card : ℝ)⁻¹ else 0)
      * Real.log ((if a ∈ E then (E.card : ℝ)⁻¹ else 0) / (Fintype.card α : ℝ)⁻¹)
      = if a ∈ E then (E.card : ℝ)⁻¹ * Real.log (Fintype.card α / E.card) else 0 := by
    intro a
    by_cases ha : a ∈ E
    · simp only [ha, if_true]; congr 1; rw [div_inv_eq_mul]; ring_nf
    · simp [ha]
  rw [Finset.sum_congr rfl (fun a _ => this a), ← Finset.sum_filter, Finset.filter_mem_eq_inter,
    Finset.univ_inter, Finset.sum_const, nsmul_eq_mul, ← mul_assoc, mul_inv_cancel₀ hE'.ne',
    one_mul]

end Tools

/-! ### Balanced maps -/

section BalancedMaps

variable {α β γ δ : Type*} [Fintype α] [Fintype β] [Fintype γ] [Fintype δ]

theorem balanced_of_eq [DecidableEq β] {g g' : α → β} (h : g = g') (hg : Balanced g) :
    Balanced g' := h ▸ hg

/-- A bijection is balanced. -/
theorem balanced_equiv [DecidableEq β] (e : α ≃ β) : Balanced e := by
  classical
  funext b
  rw [marg_unif_apply]
  have hfib : Finset.univ.filter (fun a => e a = b) = {e.symm b} := by
    ext a; simp [← Equiv.eq_symm_apply]
  rw [hfib, Finset.card_singleton, Fintype.card_congr e]
  simp [unif]

/-- The first projection is balanced when the second factor is inhabited. -/
theorem balanced_fst [DecidableEq β] [Nonempty γ] : Balanced (Prod.fst : β × γ → β) := by
  classical
  funext b
  rw [marg_unif_apply]
  have hfib : Finset.univ.filter (fun x : β × γ => x.1 = b) = {b} ×ˢ Finset.univ := by
    ext x; simp [Prod.ext_iff, eq_comm]
  have hγ : (Fintype.card γ : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  rw [hfib, Finset.card_product, Finset.card_singleton, Finset.card_univ, Fintype.card_prod]
  simp only [unif, Nat.cast_mul, one_mul]
  field_simp

/-- A map between subsingletons out of an inhabited type is balanced. -/
theorem balanced_of_subsingleton [DecidableEq β] [Subsingleton β] [Nonempty α] (g : α → β) :
    Balanced g := by
  classical
  obtain ⟨a₀⟩ := (inferInstance : Nonempty α)
  haveI : Unique β := uniqueOfSubsingleton (g a₀)
  funext b
  rw [marg_unif_apply]
  have hfib : Finset.univ.filter (fun a => g a = b) = Finset.univ := by
    ext a; simp [Subsingleton.elim (g a) b]
  have hα : (Fintype.card α : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  rw [hfib, Finset.card_univ, div_self hα]
  simp [unif]

/-- Balancedness from bijective slices: if `α ≃ β × γ` and, for each `z`, the slice
`u ↦ g (e.symm (u, z))` is a bijection `β → δ`, then `g` is balanced. -/
theorem balanced_of_slices [DecidableEq δ] [Nonempty γ] (g : α → δ) (e : α ≃ β × γ)
    (hbij : ∀ z, Function.Bijective (fun u => g (e.symm (u, z)))) : Balanced g := by
  classical
  obtain ⟨z₀⟩ := (inferInstance : Nonempty γ)
  have hcard : Fintype.card β = Fintype.card δ := Fintype.card_of_bijective (hbij z₀)
  have hE : Function.Bijective (fun a => (g a, (e a).2)) := by
    rw [Fintype.bijective_iff_injective_and_card]
    refine ⟨fun a a' h => ?_, ?_⟩
    · simp only [Prod.mk.injEq] at h
      obtain ⟨h1, h2⟩ := h
      have ha : e.symm ((e a).1, (e a).2) = a := by simp
      have ha' : e.symm ((e a').1, (e a).2) = a' := by rw [h2]; simp
      have hu : (e a).1 = (e a').1 := (hbij (e a).2).1 (by simp only; rw [ha, ha']; exact h1)
      apply e.injective
      exact Prod.ext hu h2
    · rw [Fintype.card_congr e, Fintype.card_prod, Fintype.card_prod, hcard]
  set E := Equiv.ofBijective _ hE
  have hg : g = Prod.fst ∘ E := by funext a; simp [E]
  rw [hg]
  exact balanced_comp E Prod.fst (balanced_equiv E) balanced_fst

/-- Fibre counts of a balanced map. -/
theorem card_fibre_of_balanced [DecidableEq β] {g : α → β} (hg : Balanced g) (b : β) :
    ((Finset.univ.filter (fun a => g a = b)).card : ℝ) = Fintype.card α / Fintype.card β := by
  classical
  have h := congrFun hg b
  rw [marg_unif_apply] at h
  simp only [unif] at h
  rcases Nat.eq_zero_or_pos (Fintype.card α) with h0 | hpos
  · have : Finset.univ.filter (fun a => g a = b) = ∅ := by
      rw [Fintype.card_eq_zero_iff] at h0
      ext a; exact h0.elim a
    simp [this, h0]
  · have hα : (Fintype.card α : ℝ) ≠ 0 := by exact_mod_cast hpos.ne'
    field_simp at h ⊢
    linarith

/-- Counting preimages of a set under a balanced map. -/
theorem card_preimage_of_balanced [DecidableEq β] {g : α → β} (hg : Balanced g) (S : Finset β) :
    ((Finset.univ.filter (fun a => g a ∈ S)).card : ℝ)
      = Fintype.card α * S.card / Fintype.card β := by
  classical
  have h : (Finset.univ.filter (fun a => g a ∈ S)).card
      = ∑ b ∈ S, (Finset.univ.filter (fun a => g a = b)).card := by
    rw [Finset.card_eq_sum_card_fiberwise (f := g) (t := S)]
    · refine Finset.sum_congr rfl fun b hb => ?_
      congr 1; ext a; simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      exact ⟨fun h => h.2, fun h => ⟨h ▸ hb, h⟩⟩
    · intro a ha; exact (Finset.mem_filter.1 ha).2
  rw [h, Nat.cast_sum, Finset.sum_congr rfl (fun b _ => card_fibre_of_balanced hg b),
    Finset.sum_const, nsmul_eq_mul]
  ring

/-- Balancedness from fibre counts. -/
theorem balanced_of_card [DecidableEq β] [Nonempty α] (g : α → β)
    (h : ∀ b, (Finset.univ.filter (fun a => g a = b)).card * Fintype.card β = Fintype.card α) :
    Balanced g := by
  classical
  funext b
  rw [marg_unif_apply]
  have hb := h b
  have hβ : Fintype.card β ≠ 0 := by
    intro h0; rw [h0, mul_zero] at hb; exact Fintype.card_ne_zero hb.symm
  have hα : (Fintype.card α : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have hβ' : (Fintype.card β : ℝ) ≠ 0 := by exact_mod_cast hβ
  have hb' : ((Finset.univ.filter (fun a => g a = b)).card : ℝ) * Fintype.card β
      = Fintype.card α := by exact_mod_cast hb
  simp only [unif]
  field_simp
  linarith

end BalancedMaps

/-! ### Region readouts; `RB-1d` for restriction -/

section Regions

variable {ι Q : Type} [DecidableEq ι] [Fintype Q] [DecidableEq Q]

/-- Restriction of a global configuration to a region is balanced. -/
theorem balanced_glob [Fintype ι] [Nonempty Q] (Λ : Finset ι) :
    Balanced (glob Λ : (ι → Q) → Conf Λ Q) := by
  classical
  refine balanced_of_slices _ (Equiv.piEquivPiSubtypeProd (fun i => i ∈ Λ) (fun _ => Q)) ?_
  intro z
  have : (fun u => glob Λ ((Equiv.piEquivPiSubtypeProd (fun i => i ∈ Λ) (fun _ => Q)).symm (u, z)))
      = fun u => u := by
    funext u x
    simp [glob, Equiv.piEquivPiSubtypeProd_symm_apply, x.2]
  rw [this]
  exact Function.bijective_id

/-- `RB-1d`, restriction between regions (with `Q` inhabited; see the result record). -/
theorem balanced_restrict {ι Q : Type} [DecidableEq ι] [Fintype Q] [DecidableEq Q] [Nonempty Q]
    {A B : Finset ι} (hAB : A ⊆ B) :
    Balanced (confRestrict (Q := Q) hAB) := by
  classical
  refine balanced_of_slices _
    (Equiv.piEquivPiSubtypeProd (fun x : ↥B => x.1 ∈ A) (fun _ => Q)) ?_
  intro z
  rw [Function.bijective_iff_has_inverse]
  refine ⟨fun v y => v ⟨y.1.1, y.2⟩, fun u => ?_, fun v => ?_⟩
  · funext y
    simp [confRestrict, Equiv.piEquivPiSubtypeProd_symm_apply, y.2]
  · funext x
    simp [confRestrict, Equiv.piEquivPiSubtypeProd_symm_apply, x.2]

/-- Without an inhabited alphabet the restriction need not be balanced. -/
theorem restrict_unbalanced_empty :
    ¬ Balanced (confRestrict (Q := Empty) (Finset.empty_subset ({0} : Finset (Fin 1)))) := by
  intro h
  have h1 := congrFun h (fun x => absurd x.2 (Finset.notMem_empty _))
  rw [marg_unif_apply] at h1
  simp [unif] at h1

end Regions

/-! ### Controls `RB-3b`, `RB-3b'`, `RB-3c`(i) -/

section ControlsExplanations

/-- `RB-3b`: representing a law by conditioning costs at least its max-divergence. -/
theorem cond_cost {Ω A : Type} [Fintype Ω] [Fintype A] [DecidableEq Ω] [DecidableEq A] (E : Finset (Ω × A)) (hE : E.Nonempty) :
  let P := marg (condUnif E) Prod.fst
  relEnt P (unif Ω) ≤ Real.log (Fintype.card Ω * ⨆ x, P x) ∧
  Real.log (Fintype.card Ω * ⨆ x, P x) ≤ Real.log (Fintype.card Ω * Fintype.card A / E.card) := by
  classical
  intro P
  have hlaw : IsLaw P := isLaw_marg (isLaw_condUnif E hE) Prod.fst
  haveI := nonempty_of_isLaw hlaw
  have hΩ : (0 : ℝ) < Fintype.card Ω := by exact_mod_cast Fintype.card_pos
  have hEc : (0 : ℝ) < E.card := by exact_mod_cast Finset.card_pos.2 hE
  have hbdd : BddAbove (Set.range P) := Finite.bddAbove_range P
  have hle : ∀ x, P x ≤ ⨆ x, P x := fun x => le_ciSup hbdd x
  obtain ⟨x₀, hx₀⟩ := exists_of_total hlaw.2
  have hMpos : 0 < ⨆ x, P x := lt_of_lt_of_le (lt_of_le_of_ne (hlaw.1 x₀) (Ne.symm hx₀)) (hle x₀)
  refine ⟨?_, ?_⟩
  · have hterm : ∀ x, P x * Real.log (P x / unif Ω x)
        ≤ P x * Real.log (Fintype.card Ω * ⨆ x, P x) := by
      intro x
      rcases eq_or_lt_of_le (hlaw.1 x) with h0 | hpos
      · rw [← h0]; simp
      · apply mul_le_mul_of_nonneg_left _ hpos.le
        apply Real.log_le_log (by simp only [unif]; positivity)
        simp only [unif, div_inv_eq_mul]
        rw [mul_comm]
        exact mul_le_mul_of_nonneg_left (hle x) hΩ.le
    calc relEnt P (unif Ω) ≤ ∑ x, P x * Real.log (Fintype.card Ω * ⨆ x, P x) :=
          Finset.sum_le_sum fun x _ => hterm x
      _ = Real.log (Fintype.card Ω * ⨆ x, P x) := by rw [← Finset.sum_mul, hlaw.2, one_mul]
  · apply Real.log_le_log (mul_pos hΩ hMpos)
    rw [mul_div_assoc]
    apply mul_le_mul_of_nonneg_left _ hΩ.le
    apply ciSup_le
    intro x
    simp only [P]
    rw [marg_condUnif_apply]
    apply div_le_div_of_nonneg_right _ hEc.le
    have : E.filter (fun s => s.1 = x) ⊆ ({x} : Finset Ω) ×ˢ (Finset.univ : Finset A) := by
      intro s hs
      simp only [Finset.mem_filter] at hs
      rw [Finset.mem_product, Finset.mem_singleton]
      exact ⟨hs.2, Finset.mem_univ _⟩
    have h2 := Finset.card_le_card this
    rw [Finset.card_product, Finset.card_singleton, one_mul, Finset.card_univ] at h2
    exact_mod_cast h2

theorem card_fin_filter_lt (M k : ℕ) (h : k ≤ M) :
    (Finset.univ.filter (fun a : Fin M => (a : ℕ) < k)).card = k := by
  have : (Finset.univ.filter (fun a : Fin M => (a : ℕ) < k)).map Fin.valEmbedding
      = Finset.range k := by
    ext j
    simp only [Finset.mem_map, Finset.mem_filter, Finset.mem_univ, true_and,
      Fin.valEmbedding_apply, Finset.mem_range]
    constructor
    · rintro ⟨a, ha, rfl⟩; exact ha
    · intro hj; exact ⟨⟨j, by omega⟩, hj, rfl⟩
  rw [← Finset.card_map Fin.valEmbedding, this, Finset.card_range]

/-- `RB-3b'`: the conditioning cost is attained for every rational law. -/
theorem cond_cost_attained {Ω : Type} [Fintype Ω] [DecidableEq Ω] (n : Ω → ℕ) (hn : 0 < ∑ x, n x) :
  ∃ E : Finset (Ω × Fin (Finset.univ.sup n)), E.Nonempty ∧
    (∀ x, marg (condUnif E) Prod.fst x = n x / ∑ y, n y) ∧
    Real.log (Fintype.card Ω * ⨆ x, marg (condUnif E) Prod.fst x)
      = Real.log (Fintype.card Ω * Fintype.card (Fin (Finset.univ.sup n)) / E.card) := by
  classical
  set M := Finset.univ.sup n
  set E := Finset.univ.filter (fun s : Ω × Fin M => (s.2 : ℕ) < n s.1)
  have hfib : ∀ x, (E.filter (fun s => s.1 = x)).card = n x := by
    intro x
    have : E.filter (fun s => s.1 = x)
        = ({x} : Finset Ω) ×ˢ (Finset.univ.filter (fun a : Fin M => (a : ℕ) < n x)) := by
      ext s
      simp only [E, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_product,
        Finset.mem_singleton]
      constructor
      · rintro ⟨h1, rfl⟩; exact ⟨rfl, h1⟩
      · rintro ⟨rfl, h1⟩; exact ⟨h1, rfl⟩
    rw [this, Finset.card_product, Finset.card_singleton, one_mul,
      card_fin_filter_lt M (n x) (Finset.le_sup (Finset.mem_univ x))]
  have hcard : E.card = ∑ x, n x := by
    rw [Finset.card_eq_sum_card_fiberwise (f := Prod.fst) (t := Finset.univ)
      (fun _ _ => Finset.mem_univ _)]
    exact Finset.sum_congr rfl fun x _ => hfib x
  have hEne : E.Nonempty := by rw [← Finset.card_pos, hcard]; exact hn
  have hS : (0 : ℝ) < ∑ x, (n x : ℝ) := by exact_mod_cast hn
  have hP : ∀ x, marg (condUnif E) Prod.fst x = n x / ∑ y, n y := by
    intro x
    rw [marg_condUnif_apply, hfib, hcard, Nat.cast_sum]
  refine ⟨E, hEne, hP, ?_⟩
  congr 1
  have huniv : (Finset.univ : Finset Ω).Nonempty := by
    rw [Finset.univ_nonempty_iff]
    obtain ⟨x, -, -⟩ := Finset.exists_ne_zero_of_sum_ne_zero hn.ne'
    exact ⟨x⟩
  haveI : Nonempty Ω := Finset.univ_nonempty_iff.1 huniv
  obtain ⟨x₀, -, hx₀⟩ := Finset.exists_mem_eq_sup Finset.univ huniv n
  have hsup : (⨆ x, marg (condUnif E) Prod.fst x) = (M : ℝ) / ∑ y, (n y : ℝ) := by
    simp only [hP]
    apply le_antisymm
    · apply ciSup_le
      intro x
      push_cast
      exact div_le_div_of_nonneg_right (by exact_mod_cast Finset.le_sup (Finset.mem_univ x))
        hS.le
    · have := le_ciSup (Finite.bddAbove_range (fun x => (n x : ℝ) / ∑ y, (n y : ℝ))) x₀
      push_cast at this ⊢
      rw [show (M : ℝ) = n x₀ by exact_mod_cast hx₀]
      exact this
  rw [hsup, hcard, Fintype.card_fin]
  push_cast
  ring

/-- `RB-3c`(i): an invariant law fixes every readout law, for every time and setting. -/
theorem invariant_readout {S Y : Type} [Fintype S] [DecidableEq Y] (φ : Equiv.Perm S) (μ : S → ℝ)
    (hinv : ∀ s, μ (φ s) = μ s) (r : S → Y) (t : ℤ) : marg (evolve φ t μ) r = marg μ r := by
  classical
  have h : evolve φ t μ = μ := by
    funext s
    simp only [evolve, push]
    have := invariant_zpow μ φ hinv t ((φ ^ t)⁻¹ s)
    rw [perm_apply_inv] at this
    exact this.symm
  rw [h]

end ControlsExplanations

/-! ### Control `RB-4a` -/

section ReversalControl

open OIBridge.SecondOrderCircuit

variable {ι V : Type} [DecidableEq ι] [AddCommGroup V]

/-- `RB-4a`: the update is reversed by conjugation with the swap layer (from
`leapEquiv_symm_apply`). -/
theorem leap_reversal (F : (ι → V) → (ι → V)) :
    (swapEquiv : Equiv.Perm (ι → V × V)) * leapEquiv F * swapEquiv = (leapEquiv F)⁻¹ := by
  ext x i
  · simp [Equiv.Perm.mul_apply, Equiv.Perm.inv_def, leapEquiv_symm_apply, swapEquiv]
  · simp [Equiv.Perm.mul_apply, Equiv.Perm.inv_def, leapEquiv_symm_apply, swapEquiv]

theorem swap_leap_zpow (F : (ι → V) → (ι → V)) (n : ℤ) (x : ι → V × V) :
    swapLayer ((leapEquiv F ^ (-n)) x) = (leapEquiv F ^ n) (swapLayer x) := by
  have hS : (swapEquiv : Equiv.Perm (ι → V × V))⁻¹ = swapEquiv := by
    ext y i <;> simp [Equiv.Perm.inv_def, swapEquiv]
  have h := leap_reversal F
  have hc : ((swapEquiv : Equiv.Perm (ι → V × V)) * leapEquiv F * swapEquiv⁻¹) ^ (-n)
      = swapEquiv * leapEquiv F ^ (-n) * swapEquiv⁻¹ := conj_zpow
  rw [hS, h, inv_zpow', neg_neg] at hc
  have := congrArg (fun f : Equiv.Perm (ι → V × V) => f (swapLayer x)) hc
  simp only [Equiv.Perm.mul_apply] at this
  rw [this]
  simp [swapEquiv]

end ReversalControl

/-! ### Auxiliary lemmas for the countercontrols and targets -/

section Aux

theorem nonempty_fibre_of_balanced {α β : Type*} [Fintype α] [Fintype β] [DecidableEq β]
    {g : α → β} (hg : Balanced g) (b : β) : (Finset.univ.filter (fun a => g a = b)).Nonempty := by
  classical
  have hβ : (0 : ℝ) < Fintype.card β := by
    have : Nonempty β := ⟨b⟩
    exact_mod_cast Fintype.card_pos
  have h := congrFun hg b
  rw [Finset.nonempty_iff_ne_empty]
  intro he
  rw [marg, he, Finset.sum_empty] at h
  simp only [unif] at h
  exact (inv_pos.2 hβ).ne' h.symm

theorem nonempty_of_balanced {α β : Type*} [Fintype α] [Fintype β] [DecidableEq β] [Nonempty β]
    {g : α → β} (hg : Balanced g) : Nonempty α := by
  obtain ⟨b⟩ := (inferInstance : Nonempty β)
  obtain ⟨a, -⟩ := nonempty_fibre_of_balanced hg b
  exact ⟨a⟩

/-- The conditioned uniform law on a fibre of a balanced map. -/
theorem relEnt_condUnif_fibre {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α]
    [DecidableEq β] {g : α → β} (hg : Balanced g) (b : β) :
    relEnt (condUnif (Finset.univ.filter (fun a => g a = b))) (unif α)
      = Real.log (Fintype.card β) := by
  have hF := nonempty_fibre_of_balanced hg b
  have hα : (0 : ℝ) < Fintype.card α := by
    obtain ⟨a, -⟩ := hF
    have : Nonempty α := ⟨a⟩
    exact_mod_cast Fintype.card_pos
  have hβ : (0 : ℝ) < Fintype.card β := by
    have : Nonempty β := ⟨b⟩
    exact_mod_cast Fintype.card_pos
  rw [relEnt_condUnif _ hF, card_fibre_of_balanced hg b]
  congr 1
  field_simp

theorem marg_condUnif_fibre {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]
    (g : α → β) (b : β) (hF : (Finset.univ.filter (fun a => g a = b)).Nonempty) :
    marg (condUnif (Finset.univ.filter (fun a => g a = b))) g
      = fun z => if z = b then 1 else 0 := by
  funext z
  rw [marg_condUnif_apply]
  have hc : ((Finset.univ.filter (fun a => g a = b)).card : ℝ) ≠ 0 := by
    exact_mod_cast hF.card_pos.ne'
  by_cases hz : z = b
  · subst hz
    rw [Finset.filter_filter]
    simp only [and_self, if_true]
    exact div_self hc
  · have : (Finset.univ.filter (fun a => g a = b)).filter (fun a => g a = z) = ∅ := by
      ext a; simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.notMem_empty,
        iff_false, not_and]
      intro h1 h2; exact hz (h2 ▸ h1)
    rw [this]; simp [hz]

/-- A law supported on `S` has departure at least `log (|Z| / |S|)`. -/
theorem relEnt_ge_of_support {Z : Type*} [Fintype Z] [DecidableEq Z] (q : Z → ℝ) (hq : IsLaw q)
    (S : Finset Z) (hS : S.Nonempty) (hsupp : ∀ z, q z ≠ 0 → z ∈ S) :
    Real.log (Fintype.card Z / S.card) ≤ relEnt q (unif Z) := by
  haveI := nonempty_of_isLaw hq
  have hZ : (0 : ℝ) < Fintype.card Z := by exact_mod_cast Fintype.card_pos
  have hSc : (0 : ℝ) < S.card := by exact_mod_cast Finset.card_pos.2 hS
  have hlaw := isLaw_condUnif S hS
  have hgibbs := sum_mul_log_le q (condUnif S) hq.1 hlaw.1 (by rw [hlaw.2, hq.2])
    (fun z hz => by
      have := hsupp z hz.ne'
      simp only [condUnif, this, if_true]; positivity)
  have hleft : ∑ z, q z * Real.log (condUnif S z) = -Real.log S.card := by
    have : ∀ z, q z * Real.log (condUnif S z) = q z * (-Real.log S.card) := by
      intro z
      by_cases hz : q z = 0
      · simp [hz]
      · simp [condUnif, hsupp z hz, Real.log_inv]
    rw [Finset.sum_congr rfl (fun z _ => this z), ← Finset.sum_mul, hq.2, one_mul]
  rw [hleft, sum_mul_log_eq_neg_entropy] at hgibbs
  rw [relEnt_unif q hq.1 hq.2, Real.log_div hZ.ne' hSc.ne']
  linarith

theorem marg_condUnif_const {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]
    (E : Finset α) (hE : E.Nonempty) (r : α → β) (y₀ : β) (hc : ∀ x ∈ E, r x = y₀) :
    marg (condUnif E) r = fun z => if z = y₀ then 1 else 0 := by
  funext z
  rw [marg_condUnif_apply]
  have hc' : (E.card : ℝ) ≠ 0 := by exact_mod_cast (Finset.card_pos.2 hE).ne'
  by_cases hz : z = y₀
  · subst hz
    rw [Finset.filter_true_of_mem hc, if_pos rfl, div_self hc']
  · rw [Finset.filter_false_of_mem (fun x hx h => hz (h.symm.trans (hc x hx))), if_neg hz]
    simp

theorem marg_const {α β : Type*} [Fintype α] [Fintype β] [DecidableEq β] (p : α → ℝ) (hp : IsLaw p)
    (y₀ : β) : marg p (fun _ => y₀) = fun z => if z = y₀ then 1 else 0 := by
  funext z
  rw [marg_eq_sum_ite]
  by_cases hz : z = y₀
  · subst hz; simp [hp.2]
  · simp [Ne.symm hz, hz]

/-- Two support points with different readouts rule out readiness. -/
theorem not_ready_of_two {α β : Type*} [Fintype α] [Fintype β] [DecidableEq β] {p : α → ℝ} (hp : IsLaw p)
    (r : α → β) (a b : α) (ha : p a ≠ 0) (hb : p b ≠ 0) (hab : r a ≠ r b) : ¬ ExactlyReady p r := by
  rintro ⟨y, hy⟩
  have h1 : r a = y := by
    by_contra h
    have := marg_eq_zero_of hp.1 r (b := r a) (by rw [hy]; simp [h]) a rfl
    exact ha this
  have h2 : r b = y := by
    by_contra h
    have := marg_eq_zero_of hp.1 r (b := r b) (by rw [hy]; simp [h]) b rfl
    exact hb this
  exact hab (h1.trans h2.symm)

theorem marg_congr_on {α β : Type*} [Fintype α] [Fintype β] [DecidableEq β] {p : α → ℝ} {r r' : α → β}
    (h : ∀ x, p x ≠ 0 → r x = r' x) : marg p r = marg p r' := by
  funext b
  rw [marg_eq_sum_ite, marg_eq_sum_ite]
  refine Finset.sum_congr rfl fun x _ => ?_
  by_cases hx : p x = 0
  · simp [hx]
  · rw [h x hx]

/-- Conditioning on one coordinate of a jointly balanced pair leaves the other uniform. -/
theorem marg_condUnif_joint {α Z W : Type} [Fintype α] [Fintype Z] [Fintype W] [DecidableEq α]
    [DecidableEq Z] [DecidableEq W] [Nonempty W] (u : α → Z) (w : α → W)
    (hj : Balanced (fun a => (u a, w a))) (z : Z) :
    marg (condUnif (Finset.univ.filter (fun a => u a = z))) w = unif W := by
  classical
  obtain ⟨w₀⟩ := (inferInstance : Nonempty W)
  have hu : Balanced u := by
    have : u = Prod.fst ∘ (fun a => (u a, w a)) := rfl
    rw [this]; exact balanced_comp _ _ hj balanced_fst
  haveI : Nonempty α := by
    obtain ⟨a, -⟩ := nonempty_fibre_of_balanced hj (z, w₀)
    exact ⟨a⟩
  haveI : Nonempty Z := ⟨z⟩
  have hα : (0 : ℝ) < Fintype.card α := by exact_mod_cast Fintype.card_pos
  have hZ : (0 : ℝ) < Fintype.card Z := by exact_mod_cast Fintype.card_pos
  have hW : (0 : ℝ) < Fintype.card W := by exact_mod_cast Fintype.card_pos
  funext v
  rw [marg_condUnif_apply, Finset.filter_filter]
  have hff : Finset.univ.filter (fun a => u a = z ∧ w a = v)
      = Finset.univ.filter (fun a => (u a, w a) = (z, v)) := by
    ext a; simp [Prod.ext_iff]
  rw [hff, card_fibre_of_balanced hj (z, v), card_fibre_of_balanced hu z, Fintype.card_prod]
  simp only [unif, Nat.cast_mul]
  field_simp

theorem balanced_tuple {ι Y : Type} [Fintype ι] [DecidableEq ι] [Fintype Y] [DecidableEq Y]
    [Nonempty Y] {k : ℕ} (s : Fin k → ι) (hs : Function.Injective s) :
    Balanced (fun x : ι → Y => fun j => x (s j)) := by
  classical
  refine balanced_of_slices _ (Equiv.piEquivPiSubtypeProd (fun i => i ∈ Set.range s) (fun _ => Y)) ?_
  intro z
  have : (fun u => fun j =>
      ((Equiv.piEquivPiSubtypeProd (fun i => i ∈ Set.range s) (fun _ => Y)).symm (u, z)) (s j))
      = Equiv.arrowCongr (Equiv.ofInjective s hs).symm (Equiv.refl Y) := by
    funext u j
    simp [Equiv.piEquivPiSubtypeProd_symm_apply, Equiv.arrowCongr_apply]
  rw [this]
  exact Equiv.bijective _

end Aux

section Eval

variable {Y : Type} [Fintype Y] [DecidableEq Y]

/-- Evaluation at one coordinate is balanced. -/
theorem balanced_eval [Nonempty Y] {κ : Type} [Fintype κ] [DecidableEq κ] (j : κ) :
    Balanced (fun v : κ → Y => v j) := by
  classical
  refine balanced_of_slices _ (Equiv.funSplitAt j Y) ?_
  intro z
  have : (fun u => ((Equiv.funSplitAt j Y).symm (u, z)) j) = fun u => u := by
    funext u; simp [Equiv.funSplitAt_symm_apply]
  rw [this]; exact Function.bijective_id

end Eval

/-! ### Countercontrols -/

section Counter

/-! `X-1`: the cone is the update's own. -/

/-- `X-1`: the half-turn on `ZMod 4` sites, with the law fixing site `2`. -/
def halfTurn (x : ZMod 4 → Bool) : ZMod 4 → Bool := fun i => x (i + 2)

def fixSite2 : Finset (ZMod 4 → Bool) := Finset.univ.filter (fun x => x 2 = false)

theorem x1_ready : ExactlyReady (condUnif fixSite2) (fun x => glob {0} (halfTurn x)) := by
  refine ⟨fun _ => false, marg_condUnif_const _ ⟨fun _ => false, by decide⟩ _ _ ?_⟩
  intro x hx
  funext i
  have hi : (i : ZMod 4) = 0 := Finset.mem_singleton.1 i.2
  simp only [fixSite2, Finset.mem_filter, Finset.mem_univ, true_and] at hx
  simp [glob, halfTurn, hi, hx]

theorem x1_ball_uniform :
    marg (condUnif fixSite2) (glob {3, 0, 1}) = unif (Conf ({3, 0, 1} : Finset (ZMod 4)) Bool) := by
  funext z
  rw [marg_condUnif_apply]
  have h1 : ∀ z : Conf ({3, 0, 1} : Finset (ZMod 4)) Bool,
      (fixSite2.filter (fun x => glob {3, 0, 1} x = z)).card = 1 := by decide
  have h2 : fixSite2.card = 8 := by decide
  have h3 : Fintype.card (Conf ({3, 0, 1} : Finset (ZMod 4)) Bool) = 8 := by decide
  rw [h1, h2]
  simp [unif, h3]

/-- The nearest-neighbour ball does not carry a coupling graph of the half-turn. -/
theorem x1_not_nn : ¬ DependsOnlyOn (fun s : ZMod 4 → Bool => halfTurn s 0) {3, 0, 1} := by
  intro h
  have := h (fun _ => false) (fun i => decide (i = 2)) (by decide)
  simp [halfTurn] at this

/-! `X-2`: bijectivity. -/

/-- `X-2`: the reset makes every region ready from the uniform law. -/
theorem x2_reset_ready {ι : Type} [DecidableEq ι] [Fintype ι] (R : Finset ι) :
    ExactlyReady (unif (ι → Bool)) (fun x => glob R ((fun _ _ => false : (ι → Bool) → ι → Bool) x)) :=
  ⟨_, marg_const _ isLaw_unif _⟩

theorem x2_reset_not_injective :
    ¬ Function.Injective (fun _ => fun _ => false : (Fin 1 → Bool) → Fin 1 → Bool) := by
  intro h
  have := congrFun (h (a₁ := fun _ => true) (a₂ := fun _ => false) rfl) 0
  simp at this

/-! `X-3`: departure in the cone without readiness. -/

section X3

open OIBridge.SecondOrderCircuit OIBridge.SecondOrderLayer OIBridge.SecondOrderDrive
  OIBridge.SubstratumInterfaceAudit

/-- `X-3`, the pair at site `0` after one step, with site `1` fixed at `(0, 0)`. -/
theorem x3_pair (x : (Fin 1 → ZMod 6) → ZMod 2 × ZMod 2) (h1 : x (fun _ => 1) = (0, 0)) :
    leap (waveF 1 6 2 1) x (fun _ => 0) = ((x (fun _ => 0)).2, (x (fun _ => 5)).2 - (x (fun _ => 0)).1) := by
  simp only [leap_apply, waveF, curOf, dir, Fintype.sum_prod_type]
  simp
  have e1 : (fun _ : Fin 1 => (0 : ZMod 6)) + Pi.single 0 1 = fun _ => 1 := by
    funext i; fin_cases i; rfl
  have e5 : (fun _ : Fin 1 => (0 : ZMod 6)) + -Pi.single 0 1 = fun _ => 5 := by
    funext i; fin_cases i; rfl
  rw [e1, e5, h1]
  simp

/-- Site `1` lies in site `0`'s one-step cone. -/
theorem x3_in_cone : (fun _ => (1 : ZMod 6)) ∈
    ball (leapFiniteRange (waveRule 1 6 2 1)).toCouplingGraph {fun _ => (0 : ZMod 6)} 1 := by
  rw [ball_succ, ball_zero, Finset.singleton_biUnion]
  show (fun _ => (1 : ZMod 6)) ∈ gateRegion (waveRule 1 6 2 1) (fun _ => 0)
  refine Finset.mem_insert_of_mem (Finset.mem_image.2 ⟨(0, true), Finset.mem_univ _, ?_⟩)
  funext i; fin_cases i; rfl

/-- The sites read: `1`, `0`, `5`. -/
def x3sites (j : Fin 3) : Fin 1 → ZMod 6 :=
  fun _ => if j = 0 then 1 else if j = 1 then 0 else 5

def fixSite1 : Finset ((Fin 1 → ZMod 6) → ZMod 2 × ZMod 2) :=
  Finset.univ.filter (fun x => x (fun _ => 1) = (0, 0))

theorem x3_departure :
    relEnt (condUnif fixSite1) (unif ((Fin 1 → ZMod 6) → ZMod 2 × ZMod 2)) = Real.log 4 := by
  rw [fixSite1, relEnt_condUnif_fibre (balanced_eval (Y := ZMod 2 × ZMod 2) (fun _ => (1 : ZMod 6)))]
  norm_num

theorem x3_tuple_balanced :
    Balanced (fun v : Fin 3 → ZMod 2 × ZMod 2 => (v 0, ((v 1).2, (v 2).2 - (v 1).1))) := by
  apply balanced_of_card
  decide

theorem x3_uniform :
    marg (condUnif fixSite1) (fun x => leap (waveF 1 6 2 1) x (fun _ => 0))
      = unif (ZMod 2 × ZMod 2) := by
  have hs : Function.Injective x3sites := by
    intro a b h
    have := congrFun h 0
    fin_cases a <;> fin_cases b <;> simp_all [x3sites] <;> exact absurd this (by decide)
  have hj : Balanced (fun x : (Fin 1 → ZMod 6) → ZMod 2 × ZMod 2 =>
      (x (fun _ => 1), ((x (fun _ => 0)).2, (x (fun _ => 5)).2 - (x (fun _ => 0)).1))) := by
    have := balanced_comp _ _ (balanced_tuple (Y := ZMod 2 × ZMod 2) x3sites hs) x3_tuple_balanced
    exact this
  rw [marg_congr_on (r' := fun x => ((x (fun _ => 0)).2, (x (fun _ => 5)).2 - (x (fun _ => 0)).1))]
  · exact marg_condUnif_joint _ _ hj (0, 0)
  · intro x hx
    apply x3_pair
    by_contra h
    exact hx (by simp [condUnif, fixSite1, h])

theorem x3_not_ready :
    ¬ ExactlyReady (condUnif fixSite1) (fun x => leap (waveF 1 6 2 1) x (fun _ => 0)) := by
  rintro ⟨y, hy⟩
  rw [x3_uniform] at hy
  have h := congrFun hy (y + (1, 0))
  simp [unif] at h

end X3

/-! `X-4`: no extension, no conditioning. -/

/-- The law `(2/3, 1/3)` on `Bool`. -/
noncomputable def law23 (b : Bool) : ℝ := if b then 2 / 3 else 1 / 3

theorem x4_not_cond : ∀ E : Finset Bool, condUnif E ≠ law23 := by
  intro E h
  have ht := congrFun h true
  have hf := congrFun h false
  simp only [condUnif, law23, if_true] at ht hf
  by_cases h1 : true ∈ E
  · by_cases h2 : false ∈ E
    · have hE : E = Finset.univ := by
        ext b; cases b <;> simp [h1, h2]
      rw [if_pos h1, hE] at ht
      norm_num at ht
    · rw [if_neg h2] at hf; norm_num at hf
  · rw [if_neg h1] at ht; norm_num at ht

def E3 : Finset (Bool × Fin 2) := {(true, 0), (true, 1), (false, 0)}

theorem x4_marg : marg (condUnif E3) Prod.fst = law23 := by
  funext b
  rw [marg_condUnif_apply]
  have c0 : E3.card = 3 := by decide
  have c1 : (E3.filter (fun a => a.1 = true)).card = 2 := by decide
  have c2 : (E3.filter (fun a => a.1 = false)).card = 1 := by decide
  cases b
  · rw [c0, c2]; simp [law23]
  · rw [c0, c1]; simp [law23]

theorem x4_cost :
    Real.log (Fintype.card Bool * Fintype.card (Fin 2) / E3.card) = Real.log (4 / 3) := by
  simp [E3]; norm_num

theorem x4 : relEnt (fun b : Bool => if b then (2/3 : ℝ) else 1/3) (unif Bool) = Real.log (4/3) - Real.log 2 / 3 ∧
    Real.log (4/3) - Real.log 2 / 3 < Real.log (4/3) := by
  have h2 : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  refine ⟨?_, by linarith⟩
  simp only [relEnt, unif, Fintype.sum_bool, if_true, Fintype.card_bool]
  norm_num
  have e1 : (2 / 3 : ℝ) * 2 = 4 / 3 := by norm_num
  have e2 : (1 / 3 : ℝ) * 2 = 2 / 3 := by norm_num
  have e3 : Real.log (2 / 3) = Real.log (4 / 3) - Real.log 2 := by
    rw [← Real.log_div (by norm_num) (by norm_num)]; norm_num
  simp only [e1, e2, e3] at *
  ring_nf

/-! `X-5`: setting dependence needs a non-invariant law. -/

theorem x5_point : Prod.fst ((true, false) : Bool × Bool) = true ∧
    Prod.fst (Prod.swap ((true, false) : Bool × Bool)) = false := ⟨rfl, rfl⟩

theorem x5 : marg (condUnif (Finset.univ.filter (fun x : Bool × Bool => (Prod.swap x).1 = true))) Prod.fst
      = (fun _ => 1/2) ∧
    marg (condUnif (Finset.univ.filter (fun x : Bool × Bool => (Prod.swap x).1 = true))) (Prod.fst ∘ Prod.swap)
      = (fun b => if b = true then 1 else 0) := by
  have c0 : (Finset.univ.filter (fun x : Bool × Bool => (Prod.swap x).1 = true)).card = 2 := by
    decide
  have c1 : ∀ b, ((Finset.univ.filter (fun x : Bool × Bool => (Prod.swap x).1 = true)).filter
      (fun x => x.1 = b)).card = 1 := by decide
  have c2 : ((Finset.univ.filter (fun x : Bool × Bool => (Prod.swap x).1 = true)).filter
      (fun x => (Prod.fst ∘ Prod.swap) x = true)).card = 2 := by decide
  have c3 : ((Finset.univ.filter (fun x : Bool × Bool => (Prod.swap x).1 = true)).filter
      (fun x => (Prod.fst ∘ Prod.swap) x = false)).card = 0 := by decide
  constructor
  · funext b
    rw [marg_condUnif_apply, c0, c1]
    norm_num
  · funext b
    rw [marg_condUnif_apply, c0]
    cases b
    · rw [c3]; simp
    · rw [c2]; simp

/-! `X-6`: departure without a one-sided arrow. -/

section X6

open OIBridge.SecondOrderCircuit OIBridge.SubstratumInterfaceAudit

/-- The value `emb c` places at site `j`: `0` at site `0`, `cⱼ` at site `j = 1, 2, 3`. -/
def embVal (c : ZMod 2 × ZMod 2 × ZMod 2) (j : ZMod 4) : ZMod 2 :=
  if j = 0 then 0 else if j = 1 then c.1 else if j = 2 then c.2.1 else c.2.2

/-- `emb c` puts `(0, 0)` at site `0` and `(cⱼ, cⱼ)` at site `j = 1, 2, 3`. -/
def emb (c : ZMod 2 × ZMod 2 × ZMod 2) : (Fin 1 → ZMod 4) → ZMod 2 × ZMod 2 :=
  fun i => (embVal c (i 0), embVal c (i 0))

theorem x6_pair (c : ZMod 2 × ZMod 2 × ZMod 2) :
    emb c 0 = (0, 0) ∧
    leap (waveF 1 4 2 1) (emb c) 0 = (0, c.1 + c.2.2) ∧
    (leapEquiv (waveF 1 4 2 1)).symm (emb c) 0 = (c.1 + c.2.2, 0) := by
  obtain ⟨c1, c2, c3⟩ := c
  refine ⟨rfl, ?_, ?_⟩ <;>
  simp [leap_apply, waveF, curOf, emb, embVal, dir, Fintype.sum_prod_type, shear_apply,
    swapLayer_apply] <;>
  simp [show (1 : ZMod 4) ≠ 0 by decide, show (-1 : ZMod 4) ≠ 1 by decide,
    show (-1 : ZMod 4) ≠ 2 by decide]

theorem x6_swap (c : ZMod 2 × ZMod 2 × ZMod 2) : swapLayer (emb c) = emb c := by
  funext i; simp [emb]

/-- The 8-point set of `X-6`. -/
def S6 : Finset ((Fin 1 → ZMod 4) → ZMod 2 × ZMod 2) :=
  Finset.univ.filter (fun x => (∀ i, (x i).1 = (x i).2) ∧ (x 0).2 = 0)

theorem S6_card : S6.card = 8 := by
  classical
  let e : ((Fin 1 → ZMod 4) → ZMod 2 × ZMod 2) ≃ (ZMod 4 → ZMod 2 × ZMod 2) :=
    Equiv.arrowCongr (Equiv.funUnique (Fin 1) (ZMod 4)) (Equiv.refl _)
  have he : ∀ x, ((∀ i, (x i).1 = (x i).2) ∧ (x 0).2 = 0)
      ↔ ((∀ j, (e x j).1 = (e x j).2) ∧ (e x 0).2 = 0) := by
    intro x
    simp only [e, Equiv.arrowCongr_apply, Equiv.refl_apply, Function.comp_apply,
      Equiv.funUnique_symm_apply]
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨fun j => h1 _, h2⟩
    · rintro ⟨h1, h2⟩
      refine ⟨fun i => ?_, h2⟩
      have hi : i = uniqueElim (i 0) := by funext k; fin_cases k; rfl
      rw [hi]; exact h1 _
  have h1 : S6.card = Fintype.card {x' : ZMod 4 → ZMod 2 × ZMod 2 //
      (∀ j, (x' j).1 = (x' j).2) ∧ (x' 0).2 = 0} := by
    rw [S6, ← Fintype.card_subtype]
    exact Fintype.card_congr (Equiv.subtypeEquiv e he)
  rw [h1]
  decide

theorem mem_S6 (c : ZMod 2 × ZMod 2 × ZMod 2) : emb c ∈ S6 := by
  simp [S6, emb, embVal]

theorem x6_law : IsLaw (condUnif S6) ∧ (∀ x, condUnif S6 (swapLayer x) = condUnif S6 x) ∧
    relEnt (condUnif S6) (unif _) = 5 * Real.log 2 := by
  have hne : S6.Nonempty := ⟨_, mem_S6 (0, 0, 0)⟩
  refine ⟨isLaw_condUnif S6 hne, fun x => ?_, ?_⟩
  · have : swapLayer x ∈ S6 ↔ x ∈ S6 := by
      simp only [S6, Finset.mem_filter, Finset.mem_univ, true_and, swapLayer_apply]
      constructor
      · rintro ⟨h1, h2⟩
        exact ⟨fun i => (h1 i).symm, by rw [h1 0]; exact h2⟩
      · rintro ⟨h1, h2⟩
        exact ⟨fun i => (h1 i).symm, by rw [h1 0]; exact h2⟩
    simp only [condUnif, this]
  · rw [relEnt_condUnif S6 hne, S6_card]
    have : Fintype.card ((Fin 1 → ZMod 4) → ZMod 2 × ZMod 2) = 256 := by
      simp [ZMod.card]
    rw [this, ← Real.log_rpow (by norm_num)]
    norm_num

theorem x6_not_ready :
    ¬ ExactlyReady (condUnif S6) (fun x => leap (waveF 1 4 2 1) x 0) ∧
    ¬ ExactlyReady (condUnif S6) (fun x => (leapEquiv (waveF 1 4 2 1)).symm x 0) := by
  have hlaw := x6_law.1
  have hpos : ∀ c, condUnif S6 (emb c) ≠ 0 := by
    intro c; simp [condUnif, mem_S6 c, S6_card]
  constructor
  · refine not_ready_of_two hlaw _ (emb (0, 0, 0)) (emb (1, 0, 0)) (hpos _) (hpos _) ?_
    simp only [(x6_pair _).2.1]; decide
  · refine not_ready_of_two hlaw _ (emb (0, 0, 0)) (emb (1, 0, 0)) (hpos _) (hpos _) ?_
    simp only [(x6_pair _).2.2]; decide

end X6

/-! `X-7`: destructive cycles. -/

def x7step1 : Bool × Bool × Bool × Bool → Bool × Bool × Bool × Bool :=
  fun ⟨h, a, w, b⟩ => (a, h, w, b)

def x7step2 : Bool × Bool × Bool × Bool → Bool × Bool × Bool × Bool :=
  fun ⟨h, a, w, b⟩ => (w, a, h, b)

def x7step4 : Bool × Bool × Bool × Bool → Bool × Bool × Bool × Bool :=
  fun ⟨h, a, w, b⟩ => (b, a, w, h)

def x7sched : List (Bool × Bool × Bool × Bool → Bool × Bool × Bool × Bool) :=
  [x7step1, x7step2, x7step1, x7step4]

def x7at (t : ℕ) (x : Bool × Bool × Bool × Bool) : Bool × Bool × Bool × Bool :=
  (x7sched.take t).foldl (fun y f => f y) x

theorem x7 :
    relEnt (condUnif (Finset.univ.filter (fun x : Bool × Bool × Bool × Bool => x.1 = false))) (unif _) = Real.log 2 ∧
    ∀ x : Bool × Bool × Bool × Bool, x.1 = false →
      (x7at 0 x).1 = false ∧ (x7at 1 x).1 = x.2.1 ∧ (x7at 3 x).1 = false ∧ (x7at 4 x).1 = x.2.2.2 ∧
      (x7at 4 x).2.2.1 = x.2.1 := by
  refine ⟨?_, by decide⟩
  have hne : (Finset.univ.filter (fun x : Bool × Bool × Bool × Bool => x.1 = false)).Nonempty :=
    ⟨(false, false, false, false), by decide⟩
  rw [relEnt_condUnif _ hne]
  have h1 : (Finset.univ.filter (fun x : Bool × Bool × Bool × Bool => x.1 = false)).card = 8 := by
    decide
  rw [h1]
  simp [Fintype.card_prod, Fintype.card_bool]
  norm_num

/-- Record `1` stays parked at `w` from `t = 2` on. -/
theorem x7_parked : ∀ x : Bool × Bool × Bool × Bool, x.1 = false →
    (x7at 2 x).2.2.1 = x.2.1 ∧ (x7at 3 x).2.2.1 = x.2.1 := by decide

/-! `X-8`: departure in correlations only. -/

def bitPair : Finset (Fin 2 → Bool) := Finset.univ.filter (fun x => x 0 = x 1)

theorem corr_no_ready :
    relEnt (condUnif bitPair) (unif _) = Real.log 2 ∧
    ∀ R : Finset (Fin 2), R.Nonempty → ¬ ExactlyReady (condUnif bitPair) (glob R) := by
  have hne : bitPair.Nonempty := ⟨fun _ => false, by decide⟩
  have hlaw := isLaw_condUnif bitPair hne
  refine ⟨?_, fun R hR => ?_⟩
  · rw [relEnt_condUnif _ hne]
    have h1 : bitPair.card = 2 := by decide
    rw [h1]; simp; norm_num
  · have hpos : ∀ b : Bool, condUnif bitPair (fun _ => b) ≠ 0 := by
      intro b
      have : (fun _ => b) ∈ bitPair := by simp [bitPair]
      simp only [condUnif, this, if_true]
      exact inv_ne_zero (by exact_mod_cast (Finset.card_pos.2 ⟨_, this⟩).ne')
    refine not_ready_of_two hlaw _ (fun _ => false) (fun _ => true) (hpos _) (hpos _) ?_
    obtain ⟨i, hi⟩ := hR
    intro h
    have := congrFun h ⟨i, hi⟩
    simp [glob] at this

/-- `X-8` at every time, for every bijection preserving `bitPair` (the identity and the swap
of the two sites among them). -/
theorem corr_no_ready_evolve (σ : Equiv.Perm (Fin 2 → Bool)) (hσ : ∀ x, σ x ∈ bitPair ↔ x ∈ bitPair)
    (t : ℤ) (R : Finset (Fin 2)) (hR : R.Nonempty) :
    ¬ ExactlyReady (evolve σ t (condUnif bitPair)) (glob R) := by
  have hinv : ∀ x, condUnif bitPair (σ x) = condUnif bitPair x := by
    intro x; simp only [condUnif, hσ]
  have h : evolve σ t (condUnif bitPair) = condUnif bitPair := by
    funext s
    simp only [evolve, push]
    have := invariant_zpow (condUnif bitPair) σ hinv t ((σ ^ t)⁻¹ s)
    rw [perm_apply_inv] at this
    exact this.symm
  rw [h]
  exact corr_no_ready.2 R hR

/-- The swap of the two sites preserves `bitPair`. -/
def siteSwap : Equiv.Perm (Fin 2 → Bool) := Equiv.arrowCongr (Equiv.swap 0 1) (Equiv.refl _)

theorem siteSwap_bitPair : ∀ x, siteSwap x ∈ bitPair ↔ x ∈ bitPair := by
  decide

theorem one_bitPair : ∀ x, (1 : Equiv.Perm (Fin 2 → Bool)) x ∈ bitPair ↔ x ∈ bitPair :=
  fun _ => Iff.rfl

/-- Under a CNOT, the law of `X-8` makes site `1` ready after one step. -/
def cnot (x : Fin 2 → Bool) : Fin 2 → Bool := fun i => if i = 1 then xor (x 1) (x 0) else x i

theorem x8_cnot_ready : ExactlyReady (condUnif bitPair) (fun x => glob {1} (cnot x)) := by
  refine ⟨fun _ => false, marg_condUnif_const _ ⟨fun _ => false, by decide⟩ _ _ ?_⟩
  intro x hx
  funext i
  have hi : (i : Fin 2) = 1 := Finset.mem_singleton.1 i.2
  simp only [bitPair, Finset.mem_filter, Finset.mem_univ, true_and] at hx
  simp [glob, cnot, hi, hx]

end Counter

/-! ### Targets `RB-2`: the light-cone readiness budget -/

section Cone

variable {ι Q : Type} [DecidableEq ι] [Fintype Q] [DecidableEq Q]

/-- The cone map reads the global configuration through its ball. -/
theorem coneMap_glob (φ : (ι → Q) → (ι → Q)) (G : CouplingGraph φ) (R : Finset ι) (t : ℕ)
    (s₀ x : ι → Q) : coneMap φ G R t s₀ (glob (ball G R t) x) = glob R (φ^[t] x) := by
  funext ⟨i, hi⟩
  have hf : DependsOnlyOn (fun s : ι → Q => s i) R := fun s s' h => h i hi
  have h := iterate_dependsOnlyOn_ball G (fun s => s i) R hf t
  simp only [coneMap, glob]
  exact h _ _ (fun j hj => by rw [patch_apply_of_mem hj]; rfl)

theorem ball_empty {φ : (ι → Q) → (ι → Q)} (G : CouplingGraph φ) (t : ℕ) :
    ball G (∅ : Finset ι) t = ∅ := by
  induction t with
  | zero => rfl
  | succ k ih => rw [ball_succ, ih, Finset.biUnion_empty]

/-- The cone map of a bijection is balanced whenever its target is inhabited. -/
theorem coneMap_balanced [Fintype ι] (φ : Equiv.Perm (ι → Q)) (G : CouplingGraph ⇑φ)
    (R : Finset ι) (t : ℕ) (s₀ : ι → Q) (hne : Nonempty (Conf R Q)) :
    Balanced (coneMap ⇑φ G R t s₀) := by
  classical
  rcases isEmpty_or_nonempty Q with hQ | hQ
  · obtain ⟨c⟩ := hne
    obtain rfl : R = ∅ := by
      rw [Finset.eq_empty_iff_forall_notMem]
      intro i hi
      exact hQ.elim (c ⟨i, hi⟩)
    haveI : IsEmpty ↥(ball G (∅ : Finset ι) t) :=
      ⟨fun x => by have h := x.2; simp only [ball_empty] at h; exact Finset.notMem_empty _ h⟩
    haveI : IsEmpty ↥(∅ : Finset ι) := ⟨fun x => Finset.notMem_empty _ x.2⟩
    exact balanced_of_subsingleton _
  · have h1 : coneMap ⇑φ G R t s₀ ∘ glob (ball G R t) = glob R ∘ ⇑(φ ^ t) := by
      funext x
      simp only [Function.comp_apply, coneMap_glob, Equiv.Perm.coe_pow]
    have h2 : Balanced (glob R ∘ ⇑(φ ^ t)) :=
      balanced_comp _ _ (balanced_equiv (φ ^ t)) (balanced_glob R)
    rw [← h1] at h2
    unfold Balanced at h2 ⊢
    rw [← marg_marg, balanced_glob (ball G R t)] at h2
    exact h2

/-- `RB-2a`. -/
theorem cone_budget {ι Q : Type} [DecidableEq ι] [Fintype ι] [Fintype Q] [DecidableEq Q]
  (φ : Equiv.Perm (ι → Q)) (G : CouplingGraph ⇑φ)
  (R : Finset ι) (t : ℕ) (s₀ : ι → Q) (p : Conf (ball G R t) Q → ℝ) (hp : IsLaw p) :
  relEnt (marg p (coneMap ⇑φ G R t s₀)) (unif (Conf R Q)) ≤ relEnt p (unif (Conf (ball G R t) Q)) := by
  classical
  obtain ⟨y⟩ := nonempty_of_isLaw hp
  exact relEnt_marg_le p _ hp (coneMap_balanced φ G R t s₀ ⟨coneMap ⇑φ G R t s₀ y⟩)

/-- The departure of a point mass is `log` of the alphabet size. -/
theorem relEnt_point {β : Type*} [Fintype β] [DecidableEq β] (y : β) :
    relEnt (fun z => if z = y then (1 : ℝ) else 0) (unif β) = Real.log (Fintype.card β) := by
  simp only [relEnt, unif]
  rw [Finset.sum_eq_single y (fun z _ hz => by simp [hz]) (fun h => absurd (Finset.mem_univ y) h)]
  simp

/-- Corollary of `RB-2a` (CO-1): readiness of `R` at `t` needs cone departure `≥ |R|·log|Q|`. -/
theorem cone_ready_cost [Fintype ι] (φ : Equiv.Perm (ι → Q)) (G : CouplingGraph ⇑φ)
    (R : Finset ι) (t : ℕ) (s₀ : ι → Q) (p : Conf (ball G R t) Q → ℝ) (hp : IsLaw p)
    (hready : ExactlyReady p (coneMap ⇑φ G R t s₀)) :
    R.card * Real.log (Fintype.card Q) ≤ relEnt p (unif (Conf (ball G R t) Q)) := by
  obtain ⟨y, hy⟩ := hready
  have h := cone_budget φ G R t s₀ p hp
  rw [hy, relEnt_point, Fintype.card_fun, Fintype.card_coe, Nat.cast_pow, Real.log_pow] at h
  exact h

/-- `RB-2c`: the bound of `RB-2a` is attained. -/
theorem cone_budget_tight {ι Q : Type} [DecidableEq ι] [Fintype ι] [Fintype Q] [DecidableEq Q]
  (φ : Equiv.Perm (ι → Q)) (G : CouplingGraph ⇑φ) (R : Finset ι) (t : ℕ) (s₀ : ι → Q) (r : Conf R Q) :
  let P := condUnif (Finset.univ.filter (fun y => coneMap ⇑φ G R t s₀ y = r))
  relEnt P (unif _) = Real.log (Fintype.card (Conf R Q)) ∧
  marg P (coneMap ⇑φ G R t s₀) = fun z => if z = r then 1 else 0 := by
  classical
  intro P
  have hb := coneMap_balanced φ G R t s₀ ⟨r⟩
  exact ⟨relEnt_condUnif_fibre hb r, marg_condUnif_fibre _ r (nonempty_fibre_of_balanced hb r)⟩

end Cone

section ConeLeap

open OIBridge.SecondOrderCircuit OIBridge.SecondOrderLayer OIBridge.SecondOrderDrive

variable {ι V : Type} [DecidableEq ι] [Fintype V] [DecidableEq V] [AddCommGroup V]

theorem ball_subset_succ (ρ : Rule ι V) (R : Finset ι) (k : ℕ) :
    ball (leapFiniteRange ρ).toCouplingGraph R k
      ⊆ ball (leapFiniteRange ρ).toCouplingGraph R (k + 1) := by
  intro i hi
  rw [ball_succ]
  exact Finset.mem_biUnion.2 ⟨i, hi, Finset.mem_insert_self i (ρ.N i)⟩

/-- One step of the cone map: the update read from `ball (k+1)` onto `ball k`. -/
def coneStep (ρ : Rule ι V) (R : Finset ι) (k : ℕ) (s₀ : ι → V × V) :
    Conf (ball (leapFiniteRange ρ).toCouplingGraph R (k + 1)) (V × V) →
      Conf (ball (leapFiniteRange ρ).toCouplingGraph R k) (V × V) :=
  fun y => glob _ (leap ρ.F (patch _ s₀ y))

theorem coneMap_succ (ρ : Rule ι V) (R : Finset ι) (k : ℕ) (s₀ : ι → V × V) :
    coneMap (leap ρ.F) (leapFiniteRange ρ).toCouplingGraph R (k + 1) s₀
      = coneMap (leap ρ.F) (leapFiniteRange ρ).toCouplingGraph R k s₀ ∘ coneStep ρ R k s₀ := by
  funext y
  simp only [Function.comp_apply, coneStep, coneMap_glob]
  simp only [coneMap, Function.iterate_succ_apply]

theorem coneStep_balanced (ρ : Rule ι V) (R : Finset ι) (k : ℕ) (s₀ : ι → V × V) :
    Balanced (coneStep ρ R k s₀) := by
  classical
  set G := (leapFiniteRange ρ).toCouplingGraph
  set B := ball G R k
  set B' := ball G R (k + 1)
  have hBB' : B ⊆ B' := ball_subset_succ ρ R k
  set e := Equiv.piEquivPiSubtypeProd (fun x : ↥B' => x.1 ∈ B) (fun _ => V × V)
  refine balanced_of_slices _ e ?_
  intro z
  rw [Fintype.bijective_iff_injective_and_card]
  constructor
  · intro u u' h
    set X := patch B' s₀ (e.symm (u, z))
    set X' := patch B' s₀ (e.symm (u', z))
    have hM : ∀ i (hi : i ∈ B), (X i).2 = (X' i).2 ∧ ρ.F (curOf X) i - (X i).1
        = ρ.F (curOf X') i - (X' i).1 := by
      intro i hi
      have := congrFun h ⟨i, hi⟩
      simpa [coneStep, glob, X, X', leap_apply, Prod.ext_iff] using this
    have hcur : curOf X = curOf X' := by
      funext j
      simp only [curOf_apply]
      by_cases hjB : j ∈ B
      · exact (hM j hjB).1
      · by_cases hjB' : j ∈ B'
        · simp [X, X', patch_apply_of_mem hjB', e, Equiv.piEquivPiSubtypeProd_symm_apply, hjB]
        · simp [X, X', patch_apply_of_not_mem hjB']
    funext ⟨x, hx⟩
    have h2 := hM x.1 hx
    rw [hcur] at h2
    have h1 : (X x.1).1 = (X' x.1).1 := sub_right_inj.1 h2.2
    have hX : ∀ w, patch B' s₀ (e.symm (w, z)) x.1 = w ⟨x, hx⟩ := by
      intro w
      simp [patch_apply_of_mem x.2, e, Equiv.piEquivPiSubtypeProd_symm_apply, hx]
    rw [← hX u, ← hX u']
    exact Prod.ext h1 h2.1
  · have hsub : { x : ↥B' // x.1 ∈ B } ≃ ↥B :=
      { toFun := fun x => ⟨x.1.1, x.2⟩
        invFun := fun y => ⟨⟨y.1, hBB' y.2⟩, y.2⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl }
    exact Fintype.card_congr (Equiv.arrowCongr hsub (Equiv.refl _))

/-- The cone map of the update is balanced, on any site set. -/
theorem coneMap_leap_balanced (ρ : Rule ι V) (R : Finset ι) (s₀ : ι → V × V) (t : ℕ) :
    Balanced (coneMap (leap ρ.F) (leapFiniteRange ρ).toCouplingGraph R t s₀) := by
  induction t with
  | zero =>
    have h : coneMap (leap ρ.F) (leapFiniteRange ρ).toCouplingGraph R 0 s₀
        = (Equiv.refl (Conf R (V × V))) := by
      funext y
      simp only [coneMap, Function.iterate_zero, id_eq]
      exact glob_patch _ _ _
    rw [h]
    exact balanced_equiv _
  | succ k ih =>
    rw [coneMap_succ]
    exact balanced_comp _ _ (coneStep_balanced ρ R k s₀) ih

/-- `RB-2b`. -/
theorem cone_budget_leap {ι V : Type} [DecidableEq ι] [Fintype V] [DecidableEq V] [AddCommGroup V]
  (ρ : Rule ι V) (R : Finset ι) (t : ℕ) (s₀ : ι → V × V)
  (p : Conf (ball (leapFiniteRange ρ).toCouplingGraph R t) (V × V) → ℝ) (hp : IsLaw p) :
  relEnt (marg p (coneMap (leap ρ.F) (leapFiniteRange ρ).toCouplingGraph R t s₀)) (unif (Conf R (V × V)))
   ≤ relEnt p (unif (Conf (ball (leapFiniteRange ρ).toCouplingGraph R t) (V × V))) :=
  relEnt_marg_le p _ hp (coneMap_leap_balanced ρ R s₀ t)

end ConeLeap

/-! ### Targets `RB-3a`, `RB-3c`(ii)–(iv): the three explanations -/

section Explanations

theorem marg_condUnif_preimage {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α]
    [DecidableEq β] [Nonempty α] {g : α → β} (hg : Balanced g) (S : Finset β) (hS : S.Nonempty) :
    marg (condUnif (Finset.univ.filter (fun a => g a ∈ S))) g = condUnif S := by
  classical
  have hα : (0 : ℝ) < Fintype.card α := by exact_mod_cast Fintype.card_pos
  obtain ⟨b₀, -⟩ := id hS
  haveI : Nonempty β := ⟨b₀⟩
  have hβ : (0 : ℝ) < Fintype.card β := by exact_mod_cast Fintype.card_pos
  have hS' : (0 : ℝ) < S.card := by exact_mod_cast Finset.card_pos.2 hS
  funext b
  rw [marg_condUnif_apply, card_preimage_of_balanced hg S]
  simp only [condUnif]
  by_cases hb : b ∈ S
  · have : (Finset.univ.filter (fun a => g a ∈ S)).filter (fun a => g a = b)
        = Finset.univ.filter (fun a => g a = b) := by
      ext a; simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      exact ⟨fun h => h.2, fun h => ⟨h ▸ hb, h⟩⟩
    rw [this, card_fibre_of_balanced hg b, if_pos hb]
    field_simp
  · have : (Finset.univ.filter (fun a => g a ∈ S)).filter (fun a => g a = b) = ∅ := by
      ext a; simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.notMem_empty,
        iff_false, not_and]
      intro h1 h2; exact hb (h2 ▸ h1)
    rw [this, if_neg hb]; simp

theorem relEnt_condUnif_preimage {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α]
    [DecidableEq β] [Nonempty α] {g : α → β} (hg : Balanced g) (S : Finset β) (hS : S.Nonempty) :
    relEnt (condUnif (Finset.univ.filter (fun a => g a ∈ S))) (unif α)
      = Real.log (Fintype.card β / S.card) := by
  classical
  have hα : (0 : ℝ) < Fintype.card α := by exact_mod_cast Fintype.card_pos
  obtain ⟨b₀, -⟩ := id hS
  haveI : Nonempty β := ⟨b₀⟩
  have hβ : (0 : ℝ) < Fintype.card β := by exact_mod_cast Fintype.card_pos
  have hS' : (0 : ℝ) < S.card := by exact_mod_cast Finset.card_pos.2 hS
  have hc := card_preimage_of_balanced hg S
  have hne : (Finset.univ.filter (fun a => g a ∈ S)).Nonempty := by
    rw [← Finset.card_pos]
    have : (0 : ℝ) < (Finset.univ.filter (fun a => g a ∈ S)).card := by
      rw [hc]; positivity
    exact_mod_cast this
  rw [relEnt_condUnif _ hne, hc]
  congr 1
  field_simp

theorem balanced_glob_of_nonempty {ι Q : Type} [DecidableEq ι] [Fintype ι] [Fintype Q]
    [DecidableEq Q] [Nonempty (ι → Q)] (Λ : Finset ι) : Balanced (glob Λ : (ι → Q) → Conf Λ Q) := by
  classical
  rcases isEmpty_or_nonempty Q with hQ | hQ
  · haveI : IsEmpty ι := by
      obtain ⟨x⟩ := (inferInstance : Nonempty (ι → Q))
      exact ⟨fun i => hQ.elim (x i)⟩
    haveI : IsEmpty ↥Λ := ⟨fun x => IsEmpty.elim inferInstance x.1⟩
    exact balanced_of_subsingleton _
  · exact balanced_glob Λ

/-- `RB-3a`: conditioning on a later record is an initial departure in the record's cone. -/
theorem cond_is_cone_departure {ι Q : Type} [DecidableEq ι] [Fintype ι] [Fintype Q] [DecidableEq Q]
  (φ : Equiv.Perm (ι → Q)) (G : CouplingGraph ⇑φ) (R : Finset ι) (t : ℕ) (E : Finset (Conf R Q)) (hE : E.Nonempty) :
  let P := condUnif (Finset.univ.filter (fun x => glob R (φ^[t] x) ∈ E))
  relEnt P (unif _) = Real.log (Fintype.card (Conf R Q) / E.card) ∧
  relEnt (marg P (glob (ball G R t))) (unif _) = relEnt P (unif _) := by
  classical
  intro P
  rcases isEmpty_or_nonempty (ι → Q) with hΩ | hΩ
  · -- an empty carrier: the alphabet is empty, so `R = ∅` and every term vanishes
    have hQ : IsEmpty Q := by
      by_contra h
      rw [not_isEmpty_iff] at h
      obtain ⟨q⟩ := h
      exact hΩ.elim (fun _ => q)
    obtain ⟨c, hc⟩ := id hE
    obtain rfl : R = ∅ := by
      rw [Finset.eq_empty_iff_forall_notMem]
      intro i hi
      exact hQ.elim (c ⟨i, hi⟩)
    haveI : IsEmpty ↥(∅ : Finset ι) := ⟨fun x => Finset.notMem_empty _ x.2⟩
    have hE1 : E = Finset.univ := by
      ext d; simp only [Finset.mem_univ, iff_true]
      rwa [Subsingleton.elim d c]
    have hP : relEnt P (unif (ι → Q)) = 0 := by simp [relEnt]
    refine ⟨?_, ?_⟩
    · rw [hP, hE1, Finset.card_univ, div_self]; · simp
      exact_mod_cast Fintype.card_ne_zero
    · rw [hP]
      have hm : marg P (glob (ball G ∅ t)) = fun _ => 0 := by
        funext y; simp [marg]
      simp [relEnt, hm]
  · set B := ball G R t
    have hgR : Balanced (glob R ∘ ⇑(φ ^ t)) :=
      balanced_comp _ _ (balanced_equiv (φ ^ t)) (balanced_glob_of_nonempty R)
    have hF : Finset.univ.filter (fun x => glob R (φ^[t] x) ∈ E)
        = Finset.univ.filter (fun x => (glob R ∘ ⇑(φ ^ t)) x ∈ E) := by
      simp [Equiv.Perm.coe_pow]
    have h1 : relEnt P (unif (ι → Q)) = Real.log (Fintype.card (Conf R Q) / E.card) := by
      simp only [P]; rw [hF]; exact relEnt_condUnif_preimage hgR E hE
    refine ⟨h1, ?_⟩
    obtain ⟨c, hc⟩ := id hE
    obtain ⟨x₀⟩ := id hΩ
    have hcone := coneMap_balanced φ G R t x₀ ⟨c⟩
    set F' := Finset.univ.filter (fun y => coneMap ⇑φ G R t x₀ y ∈ E)
    have hF' : Finset.univ.filter (fun x => glob R (φ^[t] x) ∈ E)
        = Finset.univ.filter (fun x => glob B x ∈ F') := by
      ext x; simp [F', B, coneMap_glob]
    have hF'ne : F'.Nonempty := by
      obtain ⟨y, hy⟩ := nonempty_fibre_of_balanced hcone c
      refine ⟨y, ?_⟩
      simp only [F', Finset.mem_filter, Finset.mem_univ, true_and] at hy ⊢
      rw [hy]; exact hc
    haveI : Nonempty (Conf B Q) := ⟨glob B x₀⟩
    have hm : marg P (glob B) = condUnif F' := by
      simp only [P]; rw [hF']
      exact marg_condUnif_preimage (balanced_glob_of_nonempty B) F' hF'ne
    rw [hm, h1]
    exact relEnt_condUnif_preimage hcone E hE

theorem invariant_support {S Y : Type} [Fintype S] [DecidableEq Y]
    (μ : S → ℝ) (hμ : IsLaw μ) (r : S → Y) (y₀ : Y)
    (hready : marg μ r = fun z => if z = y₀ then 1 else 0) :
    ∀ x, μ x ≠ 0 → r x = y₀ := by
  intro x hx
  by_contra hne
  have h0 : marg μ r (r x) = 0 := by rw [hready]; simp [hne]
  have hle : μ x ≤ marg μ r (r x) := by
    rw [marg]
    exact Finset.single_le_sum (f := μ) (fun a _ => hμ.1 a)
      (Finset.mem_filter.2 ⟨Finset.mem_univ x, rfl⟩)
  exact hx (le_antisymm (h0 ▸ hle) (hμ.1 x))

/-- `RB-3c`(ii): ready under an invariant law implies frozen on the support. -/
theorem invariant_ready_frozen {S Y : Type} [Fintype S] [DecidableEq Y] (φ : Equiv.Perm S) (μ : S → ℝ)
    (hμ : IsLaw μ) (hinv : ∀ s, μ (φ s) = μ s) (r : S → Y) (y₀ : Y)
    (hready : marg μ r = fun z => if z = y₀ then 1 else 0) :
    ∀ x, μ x ≠ 0 → ∀ t : ℤ, r ((φ ^ t) x) = y₀ := by
  classical
  intro x hx t
  apply invariant_support μ hμ r y₀ hready
  rw [invariant_zpow μ φ hinv t x]
  exact hx

/-- `RB-3c`(iii): a holder ready under an invariant law records nothing that varies on the
support. -/
theorem invariant_ready_no_record {S Y Z : Type} [Fintype S] [DecidableEq Y] (φ : Equiv.Perm S) (μ : S → ℝ)
    (hμ : IsLaw μ) (hinv : ∀ s, μ (φ s) = μ s) (r : S → Y) (y₀ : Y)
    (hready : marg μ r = fun z => if z = y₀ then 1 else 0) (q : S → Z) (t : ℕ)
    (hrec : HoldsRecord ⇑φ r {x | μ x ≠ 0} t q) : ∃ z, ∀ x, μ x ≠ 0 → q x = z := by
  obtain ⟨d, hd⟩ := hrec
  refine ⟨d y₀, fun x hx => ?_⟩
  rw [← hd x hx, Equiv.Perm.iterate_eq_pow, ← zpow_natCast,
    invariant_ready_frozen φ μ hμ hinv r y₀ hready x hx]

/-- `RB-3c`(iv): physical selection is an invariant law with departure `log (|S| / |Ω*|)`. -/
theorem selection_is_invariant_law {S : Type} [Fintype S] [DecidableEq S] (φ : Equiv.Perm S) (Ωs : Finset S)
    (hΩ : Ωs.Nonempty) (hmap : ∀ s, φ s ∈ Ωs ↔ s ∈ Ωs) :
    IsLaw (condUnif Ωs) ∧ (∀ s, condUnif Ωs (φ s) = condUnif Ωs s) ∧
    relEnt (condUnif Ωs) (unif S) = Real.log (Fintype.card S / Ωs.card) := by
  refine ⟨isLaw_condUnif Ωs hΩ, fun s => ?_, relEnt_condUnif Ωs hΩ⟩
  simp only [condUnif, hmap]

end Explanations

/-! ### Targets `RB-4b`, `RB-4c`: time reversal and the arrow -/

section Reversal

open OIBridge.SecondOrderCircuit

/-- `RB-4b`: Loschmidt at the level of laws, for any `F`. -/
theorem leap_loschmidt {ι V : Type} [Fintype ι] [DecidableEq ι] [Fintype V] [DecidableEq V] [AddCommGroup V]
  (F : (ι → V) → (ι → V)) (p : (ι → V × V) → ℝ) (hsym : ∀ x, p (swapLayer x) = p x) {m : ℕ} (τ : Fin m → ℤ) :
  marg p (fun x k => (leapEquiv F ^ τ k) x) = marg p (fun x k => swapLayer ((leapEquiv F ^ (-τ k)) x)) := by
  classical
  funext b
  rw [marg_eq_sum_ite, marg_eq_sum_ite]
  simp only [swap_leap_zpow]
  refine (Fintype.sum_equiv (swapEquiv : Equiv.Perm (ι → V × V)) _ _ (fun x => ?_)).symm
  rw [show (swapEquiv : Equiv.Perm (ι → V × V)) x = swapLayer x from rfl, hsym]

/-- `RB-4c`: a visible change of a balanced readout's entropy is bounded by the departure. -/
theorem arrow_budget {S Y : Type} [Fintype S] [Fintype Y] [Nonempty Y] [DecidableEq Y] (φ : Equiv.Perm S)
    (p : S → ℝ) (hp : IsLaw p) (r : S → Y) (hr : Balanced r) (s t : ℤ) :
    |entropy (marg (evolve φ t p) r) - entropy (marg (evolve φ s p) r)| ≤ relEnt p (unif S) := by
  classical
  have hlaw : ∀ u, IsLaw (evolve φ u p) := fun u =>
    ⟨evolve_nonneg φ u hp.1, by rw [sum_evolve]; exact hp.2⟩
  have hb : ∀ u, Real.log (Fintype.card Y) - relEnt p (unif S) ≤ entropy (marg (evolve φ u p) r)
      ∧ entropy (marg (evolve φ u p) r) ≤ Real.log (Fintype.card Y) := by
    intro u
    have hm := isLaw_marg (hlaw u) r
    have h1 := relEnt_marg_le _ r (hlaw u) hr
    rw [relEnt_evolve_unif, relEnt_unif _ hm.1 hm.2] at h1
    exact ⟨by linarith, entropy_le_log_card _ hm.1 hm.2⟩
  obtain ⟨h1, h2⟩ := hb t
  obtain ⟨h3, h4⟩ := hb s
  rw [abs_le]
  constructor <;> linarith

end Reversal

/-! ### Targets `RB-6`: the cost of locating readiness -/

section Locate

variable {Ω Y : Type} [Fintype Ω] [Fintype Y] [DecidableEq Y]

/-- Reading the pointed coordinate is balanced. -/
theorem balanced_point [Nonempty Y] {m : ℕ} :
    Balanced (fun x : Fin m × (Fin m → Y) => (x.1, x.2 x.1)) := by
  classical
  funext ⟨j, w⟩
  rw [marg_unif_apply]
  have hfib : Finset.univ.filter (fun x : Fin m × (Fin m → Y) => (x.1, x.2 x.1) = (j, w))
      = ({j} : Finset (Fin m)) ×ˢ (Finset.univ.filter (fun v : Fin m → Y => v j = w)) := by
    ext ⟨j', v⟩
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Prod.mk.injEq, Finset.mem_product,
      Finset.mem_singleton]
    constructor
    · rintro ⟨rfl, h⟩; exact ⟨rfl, h⟩
    · rintro ⟨rfl, h⟩; exact ⟨rfl, h⟩
  rw [hfib, Finset.card_product, Finset.card_singleton, one_mul,
    card_fibre_of_balanced (balanced_eval j) w]
  have hm : (0 : ℝ) < m := by exact_mod_cast (Nat.pos_of_ne_zero (fun h => by subst h; exact j.elim0))
  have hY : (0 : ℝ) < Fintype.card Y := by exact_mod_cast Fintype.card_pos
  have hV : (0 : ℝ) < Fintype.card (Fin m → Y) := by exact_mod_cast Fintype.card_pos
  simp only [unif, Fintype.card_prod, Fintype.card_fin, Nat.cast_mul]
  field_simp

theorem located_image {m : ℕ} (y : Fin m → Y) :
    ((Finset.univ.image (fun j : Fin m => (j, y j))).card = m) ∧
    ∀ j w, (j, w) ∈ Finset.univ.image (fun j : Fin m => (j, y j)) ↔ w = y j := by
  constructor
  · rw [Finset.card_image_of_injective _ (fun a b h => (Prod.mk.inj h).1), Finset.card_univ,
      Fintype.card_fin]
  · intro j w
    simp only [Finset.mem_image, Finset.mem_univ, true_and, Prod.mk.injEq]
    constructor
    · rintro ⟨k, rfl, rfl⟩; rfl
    · rintro rfl; exact ⟨j, rfl, rfl⟩

/-- `RB-6a`: a located ready candidate costs at least `log |Y|`. -/
theorem located_ready_cost {Ω Y : Type} [Fintype Ω] [Fintype Y] [DecidableEq Y] [Nonempty Y] {m : ℕ}
    (g : Ω → Fin m × (Fin m → Y)) (hg : Balanced g) (y : Fin m → Y) (p : Ω → ℝ) (hp : IsLaw p)
    (hloc : ∀ x, p x ≠ 0 → (g x).2 (g x).1 = y (g x).1) :
    Real.log (Fintype.card Y) ≤ relEnt p (unif Ω) := by
  classical
  obtain ⟨x₀⟩ := nonempty_of_isLaw hp
  have hm : 0 < m := Nat.pos_of_ne_zero (fun h => by have := (g x₀).1; subst h; exact this.elim0)
  set c := (fun x : Fin m × (Fin m → Y) => (x.1, x.2 x.1)) ∘ g
  have hc : Balanced c := balanced_comp _ _ hg balanced_point
  set S := Finset.univ.image (fun j : Fin m => (j, y j))
  obtain ⟨hScard, hSmem⟩ := located_image y
  have hS : S.Nonempty := by
    rw [← Finset.card_pos, hScard]; exact hm
  have h1 := relEnt_ge_of_support (marg p c) (isLaw_marg hp c) S hS (by
    intro z hz
    obtain ⟨x, hxz, hx⟩ := exists_of_marg_ne_zero hz
    rw [← hxz, hSmem]
    exact hloc x hx)
  have h2 := relEnt_marg_le p c hp hc
  have hY : (0 : ℝ) < Fintype.card Y := by exact_mod_cast Fintype.card_pos
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  rw [hScard, Fintype.card_prod, Fintype.card_fin, Nat.cast_mul,
    mul_div_cancel_left₀ _ hm'.ne'] at h1
  linarith

/-- `RB-6a`, equality: the conditioned law on the located set attains `log |Y|`. -/
theorem located_ready_tight {Ω Y : Type} [Fintype Ω] [DecidableEq Ω] [Fintype Y] [DecidableEq Y] [Nonempty Y] {m : ℕ} [NeZero m]
    (g : Ω → Fin m × (Fin m → Y)) (hg : Balanced g) (y : Fin m → Y) :
    relEnt (condUnif (Finset.univ.filter (fun x => (g x).2 (g x).1 = y (g x).1))) (unif Ω)
      = Real.log (Fintype.card Y) := by
  classical
  haveI := nonempty_of_balanced hg
  set c := (fun x : Fin m × (Fin m → Y) => (x.1, x.2 x.1)) ∘ g
  have hc : Balanced c := balanced_comp _ _ hg balanced_point
  set S := Finset.univ.image (fun j : Fin m => (j, y j))
  obtain ⟨hScard, hSmem⟩ := located_image y
  have hm : 0 < m := Nat.pos_of_ne_zero (NeZero.ne m)
  have hS : S.Nonempty := by rw [← Finset.card_pos, hScard]; exact hm
  have hF : Finset.univ.filter (fun x => (g x).2 (g x).1 = y (g x).1)
      = Finset.univ.filter (fun x => c x ∈ S) := by
    ext x; simp only [Finset.mem_filter, Finset.mem_univ, true_and, c, Function.comp_apply, S,
      hSmem]
  rw [hF, relEnt_condUnif_preimage hc S hS, hScard, Fintype.card_prod, Fintype.card_fin,
    Nat.cast_mul, mul_div_cancel_left₀ _ (by exact_mod_cast hm.ne')]

theorem card_avoid {m : ℕ} (y : Fin m → Y) :
    Fintype.card {v : Fin m → Y // ∀ j, v j ≠ y j} = (Fintype.card Y - 1) ^ m := by
  classical
  rw [Fintype.card_congr (Equiv.subtypePiEquivPi (p := fun j b => b ≠ y j)), Fintype.card_pi]
  have : ∀ j, Fintype.card {b : Y // b ≠ y j} = Fintype.card Y - 1 := by
    intro j
    rw [Fintype.card_subtype_compl (fun b => b = y j), Fintype.card_subtype_eq]
  simp [this]

/-- `RB-6b`: some candidate ready, none located. -/
theorem unlocated_ready_min {Ω Y : Type} [Fintype Ω] [DecidableEq Ω] [Fintype Y] [DecidableEq Y] [Nonempty Y] {m : ℕ} [NeZero m]
    (g : Ω → Fin m × (Fin m → Y)) (hg : Balanced g) (y : Fin m → Y) :
    let h := Prod.snd ∘ g
    let E := Finset.univ.filter (fun x => ∃ j, h x j = y j)
    relEnt (condUnif E) (unif Ω) = -Real.log (1 - (1 - (Fintype.card Y : ℝ)⁻¹) ^ m) ∧
    ∀ p, IsLaw p → (∀ x, p x ≠ 0 → x ∈ E) → relEnt (condUnif E) (unif Ω) ≤ relEnt p (unif Ω) := by
  classical
  intro h E
  haveI := nonempty_of_balanced hg
  have hsnd : Balanced (Prod.snd : Fin m × (Fin m → Y) → (Fin m → Y)) := by
    have : (Prod.snd : Fin m × (Fin m → Y) → (Fin m → Y))
        = Prod.fst ∘ (Equiv.prodComm (Fin m) (Fin m → Y)) := by funext x; rfl
    rw [this]
    exact balanced_comp _ _ (balanced_equiv _) balanced_fst
  have hh : Balanced h := balanced_comp _ _ hg hsnd
  set T := Finset.univ.filter (fun v : Fin m → Y => ∃ j, v j = y j)
  have hT : T.Nonempty :=
    ⟨y, Finset.mem_filter.2 ⟨Finset.mem_univ _, ⟨0, Nat.pos_of_ne_zero (NeZero.ne m)⟩, rfl⟩⟩
  have hE : E = Finset.univ.filter (fun x => h x ∈ T) := by
    ext x; simp [E, T]
  have hrel : relEnt (condUnif E) (unif Ω) = Real.log (Fintype.card (Fin m → Y) / T.card) := by
    rw [hE]; exact relEnt_condUnif_preimage hh T hT
  have hEne : E.Nonempty := by
    obtain ⟨v, hv⟩ := hT
    obtain ⟨x, hx⟩ := nonempty_fibre_of_balanced hh v
    refine ⟨x, ?_⟩
    rw [hE]
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx ⊢
    rw [hx]; exact hv
  refine ⟨?_, fun p hp hsupp => ?_⟩
  · rw [hrel]
    set N := Fintype.card Y
    have hN : 1 ≤ N := Fintype.card_pos
    have hTc : (T.card : ℝ) = (N : ℝ) ^ m - ((N : ℝ) - 1) ^ m := by
      have h1 : T.card + (Finset.univ.filter (fun v : Fin m → Y => ∀ j, v j ≠ y j)).card
          = N ^ m := by
        rw [show N ^ m = Fintype.card (Fin m → Y) by simp [N], ← Finset.card_univ,
          ← Finset.card_union_of_disjoint]
        · congr 1
          ext v; simp only [T, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and,
            iff_true]
          by_cases hv : ∃ j, v j = y j
          · exact Or.inl hv
          · push Not at hv; exact Or.inr hv
        · rw [Finset.disjoint_filter]
          rintro v - ⟨j, hj⟩ hall
          exact hall j hj
      have h2 : (Finset.univ.filter (fun v : Fin m → Y => ∀ j, v j ≠ y j)).card
          = (N - 1) ^ m := by
        rw [← card_avoid y, Fintype.card_subtype]
      rw [h2] at h1
      have h3 : ((T.card : ℕ) : ℝ) + (((N - 1) ^ m : ℕ) : ℝ) = ((N ^ m : ℕ) : ℝ) := by
        exact_mod_cast h1
      push_cast [Nat.cast_sub hN] at h3
      linarith
    have hNr : (0 : ℝ) < N := by exact_mod_cast hN
    have hpow : ((N : ℝ) - 1) ^ m < (N : ℝ) ^ m := by
      have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast hN
      exact pow_lt_pow_left₀ (by linarith) (by linarith) (NeZero.ne m)
    rw [Fintype.card_fun, Fintype.card_fin, hTc, ← Real.log_inv]
    congr 1
    rw [show (1 : ℝ) - (N : ℝ)⁻¹ = ((N : ℝ) - 1) / N by field_simp, div_pow]
    push_cast
    have hNm : (0 : ℝ) < (N : ℝ) ^ m := by positivity
    field_simp
    rfl
  · rw [relEnt_condUnif E hEne]
    exact relEnt_ge_of_support p hp E hEne hsupp

/-- `RB-6c`: the location gap. -/
theorem location_gap (n m : ℕ) (hm : 0 < m) (hmn : m ≤ n) :
    Real.log m + Real.log (1 - ((m : ℝ) - 1) / (2 * n)) ≤ Real.log n + Real.log (1 - (1 - (n : ℝ)⁻¹) ^ m) ∧
    Real.log n + Real.log (1 - (1 - (n : ℝ)⁻¹) ^ m) ≤ Real.log m := by
  have hn : 0 < n := lt_of_lt_of_le hm hmn
  have hnr : (0 : ℝ) < n := by exact_mod_cast hn
  have hmr : (0 : ℝ) < m := by exact_mod_cast hm
  have hmnr : (m : ℝ) ≤ n := by exact_mod_cast hmn
  set a : ℝ := (n : ℝ)⁻¹ with ha
  have ha0 : 0 < a := inv_pos.2 hnr
  have ha1 : a ≤ 1 := inv_le_one_of_one_le₀ (by exact_mod_cast hn)
  have hna : (n : ℝ) * a = 1 := mul_inv_cancel₀ hnr.ne'
  -- second-order bound `(1 - a)^k ≤ 1 - k a + k (k - 1)/2 a^2`
  have hbon : ∀ k : ℕ, (1 - a) ^ k ≤ 1 - k * a + k * (k - 1) / 2 * a ^ 2 := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      have h1a : 0 ≤ 1 - a := by linarith
      calc (1 - a) ^ (k + 1) = (1 - a) ^ k * (1 - a) := pow_succ _ _
        _ ≤ (1 - k * a + k * (k - 1) / 2 * a ^ 2) * (1 - a) :=
            mul_le_mul_of_nonneg_right ih h1a
        _ ≤ 1 - ((k + 1 : ℕ) : ℝ) * a + ((k + 1 : ℕ) : ℝ) * (((k + 1 : ℕ) : ℝ) - 1) / 2 * a ^ 2 := by
            push_cast
            have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
            have : 0 ≤ (k : ℝ) * (k - 1) / 2 * a ^ 3 ∨ k = 0 := by
              rcases Nat.eq_zero_or_pos k with h | h
              · exact Or.inr h
              · left
                have : (1 : ℝ) ≤ k := by exact_mod_cast h
                apply mul_nonneg (div_nonneg (mul_nonneg hk (by linarith)) (by norm_num))
                positivity
            rcases this with h | h
            · nlinarith
            · subst h; push_cast; nlinarith
  -- Bernoulli
  have hber : 1 - m * a ≤ (1 - a) ^ m := by
    have := one_add_mul_le_pow (a := -a) (by linarith) m
    simpa [sub_eq_add_neg, mul_neg] using this
  have hx : 0 < 1 - (1 - a) ^ m := by
    have : (1 - a) ^ m < 1 := pow_lt_one₀ (by linarith) (by linarith) hm.ne'
    linarith
  have hy : 0 < 1 - ((m : ℝ) - 1) / (2 * n) := by
    have : ((m : ℝ) - 1) / (2 * n) < 1 := by
      rw [div_lt_one (by positivity)]; linarith
    linarith
  constructor
  · rw [← Real.log_mul hmr.ne' hy.ne', ← Real.log_mul hnr.ne' hx.ne']
    apply Real.log_le_log (mul_pos hmr hy)
    have hb := hbon m
    have : (m : ℝ) * (1 - ((m : ℝ) - 1) / (2 * n))
        = n * (m * a - m * (m - 1) / 2 * a ^ 2) := by
      rw [ha]; field_simp
    rw [this]
    apply mul_le_mul_of_nonneg_left _ hnr.le
    linarith
  · rw [← Real.log_mul hnr.ne' hx.ne']
    apply Real.log_le_log (mul_pos hnr hx)
    have : (n : ℝ) * (1 - (1 - a) ^ m) ≤ n * (m * a) :=
      mul_le_mul_of_nonneg_left (by linarith) hnr.le
    rw [show (n : ℝ) * (m * a) = m by rw [← mul_assoc, mul_comm (n : ℝ), mul_assoc, hna, mul_one]]
      at this
    exact this

end Locate

/-! ### Targets `RB-7`: the cost of renewing readiness -/

section Renew

/-- `RB-7a`: `N` bits retained as copies beside what they copy cost `N log 2`. -/
theorem retained_copies_cost {A B : Type} [Fintype A] [Fintype B] [DecidableEq A] [DecidableEq B] {N : ℕ}
    (φ : Equiv.Perm (A × B)) (p₀ : A × B → ℝ) (hp : IsLaw p₀) (T : ℤ)
    (f : A → Fin N → Bool) (g : B → Fin N → Bool) (hbal : Balanced g)
    (hcopy : ∀ s, evolve φ T p₀ s ≠ 0 → f s.1 = g s.2) :
    N * Real.log 2 ≤ relEnt p₀ (unif (A × B)) := by
  have h := multi_record_bound φ p₀ hp.1 hp.2 T f g (fun y => congrFun hbal y)
  have hmis : ∀ k, mismatch (evolve φ T p₀) f g k = 0 := by
    intro k
    unfold mismatch
    refine Finset.sum_eq_zero fun s _ => ?_
    split_ifs with hk
    · rfl
    · by_contra hs
      exact hk (by rw [hcopy s hs])
  simp only [hmis, Real.binEntropy_zero, zero_div, sub_zero, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul, mul_one] at h
  have hl : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  rwa [le_div_iff₀ hl] at h

/-- `RB-7b`: the cone form, for disjoint regions. -/
theorem retained_copies_cone {ι Q : Type} [DecidableEq ι] [Fintype ι] [Fintype Q] [DecidableEq Q] {N : ℕ}
  (φ : Equiv.Perm (ι → Q)) (G : CouplingGraph ⇑φ) (A B : Finset ι) (hAB : Disjoint A B) (T : ℕ) (s₀ : ι → Q)
  (e : Conf (A ∪ B) Q ≃ Conf A Q × Conf B Q)
  (he : ∀ c, e c = (confRestrict Finset.subset_union_left c, confRestrict Finset.subset_union_right c))
  (p : Conf (ball G (A ∪ B) T) Q → ℝ) (hp : IsLaw p)
  (f : Conf A Q → Fin N → Bool) (g : Conf B Q → Fin N → Bool) (hbal : Balanced g)
  (hcopy : ∀ y, p y ≠ 0 → f (e (coneMap ⇑φ G (A ∪ B) T s₀ y)).1 = g (e (coneMap ⇑φ G (A ∪ B) T s₀ y)).2) :
  N * Real.log 2 ≤ relEnt p (unif _) := by
  classical
  obtain ⟨y₀⟩ := nonempty_of_isLaw hp
  set k := e ∘ coneMap ⇑φ G (A ∪ B) T s₀
  have hk : Balanced k :=
    balanced_comp _ _ (coneMap_balanced φ G (A ∪ B) T s₀ ⟨coneMap ⇑φ G (A ∪ B) T s₀ y₀⟩)
      (balanced_equiv e)
  have hq := isLaw_marg hp k
  have h1 := retained_copies_cost (1 : Equiv.Perm (Conf A Q × Conf B Q)) (marg p k) hq 0 f g hbal
    (by
      intro s hs
      have hs' : marg p k s ≠ 0 := by simpa [evolve, push] using hs
      obtain ⟨y, hy, hpy⟩ := exists_of_marg_ne_zero hs'
      rw [← hy]
      exact hcopy y hpy)
  exact h1.trans (relEnt_marg_le p k hp hk)

end Renew

end ReadinessBudget

/-! ### Axioms -/

#print axioms ReadinessBudget.relEnt_evolve_unif'
#print axioms ReadinessBudget.relEnt_nonneg
#print axioms ReadinessBudget.relEnt_marg_le
#print axioms ReadinessBudget.balanced_comp
#print axioms ReadinessBudget.balanced_restrict
#print axioms ReadinessBudget.restrict_unbalanced_empty
#print axioms ReadinessBudget.relEnt_condUnif
#print axioms ReadinessBudget.cond_cost
#print axioms ReadinessBudget.cond_cost_attained
#print axioms ReadinessBudget.invariant_readout
#print axioms ReadinessBudget.leap_reversal
#print axioms ReadinessBudget.x1_ready
#print axioms ReadinessBudget.x1_ball_uniform
#print axioms ReadinessBudget.x1_not_nn
#print axioms ReadinessBudget.x2_reset_ready
#print axioms ReadinessBudget.x2_reset_not_injective
#print axioms ReadinessBudget.x3_pair
#print axioms ReadinessBudget.x3_in_cone
#print axioms ReadinessBudget.x3_departure
#print axioms ReadinessBudget.x3_uniform
#print axioms ReadinessBudget.x3_not_ready
#print axioms ReadinessBudget.x4_not_cond
#print axioms ReadinessBudget.x4_marg
#print axioms ReadinessBudget.x4_cost
#print axioms ReadinessBudget.x4
#print axioms ReadinessBudget.x5_point
#print axioms ReadinessBudget.x5
#print axioms ReadinessBudget.x6_pair
#print axioms ReadinessBudget.x6_swap
#print axioms ReadinessBudget.x6_law
#print axioms ReadinessBudget.x6_not_ready
#print axioms ReadinessBudget.x7
#print axioms ReadinessBudget.x7_parked
#print axioms ReadinessBudget.corr_no_ready
#print axioms ReadinessBudget.corr_no_ready_evolve
#print axioms ReadinessBudget.siteSwap_bitPair
#print axioms ReadinessBudget.x8_cnot_ready
#print axioms ReadinessBudget.cone_budget
#print axioms ReadinessBudget.cone_ready_cost
#print axioms ReadinessBudget.cone_budget_leap
#print axioms ReadinessBudget.cone_budget_tight
#print axioms ReadinessBudget.cond_is_cone_departure
#print axioms ReadinessBudget.invariant_ready_frozen
#print axioms ReadinessBudget.invariant_ready_no_record
#print axioms ReadinessBudget.selection_is_invariant_law
#print axioms ReadinessBudget.leap_loschmidt
#print axioms ReadinessBudget.arrow_budget
#print axioms ReadinessBudget.located_ready_cost
#print axioms ReadinessBudget.located_ready_tight
#print axioms ReadinessBudget.unlocated_ready_min
#print axioms ReadinessBudget.location_gap
#print axioms ReadinessBudget.retained_copies_cost
#print axioms ReadinessBudget.retained_copies_cone
