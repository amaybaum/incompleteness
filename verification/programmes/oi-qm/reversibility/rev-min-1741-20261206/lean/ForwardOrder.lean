import ForwardChannel

/-!
# Menu order and the return theorems on a forward update (#1741, REV-MIN)

Menu conditions on a forward realization `R` (update `F = R.step`, prior support `S`):
G (`Function.Bijective R.step`), W2s (`ReturnsOnSupport R`), FI∞ (`FIInfty R`), FI_t (`FIAt R t`),
W4 (`W4 R`: `Γ_n = 1` for some `n ≥ 1`), G0 (no condition).

Contents.
* Order, numbered as the plan's §2 lists it: O1 `returnsOnSupport_of_bijective`; O2 the converse
  under full support is REV-FR's `fr3_full_support`; O3 `fiInfty_of_returnsOnSupport`,
  `w4_of_returnsOnSupport`; O4 `fiAt_mono`; O5 `fiAt_of_rooted_one`, `fiAt_of_w4`. The sanity
  models `m1`, `m1u`, `m2`, `m3` (`m1_facts`, `m1u_facts`, `m2_facts`, `m3_facts`) give
  `sanity_separations`: FI∞ and W4 are incomparable, and FI∞ does not imply G with `S = H`.
* T-B forward forms: `fwd_no_stochastic_divisor`, `fwd_pIndivisible_of_return_nonperm`,
  `fwd_pIndivisible_at_supportReturn` (under W4, resp. W2s), `fwd_exists_positive_rooted_period`
  (under W2s), each with its specialization to the existing bijective theorem.
* Countermodels for the decision rule: `tb_return_countermodel` (FI∞, every FI_t: the W4-typed
  return theorems fail), `period_countermodels` (FI∞ and W4: the period fails),
  `c2_family_countermodel` (W4 and FI_1: the family is not trace preserving at `t = 2`),
  `fi_strict_countermodel` (for every `t`, FI_t without FI_{t+1}: not trace preserving at `t + 1`),
  `c5_needs_bijectivity` (W2s with `S ≠ H`: `V_F` is not unitary), and
  `PhiF_tracePreserving_upto_return` (W4 at `n`: trace preservation at every `s ≤ n`).

Scope: finite carriers and rooted preparations.
-/

namespace OIBridge
namespace ForwardOrder

open Finset Matrix CausalReadback ForwardRootedReturn ForwardChannel RootedClassification

section Order

variable {V H : Type*} [Fintype V] [DecidableEq V] [Fintype H]

/-- W4: a positive time at which the rooted map is the identity. -/
def W4 (R : ForwardRootedRealization V H) : Prop := ∃ n : ℕ, 1 ≤ n ∧ forwardRootedMap R n = 1

/-- **O1.** G ⇒ W2s. -/
theorem returnsOnSupport_of_bijective (R : ForwardRootedRealization V H)
    (hb : Function.Bijective R.step) : ReturnsOnSupport R :=
  returnsOnSupport_toForward
    (⟨Equiv.ofBijective R.step hb, R.prior, R.prior_nonneg, R.prior_sum⟩ : RootedRealization V H)

omit [Fintype V] [DecidableEq V] in
/-- Iterated returns on the support. -/
theorem iterate_mul_support_return (R : ForwardRootedRealization V H) (L : ℕ)
    (hret : ∀ a : V, ∀ h : H, 0 < R.prior h → R.step^[L] (a, h) = (a, h)) (k : ℕ)
    (a : V) (g : H) (hg : 0 < R.prior g) : R.step^[k * L] (a, g) = (a, g) := by
  induction k with
  | zero => simp
  | succ k ih => rw [Nat.succ_mul, Function.iterate_add_apply, hret a g hg, ih]

/-- **O3.** W2s ⇒ FI∞. -/
theorem fiInfty_of_returnsOnSupport (R : ForwardRootedRealization V H)
    (hW2 : ReturnsOnSupport R) : FIInfty R := by
  obtain ⟨hL, hret, -, -⟩ := fr1_support_return R hW2
  intro t _ g hg x y hxy
  simp only at hxy
  have hle : t ≤ t * supportReturnTime R := Nat.le_mul_of_pos_right t hL
  have heq : R.step^[t * supportReturnTime R] (x, g) =
      R.step^[t * supportReturnTime R] (y, g) := by
    rw [← Nat.sub_add_cancel hle, Function.iterate_add_apply, Function.iterate_add_apply, hxy]
  rw [iterate_mul_support_return R _ hret t x g hg,
    iterate_mul_support_return R _ hret t y g hg] at heq
  exact congrArg Prod.fst heq

