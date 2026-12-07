/-
  REV-IV (#1741), plan section 10. K-C4 (I1, I2): forward routed readback, the forward ladder
  (W4>s; W2s), control (S) specializations, and the countermodel `rr` (both predicates, W4, FI∞,
  P-divisible within every horizon). K-W (M2): the C1 clause under full support and W4, or one-step
  double stochasticity; swap and collapse countermodels. K-EQ (M13): with a full-support visible
  prior, indivisibility within `n` forces a readback gap below `n`; a gap at `k` forces a
  non-permutation `Γ_s`, `1 ≤ s ≤ k`; `rr` has a gap at order 2 and no indivisibility. P1: the
  six-state map satisfies FI∞ and W4. W-T (I3). Finite carriers throughout; a kernel theorem
  certifies the stated implication, not the physical standing of any hypothesis.
-/
import OIBridge.PhysicalC4Discharge
import OIBridge.PhysicalC4StorageReadback
import OIBridge.ObservableRigidity
import InterventionNecessity

namespace OIBridge
namespace RevIV
open Finset Matrix CausalReadback RecurrenceHorizon RootedClassification FiniteEntropy
  PhysicalC4Discharge PhysicalC4StorageReadback ForwardRootedReturn ForwardChannel ForwardOrder
  InterventionNecessity
set_option linter.unusedSectionVars false

/-! ## Shared lemmas -/

theorem isRowStochastic_iff_mem {V : Type*} [Fintype V] [DecidableEq V] (M : Matrix V V ℝ) :
    IsRowStochastic M ↔ M ∈ rowStochastic ℝ V := (mem_rowStochastic_iff_sum).symm
theorem isRowStochastic_one {V : Type*} [Fintype V] [DecidableEq V] :
    IsRowStochastic (1 : Matrix V V ℝ) :=
  (isRowStochastic_iff_mem _).2 (Submonoid.one_mem _)
theorem permMatrix_apply' {V : Type*} [DecidableEq V] (σ : Equiv.Perm V) (a j : V) :
    σ.permMatrix ℝ a j = if σ a = j then 1 else 0 := by
  simp [Equiv.Perm.permMatrix, PEquiv.toMatrix_apply, Option.mem_def]

/-! ## K-C4: routed readback on forward realizations -/

section KC4

variable {V H : Type*} [Fintype V] [DecidableEq V] [Fintype H] [DecidableEq H]
/-- `rootedPosterior` for a forward realization (the initial-seed reading). -/
noncomputable def fwdPosterior (R : ForwardRootedRealization V H) (a : V) (s : ℕ) (x : V) :
    H → ℝ :=
  fun h => (if (R.step^[s] (a, h)).1 = x then R.prior h else 0) / forwardRootedMap R s a x
/-- `rootedStatePosterior` for a forward realization (the storage-time reading). -/
noncomputable def fwdStatePosterior (R : ForwardRootedRealization V H) (a : V) (s : ℕ) (x : V) :
    H → ℝ :=
  fun k => (∑ h : H, if R.step^[s] (a, h) = (x, k) then R.prior h else 0) /
    forwardRootedMap R s a x
/-- `RoutedReadback`, clause for clause, on a forward realization. -/
def FwdRoutedReadback (K : ℕ) (R : ForwardRootedRealization V H) : Prop :=
  ∃ (a b : V) (w s t : ℕ) (x : V),
    a ≠ b ∧ 0 < w ∧ w ≤ s ∧ s < t ∧ t ≤ K
    ∧ (∃ h : H, 0 < R.prior h ∧ (R.step^[w] (a, h)).2 ≠ (R.step^[w] (b, h)).2)
    ∧ 0 < forwardRootedMap R s a x ∧ 0 < forwardRootedMap R s b x
    ∧ fwdPosterior R a s x ≠ fwdPosterior R b s x
    ∧ marg (fwdPosterior R a s x) (fun h => (R.step^[t - s] (x, h)).1)
        ≠ marg (fwdPosterior R b s x) (fun h => (R.step^[t - s] (x, h)).1)
    ∧ forwardRootedMap R t a ≠ forwardRootedMap R t b
/-- `RoutedReadbackAtStorage`, clause for clause, on a forward realization. -/
def FwdRoutedAtStorage (K : ℕ) (R : ForwardRootedRealization V H) : Prop :=
  ∃ (a b : V) (w s t : ℕ) (x : V),
    a ≠ b ∧ 0 < w ∧ w ≤ s ∧ s < t ∧ t ≤ K
    ∧ (∃ h : H, 0 < R.prior h ∧ (R.step^[w] (a, h)).2 ≠ (R.step^[w] (b, h)).2)
    ∧ 0 < forwardRootedMap R s a x ∧ 0 < forwardRootedMap R s b x
    ∧ fwdStatePosterior R a s x ≠ fwdStatePosterior R b s x
    ∧ marg (fwdStatePosterior R a s x) (fun k => (R.step^[t - s] (x, k)).1)
        ≠ marg (fwdStatePosterior R b s x) (fun k => (R.step^[t - s] (x, k)).1)
    ∧ forwardRootedMap R t a ≠ forwardRootedMap R t b
/-- Control (S): on a bijective realization the forward predicate is the original. -/
theorem fwdRouted_toForward {K : ℕ} (R : RootedRealization V H) :
    FwdRoutedReadback K R.toForward ↔ RoutedReadback K R := Iff.rfl
theorem fwdRoutedAtStorage_toForward {K : ℕ} (R : RootedRealization V H) :
    FwdRoutedAtStorage K R.toForward ↔ RoutedReadbackAtStorage K R := Iff.rfl
/-- An overlap of two rooted rows strictly before `K`. -/
def RootedOverlap (K : ℕ) (R : ForwardRootedRealization V H) : Prop :=
  ∃ (a b : V) (s : ℕ) (x : V),
    a ≠ b ∧ s < K ∧ 0 < forwardRootedMap R s a x ∧ 0 < forwardRootedMap R s b x
theorem fwdRouted_overlap {K : ℕ} {R : ForwardRootedRealization V H}
    (h : FwdRoutedReadback K R) : RootedOverlap K R := by
  obtain ⟨a, b, w, s, t, x, hab, -, -, hst, htK, -, hsa, hsb, -, -, -⟩ := h
  exact ⟨a, b, s, x, hab, lt_of_lt_of_le hst htK, hsa, hsb⟩
theorem fwdRoutedAtStorage_overlap {K : ℕ} {R : ForwardRootedRealization V H}
    (h : FwdRoutedAtStorage K R) : RootedOverlap K R := by
  obtain ⟨a, b, w, s, t, x, hab, -, -, hst, htK, -, hsa, hsb, -, -, -⟩ := h
  exact ⟨a, b, s, x, hab, lt_of_lt_of_le hst htK, hsa, hsb⟩
/-- **Forward ladder, W4>s**: any identity return after `s`; no condition on the update. -/
theorem fwd_overlap_forces_return_indivisibility {K : ℕ} {R : ForwardRootedRealization V H}
    (h : RootedOverlap K R) :
    ∃ s, s < K ∧ ∀ n, s < n → forwardRootedMap R n = 1 →
      C4r n (forwardRootedMap R) ∧ PIndivisibleWithin n (forwardRootedMap R) := by
  obtain ⟨a, b, s, x, hab, hsK, hsa, hsb⟩ := h
  exact ⟨s, hsK, fun n hsn hI =>
    horizon_verdict hsn (forwardRootedMap_isRowStochastic R s) hI hab hsa hsb⟩
theorem fwd_routed_forces_return_indivisibility {K : ℕ} {R : ForwardRootedRealization V H}
    (h : FwdRoutedReadback K R) :
    ∃ s, s < K ∧ ∀ n, s < n → forwardRootedMap R n = 1 →
      C4r n (forwardRootedMap R) ∧ PIndivisibleWithin n (forwardRootedMap R) :=
  fwd_overlap_forces_return_indivisibility (fwdRouted_overlap h)
theorem fwd_routedAtStorage_forces_return_indivisibility {K : ℕ}
    {R : ForwardRootedRealization V H} (h : FwdRoutedAtStorage K R) :
    ∃ s, s < K ∧ ∀ n, s < n → forwardRootedMap R n = 1 →
      C4r n (forwardRootedMap R) ∧ PIndivisibleWithin n (forwardRootedMap R) :=
  fwd_overlap_forces_return_indivisibility (fwdRoutedAtStorage_overlap h)
theorem fwd_return_after_of_W2s (R : ForwardRootedRealization V H) (hW : ReturnsOnSupport R)
    (s : ℕ) : ∃ n, s < n ∧ forwardRootedMap R n = 1 := by
  obtain ⟨h0, -, M, hM, hper⟩ := forwardRootedMap_mem_PPer R hW
  have hmul : ∀ q : ℕ, forwardRootedMap R (q * M) = 1 := by
    intro q
    induction q with
    | zero => simpa using h0
    | succ n ih =>
      rw [show (n + 1) * M = n * M + M by ring]
      exact (hper (n * M)).trans ih
  exact ⟨(s + 1) * M, lt_of_lt_of_le (Nat.lt_succ_self s) (Nat.le_mul_of_pos_right _ hM),
    hmul (s + 1)⟩
/-- An overlap and a return after every time before `K` give P-indivisibility somewhere. -/
theorem fwd_overlap_return_after {K : ℕ} {R : ForwardRootedRealization V H}
    (h : RootedOverlap K R) (hret : ∀ s, s < K → ∃ n, s < n ∧ forwardRootedMap R n = 1) :
    ∃ n, PIndivisibleWithin n (forwardRootedMap R) := by
  obtain ⟨s, hsK, hcon⟩ := fwd_overlap_forces_return_indivisibility h
  obtain ⟨n, hsn, hn⟩ := hret s hsK
  exact ⟨n, (hcon n hsn hn).2⟩
theorem fwd_routed_forces_indivisible_somewhere {K : ℕ} {R : ForwardRootedRealization V H}
    (h : FwdRoutedReadback K R) (hW : ReturnsOnSupport R) :
    ∃ n, PIndivisibleWithin n (forwardRootedMap R) :=
  fwd_overlap_return_after (fwdRouted_overlap h) fun s _ => fwd_return_after_of_W2s R hW s
theorem fwd_routedAtStorage_forces_indivisible_somewhere {K : ℕ}
    {R : ForwardRootedRealization V H} (h : FwdRoutedAtStorage K R) (hW : ReturnsOnSupport R) :
    ∃ n, PIndivisibleWithin n (forwardRootedMap R) :=
  fwd_overlap_return_after (fwdRoutedAtStorage_overlap h) fun s _ =>
    fwd_return_after_of_W2s R hW s
/-- Control (S): I1's bijective original, in one line. -/
theorem spec_I1 {K : ℕ} (R : RootedRealization V H) (h : RoutedReadback K R) :
    ∃ n, PIndivisibleWithin n (rootedMap R) :=
  fwd_routed_forces_indivisible_somewhere (R := R.toForward) h (returnsOnSupport_toForward R)
theorem spec_I2 {K : ℕ} (R : RootedRealization V H) (h : RoutedReadbackAtStorage K R) :
    ∃ n, PIndivisibleWithin n (rootedMap R) :=
  fwd_routedAtStorage_forces_indivisible_somewhere (R := R.toForward) h
    (returnsOnSupport_toForward R)

end KC4

/-! ### The countermodel `rr`: hidden `(c, g)`, seed bit `c`, phase `g`, prior `1/2` on `(c, 0)`;
phase 1 writes `f(v, c)` and records `v`, phase 2 or 3 writes `F(r, c)`; phases 4 to 7 are fixed. -/

section RR

def rrf (v c : Fin 2) : Fin 2 := if v = 0 then 1 else c
def rrF (r c : Fin 2) : Fin 2 := if r = 0 then 1 else 1 - c
def rrStep : Fin 2 × (Fin 2 × Fin 8) → Fin 2 × (Fin 2 × Fin 8) := fun z =>
  if z.2.2 = 0 then (z.1, (z.2.1, 1))
  else if z.2.2 = 1 then (rrf z.1 z.2.1, (z.2.1, if z.1 = 0 then 2 else 3))
  else if z.2.2 = 2 then (rrF 0 z.2.1, (z.2.1, if z.1 = 0 then 4 else 5))
  else if z.2.2 = 3 then (rrF 1 z.2.1, (z.2.1, if z.1 = 0 then 6 else 7))
  else z
noncomputable def rr : ForwardRootedRealization (Fin 2) (Fin 2 × Fin 8) where
  step := rrStep
  prior := fun h => if h.2 = 0 then 1 / 2 else 0
  prior_nonneg := fun h => by split <;> norm_num
  prior_sum := by
    rw [Fintype.sum_prod_type]
    simp
theorem rr_prior (h : Fin 2 × Fin 8) : rr.prior h = if h.2 = 0 then 1 / 2 else 0 := rfl
theorem rr_step : rr.step = rrStep := rfl
theorem rr_sum (φ : Fin 2 × Fin 8 → ℝ) (hφ : ∀ c g, g ≠ 0 → φ (c, g) = 0) :
    ∑ h, φ h = φ (0, 0) + φ (1, 0) := by
  rw [Fintype.sum_prod_type, Fin.sum_univ_two,
    Finset.sum_eq_single (0 : Fin 8) (fun g _ hg => hφ 0 g hg) (by simp),
    Finset.sum_eq_single (0 : Fin 8) (fun g _ hg => hφ 1 g hg) (by simp)]
theorem rr_map (t : ℕ) (a j : Fin 2) :
    forwardRootedMap rr t a j =
      (if (rrStep^[t] (a, (0, 0))).1 = j then 1 / 2 else 0) +
      (if (rrStep^[t] (a, (1, 0))).1 = j then 1 / 2 else 0) := by
  show (∑ h, if (rrStep^[t] (a, h)).1 = j then rr.prior h else 0) = _
  rw [rr_sum _ fun c g hg => by simp [rr_prior, hg]]
  simp [rr_prior]
theorem rr_vis1 : ∀ a c : Fin 2, (rrStep^[1] (a, (c, 0))).1 = a := by decide
theorem rr_state2 : ∀ a c : Fin 2,
    rrStep^[2] (a, (c, 0)) = (rrf a c, (c, if a = 0 then 2 else 3)) := by decide
theorem rr_vis3 : ∀ a c : Fin 2, (rrStep^[3] (a, (c, 0))).1 = rrF a c := by decide
theorem rr_fix : ∀ z, rrStep (rrStep^[3] z) = rrStep^[3] z := by decide
theorem rr_iter (t : ℕ) (z : Fin 2 × (Fin 2 × Fin 8)) : rrStep^[t + 3] z = rrStep^[3] z := by
  induction t with
  | zero => rfl
  | succ n ih =>
    rw [show n + 1 + 3 = (n + 3) + 1 by omega, Function.iterate_succ_apply', ih, rr_fix]
noncomputable def rrP : Matrix (Fin 2) (Fin 2) ℝ :=
  Matrix.of (vecCons (vecCons 0 (vecCons 1 vecEmpty)) (vecCons (vecCons (1 / 2) (vecCons (1 / 2) vecEmpty)) vecEmpty))
theorem rr_map_one : forwardRootedMap rr 1 = 1 := by
  ext a j
  rw [rr_map, rr_vis1, rr_vis1]
  fin_cases a <;> fin_cases j <;> norm_num [Matrix.one_apply]
theorem rr_map_two : forwardRootedMap rr 2 = rrP := by
  ext a j
  rw [rr_map, rr_state2, rr_state2]
  fin_cases a <;> fin_cases j <;> norm_num [rrP, rrf]
theorem rr_map_ge3 (t : ℕ) : forwardRootedMap rr (t + 3) = rrP := by
  ext a j
  rw [rr_map]
  simp only [rr_iter, rr_vis3]
  fin_cases a <;> fin_cases j <;> norm_num [rrP, rrF]
theorem rr_map_ge2 (t : ℕ) (ht : 2 ≤ t) : forwardRootedMap rr t = rrP := by
  rcases Nat.lt_or_ge t 3 with h | h
  · rw [show t = 2 by omega, rr_map_two]
  · obtain ⟨u, rfl⟩ := Nat.exists_eq_add_of_le' h
    exact rr_map_ge3 u
/-- `rr` is P-divisible within every horizon. -/
theorem rr_pDivisible (K : ℕ) : PDivisible K (forwardRootedMap rr) := by
  intro s t hst _
  rcases Nat.lt_or_ge s 2 with hs | hs
  · refine ⟨forwardRootedMap rr t, forwardRootedMap_isRowStochastic rr t, ?_⟩
    have h1 : forwardRootedMap rr s = 1 := by
      rcases (by omega : s = 0 ∨ s = 1) with rfl | rfl
      · exact forwardRootedMap_zero rr
      · exact rr_map_one
    rw [h1, Matrix.one_mul]
  · refine ⟨1, isRowStochastic_one, ?_⟩
    rw [Matrix.mul_one, rr_map_ge2 t (by omega), rr_map_ge2 s hs]
theorem rr_not_indivisible : ¬ ∃ n, PIndivisibleWithin n (forwardRootedMap rr) :=
  fun ⟨n, hn⟩ => hn (rr_pDivisible n)
theorem rr_w4 : W4 rr := ⟨1, le_rfl, rr_map_one⟩
theorem rr_inj : ∀ (t : Fin 3) (g : Fin 2 × Fin 8) (x y : Fin 2),
    rrStep^[t.val + 1] (x, g) = rrStep^[t.val + 1] (y, g) → x = y := by decide
theorem rr_fiInfty : FIInfty rr := by
  intro t ht g _ x y hxy
  simp only [rr_step] at hxy
  rcases Nat.lt_or_ge t 3 with h | h
  · rcases (by omega : t = 1 ∨ t = 2) with rfl | rfl
    · exact rr_inj 0 g x y hxy
    · exact rr_inj 1 g x y hxy
  · obtain ⟨u, rfl⟩ := Nat.exists_eq_add_of_le' h
    simp only [rr_iter] at hxy
    exact rr_inj 2 g x y hxy
theorem rr_marg (w : Fin 2 × Fin 8 → ℝ) (e : Fin 2 × Fin 8 → Fin 2) (y : Fin 2) :
    FiniteEntropy.marg w e y = ∑ h, if e h = y then w h else 0 := by
  rw [FiniteEntropy.marg, Finset.sum_filter]
/-- `rr` satisfies the routed readback of `PhysicalC4Discharge` (forward form) at `K = 4`. -/
theorem rr_routed : FwdRoutedReadback 4 rr := by
  refine ⟨0, 1, 2, 2, 4, 1, by decide, by norm_num, le_rfl, by norm_num, le_rfl,
    ⟨(0, 0), by norm_num [rr_prior], ?_⟩, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [rr_step, rr_state2]; decide
  · rw [rr_map_two]; norm_num [rrP]
  · rw [rr_map_two]; norm_num [rrP]
  · intro heq
    have := congrFun heq (0, 0)
    simp only [fwdPosterior, rr_step, rr_state2, rr_map_two, rr_prior] at this
    norm_num [rrf, rrP] at this
  · intro heq
    have := congrFun heq 0
    rw [rr_marg, rr_marg, rr_sum _ fun c g hg => by simp [fwdPosterior, rr_prior, hg],
      rr_sum _ fun c g hg => by simp [fwdPosterior, rr_prior, hg]] at this
    simp only [fwdPosterior, rr_step, rr_state2, rr_map_two, rr_prior,
      show 4 - 2 = 2 from rfl] at this
    norm_num [rrf, rrP] at this
  · rw [rr_map_ge3 1]
    intro heq
    have := congrFun heq 0
    norm_num [rrP] at this
theorem rr_state2_ne (k : Fin 2 × Fin 8) (hk : (rrStep (1, k)).1 = 0) :
    ∀ h : Fin 2 × Fin 8, h.2 = 0 → rrStep^[2] (0, h) ≠ (1, k) := by
  revert k; decide
/-- `rr` satisfies the storage-time routed readback (forward form) at `K = 3`. -/
theorem rr_routedAtStorage : FwdRoutedAtStorage 3 rr := by
  have hb : fwdStatePosterior rr 1 2 1 (1, 3) = 1 := by
    simp only [fwdStatePosterior, rr_step]
    rw [rr_sum _ fun c g hg => by simp [rr_prior, hg]]
    simp only [rr_state2, rr_prior, rr_map_two]
    norm_num [rrf, rrP]
  have ha : ∀ k : Fin 2 × Fin 8, (rrStep (1, k)).1 = 0 → fwdStatePosterior rr 0 2 1 k = 0 := by
    intro k hk
    simp only [fwdStatePosterior, rr_step]
    rw [Finset.sum_eq_zero fun h _ => ?_, zero_div]
    by_cases h2 : h.2 = 0
    · split_ifs with hh
      · exact absurd hh (rr_state2_ne k hk h h2)
      · exact ite_eq_right_iff.2 fun h' => absurd h' hh
    · simp [rr_prior, h2]
  refine ⟨0, 1, 2, 2, 3, 1, by decide, by norm_num, le_rfl, by norm_num, le_rfl,
    ⟨(0, 0), by norm_num [rr_prior], ?_⟩, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [rr_step, rr_state2]; decide
  · rw [rr_map_two]; norm_num [rrP]
  · rw [rr_map_two]; norm_num [rrP]
  · intro heq
    have h1 := congrFun heq (1, 3)
    rw [hb, ha (1, 3) (by decide)] at h1
    norm_num at h1
  · intro heq
    have h1 := congrFun heq 0
    have hzero : marg (fwdStatePosterior rr 0 2 1)
        (fun k => (rr.step^[3 - 2] (1, k)).1) 0 = 0 := by
      rw [rr_marg]
      exact Finset.sum_eq_zero fun k _ => by
        split_ifs with hk
        · exact ha k (by simpa [rr_step] using hk)
        · rfl
    have hpos : 0 < marg (fwdStatePosterior rr 1 2 1)
        (fun k => (rr.step^[3 - 2] (1, k)).1) 0 := by
      have hnn : ∀ k, 0 ≤ fwdStatePosterior rr 1 2 1 k := fun k => by
        refine div_nonneg (Finset.sum_nonneg fun h _ => ?_) ?_
        · split
          · exact rr.prior_nonneg h
          · exact le_rfl
        · rw [rr_map_two]; norm_num [rrP]
      rw [FiniteEntropy.marg]
      refine lt_of_lt_of_le ?_ (Finset.single_le_sum (fun k _ => hnn k)
        (Finset.mem_filter.2 ⟨Finset.mem_univ (1, 3), by simp only [rr_step]; decide⟩))
      rw [hb]; norm_num
    rw [hzero] at h1
    linarith
  · rw [rr_map_ge3 0]
    intro heq
    have := congrFun heq 0
    norm_num [rrP] at this
/-- **K-C4 sharpness**: both predicates, W4 and FI∞, and P-divisible within every horizon. -/
theorem kc4_countermodel :
    FwdRoutedReadback 4 rr ∧ FwdRoutedAtStorage 3 rr ∧ W4 rr ∧ FIInfty rr ∧
      ¬ ∃ n, PIndivisibleWithin n (forwardRootedMap rr) :=
  ⟨rr_routed, rr_routedAtStorage, rr_w4, rr_fiInfty, rr_not_indivisible⟩

end RR

/-! ## K-W: the C1 clause of the non-permutation witness (Main §3.4) -/

section KW

variable {V H : Type*} [Fintype V] [DecidableEq V] [Fintype H] [DecidableEq H]
/-- Hidden-to-visible influence at the first step. -/
def Influence1 (R : ForwardRootedRealization V H) : Prop :=
  ∃ (a : V) (h h' : H), 0 < R.prior h ∧ 0 < R.prior h' ∧ (R.step (a, h)).1 ≠ (R.step (a, h')).1
theorem exists_pos_prior (R : ForwardRootedRealization V H) : ∃ h, 0 < R.prior h := by
  by_contra hno
  push Not at hno
  have : ∑ h, R.prior h ≤ 0 := Finset.sum_nonpos fun h _ => hno h
  rw [R.prior_sum] at this
  norm_num at this
/-- Without influence, the first rooted map is the 0/1 matrix of a visible map `g`. -/
theorem map_one_of_no_influence (R : ForwardRootedRealization V H) (hno : ¬ Influence1 R) :
    ∃ g : V → V, (∀ a h, 0 < R.prior h → (R.step (a, h)).1 = g a) ∧
      ∀ a j, forwardRootedMap R 1 a j = if g a = j then 1 else 0 := by
  obtain ⟨h0, hh0⟩ := exists_pos_prior R
  have hg : ∀ a h, 0 < R.prior h → (R.step (a, h)).1 = (R.step (a, h0)).1 := by
    intro a h hh
    by_contra hne
    exact hno ⟨a, h, h0, hh, hh0, hne⟩
  refine ⟨fun a => (R.step (a, h0)).1, hg, fun a j => ?_⟩
  show (∑ h, if (R.step^[1] (a, h)).1 = j then R.prior h else 0) = _
  have : ∀ h, (if (R.step^[1] (a, h)).1 = j then R.prior h else 0) =
      (if (R.step (a, h0)).1 = j then R.prior h else 0) := by
    intro h
    rcases (R.prior_nonneg h).lt_or_eq with hp | hp
    · rw [Function.iterate_one, hg a h hp]
    · rw [← hp]; split_ifs <;> rfl
  rw [Finset.sum_congr rfl fun h _ => this h]
  split_ifs
  · exact R.prior_sum
  · simp
/-- **K-W, full support and W4**: a non-permutation `Γ_1` witnesses first-step influence. -/
theorem kw_influence_of_full_support_w4 (R : ForwardRootedRealization V H)
    (hfull : ∀ h, 0 < R.prior h) (hW4 : W4 R)
    (hT : ¬ ∃ σ : Equiv.Perm V, forwardRootedMap R 1 = σ.permMatrix ℝ) : Influence1 R := by
  by_contra hno
  obtain ⟨g, hg, hmap⟩ := map_one_of_no_influence R hno
  obtain ⟨n, hn, hret⟩ := hW4
  have hiter : ∀ t a h, (R.step^[t] (a, h)).1 = g^[t] a := by
    intro t
    induction t with
    | zero => intro a h; rfl
    | succ m ih =>
      intro a h
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ← ih a h]
      exact hg _ _ (hfull _)
  have hid : ∀ a, g^[n] a = a := by
    intro a
    have h1 := congrFun (congrFun hret a) a
    have hval : forwardRootedMap R n a a = if g^[n] a = a then 1 else 0 := by
      show (∑ h, if (R.step^[n] (a, h)).1 = a then R.prior h else 0) = _
      simp only [hiter n a]
      split_ifs
      · exact R.prior_sum
      · simp
    rw [hval, Matrix.one_apply_eq] at h1
    by_contra hne
    rw [if_neg hne] at h1
    norm_num at h1
  have hinj : Function.Injective g := by
    intro a b hab
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
    have ha := hid a
    have hb := hid b
    rw [Function.iterate_succ_apply, hab, ← Function.iterate_succ_apply, hb] at ha
    exact ha.symm
  have hbij : Function.Bijective g := hinj.bijective_of_finite
  refine hT ⟨Equiv.ofBijective g hbij, ?_⟩
  ext a j
  rw [hmap, permMatrix_apply']
  rfl
/-- **K-W, one-step double stochasticity**, for any prior. -/
theorem kw_influence_of_ds (R : ForwardRootedRealization V H)
    (hds : ∀ j, ∑ a, forwardRootedMap R 1 a j = 1)
    (hT : ¬ ∃ σ : Equiv.Perm V, forwardRootedMap R 1 = σ.permMatrix ℝ) : Influence1 R := by
  by_contra hno
  obtain ⟨g, -, hmap⟩ := map_one_of_no_influence R hno
  have hsurj : Function.Surjective g := by
    intro j
    by_contra hne
    push Not at hne
    have := hds j
    simp only [hmap, if_neg (hne _), Finset.sum_const_zero] at this
    norm_num at this
  have hbij : Function.Bijective g := hsurj.bijective_of_finite
  refine hT ⟨Equiv.ofBijective g hbij, ?_⟩
  ext a j
  rw [hmap, permMatrix_apply']
  rfl
/-- The swap with a point-mass prior: W4, a non-permutation `Γ_1`, no influence. -/
def swapStep : Fin 2 × Fin 2 → Fin 2 × Fin 2 := fun z => (z.2, z.1)
noncomputable def swapDelta : ForwardRootedRealization (Fin 2) (Fin 2) :=
  deltaRealization swapStep 0
theorem kw_swap_countermodel :
    W4 swapDelta ∧ ¬ Influence1 swapDelta ∧
      ¬ ∃ σ : Equiv.Perm (Fin 2), forwardRootedMap swapDelta 1 = σ.permMatrix ℝ := by
  refine ⟨⟨2, by norm_num, ?_⟩, ?_, ?_⟩
  · ext a j
    rw [swapDelta, deltaRealization_map]
    fin_cases a <;> fin_cases j <;> simp [swapStep, Matrix.one_apply]
  · rintro ⟨a, h, h', hh, hh', hne⟩
    have e1 : h = 0 := by
      by_contra hne'
      simp [swapDelta, deltaRealization, hne'] at hh
    have e2 : h' = 0 := by
      by_contra hne'
      simp [swapDelta, deltaRealization, hne'] at hh'
    subst e1; subst e2
    exact hne rfl
  · rintro ⟨σ, hσ⟩
    have h0 := congrFun (congrFun hσ 0) 0
    have h1 := congrFun (congrFun hσ 1) 0
    rw [swapDelta, deltaRealization_map, permMatrix_apply'] at h0 h1
    simp [swapStep] at h0 h1
    exact absurd (σ.injective (h0.trans h1.symm)) (by decide)
/-- The collapse `(v, h) ↦ (0, h)`, full support: non-permutation, no influence, no W4, no DS. -/
def collapse : Fin 2 × Fin 2 → Fin 2 × Fin 2 := fun z => (0, z.2)
theorem collapse_vis (t : ℕ) (z : Fin 2 × Fin 2) (ht : 1 ≤ t) : (collapse^[t] z).1 = 0 := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' ht
  rw [Function.iterate_succ_apply']
  rfl
theorem kw_collapse_countermodel :
    (∀ h, 0 < (uniformReal collapse).prior h) ∧ ¬ Influence1 (uniformReal collapse) ∧
      ¬ W4 (uniformReal collapse) ∧
      ¬ (∀ j, ∑ a, forwardRootedMap (uniformReal collapse) 1 a j = 1) ∧
      ¬ ∃ σ : Equiv.Perm (Fin 2), forwardRootedMap (uniformReal collapse) 1 = σ.permMatrix ℝ := by
  have hrow : ∀ t, 1 ≤ t → ∀ a j : Fin 2,
      forwardRootedMap (uniformReal collapse) t a j = if j = 0 then 1 else 0 := by
    intro t ht a j
    show (∑ h : Fin 2, if (collapse^[t] (a, h)).1 = j then (1 / Fintype.card (Fin 2) : ℝ) else 0)
      = _
    simp only [collapse_vis t _ ht]
    by_cases hj : j = 0
    · subst hj; simp
    · simp [hj, Ne.symm hj]
  refine ⟨uniformReal_full collapse, ?_, ?_, ?_, ?_⟩
  · rintro ⟨a, h, h', -, -, hne⟩
    exact hne rfl
  · rintro ⟨n, hn, hret⟩
    have := congrFun (congrFun hret 1) 1
    rw [hrow n hn] at this
    simp at this
  · intro hds
    have := hds 1
    simp only [hrow 1 le_rfl] at this
    simp at this
  · rintro ⟨σ, hσ⟩
    have h0 := congrFun (congrFun hσ 0) 0
    have h1 := congrFun (congrFun hσ 1) 0
    rw [hrow 1 le_rfl, permMatrix_apply'] at h0 h1
    simp at h0 h1
    exact absurd (σ.injective (h0.trans h1.symm)) (by decide)

end KW

/-! ## K-EQ: readback gaps and P-indivisibility (Main §2.3) -/

section KEQ

variable {V H : Type*} [Fintype V] [DecidableEq V] [Fintype H] [DecidableEq H]
variable (R : ForwardRootedRealization V H) (ν : V → ℝ)
/-- The visible history `(X_0, …, X_k)` of an initial state. -/
def hist (k : ℕ) (z : V × H) : Fin (k + 1) → V := fun i => (R.step^[i] z).1
/-- The weight of an initial state: root from `ν`, hidden state from the prior, independently. -/
noncomputable def wt (z : V × H) : ℝ := ν z.1 * R.prior z.2
noncomputable def histProb (k : ℕ) (η : Fin (k + 1) → V) : ℝ :=
  ∑ z, if hist R k z = η then wt R ν z else 0
noncomputable def histJoint (k : ℕ) (η : Fin (k + 1) → V) (y : V) : ℝ :=
  ∑ z, if hist R k z = η ∧ (R.step^[k + 1] z).1 = y then wt R ν z else 0
noncomputable def histNext (k : ℕ) (η : Fin (k + 1) → V) (y : V) : ℝ :=
  histJoint R ν k η y / histProb R ν k η
/-- **A readback gap at order `k`** (Main §1.3, §2.3). -/
def Gap (k : ℕ) : Prop :=
  ∃ η η' : Fin (k + 1) → V, 0 < histProb R ν k η ∧ 0 < histProb R ν k η' ∧
    η (Fin.last k) = η' (Fin.last k) ∧ histNext R ν k η ≠ histNext R ν k η'
variable {R ν}
theorem wt_nonneg (hν : ∀ a, 0 ≤ ν a) (z : V × H) : 0 ≤ wt R ν z :=
  mul_nonneg (hν _) (R.prior_nonneg _)
theorem pos_of_histProb (hν : ∀ a, 0 ≤ ν a) {k : ℕ} {η : Fin (k + 1) → V}
    (h : 0 < histProb R ν k η) : ∃ z, 0 < wt R ν z ∧ hist R k z = η := by
  by_contra hno
  push Not at hno
  have : histProb R ν k η ≤ 0 := Finset.sum_nonpos fun z _ => by
    split_ifs with hz
    · exact not_lt.1 fun hp => absurd hz (hno z hp)
    · exact le_rfl
  linarith
theorem histProb_pos_of (hν : ∀ a, 0 ≤ ν a) {k : ℕ} {z : V × H} (hz : 0 < wt R ν z) :
    0 < histProb R ν k (hist R k z) :=
  lt_of_lt_of_le (by simpa using hz) (Finset.single_le_sum (f := fun z' =>
    if hist R k z' = hist R k z then wt R ν z' else 0)
    (fun z' _ => ite_nonneg (wt_nonneg hν z') le_rfl) (Finset.mem_univ z))
theorem hist_last (k : ℕ) (z : V × H) : hist R k z (Fin.last k) = (R.step^[k] z).1 := rfl
/-- The Markov kernel at step `k`, read from any positive-weight state. -/
noncomputable def kern (k : ℕ) (x : V) : V → ℝ := by
  classical
  exact if h : ∃ z, 0 < wt R ν z ∧ (R.step^[k] z).1 = x
    then histNext R ν k (hist R k h.choose) else fun y => if x = y then 1 else 0
theorem kern_eq (hν : ∀ a, 0 ≤ ν a) {k : ℕ} (hng : ¬ Gap R ν k) {z : V × H}
    (hz : 0 < wt R ν z) : histNext R ν k (hist R k z) = kern (R := R) (ν := ν) k (R.step^[k] z).1 := by
  have hex : ∃ z', 0 < wt R ν z' ∧ (R.step^[k] z').1 = (R.step^[k] z).1 := ⟨z, hz, rfl⟩
  rw [kern, dif_pos hex]
  by_contra hne
  exact hng ⟨_, _, histProb_pos_of hν hz, histProb_pos_of hν hex.choose_spec.1,
    by rw [hist_last, hist_last, hex.choose_spec.2], hne⟩
theorem histJoint_sum (k : ℕ) (η : Fin (k + 1) → V) :
    ∑ y, histJoint R ν k η y = histProb R ν k η := by
  simp only [histJoint]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun z _ => ?_
  by_cases hz : hist R k z = η
  · simp [hz]
  · simp [hz]
theorem kern_pos {k : ℕ} {x : V} (h : ∃ z, 0 < wt R ν z ∧ (R.step^[k] z).1 = x) :
    kern (R := R) (ν := ν) k x = histNext R ν k (hist R k h.choose) := by
  unfold kern; exact dif_pos h
theorem kern_neg {k : ℕ} {x : V} (h : ¬ ∃ z, 0 < wt R ν z ∧ (R.step^[k] z).1 = x) :
    kern (R := R) (ν := ν) k x = fun y => if x = y then 1 else 0 := by
  unfold kern; exact dif_neg h
noncomputable def kernM (k : ℕ) : Matrix V V ℝ := Matrix.of fun x y => kern (R := R) (ν := ν) k x y
theorem kern_stoch (hν : ∀ a, 0 ≤ ν a) (k : ℕ) : IsRowStochastic (kernM (R := R) (ν := ν) k) := by
  refine ⟨fun x y => ?_, fun x => ?_⟩
  · simp only [kernM, Matrix.of_apply]
    by_cases h : ∃ z, 0 < wt R ν z ∧ (R.step^[k] z).1 = x
    · rw [kern_pos h]
      exact div_nonneg (Finset.sum_nonneg fun z _ => ite_nonneg (wt_nonneg hν z) le_rfl)
        (Finset.sum_nonneg fun z _ => ite_nonneg (wt_nonneg hν z) le_rfl)
    · rw [kern_neg h]
      show 0 ≤ (if x = y then (1 : ℝ) else 0)
      split_ifs <;> norm_num
  · simp only [kernM, Matrix.of_apply]
    by_cases h : ∃ z, 0 < wt R ν z ∧ (R.step^[k] z).1 = x
    · rw [kern_pos h]
      have hp := histProb_pos_of (k := k) hν h.choose_spec.1
      rw [show (∑ y, histNext R ν k (hist R k h.choose) y) =
        (∑ y, histJoint R ν k (hist R k h.choose) y) / histProb R ν k (hist R k h.choose) by
          rw [Finset.sum_div]; rfl, histJoint_sum, div_self hp.ne']
    · rw [kern_neg h]; simp
/-- **The Markov step**: without a gap at order `k`, `Γ_{k+1} = Γ_k · kern_k`. -/
theorem map_succ_of_noGap (hν : ∀ a, 0 < ν a) {k : ℕ} (hng : ¬ Gap R ν k) :
    forwardRootedMap R (k + 1) =
      forwardRootedMap R k * kernM (R := R) (ν := ν) k := by
  have hν0 : ∀ a, 0 ≤ ν a := fun a => (hν a).le
  ext a y
  rw [Matrix.mul_apply]
  simp only [kernM, Matrix.of_apply]
  have tower : (∑ z, if z.1 = a then wt R ν z * (if (R.step^[k + 1] z).1 = y then 1 else 0)
        else 0) =
      ∑ z, if z.1 = a then wt R ν z * kern (R := R) (ν := ν) k (R.step^[k] z).1 y else 0 := by
    rw [← Finset.sum_fiberwise Finset.univ (hist R k), ← Finset.sum_fiberwise Finset.univ (hist R k)]
    refine Finset.sum_congr rfl fun η _ => ?_
    by_cases hp : 0 < histProb R ν k η
    · obtain ⟨z0, hz0, hη⟩ := pos_of_histProb hν0 hp
      have hfib : ∀ z ∈ Finset.univ.filter (fun z => hist R k z = η),
          z.1 = η 0 ∧ (R.step^[k] z).1 = η (Fin.last k) := by
        intro z hz
        rw [Finset.mem_filter] at hz
        exact ⟨by rw [← hz.2]; rfl, by rw [← hz.2]; rfl⟩
      have hnext : histNext R ν k η = kern (R := R) (ν := ν) k (η (Fin.last k)) := by
        rw [← hη, kern_eq hν0 hng hz0, hist_last]
      have lhs : (∑ z ∈ Finset.univ.filter (fun z => hist R k z = η),
          if z.1 = a then wt R ν z * (if (R.step^[k + 1] z).1 = y then 1 else 0) else 0) =
          if η 0 = a then histJoint R ν k η y else 0 := by
        rw [histJoint, ← Finset.sum_filter_add_sum_filter_not Finset.univ
          (fun z => hist R k z = η)]
        rw [Finset.sum_eq_zero (s := Finset.univ.filter (fun z => ¬ hist R k z = η))
          fun z hz => by rw [Finset.mem_filter] at hz; simp [hz.2], add_zero]
        split_ifs with ha
        · refine Finset.sum_congr rfl fun z hz => ?_
          rw [if_pos ((hfib z hz).1.trans ha)]
          rw [Finset.mem_filter] at hz
          simp only [hz.2, true_and, mul_ite, mul_one, mul_zero]
        · exact Finset.sum_eq_zero fun z hz => by rw [if_neg (fun h => ha ((hfib z hz).1 ▸ h))]
      have rhs : (∑ z ∈ Finset.univ.filter (fun z => hist R k z = η),
          if z.1 = a then wt R ν z * kern (R := R) (ν := ν) k (R.step^[k] z).1 y else 0) =
          if η 0 = a then histProb R ν k η * kern (R := R) (ν := ν) k (η (Fin.last k)) y
          else 0 := by
        rw [histProb, ← Finset.sum_filter_add_sum_filter_not Finset.univ
          (fun z => hist R k z = η)]
        rw [Finset.sum_eq_zero (s := Finset.univ.filter (fun z => ¬ hist R k z = η))
          fun z hz => by rw [Finset.mem_filter] at hz; simp [hz.2], add_zero]
        split_ifs with ha
        · rw [Finset.sum_mul]
          refine Finset.sum_congr rfl fun z hz => ?_
          rw [if_pos ((hfib z hz).1.trans ha), (hfib z hz).2]
          rw [Finset.mem_filter] at hz
          simp [hz.2]
        · exact Finset.sum_eq_zero fun z hz => by rw [if_neg (fun h => ha ((hfib z hz).1 ▸ h))]
      rw [lhs, rhs, ← hnext, histNext, mul_div_cancel₀ _ hp.ne']
    · have hzero : ∀ z ∈ Finset.univ.filter (fun z => hist R k z = η), wt R ν z = 0 := by
        intro z hz
        rw [Finset.mem_filter] at hz
        by_contra hne
        exact hp (hz.2 ▸ histProb_pos_of hν0 (lt_of_le_of_ne (wt_nonneg hν0 z) (Ne.symm hne)))
      rw [Finset.sum_eq_zero fun z hz => by simp [hzero z hz],
        Finset.sum_eq_zero fun z hz => by simp [hzero z hz]]
  have hsplit : ∀ F : V × H → ℝ,
      (∑ z, if z.1 = a then wt R ν z * F z else 0) = ν a * ∑ h, R.prior h * F (a, h) := by
    intro F
    rw [Fintype.sum_prod_type, Finset.sum_eq_single a (fun b _ hb => by simp [hb]) (by simp)]
    simp [wt, Finset.mul_sum, mul_assoc]
  rw [hsplit, hsplit] at tower
  have tower' := mul_left_cancel₀ (hν a).ne' tower
  show (∑ h, if (R.step^[k + 1] (a, h)).1 = y then R.prior h else 0) =
    ∑ x, (∑ h, if (R.step^[k] (a, h)).1 = x then R.prior h else 0) * kern (R := R) (ν := ν) k x y
  have e1 : (∑ h, if (R.step^[k + 1] (a, h)).1 = y then R.prior h else 0) =
      ∑ h, R.prior h * (if (R.step^[k + 1] (a, h)).1 = y then 1 else 0) :=
    Finset.sum_congr rfl fun h _ => by split_ifs <;> simp
  rw [e1, tower']
  simp only [Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun h _ => ?_
  rw [Finset.sum_eq_single (R.step^[k] (a, h)).1 (fun x _ hx => by simp [Ne.symm hx]) (by simp)]
  simp
/-- **K-EQ (indivisibility ⇒ memory)**, full-support visible prior, any update. -/
theorem keq_gap_of_indivisible (hν : ∀ a, 0 < ν a) {n : ℕ}
    (hind : PIndivisibleWithin n (forwardRootedMap R)) : ∃ k, k < n ∧ Gap R ν k := by
  by_contra hno
  push Not at hno
  apply hind
  have hν0 : ∀ a, 0 ≤ ν a := fun a => (hν a).le
  let prodK : ℕ → ℕ → Matrix V V ℝ := fun s m =>
    Nat.rec (1 : Matrix V V ℝ)
      (fun i P => P * kernM (R := R) (ν := ν) (s + i)) m
  have hstoch : ∀ s m, prodK s m ∈ rowStochastic ℝ V := by
    intro s m
    induction m with
    | zero => exact Submonoid.one_mem _
    | succ i ih =>
      change prodK s i * _ ∈ _
      exact Submonoid.mul_mem _ ih ((isRowStochastic_iff_mem _).1 (kern_stoch hν0 (s + i)))
  have hfac : ∀ s m, s + m ≤ n →
      forwardRootedMap R (s + m) = forwardRootedMap R s * prodK s m := by
    intro s m
    induction m with
    | zero => intro _; exact (Matrix.mul_one _).symm
    | succ i ih =>
      intro hle
      rw [show s + (i + 1) = (s + i) + 1 by omega,
        map_succ_of_noGap hν (hno (s + i) (by omega)), ih (by omega)]
      rw [Matrix.mul_assoc]
  intro s t hst htn
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hst.le
  exact ⟨prodK s m, (isRowStochastic_iff_mem _).2 (hstoch s m), hfac s m htn⟩
/-- **K-EQ (memory ⇒ a non-permutation `Γ_s`, `1 ≤ s ≤ k`)**, any update, no return. -/
theorem keq_nonperm_of_gap (hν : ∀ a, 0 ≤ ν a) {k : ℕ} (hg : Gap R ν k) :
    ∃ s, 1 ≤ s ∧ s ≤ k ∧ ¬ ∃ σ : Equiv.Perm V, forwardRootedMap R s = σ.permMatrix ℝ := by
  by_contra hno
  push Not at hno
  have hperm : ∀ s, s ≤ k → ∃ σ : Equiv.Perm V, forwardRootedMap R s = σ.permMatrix ℝ := by
    intro s hs
    rcases Nat.eq_zero_or_pos s with rfl | hpos
    · refine ⟨1, ?_⟩
      ext a j
      rw [forwardRootedMap_zero]
      by_cases h : a = j <;> simp [h, Matrix.one_apply]
    · exact hno s hpos hs
  choose! σ hσ using hperm
  have hvis : ∀ s, s ≤ k → ∀ z : V × H, 0 < wt R ν z → (R.step^[s] z).1 = σ s z.1 := by
    intro s hs z hz
    have hpr : 0 < R.prior z.2 := by
      rcases (R.prior_nonneg z.2).lt_or_eq with h | h
      · exact h
      · exfalso; simp [wt, ← h] at hz
    have hge : R.prior z.2 ≤ forwardRootedMap R s z.1 (R.step^[s] z).1 := by
      show R.prior z.2 ≤ ∑ h, if (R.step^[s] (z.1, h)).1 = (R.step^[s] z).1 then R.prior h else 0
      refine le_trans (le_of_eq ?_) (Finset.single_le_sum (f := fun h =>
        if (R.step^[s] (z.1, h)).1 = (R.step^[s] z).1 then R.prior h else 0)
        (fun h _ => ite_nonneg (R.prior_nonneg h) le_rfl) (Finset.mem_univ z.2))
      simp
    rw [hσ s hs, permMatrix_apply'] at hge
    by_contra hne
    rw [if_neg (Ne.symm hne)] at hge
    linarith
  obtain ⟨η, η', hp, hp', hend, hne⟩ := hg
  obtain ⟨z, hz, rfl⟩ := pos_of_histProb hν hp
  obtain ⟨z', hz', rfl⟩ := pos_of_histProb hν hp'
  rw [hist_last, hist_last, hvis k le_rfl z hz, hvis k le_rfl z' hz'] at hend
  have hroot : z.1 = z'.1 := (σ k).injective hend
  apply hne
  have : hist R k z = hist R k z' := by
    funext i
    show (R.step^[i] z).1 = (R.step^[i] z').1
    rw [hvis i (Nat.lt_succ_iff.1 i.2) z hz, hvis i (Nat.lt_succ_iff.1 i.2) z' hz', hroot]
  rw [this]
/-- **K-EQ (memory ⇒ indivisibility), W4 after the gap order.** -/
theorem keq_indivisible_of_gap_return (hν : ∀ a, 0 ≤ ν a) {k n : ℕ} (hg : Gap R ν k)
    (hkn : k < n) (hret : forwardRootedMap R n = 1) :
    PIndivisibleWithin n (forwardRootedMap R) := by
  obtain ⟨s, -, hsk, hnp⟩ := keq_nonperm_of_gap hν hg
  exact fwd_pIndivisible_of_return_nonperm R (lt_of_le_of_lt hsk hkn) hret hnp

end KEQ
/-- **K-EQ sharpness**: `rr` has a gap at order 2, W4, and no P-indivisibility. -/
theorem keq_rr_gap : Gap rr (fun _ => (1 / 2 : ℝ)) 2 := by
  have hsum : ∀ φ : Fin 2 × (Fin 2 × Fin 8) → ℝ, (∀ a c g, g ≠ 0 → φ (a, (c, g)) = 0) →
      ∑ z, φ z = φ (0, (0, 0)) + φ (0, (1, 0)) + (φ (1, (0, 0)) + φ (1, (1, 0))) := by
    intro φ hφ
    rw [Fintype.sum_prod_type, Fin.sum_univ_two, rr_sum _ (hφ 0), rr_sum _ (hφ 1)]
  let η : Fin 3 → Fin 2 := vecCons 0 (vecCons 0 (vecCons 1 vecEmpty))
  let η' : Fin 3 → Fin 2 := vecCons 1 (vecCons 1 (vecCons 1 vecEmpty))
  have hh : ∀ a c : Fin 2, hist rr 2 (a, (c, 0)) =
      vecCons a (vecCons a (vecCons (rrf a c) vecEmpty)) := by
    intro a c; funext i; fin_cases i <;> simp only [hist, rr_step] <;> revert a c <;> decide
  have hn : ∀ a c : Fin 2, (rrStep^[3] (a, (c, 0))).1 = rrF a c := rr_vis3
  refine ⟨η, η', ?_, ?_, by decide, ?_⟩
  · rw [histProb, hsum _ fun a c g hg => by simp [wt, rr_prior, hg]]
    simp only [hh, η, wt, rr_prior]
    norm_num [rrf]
  · rw [histProb, hsum _ fun a c g hg => by simp [wt, rr_prior, hg]]
    simp only [hh, η', wt, rr_prior]
    norm_num [rrf]
  · intro heq
    have := congrFun heq 1
    simp only [histNext, histJoint, histProb] at this
    rw [hsum _ fun a c g hg => by simp [wt, rr_prior, hg], hsum _ fun a c g hg => by simp [wt, rr_prior, hg],
      hsum _ fun a c g hg => by simp [wt, rr_prior, hg],
      hsum _ fun a c g hg => by simp [wt, rr_prior, hg]] at this
    simp only [hh, η, η', wt, rr_prior, rr_step, hn] at this
    norm_num [rrf, rrF] at this
theorem keq_countermodel :
    Gap rr (fun _ => (1 / 2 : ℝ)) 2 ∧ W4 rr ∧ ¬ ∃ n, PIndivisibleWithin n (forwardRootedMap rr) :=
  ⟨keq_rr_gap, rr_w4, rr_not_indivisible⟩

/-! ## P1: the six-state map satisfies FI∞ and W4 -/
theorem six_inj : ∀ (g : Fin 3) (x y : Fin 2) (t : Fin 3), 1 ≤ t.val →
    six^[t.val] (x, g) = six^[t.val] (y, g) → x = y := by decide
theorem six_period : ∀ z : Fin 2 × Fin 3, six^[3] z = six^[1] z := by decide
theorem six_iter (t : ℕ) (z : Fin 2 × Fin 3) : six^[t + 3] z = six^[t + 1] z := by
  rw [Function.iterate_add_apply, six_period, ← Function.iterate_add_apply]
theorem six_iter_red (t : ℕ) (ht : 1 ≤ t) : ∃ u : Fin 3, 1 ≤ u.val ∧ six^[t] = six^[u.val] := by
  induction t using Nat.strong_induction_on with
  | _ t ih =>
    rcases Nat.lt_or_ge t 3 with h | h
    · exact ⟨⟨t, h⟩, ht, rfl⟩
    · obtain ⟨u, hu, he⟩ := ih (t - 2) (by omega) (by omega)
      refine ⟨u, hu, ?_⟩
      funext z
      have e := six_iter (t - 3) z
      rw [show t - 3 + 3 = t by omega, show t - 3 + 1 = t - 2 by omega] at e
      rw [e, he]
theorem p1_six_fiInfty_w4 : FIInfty (uniformReal six) ∧ W4 (uniformReal six) := by
  refine ⟨fun t ht g _ x y hxy => ?_, ⟨2, by norm_num, ?_⟩⟩
  · obtain ⟨u, hu, he⟩ := six_iter_red t ht
    change six^[t] (x, g) = six^[t] (y, g) at hxy
    rw [he] at hxy
    exact six_inj g x y u hu hxy
  · have hp : sixPartner^[2] = sixPartner^[0] := by funext z; revert z; decide
    rw [six_map_eq, uniformReal_map, hp, ← uniformReal_map, forwardRootedMap_zero]

/-! ## W-T (row I3): microreversibility entails bijectivity -/

theorem wt_bijective {X : Type*} [Finite X] (f T : X → X) (_hT : Function.Involutive T)
    (h : ∀ x, T (f (T (f x))) = x) : Function.Bijective f :=
  Finite.injective_iff_bijective.1 (Function.LeftInverse.injective (g := T ∘ f ∘ T) h)

end RevIV
end OIBridge

#print axioms OIBridge.RevIV.fwd_overlap_forces_return_indivisibility
#print axioms OIBridge.RevIV.fwdRouted_toForward
#print axioms OIBridge.RevIV.fwdRoutedAtStorage_toForward
#print axioms OIBridge.RevIV.fwd_routed_forces_return_indivisibility
#print axioms OIBridge.RevIV.fwd_routedAtStorage_forces_return_indivisibility
#print axioms OIBridge.RevIV.fwd_return_after_of_W2s
#print axioms OIBridge.RevIV.fwd_overlap_return_after
#print axioms OIBridge.RevIV.fwd_routed_forces_indivisible_somewhere
#print axioms OIBridge.RevIV.fwd_routedAtStorage_forces_indivisible_somewhere
#print axioms OIBridge.RevIV.spec_I1
#print axioms OIBridge.RevIV.spec_I2
#print axioms OIBridge.RevIV.kc4_countermodel
#print axioms OIBridge.RevIV.kw_influence_of_full_support_w4
#print axioms OIBridge.RevIV.kw_influence_of_ds
#print axioms OIBridge.RevIV.kw_swap_countermodel
#print axioms OIBridge.RevIV.kw_collapse_countermodel
#print axioms OIBridge.RevIV.keq_gap_of_indivisible
#print axioms OIBridge.RevIV.keq_nonperm_of_gap
#print axioms OIBridge.RevIV.keq_indivisible_of_gap_return
#print axioms OIBridge.RevIV.keq_countermodel
#print axioms OIBridge.RevIV.p1_six_fiInfty_w4
#print axioms OIBridge.RevIV.wt_bijective
