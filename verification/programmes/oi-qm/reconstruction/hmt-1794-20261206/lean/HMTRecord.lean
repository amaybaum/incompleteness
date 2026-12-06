import OIBridge.FiniteEntropy

/-!
# Unit HMT (#1794): kernel statements

Laws are finite, sum-form functions `p : α → ℝ`; `entropy` and `marg` are those of
`OIBridge.FiniteEntropy`. The departure of a law `ρ` on a finite type `Z` is
`log |Z| − H(ρ)`; a map is balanced when it pushes the uniform law to the uniform law.

* `l2_support`, `hmt_pair_ready_point`: the readiness exclusion of the plan (section 2), re-proved
  here. If a configuration set is invariant under every translation and a dynamics that commutes
  with translations is injective, then one site's value being constant on the set at some time
  forces the set to have at most one point; the support of an embedded-target law contains the
  medium's support, so a region ready under it is ready under the medium.
* `nc_c_balanced`: the cone bound NC-C under a hypothesis on the holder's cone map. With the target
  uniform and independent of the medium, the holder's readout a function of the target and of the
  medium in its backward cone, and every target slice of that readout balanced,
  `I(R; T) + I(Rest; T) − H(T)` is at most the departure of the medium's law on the cone, for every
  readout `Rest` of the rest, whatever it depends on.
* `nc_c_saturated`: the cone bound when the holder's readout and the rest's readout together are a
  bijective image of the configuration: the redundant information is at most the departure of the
  whole medium (`red_le_global`).
* `red_le_mutInf`: the redundant information is at most `I(R; T)` for any readouts.

No premise is adopted or changed. Read about the substratum, the results are conditional on ledger
items (viii), (x), (xi) and (xiii); the hypothesis of `nc_c_balanced` is not a property of every
bijection (see the record's section 4).
-/

namespace HMT

open OIBridge.FiniteEntropy

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.style.haveILetI false

/-! ### Readiness exclusion -/

section L2

variable {ι V : Type*} [AddCommGroup ι]

/-- Translation of a configuration: `(τ a x) i = x (i + a)`. -/
def tr (a : ι) (x : ι → V) : ι → V := fun i => x (i + a)

theorem iterate_tr_comm (φ : (ι → V) → (ι → V)) (hφ : ∀ a x, φ (tr a x) = tr a (φ x))
    (a : ι) (t : ℕ) (x : ι → V) : φ^[t] (tr a x) = tr a (φ^[t] x) := by
  induction t generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply, Function.iterate_succ_apply, hφ, ih]

/-- L2, support form. -/
theorem l2_support (φ : (ι → V) → (ι → V)) (hinj : Function.Injective φ)
    (hφ : ∀ a x, φ (tr a x) = tr a (φ x)) (S : Set (ι → V)) (hS : ∀ a, ∀ x ∈ S, tr a x ∈ S)
    (t : ℕ) (j : ι) (hready : ∀ x ∈ S, ∀ y ∈ S, (φ^[t] x) j = (φ^[t] y) j) :
    S.Subsingleton := by
  intro x hx y hy
  apply (hinj.iterate t)
  funext i
  have key : ∀ z : ι → V, (φ^[t] z) i = (φ^[t] (tr (i - j) z)) j := by
    intro z
    rw [iterate_tr_comm φ hφ]
    simp [tr]
  rw [key x, key y]
  exact hready _ (hS _ x hx) _ (hS _ y hy)

/-- The support of an embedded-target law: configurations that agree off `T` with a point of the
medium's support. -/
def embed (T : Set ι) (S : Set (ι → V)) : Set (ι → V) :=
  {x | ∃ y ∈ S, ∀ i ∉ T, x i = y i}

theorem subset_embed (T : Set ι) (S : Set (ι → V)) : S ⊆ embed T S :=
  fun x hx => ⟨x, hx, fun _ _ => rfl⟩

/-- The readiness exclusion: a site that is ready under the embedded-target law at time `t` is
ready under the medium, so the medium's support has at most one point. -/
theorem hmt_pair_ready_point (φ : (ι → V) → (ι → V)) (hinj : Function.Injective φ)
    (hφ : ∀ a x, φ (tr a x) = tr a (φ x)) (S : Set (ι → V)) (hS : ∀ a, ∀ x ∈ S, tr a x ∈ S)
    (T : Set ι) (t : ℕ) (j : ι)
    (hready : ∀ x ∈ embed T S, ∀ y ∈ embed T S, (φ^[t] x) j = (φ^[t] y) j) :
    S.Subsingleton :=
  l2_support φ hinj hφ S hS t j fun x hx y hy =>
    hready x (subset_embed T S hx) y (subset_embed T S hy)