/-- **O3.** W2s ⇒ W4 (FR-1). -/
theorem w4_of_returnsOnSupport (R : ForwardRootedRealization V H) (hW2 : ReturnsOnSupport R) :
    W4 R := by
  obtain ⟨hL, -, hone, -⟩ := fr1_support_return R hW2
  exact ⟨supportReturnTime R, hL, hone⟩

omit [Fintype V] [DecidableEq V] in
/-- **O4.** FI_t ⇒ FI_s for `s ≤ t`; FI∞ ⇒ FI_t is the definition. -/
theorem fiAt_mono (R : ForwardRootedRealization V H) {s t : ℕ} (hst : s ≤ t)
    (h : FIAt R t) : FIAt R s := by
  intro g hg x y hxy
  apply h g hg
  simp only at hxy ⊢
  rw [← Nat.sub_add_cancel hst, Function.iterate_add_apply, Function.iterate_add_apply, hxy]

omit [Fintype V] in
/-- **O5.** `Γ_n = 1` ⇒ FI_n on the support. -/
theorem fiAt_of_rooted_one (R : ForwardRootedRealization V H) {n : ℕ}
    (h : forwardRootedMap R n = 1) : FIAt R n := by
  have key : ∀ a : V, ∀ g : H, 0 < R.prior g → (R.step^[n] (a, g)).1 = a := by
    intro a g hg
    by_contra hne
    have h1 := congrFun (congrFun h a) a
    rw [Matrix.one_apply_eq] at h1
    unfold forwardRootedMap at h1
    have hs : ∑ h : H, (if (R.step^[n] (a, h)).1 = a then 0 else R.prior h) = 0 := by
      have hpt : ∀ h : H, (if (R.step^[n] (a, h)).1 = a then 0 else R.prior h) =
          R.prior h - (if (R.step^[n] (a, h)).1 = a then R.prior h else 0) := by
        intro h
        split_ifs <;> ring
      rw [Finset.sum_congr rfl fun h _ => hpt h, Finset.sum_sub_distrib, R.prior_sum, h1]
      ring
    have hnn : ∀ h ∈ (Finset.univ : Finset H),
        0 ≤ (if (R.step^[n] (a, h)).1 = a then 0 else R.prior h) := by
      intro h _
      split_ifs
      · exact le_refl 0
      · exact R.prior_nonneg h
    have := (Finset.sum_eq_zero_iff_of_nonneg hnn).1 hs g (Finset.mem_univ g)
    rw [if_neg hne] at this
    exact (ne_of_gt hg) this
  intro g hg x y hxy
  have h1 := congrArg Prod.fst hxy
  simp only at h1
  rwa [key x g hg, key y g hg] at h1

omit [Fintype V] in
/-- **O5.** W4 at `n` ⇒ FI_s on the support for every `s ≤ n`. -/
theorem fiAt_of_w4 (R : ForwardRootedRealization V H) {n : ℕ}
    (h : forwardRootedMap R n = 1) {s : ℕ} (hs : s ≤ n) : FIAt R s :=
  fiAt_mono R hs (fiAt_of_rooted_one R h)

end Order

/-! ### The T-B forward forms -/

section TB

variable {V H : Type*} [Fintype V] [DecidableEq V] [Fintype H]

/-- `no_stochastic_divisor_of_return_nonperm` under W4 at `n`. -/
theorem fwd_no_stochastic_divisor (R : ForwardRootedRealization V H) (n s : ℕ)
    (hn : forwardRootedMap R n = 1)
    (hnonperm : ¬ ∃ σ : Equiv.Perm V, forwardRootedMap R s = σ.permMatrix ℝ) :
    ¬ ∃ Λ : Matrix V V ℝ, IsRowStochastic Λ ∧
      forwardRootedMap R n = forwardRootedMap R s * Λ := by
  rintro ⟨Λ, hΛ, hfactor⟩
  have hA : forwardRootedMap R s ∈ Matrix.rowStochastic ℝ V :=
    Matrix.mem_rowStochastic_iff_sum.mpr (forwardRootedMap_isRowStochastic R s)
  have hB : Λ ∈ Matrix.rowStochastic ℝ V := Matrix.mem_rowStochastic_iff_sum.mpr hΛ
  exact hnonperm (EquivalenceChain.isPermMatrix_of_stochastic_inverse hA hB
    (Or.inl (hfactor.symm.trans hn)))

/-- `pIndivisible_of_return_nonperm` under W4 at `n`. -/
theorem fwd_pIndivisible_of_return_nonperm (R : ForwardRootedRealization V H) {n s : ℕ}
    (hsn : s < n) (hn : forwardRootedMap R n = 1)
    (hnonperm : ¬ ∃ σ : Equiv.Perm V, forwardRootedMap R s = σ.permMatrix ℝ) :
    PIndivisibleWithin n (forwardRootedMap R) := by
  intro hdiv
  obtain ⟨Λ, hΛ, hfactor⟩ := hdiv s n hsn le_rfl
  exact fwd_no_stochastic_divisor R n s hn hnonperm ⟨Λ, hΛ, hfactor⟩

/-- `pIndivisible_at_order_of_nonperm` with the order replaced by the support return time
(under W2s); it is the W4 theorem at `n = supportReturnTime R`. -/
theorem fwd_pIndivisible_at_supportReturn (R : ForwardRootedRealization V H)
    (hW2 : ReturnsOnSupport R) {s : ℕ} (hsn : s < supportReturnTime R)
    (hnonperm : ¬ ∃ σ : Equiv.Perm V, forwardRootedMap R s = σ.permMatrix ℝ) :
    PIndivisibleWithin (supportReturnTime R) (forwardRootedMap R) :=
  fwd_pIndivisible_of_return_nonperm R hsn (fr1_support_return R hW2).2.2.1 hnonperm

/-- `exists_positive_rooted_period` under W2s. -/
theorem fwd_exists_positive_rooted_period (R : ForwardRootedRealization V H)
    (hW2 : ReturnsOnSupport R) :
    ∃ n : ℕ, 0 < n ∧ forwardRootedMap R n = 1 ∧
      ∀ t : ℕ, forwardRootedMap R (t + n) = forwardRootedMap R t := by
  obtain ⟨hL, -, hone, hper⟩ := fr1_support_return R hW2
  exact ⟨_, hL, hone, hper⟩

/-! Specializations to the existing bijective statements, through `RootedRealization.toForward`. -/

theorem no_stochastic_divisor_of_return_nonperm' (R : RootedRealization V H) (n s : ℕ)
    (hreturn : ∀ z : V × H, ((R.step : V × H → V × H)^[n]) z = z)
    (hnonperm : ¬ ∃ σ : Equiv.Perm V, rootedMap R s = σ.permMatrix ℝ) :
    ¬ ∃ Λ : Matrix V V ℝ, IsRowStochastic Λ ∧ rootedMap R n = rootedMap R s * Λ :=
  fwd_no_stochastic_divisor R.toForward n s
    (RootedRecurrenceBridge.rootedMap_eq_one_of_iterate_return R n hreturn) hnonperm

theorem pIndivisible_of_return_nonperm' (R : RootedRealization V H) {n s : ℕ} (hsn : s < n)
    (hreturn : ∀ z : V × H, ((R.step : V × H → V × H)^[n]) z = z)
    (hnonperm : ¬ ∃ σ : Equiv.Perm V, rootedMap R s = σ.permMatrix ℝ) :
    PIndivisibleWithin n (rootedMap R) :=
  fwd_pIndivisible_of_return_nonperm R.toForward hsn
    (RootedRecurrenceBridge.rootedMap_eq_one_of_iterate_return R n hreturn) hnonperm

theorem pIndivisible_at_order_of_nonperm' (R : RootedRealization V H) {s : ℕ}
    (hsn : s < orderOf R.step)
    (hnonperm : ¬ ∃ σ : Equiv.Perm V, rootedMap R s = σ.permMatrix ℝ) :
    PIndivisibleWithin (orderOf R.step) (rootedMap R) :=
  fwd_pIndivisible_of_return_nonperm R.toForward hsn
    (RootedRecurrenceBridge.rootedMap_at_order R) hnonperm

theorem exists_positive_rooted_period' (R : RootedRealization V H) :
    ∃ n : ℕ, 0 < n ∧ rootedMap R n = 1 ∧ ∀ t : ℕ, rootedMap R (t + n) = rootedMap R t :=
  fwd_exists_positive_rooted_period R.toForward (returnsOnSupport_toForward R)