end L2

/-! ### Finite-law tools -/

section Tools

variable {α β γ : Type*} [Fintype α] [Fintype β] [Fintype γ]

/-- The uniform law. -/
noncomputable def unif (α : Type*) [Fintype α] (_a : α) : ℝ := (Fintype.card α : ℝ)⁻¹

/-- A law: nonnegative, total mass one. -/
def IsLaw (p : α → ℝ) : Prop := (∀ a, 0 ≤ p a) ∧ ∑ a, p a = 1

/-- Balanced: pushes the uniform law to the uniform law. -/
def Balanced [DecidableEq β] (g : α → β) : Prop := marg (unif α) g = unif β

/-- Mutual information of two readouts under `w`, in nats. -/
noncomputable def mutInf {σ : Type*} [Fintype σ] [DecidableEq α] [DecidableEq β] (w : σ → ℝ)
    (a : σ → α) (b : σ → β) : ℝ :=
  entropy (marg w a) + entropy (marg w b) - entropy (marg w (fun s => (a s, b s)))

theorem marg_eq_sum_ite [DecidableEq β] (w : α → ℝ) (e : α → β) (b : β) :
    marg w e b = ∑ a, if e a = b then w a else 0 := by
  rw [marg, Finset.sum_filter]

theorem le_marg_apply [DecidableEq β] {w : α → ℝ} (hw : ∀ a, 0 ≤ w a) (e : α → β) (a : α) :
    w a ≤ marg w e (e a) := by
  rw [marg]
  exact Finset.single_le_sum (f := w) (fun x _ => hw x)
    (Finset.mem_filter.2 ⟨Finset.mem_univ a, rfl⟩)

theorem isLaw_marg [DecidableEq β] {p : α → ℝ} (hp : IsLaw p) (e : α → β) : IsLaw (marg p e) := by
  classical
  exact ⟨marg_nonneg hp.1 e, by rw [sum_marg]; exact hp.2⟩

theorem nonempty_of_isLaw {p : α → ℝ} (hp : IsLaw p) : Nonempty α := by
  by_contra h
  rw [not_nonempty_iff] at h
  have := hp.2
  simp at this


/-- Data processing in entropy form: a balanced map loses at most `log (|α| / |β|)` of entropy. -/
theorem entropy_marg_ge [DecidableEq β] (p : α → ℝ) (g : α → β) (hp : IsLaw p) (hg : Balanced g) :
    entropy p + Real.log (Fintype.card β) - Real.log (Fintype.card α) ≤ entropy (marg p g) := by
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
  linarith

end Tools

/-! ### The redundancy bound -/

section Red

variable {σ α β γ : Type*} [Fintype σ] [DecidableEq σ] [Fintype α] [Fintype β] [Fintype γ]
  [DecidableEq α] [DecidableEq β] [DecidableEq γ]

/-- `I(C; T) ≤ H(T)`. -/
theorem mutInf_le_entropy_right (w : σ → ℝ) (hw : IsLaw w) (c : σ → γ) (t : σ → α) :
    mutInf w c t ≤ entropy (marg w t) := by
  have h := entropy_le_entropy_pair w hw.1 hw.2 t c
  have hsw : entropy (marg w (fun s => (c s, t s))) = entropy (marg w (fun s => (t s, c s))) :=
    entropy_marg_recode w (fun s => (t s, c s)) Prod.swap Prod.swap_injective
  unfold mutInf
  linarith

/-- The redundant information `I(R; T) + I(C; T) − H(T)` is at most `I(R; T)`, for any readouts
`R` and `C`. -/
theorem red_le_mutInf (w : σ → ℝ) (hw : IsLaw w) (r : σ → β) (c : σ → γ) (t : σ → α) :
    mutInf w r t + mutInf w c t - entropy (marg w t) ≤ mutInf w r t := by
  linarith [mutInf_le_entropy_right w hw c t]