/-- Under W4 at `n`, `Φ^F_s` is trace preserving for every `s ≤ n` (C2 with O5). -/
theorem PhiF_tracePreserving_upto_return [DecidableEq H] (R : ForwardRootedRealization V H)
    {n : ℕ} (hn : forwardRootedMap R n = 1) {s : ℕ} (hs : s ≤ n) :
    TracePreserving (PhiF R.step (priorC R) s) :=
  (PhiF_traceToPreservingAt_iff R s).2 (fiAt_of_w4 R hn hs)

end TB

/-! ### Sanity models and countermodels -/

section Models

/-- The flip of `Fin 2`. -/
def flip (v : Fin 2) : Fin 2 := if v = 0 then 1 else 0

theorem flip_injective : Function.Injective flip := by decide

/-- The uniform prior on `Fin 2`. -/
noncomputable def uniform2 (f : Fin 2 × Fin 2 → Fin 2 × Fin 2) :
    ForwardRootedRealization (Fin 2) (Fin 2) where
  step := f
  prior := fun _ => 1 / 2
  prior_nonneg := fun _ => by norm_num
  prior_sum := by rw [Fin.sum_univ_two]; norm_num

/-- M1 update: `F(v,a) = (1−v, b)`, `F(v,b) = (v,b)`, with `a, b = 0, 1`. -/
def m1Step : Fin 2 × Fin 2 → Fin 2 × Fin 2 := fun z => if z.2 = 0 then (flip z.1, 1) else (z.1, 1)

theorem m1Step_iterate (t : ℕ) (z : Fin 2 × Fin 2) :
    m1Step^[t + 1] z = if z.2 = 0 then (flip z.1, 1) else (z.1, 1) := by
  induction t with
  | zero => rfl
  | succ n ih =>
      rw [Function.iterate_succ_apply', ih]
      split_ifs <;> simp [m1Step]

/-- M1 with prior `δ_a`. -/
noncomputable def m1 : ForwardRootedRealization (Fin 2) (Fin 2) := deltaRealization m1Step 0

/-- M1 with the uniform prior (`S = H`). -/
noncomputable def m1u : ForwardRootedRealization (Fin 2) (Fin 2) := uniform2 m1Step

theorem m1Step_fi (t : ℕ) (ht : 1 ≤ t) (g : Fin 2) :
    Function.Injective (fun x : Fin 2 => m1Step^[t] (x, g)) := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' ht
  intro x y hxy
  simp only [m1Step_iterate] at hxy
  split_ifs at hxy
  · exact flip_injective (congrArg Prod.fst hxy)
  · exact congrArg Prod.fst hxy

theorem m1Step_not_injective : ¬ Function.Injective m1Step := by
  intro h
  have : m1Step (0, 0) = m1Step (1, 1) := by decide
  exact absurd (h this) (by decide)

/-- **M1.** FI∞, not injective, and with prior `δ_a` the rooted map is the swap at every `t ≥ 1`:
no W4. -/
theorem m1_facts :
    FIInfty m1 ∧ ¬ Function.Injective m1.step ∧
      (∀ t : ℕ, 1 ≤ t → ∀ a j : Fin 2, forwardRootedMap m1 t a j = if flip a = j then 1 else 0) ∧
      ¬ W4 m1 := by
  have hmap : ∀ t : ℕ, 1 ≤ t → ∀ a j : Fin 2,
      forwardRootedMap m1 t a j = if flip a = j then 1 else 0 := by
    intro t ht a j
    obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' ht
    rw [m1, deltaRealization_map, m1Step_iterate]
    simp
  refine ⟨fun t ht g _ => m1Step_fi t ht g, m1Step_not_injective, hmap, ?_⟩
  rintro ⟨n, hn, hone⟩
  have h00 := hmap n hn 0 0
  rw [hone, Matrix.one_apply_eq] at h00
  simp [flip] at h00

/-- **M1, full support.** FI∞ with `S = H` and the update not bijective. -/
theorem m1u_facts : (∀ g, 0 < m1u.prior g) ∧ FIInfty m1u ∧ ¬ Function.Bijective m1u.step :=
  ⟨fun _ => by norm_num [m1u, uniform2], fun t ht g _ => m1Step_fi t ht g,
    fun hb => m1Step_not_injective hb.1⟩

/-- M2 update on `Fin 2 × Fin 3`: `F(v,a) = (v,b)`, `F(v,b) = (0,c)`, `F(v,c) = (v,c)`. -/
def m2Step : Fin 2 × Fin 3 → Fin 2 × Fin 3 := fun z =>
  if z.2 = 0 then (z.1, 1) else if z.2 = 1 then (0, 2) else (z.1, 2)

/-- M2 with prior `δ_a`. -/
noncomputable def m2 : ForwardRootedRealization (Fin 2) (Fin 3) := deltaRealization m2Step 0

/-- **M2.** `Γ_1 = 1` (W4) while `F^2(·, a)` is constant: FI_1 holds and FI_2, hence FI∞, fails. -/
theorem m2_facts :
    forwardRootedMap m2 1 = 1 ∧ W4 m2 ∧ FIAt m2 1 ∧ ¬ FIAt m2 2 ∧ ¬ FIInfty m2 := by
  have h1 : forwardRootedMap m2 1 = 1 := by
    ext a j
    rw [m2, deltaRealization_map, Matrix.one_apply]
    fin_cases a <;> fin_cases j <;> simp [m2Step]
  have hnot2 : ¬ FIAt m2 2 := by
    intro h
    have hp : 0 < m2.prior 0 := by simp [m2, deltaRealization]
    have := h 0 hp (a₁ := 0) (a₂ := 1) (show m2Step^[2] (0, 0) = m2Step^[2] (1, 0) by decide)
    exact absurd this (by decide)
  exact ⟨h1, ⟨1, le_rfl, h1⟩, fiAt_of_rooted_one m2 h1, hnot2, fun h => hnot2 (h 2 (by norm_num))⟩

/-- M3 update: `F(v,a) = (v,a)`, `F(v,b) = (1−v,a)`; uniform prior. -/
def m3Step : Fin 2 × Fin 2 → Fin 2 × Fin 2 := fun z => if z.2 = 0 then (z.1, 0) else (flip z.1, 0)

theorem m3Step_iterate (t : ℕ) (z : Fin 2 × Fin 2) :
    m3Step^[t + 1] z = if z.2 = 0 then (z.1, 0) else (flip z.1, 0) := by
  induction t with
  | zero => rfl
  | succ n ih =>
      rw [Function.iterate_succ_apply', ih]
      split_ifs <;> simp [m3Step]

noncomputable def m3 : ForwardRootedRealization (Fin 2) (Fin 2) := uniform2 m3Step

theorem m3_map (t : ℕ) (ht : 1 ≤ t) (a j : Fin 2) : forwardRootedMap m3 t a j = 1 / 2 := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' ht
  show (∑ h : Fin 2, if (m3Step^[n + 1] (a, h)).1 = j then (1 / 2 : ℝ) else 0) = 1 / 2
  rw [Fin.sum_univ_two, m3Step_iterate, m3Step_iterate]
  fin_cases a <;> fin_cases j <;> norm_num [flip]

theorem m3_not_perm (s : ℕ) (hs : 1 ≤ s) :
    ¬ ∃ σ : Equiv.Perm (Fin 2), forwardRootedMap m3 s = σ.permMatrix ℝ := by
  rintro ⟨σ, hσ⟩
  have h := congrFun (congrFun hσ 0) 0
  rw [m3_map s hs] at h
  simp only [Equiv.Perm.permMatrix, PEquiv.toMatrix_apply, Equiv.toPEquiv_apply,
    Option.mem_def, Option.some.injEq] at h
  split_ifs at h <;> norm_num at h

/-- **M3.** FI∞ with `S = H`, `Γ_t = J/2` for `t ≥ 1`, P-divisible within every horizon, no W4. -/
theorem m3_facts :
    (∀ g, 0 < m3.prior g) ∧ FIInfty m3 ∧ (∀ K : ℕ, PDivisible K (forwardRootedMap m3)) ∧
      ¬ W4 m3 := by
  refine ⟨fun _ => by norm_num [m3, uniform2], ?_, ?_, ?_⟩
  · intro t ht g _ x y hxy
    obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' ht
    simp only [m3, uniform2, m3Step_iterate] at hxy
    split_ifs at hxy
    · exact congrArg Prod.fst hxy
    · exact flip_injective (congrArg Prod.fst hxy)
  · intro K s t hst _
    rcases Nat.eq_zero_or_pos s with h0 | hpos
    · subst h0
      exact ⟨forwardRootedMap m3 t, forwardRootedMap_isRowStochastic m3 t, by
        rw [forwardRootedMap_zero, one_mul]⟩
    · refine ⟨1, ⟨fun i j => by rw [Matrix.one_apply]; split_ifs <;> norm_num,
        fun i => by simp [Matrix.one_apply]⟩, ?_⟩
      rw [mul_one]
      ext a j
      rw [m3_map t (by omega), m3_map s hpos]
  · rintro ⟨n, hn, hone⟩
    have h := congrFun (congrFun hone 0) 0
    rw [m3_map n hn, Matrix.one_apply_eq] at h
    norm_num at h

/-- **Sanity separations.** FI∞ and W4 are incomparable, and FI∞ does not imply G even with
`S = H`. -/
theorem sanity_separations :
    (∃ R : ForwardRootedRealization (Fin 2) (Fin 2), FIInfty R ∧ ¬ W4 R) ∧
      (∃ R : ForwardRootedRealization (Fin 2) (Fin 3), W4 R ∧ ¬ FIInfty R) ∧
      (∃ R : ForwardRootedRealization (Fin 2) (Fin 2),
        (∀ g, 0 < R.prior g) ∧ FIInfty R ∧ ¬ Function.Bijective R.step) :=
  ⟨⟨m1, m1_facts.1, m1_facts.2.2.2⟩, ⟨m2, m2_facts.2.1, m2_facts.2.2.2.2⟩, ⟨m1u, m1u_facts⟩⟩

/-- **T-B countermodel.** M3 satisfies FI∞ (so every FI_t) with `S = H`, and the W4-typed return
theorems fail with their return hypothesis removed: `Γ_1` is not a permutation matrix and has a
stochastic divisor to `Γ_2`, and the family is P-divisible within `2`. -/
theorem tb_return_countermodel :
    FIInfty m3 ∧ (¬ ∃ σ : Equiv.Perm (Fin 2), forwardRootedMap m3 1 = σ.permMatrix ℝ) ∧
      (∃ Λ : Matrix (Fin 2) (Fin 2) ℝ, IsRowStochastic Λ ∧
        forwardRootedMap m3 2 = forwardRootedMap m3 1 * Λ) ∧
      ¬ PIndivisibleWithin 2 (forwardRootedMap m3) :=
  ⟨m3_facts.2.1, m3_not_perm 1 le_rfl, m3_facts.2.2.1 2 1 2 (by norm_num) le_rfl,
    fun h => h (m3_facts.2.2.1 2)⟩

/-- **Period countermodels.** FI∞ without a positive rooted period (M1), and W4 without one
(REV-FR's C4). -/
theorem period_countermodels :
    (FIInfty m1 ∧ ¬ ∃ n : ℕ, 0 < n ∧ forwardRootedMap m1 n = 1) ∧
      (W4 c4 ∧ ¬ ∃ n : ℕ, 0 < n ∧ forwardRootedMap c4 n = 1 ∧
        ∀ t : ℕ, forwardRootedMap c4 (t + n) = forwardRootedMap c4 t) := by
  refine ⟨⟨m1_facts.1, fun ⟨n, hn, h⟩ => m1_facts.2.2.2 ⟨n, hn, h⟩⟩,
    ⟨⟨1, le_rfl, c4_return_not_periodic.1.1⟩, ?_⟩⟩
  rintro ⟨n, hn, -, hper⟩
  exact c4_return_not_periodic.2.2 ⟨n, hn, hper⟩

/-- **C2 countermodel.** M2 satisfies W4 and FI_1, and `Φ^F_2` is not trace preserving. -/
theorem c2_family_countermodel :
    W4 m2 ∧ FIAt m2 1 ∧ ¬ TracePreserving (PhiF m2.step (priorC m2) 2) := by
  refine ⟨m2_facts.2.1, m2_facts.2.2.1, fun h => m2_facts.2.2.2.1 ?_⟩
  exact (PhiF_traceToPreservingAt_iff m2 2).1 h

/-- The chain update on `Fin 2 × Fin (t + 2)`: hidden `k < t` steps to `k + 1`, hidden `t` sends
every visible value to `0` and the hidden value `t + 1`, which is fixed. -/
def chainStep (t : ℕ) : Fin 2 × Fin (t + 2) → Fin 2 × Fin (t + 2) := fun z =>
  if h : (z.2 : ℕ) < t then (z.1, ⟨z.2 + 1, by omega⟩)
  else if (z.2 : ℕ) = t then (0, Fin.last (t + 1)) else z

theorem chainStep_iterate (t : ℕ) (v : Fin 2) :
    ∀ s : ℕ, (hs : s ≤ t) → (chainStep t)^[s] (v, 0) = (v, ⟨s, by omega⟩)
  | 0, _ => Prod.ext rfl (Fin.ext (by simp))
  | s + 1, hs => by
      rw [Function.iterate_succ_apply', chainStep_iterate t v s (by omega)]
      simp only [chainStep]
      rw [dif_pos (show s < t by omega)]

/-- The chain with prior `δ_0`. -/
noncomputable def chain (t : ℕ) : ForwardRootedRealization (Fin 2) (Fin (t + 2)) :=
  deltaRealization (chainStep t) 0

/-- **FI_t without FI∞, for every `t`.** The chain satisfies FI_t (hence FI_s for `s ≤ t`), fails
FI_{t+1}, and `Φ^F_{t+1}` is not trace preserving. -/
theorem fi_strict_countermodel (t : ℕ) :
    FIAt (chain t) t ∧ ¬ FIAt (chain t) (t + 1) ∧ ¬ FIInfty (chain t) ∧
      ¬ TracePreserving (PhiF (chain t).step (priorC (chain t)) (t + 1)) := by
  have hsupp : ∀ g : Fin (t + 2), 0 < (chain t).prior g → g = 0 := by
    intro g hg
    by_contra hne
    simp [chain, deltaRealization, hne] at hg
  have hp : 0 < (chain t).prior 0 := by simp [chain, deltaRealization]
  have hfi : FIAt (chain t) t := by
    intro g hg x y hxy
    rw [hsupp g hg] at hxy
    simp only [chain, deltaRealization, chainStep_iterate t _ t le_rfl] at hxy
    exact congrArg Prod.fst hxy
  have hnot : ¬ FIAt (chain t) (t + 1) := by
    intro h
    have hcoll : ∀ v : Fin 2, (chainStep t)^[t + 1] (v, 0) = (0, Fin.last (t + 1)) := by
      intro v
      rw [Function.iterate_succ_apply', chainStep_iterate t v t le_rfl]
      simp [chainStep]
    have := h 0 hp (a₁ := 0) (a₂ := 1) (by
      show (chainStep t)^[t + 1] (0, 0) = (chainStep t)^[t + 1] (1, 0)
      rw [hcoll, hcoll])
    exact absurd this (by decide)
  refine ⟨hfi, hnot, fun h => hnot (h (t + 1) (by omega)), fun h => hnot ?_⟩
  exact (PhiF_traceToPreservingAt_iff (chain t) (t + 1)).1 h

/-- **Necessity of G for C5.** REV-FR's C3 satisfies W2s with `S ≠ H`, and `V_F` is not unitary. -/
theorem c5_needs_bijectivity :
    ReturnsOnSupport c3 ∧ c3.prior 1 = 0 ∧ pushMat c3.step ∉ Matrix.unitaryGroup _ ℂ := by
  refine ⟨c3_support_return_not_bijective.1, by simp [c3, deltaRealization], ?_⟩
  rw [pushMat_mem_unitaryGroup_iff]
  exact c3_support_return_not_bijective.2.1

end Models

#print axioms returnsOnSupport_of_bijective
#print axioms fiInfty_of_returnsOnSupport
#print axioms w4_of_returnsOnSupport
#print axioms fiAt_mono
#print axioms fiAt_of_rooted_one
#print axioms fiAt_of_w4
#print axioms fwd_no_stochastic_divisor
#print axioms fwd_pIndivisible_of_return_nonperm
#print axioms fwd_pIndivisible_at_supportReturn
#print axioms fwd_exists_positive_rooted_period
#print axioms no_stochastic_divisor_of_return_nonperm'
#print axioms pIndivisible_of_return_nonperm'
#print axioms pIndivisible_at_order_of_nonperm'
#print axioms exists_positive_rooted_period'
#print axioms PhiF_tracePreserving_upto_return
#print axioms m1_facts
#print axioms m1u_facts
#print axioms m2_facts
#print axioms m3_facts
#print axioms sanity_separations
#print axioms tb_return_countermodel
#print axioms period_countermodels
#print axioms c2_family_countermodel
#print axioms chainStep_iterate
#print axioms fi_strict_countermodel
#print axioms c5_needs_bijectivity

end ForwardOrder
end OIBridge