/-- **Global bound.** If the holder's and the rest's readouts together determine the state, the
redundant information is at most `log |β| + log |γ| − H(w)`: with `|β| |γ|` the number of states,
the departure of the law. -/
theorem red_le_global [Nonempty β] [Nonempty γ] (w : σ → ℝ) (hw : IsLaw w) (r : σ → β) (c : σ → γ)
    (t : σ → α) (hinj : Function.Injective (fun s => (r s, c s))) :
    mutInf w r t + mutInf w c t - entropy (marg w t)
      ≤ Real.log (Fintype.card β) + Real.log (Fintype.card γ) - entropy w := by
  have hcmi := cmi_nonneg w hw.1 hw.2 r t c
  rw [cmi_eq] at hcmi
  have hinj3 : Function.Injective (fun s => (r s, t s, c s)) := by
    intro x y hxy
    simp only [Prod.mk.injEq] at hxy
    exact hinj (Prod.ext hxy.1 hxy.2.2)
  have h3 : entropy (marg w (fun s => (r s, t s, c s))) = entropy w :=
    entropy_marg_of_injective hinj3
  have hr := entropy_le_log_card _ (isLaw_marg hw r).1 (isLaw_marg hw r).2
  have hc := entropy_le_log_card _ (isLaw_marg hw c).1 (isLaw_marg hw c).2
  unfold mutInf
  linarith

end Red

/-! ### NC-C under balanced target slices -/

section NCC

variable {Tt Z W Y Y' : Type} [Fintype Tt] [Fintype Z] [Fintype W] [Fintype Y] [Fintype Y']
  [DecidableEq Tt] [DecidableEq Z] [DecidableEq W] [DecidableEq Y] [DecidableEq Y']

/-- The embedded-target law: the target uniform, the medium `ρ` on cone and outside. -/
noncomputable def hmtLaw (ρ : Z × W → ℝ) : Tt × (Z × W) → ℝ := fun x => unif Tt x.1 * ρ x.2

/-- The law of (target, cone medium). -/
noncomputable def coneLaw (ρ : Z × W → ℝ) : Tt × Z → ℝ := fun y => unif Tt y.1 * marg ρ Prod.fst y.2

theorem marg_hmtLaw_cone (ρ : Z × W → ℝ) :
    marg (hmtLaw (Tt := Tt) ρ) (fun x => (x.1, x.2.1)) = coneLaw ρ := by
  classical
  funext ⟨t, z⟩
  rw [marg_eq_sum_ite, coneLaw, marg_eq_sum_ite, Fintype.sum_prod_type, Finset.mul_sum]
  simp only [hmtLaw, Prod.mk.injEq]
  rw [Finset.sum_eq_single t (fun b _ hb => by simp [hb]) (by simp)]
  simp only [true_and]
  refine Finset.sum_congr rfl fun x _ => ?_
  by_cases hx : x.1 = z <;> simp [hx]

theorem isLaw_coneLaw [Nonempty Tt] (ρ : Z × W → ℝ) (hρ : IsLaw ρ) : IsLaw (coneLaw (Tt := Tt) ρ) := by
  have hm := isLaw_marg hρ Prod.fst
  have hT : (0 : ℝ) < Fintype.card Tt := by exact_mod_cast Fintype.card_pos
  refine ⟨fun y => mul_nonneg (inv_nonneg.2 hT.le) (hm.1 _), ?_⟩
  simp only [coneLaw]
  rw [Fintype.sum_prod_type]
  simp only [← Finset.mul_sum, hm.2, mul_one, unif, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  exact mul_inv_cancel₀ hT.ne'

/-- Entropy of a law with a uniform independent factor. -/
theorem entropy_unif_mul {α β : Type} [Fintype α] [Fintype β] [Nonempty α] (ρ : β → ℝ)
    (hρ : IsLaw ρ) :
    entropy (fun x : α × β => unif α x.1 * ρ x.2) = Real.log (Fintype.card α) + entropy ρ := by
  have hT : (0 : ℝ) < Fintype.card α := by exact_mod_cast Fintype.card_pos
  rw [entropy, Fintype.sum_prod_type]
  simp only [Real.negMulLog_mul]
  rw [Finset.sum_congr rfl (fun t _ => Finset.sum_add_distrib), Finset.sum_add_distrib]
  simp only [← Finset.mul_sum, ← Finset.sum_mul, hρ.2, one_mul, unif, Finset.sum_const,
    Finset.card_univ, nsmul_eq_mul]
  rw [← entropy]
  have h2 : (Fintype.card α : ℝ) * Real.negMulLog (Fintype.card α : ℝ)⁻¹
      = Real.log (Fintype.card α) := by
    rw [Real.negMulLog, Real.log_inv]
    field_simp
  rw [h2]
  field_simp

theorem entropy_coneLaw [Nonempty Tt] (ρ : Z × W → ℝ) (hρ : IsLaw ρ) :
    entropy (coneLaw (Tt := Tt) ρ) = Real.log (Fintype.card Tt) + entropy (marg ρ Prod.fst) :=
  entropy_unif_mul (marg ρ Prod.fst) (isLaw_marg hρ Prod.fst)

/-- Balanced target slices make (holder, target) balanced. -/
theorem balanced_pair [Nonempty Tt] (hR : Tt × Z → Y) (hslice : ∀ t, Balanced (fun z => hR (t, z))) :
    Balanced (fun y : Tt × Z => (hR y, y.1)) := by
  classical
  have hT : (0 : ℝ) < Fintype.card Tt := by exact_mod_cast Fintype.card_pos
  funext ⟨r, t⟩
  have hs := congrFun (hslice t) r
  rw [marg_eq_sum_ite] at hs ⊢
  rw [Fintype.sum_prod_type, Finset.sum_eq_single t]
  · simp only [Prod.mk.injEq, and_true]
    have : ∀ z : Z, (if hR (t, z) = r then unif (Tt × Z) (t, z) else 0)
        = (Fintype.card Tt : ℝ)⁻¹ * (if hR (t, z) = r then unif Z z else 0) := by
      intro z
      split_ifs <;> simp [unif, Fintype.card_prod, mul_comm]
    rw [Finset.sum_congr rfl (fun z _ => this z), ← Finset.mul_sum, hs]
    simp [unif, Fintype.card_prod, mul_comm]
  · intro b _ hb
    exact Finset.sum_eq_zero fun z _ => by
      simp only [Prod.mk.injEq]
      rw [if_neg (fun h => hb h.2)]
  · simp

/-- **NC-C under balanced target slices.** Under the embedded-target law (target uniform and
independent of the medium `ρ`), let the holder's readout depend only on the target and on the
medium in its backward cone, `R x = hR (x.1, x.2.1)`, with every target slice `hR (t, ·)` balanced.
Then for every readout `C` of the rest, `I(R; T) + I(C; T) − H(T)` is at most the departure
`log |Z| − H(ρ_Z)` of the medium's law on the cone. -/
theorem nc_c_balanced [Nonempty Tt] [Nonempty Y] (ρ : Z × W → ℝ) (hρ : IsLaw ρ)
    (hR : Tt × Z → Y) (hslice : ∀ t, Balanced (fun z => hR (t, z)))
    (C : Tt × (Z × W) → Y') :
    let p := hmtLaw (Tt := Tt) ρ
    mutInf p (fun x => hR (x.1, x.2.1)) Prod.fst + mutInf p C Prod.fst - entropy (marg p Prod.fst)
      ≤ Real.log (Fintype.card Z) - entropy (marg ρ Prod.fst) := by
  classical
  intro p
  have hT : (0 : ℝ) < Fintype.card Tt := by exact_mod_cast Fintype.card_pos
  have hY : (0 : ℝ) < Fintype.card Y := by exact_mod_cast Fintype.card_pos
  have hcl := isLaw_coneLaw (Tt := Tt) ρ hρ
  haveI : Nonempty Z := nonempty_of_isLaw (isLaw_marg hρ Prod.fst)
  have hZ : (0 : ℝ) < Fintype.card Z := by exact_mod_cast Fintype.card_pos
  have hp : IsLaw p := by
    have h := isLaw_marg hcl id
    refine ⟨fun x => mul_nonneg (inv_nonneg.2 hT.le) (hρ.1 _), ?_⟩
    have := sum_marg p (fun x => (x.1, x.2.1))
    rw [marg_hmtLaw_cone, hcl.2] at this
    exact this.symm
  -- step 1: the redundancy is at most `I(R; T)`
  have h1 := red_le_mutInf p hp (fun x => hR (x.1, x.2.1)) C Prod.fst
  -- step 2: `H(R, T) ≥ log |Y| + log |Tt| − D(ρ_Z)` by data processing from the cone law
  have hpair : marg p (fun x => (hR (x.1, x.2.1), x.1))
      = marg (coneLaw ρ) (fun y : Tt × Z => (hR y, y.1)) := by
    rw [← marg_hmtLaw_cone, marg_marg]
    rfl
  have hdp := entropy_marg_ge (coneLaw (Tt := Tt) ρ) (fun y : Tt × Z => (hR y, y.1)) hcl
    (balanced_pair hR hslice)
  rw [entropy_coneLaw ρ hρ, ← hpair, Fintype.card_prod, Fintype.card_prod, Nat.cast_mul,
    Nat.cast_mul, Real.log_mul hY.ne' hT.ne', Real.log_mul hT.ne' hZ.ne'] at hdp
  -- step 3: `H(R) ≤ log |Y|`, `H(T) ≤ log |Tt|`
  have hRle := entropy_le_log_card _ (isLaw_marg hp (fun x => hR (x.1, x.2.1))).1
    (isLaw_marg hp (fun x => hR (x.1, x.2.1))).2
  have hTle := entropy_le_log_card _ (isLaw_marg hp Prod.fst).1 (isLaw_marg hp Prod.fst).2
  unfold mutInf at h1 ⊢
  linarith

/-- **NC-C when the cone covers every non-target site.** Under the embedded-target law, if the
state at `s` is a bijective image `(R, C)` of the initial configuration, the redundant information is
at most the departure `log |Z × W| − H(ρ)` of the whole medium. -/
theorem nc_c_saturated [Nonempty Tt] [Nonempty Y] [Nonempty Y'] (ρ : Z × W → ℝ) (hρ : IsLaw ρ)
    (R : Tt × (Z × W) → Y) (C : Tt × (Z × W) → Y')
    (hbij : Function.Bijective (fun x => (R x, C x))) :
    let p := hmtLaw (Tt := Tt) ρ
    mutInf p R Prod.fst + mutInf p C Prod.fst - entropy (marg p Prod.fst)
      ≤ Real.log (Fintype.card (Z × W)) - entropy ρ := by
  classical
  intro p
  have hT : (0 : ℝ) < Fintype.card Tt := by exact_mod_cast Fintype.card_pos
  have hp : IsLaw p := by
    refine ⟨fun x => mul_nonneg (inv_nonneg.2 hT.le) (hρ.1 _), ?_⟩
    show ∑ x : Tt × (Z × W), unif Tt x.1 * ρ x.2 = 1
    rw [Fintype.sum_prod_type]
    simp only [← Finset.mul_sum, hρ.2, mul_one, unif, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    exact mul_inv_cancel₀ hT.ne'
  have hg := red_le_global p hp R C Prod.fst hbij.1
  have hcard : Fintype.card Y * Fintype.card Y' = Fintype.card Tt * Fintype.card (Z × W) := by
    rw [← Fintype.card_prod, ← Fintype.card_prod]
    exact (Fintype.card_of_bijective hbij).symm
  have hY : (0 : ℝ) < Fintype.card Y := by exact_mod_cast Fintype.card_pos
  have hY' : (0 : ℝ) < Fintype.card Y' := by exact_mod_cast Fintype.card_pos
  haveI : Nonempty (Z × W) := nonempty_of_isLaw hρ
  have hZW : (0 : ℝ) < Fintype.card (Z × W) := by exact_mod_cast Fintype.card_pos
  have hlog : Real.log (Fintype.card Y) + Real.log (Fintype.card Y')
      = Real.log (Fintype.card Tt) + Real.log (Fintype.card (Z × W)) := by
    rw [← Real.log_mul hY.ne' hY'.ne', ← Real.log_mul hT.ne' hZW.ne']
    exact_mod_cast congrArg (fun n : ℕ => Real.log n) hcard
  have hent : entropy p = Real.log (Fintype.card Tt) + entropy ρ := entropy_unif_mul ρ hρ
  linarith

end NCC

end HMT

#print axioms HMT.l2_support
#print axioms HMT.hmt_pair_ready_point
#print axioms HMT.entropy_marg_ge
#print axioms HMT.red_le_mutInf
#print axioms HMT.balanced_pair
#print axioms HMT.entropy_coneLaw
#print axioms HMT.nc_c_balanced
#print axioms HMT.red_le_global
#print axioms HMT.entropy_unif_mul
#print axioms HMT.nc_c_saturated
