import OIBridge.CellsLinks
import OIBridge.CellsRepeat
import OIBridge.CellsBlank
import OIBridge.CellsDim

/-! # Repeated contacts and their limits

* Contacts can be done one after the other, undone, repeated, and repeated for ever: `Contact.mul`,
  `Contact.inv`, `Contact.pow`, `Contact.lim`. All of these leave everything else alone, if the contacts
  they are made of do (`Coherent`).
* `Repeat.halving`: a one-to-one law of a body has repetitions that come near to a law which is its own
  inverse and isn't `1`, or an ODD number of repetitions comes near to `1`.
* `blank_or_universal`: a contact that records the question of `a`, and does nothing if the cell is in
  `a`, has repetitions that come near to a record with a blank start or to a record that turns every
  start of the recorder into its opposite. -/
open Filter Topology
namespace OIBridge.Cells

/-- the one way of taking limits that is used everywhere -/
noncomputable abbrev late : Filter ℕ := (Filter.hyperfilter ℕ : Ultrafilter ℕ)

namespace Repeat

/-! ### Halving -/

section ring
variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

/-- A law near `1` is at least as near to `1` as its square. -/
theorem near {U : A} (h : ‖U - 1‖ < 1) : ‖U - 1‖ ≤ ‖U * U - 1‖ := by
  have e : (2 : ℝ) • (U - 1) = (U * U - 1) - (U - 1) * (U - 1) := by
    rw [two_smul]; noncomm_ring
  have h1 : 2 * ‖U - 1‖ ≤ ‖U * U - 1‖ + ‖U - 1‖ * ‖U - 1‖ := by
    calc 2 * ‖U - 1‖ = ‖(2 : ℝ) • (U - 1)‖ := by rw [norm_smul]; norm_num
      _ ≤ ‖U * U - 1‖ + ‖(U - 1) * (U - 1)‖ := by rw [e]; exact norm_sub_le _ _
      _ ≤ _ := by gcongr; exact norm_mul_le _ _
  nlinarith [norm_nonneg (U - 1)]

/-- Halve a number of repetitions that comes near to `1`: it ends at an odd number that comes at least as
near, or at a number that doesn't come near although its double does. -/
theorem halve (T : A) (n : ℕ) (hn : 1 ≤ n) (h : ‖T ^ n - 1‖ < 1) :
    (∃ q, Odd q ∧ ‖T ^ q - 1‖ ≤ ‖T ^ n - 1‖) ∨
      ∃ k, 1 ≤ k ∧ 1 ≤ ‖T ^ k - 1‖ ∧ ‖T ^ k * T ^ k - 1‖ ≤ ‖T ^ n - 1‖ := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases Nat.even_or_odd n with ⟨k, rfl⟩ | ho
    · rw [pow_add] at h ⊢
      by_cases hk : ‖T ^ k - 1‖ < 1
      · have h1 := near hk
        rcases ih k (by omega) (by omega) hk with ⟨q, hq, h2⟩ | ⟨p, hp, h2, h3⟩
        · exact .inl ⟨q, hq, h2.trans h1⟩
        · exact .inr ⟨p, hp, h2, h3.trans h1⟩
      · exact .inr ⟨k, by omega, not_lt.1 hk, le_rfl⟩
    · exact .inl ⟨n, ho, le_rfl⟩

omit [NormedAlgebra ℝ A] in
/-- a bounded sequence has a limit -/
theorem exists_late (U : Ultrafilter ℕ) [ProperSpace A] {u : ℕ → A} {C : ℝ} (h : ∀ k, ‖u k‖ ≤ C) :
    ∃ L, Tendsto u U (𝓝 L) := by
  obtain ⟨L, -, hL⟩ := (isCompact_closedBall (0 : A) C).ultrafilter_le_nhds'
    (U.map u) (Filter.mem_map.2 (Filter.univ_mem' fun k => by simpa using h k))
  exact ⟨L, hL⟩

/-- **Halving lemma.** `T` can be undone, its repetitions and those of its inverse stay bounded. Then some
repetitions come near to a `J` with `J J = 1`, `J ≠ 1`, or an odd number of repetitions comes near `1`. -/
theorem halving_ring [ProperSpace A] {T S : A} (h' : T * S = 1) (hT : ∃ C, ∀ k : ℕ, ‖T ^ k‖ ≤ C)
    (hS : ∃ C, ∀ k : ℕ, ‖S ^ k‖ ≤ C) :
    (∃ (k : ℕ → ℕ) (J : A), (∀ j, 1 ≤ k j) ∧ Tendsto (fun j => T ^ k j) late (𝓝 J) ∧ J * J = 1 ∧ J ≠ 1) ∨
      ∃ q : ℕ → ℕ, (∀ j, Odd (q j)) ∧ Tendsto (fun j => T ^ q j) late (𝓝 1) := by
  obtain ⟨m, hm, hl⟩ := back h' hT hS
  have hl' : ∀ ε > 0, ∃ n, 1 ≤ n ∧ ‖T ^ n - 1‖ < ε := fun ε hε => by
    obtain ⟨N, hN⟩ := (Metric.tendsto_atTop.1 hl) ε hε
    exact ⟨m N, le_trans (by omega) (hm N), by rw [← dist_eq_norm]; exact hN N le_rfl⟩
  have zero : Tendsto (fun j : ℕ => 1 / ((j : ℝ) + 1)) late (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat.mono_left Nat.hyperfilter_le_atTop
  have lim1 : ∀ u : ℕ → A, (∀ j : ℕ, ‖u j - 1‖ < 1 / ((j : ℝ) + 1)) → Tendsto u late (𝓝 1) := fun u hu =>
    tendsto_iff_norm_sub_tendsto_zero.2 (squeeze_zero (fun _ => norm_nonneg _) (fun j => (hu j).le) zero)
  by_cases hq : ∀ ε > 0, ∃ q, Odd q ∧ ‖T ^ q - 1‖ < ε
  · choose q h1 h2 using fun j : ℕ => hq (1 / ((j : ℝ) + 1)) (by positivity)
    exact .inr ⟨q, h1, lim1 _ h2⟩
  · push Not at hq
    obtain ⟨ε, hε, hq⟩ := hq
    have : ∀ j : ℕ, ∃ k, 1 ≤ k ∧ 1 ≤ ‖T ^ k - 1‖ ∧ ‖T ^ k * T ^ k - 1‖ < 1 / ((j : ℝ) + 1) := fun j => by
      obtain ⟨n, hn, h1⟩ := hl' (min (min 1 ε) (1 / ((j : ℝ) + 1))) (by positivity)
      obtain ⟨h2, h3⟩ := lt_min_iff.1 h1
      obtain ⟨h4, h5⟩ := lt_min_iff.1 h2
      rcases halve T n hn h4 with ⟨q, ho, h6⟩ | ⟨k, hk, h6, h7⟩
      · exact absurd (h6.trans_lt h5) (not_lt.2 (hq q ho))
      · exact ⟨k, hk, h6, h7.trans_lt h3⟩
    choose k h1 h2 h3 using this
    obtain ⟨C, hC⟩ := hT
    obtain ⟨J, hJ⟩ := exists_late (hyperfilter ℕ) (u := fun j => T ^ k j) fun j => hC _
    refine .inl ⟨k, J, h1, hJ, tendsto_nhds_unique (hJ.mul hJ) (lim1 _ h3), fun h => ?_⟩
    have := ge_of_tendsto (hJ.sub_const 1).norm (Eventually.of_forall h2)
    rw [h, sub_self, norm_zero] at this; norm_num at this
end ring

/-! ### Limits of laws that keep a body -/

section body
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] {Ω : Set E}

/-- Laws that map a compact spanning body into itself are bounded together. -/
theorem bounded_all (hc : IsCompact Ω) (hs : Submodule.span ℝ Ω = ⊤) {T : ℕ → E →L[ℝ] E}
    (hT : ∀ k, ∀ x ∈ Ω, T k x ∈ Ω) : ∃ C, ∀ k, ‖T k‖ ≤ C := by
  have := FiniteDimensional.complete ℝ E
  obtain ⟨R, hR⟩ := hc.isBounded.exists_norm_le
  refine banach_steinhaus fun x => ?_
  have hx : x ∈ Submodule.span ℝ Ω := by rw [hs]; trivial
  induction hx using Submodule.span_induction with
  | mem x hx => exact ⟨R, fun k => hR _ (hT k x hx)⟩
  | zero => exact ⟨0, fun k => by simp⟩
  | add x y _ _ h1 h2 =>
    obtain ⟨a, ha⟩ := h1; obtain ⟨b, hb⟩ := h2
    exact ⟨a + b, fun k => by rw [map_add]; exact (norm_add_le _ _).trans (add_le_add (ha k) (hb k))⟩
  | smul r x _ h1 =>
    obtain ⟨a, ha⟩ := h1
    exact ⟨‖r‖ * a, fun k => by rw [map_smul, norm_smul]; gcongr; exact ha k⟩

/-- a law as an element of the ring of laws -/
noncomputable def cl (T : E ≃ₗ[ℝ] E) : E →L[ℝ] E := LinearMap.toContinuousLinearMap T.toLinearMap
theorem cl_symm (T : E ≃ₗ[ℝ] E) : cl T * cl T.symm = 1 := by ext x; exact T.apply_symm_apply x
theorem cl_symm' (T : E ≃ₗ[ℝ] E) : cl T.symm * cl T = 1 := by ext x; exact T.symm_apply_apply x
theorem cl_pow (T : E ≃ₗ[ℝ] E) (k : ℕ) (x : E) : (cl T ^ k) x = (T ^ k) x := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih => rw [pow_succ, pow_succ]; exact ih _

omit [FiniteDimensional ℝ E] in
theorem keep_symm {T : E ≃ₗ[ℝ] E} (hT : ∀ x, T x ∈ Ω ↔ x ∈ Ω) (x : E) : T.symm x ∈ Ω ↔ x ∈ Ω := by
  rw [← hT, T.apply_symm_apply]

omit [FiniteDimensional ℝ E] in
theorem apply_late {l : Filter ℕ} {T : ℕ → E →L[ℝ] E} {L : E →L[ℝ] E} (h : Tendsto T l (𝓝 L)) (x : E) :
    Tendsto (fun k => T k x) l (𝓝 (L x)) := ((ContinuousLinearMap.apply ℝ E x).continuous.tendsto L).comp h

/-- One-to-one laws of a body have a limit of the same kind, and the inverses tend to its inverse. -/
theorem exists_equiv (U : Ultrafilter ℕ) (hc : IsCompact Ω) (hs : Submodule.span ℝ Ω = ⊤) (T : ℕ → E ≃ₗ[ℝ] E)
    (hT : ∀ k x, T k x ∈ Ω ↔ x ∈ Ω) : ∃ L : E ≃ₗ[ℝ] E, (∀ x, L x ∈ Ω ↔ x ∈ Ω) ∧
      (∀ x, Tendsto (fun k => T k x) U (𝓝 (L x))) ∧
      ∀ x, Tendsto (fun k => (T k).symm x) U (𝓝 (L.symm x)) := by
  have : ProperSpace (E →L[ℝ] E) := FiniteDimensional.proper ℝ _
  obtain ⟨C, hC⟩ := bounded_all hc hs (T := fun k => cl (T k)) fun k x hx => (hT k x).2 hx
  obtain ⟨D, hD⟩ := bounded_all hc hs (T := fun k => cl (T k).symm) fun k x hx => (keep_symm (hT k) x).2 hx
  obtain ⟨L, hL⟩ := exists_late U hC
  obtain ⟨M, hM⟩ := exists_late U hD
  have h1 : L * M = 1 := tendsto_nhds_unique (hL.mul hM) (by simp only [cl_symm]; exact tendsto_const_nhds)
  have h2 : M * L = 1 := tendsto_nhds_unique (hM.mul hL) (by simp only [cl_symm']; exact tendsto_const_nhds)
  have k1 : ∀ x ∈ Ω, L x ∈ Ω := fun x hx =>
    hc.isClosed.mem_of_tendsto (apply_late hL x) (Eventually.of_forall fun k => (hT k x).2 hx)
  have k2 : ∀ x ∈ Ω, M x ∈ Ω := fun x hx =>
    hc.isClosed.mem_of_tendsto (apply_late hM x) (Eventually.of_forall fun k => (keep_symm (hT k) x).2 hx)
  refine ⟨LinearEquiv.ofLinearMap L.toLinearMap M.toLinearMap
    (LinearMap.ext fun x => DFunLike.congr_fun h1 x) (LinearMap.ext fun x => DFunLike.congr_fun h2 x),
    fun x => ⟨fun h => ?_, k1 x⟩, fun x => apply_late hL x, fun x => apply_late hM x⟩
  have := k2 _ h
  exact (show M (L x) = x from DFunLike.congr_fun h2 x) ▸ this

omit [FiniteDimensional ℝ E] in
theorem pow_keeps {T : E ≃ₗ[ℝ] E} (hT : ∀ x, T x ∈ Ω ↔ x ∈ Ω) (k : ℕ) (x : E) : (T ^ k) x ∈ Ω ↔ x ∈ Ω := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih => rw [pow_succ]; exact (ih _).trans (hT x)

/-- **Halving lemma** for a one-to-one law `T` of a body: some repetitions come near to a law `J` of the
body with `J J = 1` that isn't `1`, or an odd number of repetitions comes near to `1`. -/
theorem halving (hc : IsCompact Ω) (hs : Submodule.span ℝ Ω = ⊤) (T : E ≃ₗ[ℝ] E) (hT : ∀ x, T x ∈ Ω ↔ x ∈ Ω) :
    (∃ (k : ℕ → ℕ) (J : E ≃ₗ[ℝ] E), (∀ j, 1 ≤ k j) ∧ (∀ x, J x ∈ Ω ↔ x ∈ Ω) ∧
        (∀ x, Tendsto (fun j => (T ^ k j) x) late (𝓝 (J x))) ∧ (∀ x, J (J x) = x) ∧ ∃ x, J x ≠ x) ∨
      ∃ q : ℕ → ℕ, (∀ j, Odd (q j)) ∧ ∀ x, Tendsto (fun j => (T ^ q j) x) late (𝓝 x) := by
  have : ProperSpace (E →L[ℝ] E) := FiniteDimensional.proper ℝ _
  rcases halving_ring (cl_symm T) (bounded hc hs fun x hx => (hT x).2 hx)
    (bounded hc hs fun x hx => (keep_symm hT x).2 hx) with ⟨k, J, h1, h2, h3, h4⟩ | ⟨q, h1, h2⟩
  · obtain ⟨L, k1, k2, -⟩ := exists_equiv (hyperfilter ℕ) hc hs (fun j => T ^ k j) fun j => pow_keeps hT _
    have e : ∀ x, J x = L x := fun x =>
      tendsto_nhds_unique (by simpa only [cl_pow] using apply_late h2 x) (k2 x)
    refine .inl ⟨k, L, h1, k1, k2, fun x => ?_, ?_⟩
    · rw [← e, ← e]; exact DFunLike.congr_fun h3 x
    · by_contra hn
      push Not at hn
      exact h4 (ContinuousLinearMap.ext fun x => (e x).trans (hn x))
  · exact .inr ⟨q, h1, fun x => by
      have := apply_late h2 x; simp only [cl_pow] at this; exact this⟩
end body
end Repeat

namespace World
variable {W : World}

/-! ### Contacts one after the other, repeated, and repeated for ever -/

theorem lin_late {s} {F : Type*} [AddCommGroup F] [Module ℝ F] [TopologicalSpace F]
    [IsTopologicalAddGroup F] [ContinuousSMul ℝ F] (f : W.E s →ₗ[ℝ] F) {l : Filter ℕ} {u : ℕ → W.E s}
    {x} (h : Tendsto u l (𝓝 x)) : Tendsto (fun k => f (u k)) l (𝓝 (f x)) :=
  (f.continuous_of_finiteDimensional.tendsto x).comp h

/-- first `C'`, then `C` -/
def Contact.mul (C C' : W.Contact) : W.Contact where
  g := C'.g.trans C.g
  g_mem x := (C.g_mem _).trans (C'.g_mem x)
  ext R := (C'.ext R).trans (C.ext R)
  ext_mem R x := (C.ext_mem R _).trans (C'.ext_mem R x)
  natural R r hr z := by
    simp only [LinearEquiv.trans_apply]; rw [C.natural R r hr, C'.natural R r hr]

/-- `C`, repeated `k` times -/
def Contact.pow (C : W.Contact) (k : ℕ) : W.Contact where
  g := C.g ^ k
  g_mem := Repeat.pow_keeps C.g_mem k
  ext R := C.ext R ^ k
  ext_mem R := Repeat.pow_keeps (C.ext_mem R) k
  natural R r hr z := by
    induction k generalizing z with
    | zero => rfl
    | succ k ih => rw [pow_succ, pow_succ]; exact (ih _).trans (congrArg _ (C.natural R r hr z))

/-- One-to-one laws that keep the states have a limit of the same kind along every ultrafilter. -/
theorem law_late (U : Ultrafilter ℕ) {s} (T : ℕ → W.E s ≃ₗ[ℝ] W.E s) (hT : ∀ k x, T k x ∈ W.Ω s ↔ x ∈ W.Ω s) :
    ∃ L : W.E s ≃ₗ[ℝ] W.E s, (∀ x, L x ∈ W.Ω s ↔ x ∈ W.Ω s) ∧
      (∀ x, Tendsto (fun k => T k x) U (𝓝 (L x))) ∧
      ∀ x, Tendsto (fun k => (T k).symm x) U (𝓝 (L.symm x)) :=
  Repeat.exists_equiv U (W.Ω_compact s) (W.Ω_span s) T hT

/-- the limit of a sequence of contacts, for the pair and for everything it may be linked to at once -/
noncomputable def Contact.lim (C : ℕ → W.Contact) : W.Contact where
  g := (law_late (hyperfilter ℕ) (fun k => (C k).g) fun k => (C k).g_mem).choose
  g_mem := (law_late (hyperfilter ℕ) (fun k => (C k).g) fun k => (C k).g_mem).choose_spec.1
  ext R := (law_late (hyperfilter ℕ) (fun k => (C k).ext R) fun k => (C k).ext_mem R).choose
  ext_mem R := (law_late (hyperfilter ℕ) (fun k => (C k).ext R) fun k => (C k).ext_mem R).choose_spec.1
  natural R r hr z := by
    refine tendsto_nhds_unique (lin_late (W.condR r)
      ((law_late (hyperfilter ℕ) (fun k => (C k).ext R) fun k => (C k).ext_mem R).choose_spec.2.1 z)) ?_
    simp only [(C _).natural R r hr]
    exact (law_late (hyperfilter ℕ) (fun k => (C k).g) fun k => (C k).g_mem).choose_spec.2.1 _

theorem Contact.lim_g (C : ℕ → W.Contact) (x) : Tendsto (fun k => (C k).g x) late (𝓝 ((Contact.lim C).g x)) :=
  (law_late (hyperfilter ℕ) (fun k => (C k).g) fun k => (C k).g_mem).choose_spec.2.1 x
theorem Contact.lim_ext (C : ℕ → W.Contact) (R x) :
    Tendsto (fun k => (C k).ext R x) late (𝓝 ((Contact.lim C).ext R x)) :=
  (law_late (hyperfilter ℕ) (fun k => (C k).ext R) fun k => (C k).ext_mem R).choose_spec.2.1 x
theorem Contact.lim_ext_symm (C : ℕ → W.Contact) (R x) :
    Tendsto (fun k => ((C k).ext R).symm x) late (𝓝 (((Contact.lim C).ext R).symm x)) :=
  (law_late (hyperfilter ℕ) (fun k => (C k).ext R) fun k => (C k).ext_mem R).choose_spec.2.2 x

/-- `G`, repeated `n j` times, for ever longer `j` -/
noncomputable def Contact.often (G : W.Contact) (n : ℕ → ℕ) : W.Contact := Contact.lim fun j => G.pow (n j)

section often
variable (G : W.Contact) (n : ℕ → ℕ)
theorem Contact.often_g (x) : Tendsto (fun j => (G.g ^ n j) x) late (𝓝 ((G.often n).g x)) :=
  Contact.lim_g (fun j => G.pow (n j)) x
theorem Contact.often_ext (R x) : Tendsto (fun j => (G.ext R ^ n j) x) late (𝓝 ((G.often n).ext R x)) :=
  Contact.lim_ext (fun j => G.pow (n j)) R x
theorem Contact.often_ext_symm (R x) :
    Tendsto (fun j => (G.ext R ^ n j).symm x) late (𝓝 (((G.often n).ext R).symm x)) :=
  Contact.lim_ext_symm (fun j => G.pow (n j)) R x

theorem pow_fix {E : Type*} [AddCommGroup E] [Module ℝ E] {T : E ≃ₗ[ℝ] E} {x : E} (h : T x = x) (k : ℕ) :
    (T ^ k) x = x := by
  induction k with
  | zero => rfl
  | succ k ih => rw [pow_succ]; exact (congrArg _ h).trans ih

variable {G}
/-- what a contact leaves alone, its repetitions and their limits leave alone -/
theorem Contact.often_fix {x} (h : G.g x = x) : (G.often n).g x = x :=
  tendsto_nhds_unique (G.often_g n x) (by simp only [pow_fix h]; exact tendsto_const_nhds)
theorem Contact.often_fix_ext {R x} (h : G.ext R x = x) : (G.often n).ext R x = x :=
  tendsto_nhds_unique (G.often_ext n R x) (by simp only [pow_fix h]; exact tendsto_const_nhds)
end often

/-! ### All of these leave everything else alone -/

section coherent
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys
variable {Z : W.Labels} {G G' : W.Contact}

theorem Coherent.mul (h : Coherent Z G) (h' : Coherent Z G') : Coherent Z (G.mul G') where
  move s t τ z := (congrArg (G.ext _) (h'.move s t τ z)).trans (h.move s t τ _)
  part s t r hr z := (h.part s t r hr _).trans (congrArg (G.ext _) (h'.part s t r hr z))

theorem Coherent.inv (h : Coherent Z G) : Coherent Z G.inv where
  move s t τ z := (LinearEquiv.symm_apply_eq (G.ext _)).2 ((h.move s t τ ((G.ext _).symm z)).trans
    (congrArg (Z.rel (.node .two s) (.node .two t) (Equiv.sumCongr (Equiv.refl _) τ))
      ((G.ext _).apply_symm_apply z))).symm
  part s t r hr z := (LinearEquiv.eq_symm_apply (G.ext _)).2 ((h.part s t r hr ((G.ext _).symm z)).symm.trans
    (congrArg (fun z => W.condR r (Z.out s t z)) ((G.ext _).apply_symm_apply z)))

theorem Coherent.pow (h : Coherent Z G) : ∀ k : ℕ, Coherent Z (G.pow k)
  | 0 => ⟨fun _ _ _ _ => rfl, fun _ _ _ _ _ => rfl⟩
  | k + 1 => by
    have e : G.pow (k + 1) = (G.pow k).mul G := by
      simp only [Contact.pow, Contact.mul, pow_succ]; rfl
    rw [e]; exact (Coherent.pow h k).mul h

theorem Coherent.lim {C : ℕ → W.Contact} (h : ∀ k, Coherent Z (C k)) : Coherent Z (Contact.lim C) where
  move s t τ z := by
    refine tendsto_nhds_unique (Contact.lim_ext C _ _) ?_
    simp only [(h _).move]
    exact lin_late (Z.rel (.node .two s) (.node .two t) (Equiv.sumCongr (Equiv.refl _) τ)).toLinearMap
      (Contact.lim_ext C _ z)
  part s t r hr z := by
    refine tendsto_nhds_unique (lin_late (W.condR r ∘ₗ (Z.rel (.node .two (.node s t))
      (.node (.node .two s) t) (Equiv.sumAssoc _ _ _).symm).toLinearMap) (Contact.lim_ext C _ z)) ?_
    have : ∀ k, (W.condR r ∘ₗ (Z.rel (.node .two (.node s t))
        (.node (.node .two s) t) (Equiv.sumAssoc _ _ _).symm).toLinearMap) ((C k).ext _ z) =
        (C k).ext (s.sys W) (W.condR r (Z.out s t z)) := fun k => (h k).part s t r hr z
    simp only [this]
    exact Contact.lim_ext C _ _

theorem Coherent.often (h : Coherent Z G) (n : ℕ → ℕ) : Coherent Z (G.often n) := Coherent.lim fun _ => h.pow _
end coherent

/-! ### Blank or universal -/

theorem sharp_ne_opp (X : W.Exact) {r : W.V} (hr : W.Sharp r) : r ≠ X.opp r := fun h => by
  have h1 := X.yes hr
  have h2 : W.val (X.e r) (X.opp r) = 0 := X.no hr
  rw [← h, h1] at h2; norm_num at h2

/-- A law that turns a sharp state into its opposite doesn't come near to `1` after odd numbers of
repetitions. -/
theorem not_odd (X : W.Exact) {B : W.V ≃ₗ[ℝ] W.V} (hB : ∀ x, B x ∈ W.K ↔ x ∈ W.K) {r : W.V} (hr : W.Sharp r)
    (h : B r = X.opp r) {q : ℕ → ℕ} (hq : ∀ j, Odd (q j))
    (hl : ∀ x, Tendsto (fun j => (B ^ q j) x) late (𝓝 x)) : False := by
  have h2 : (B ^ 2) r = r := by
    have : B (B r) = r := by rw [h, Exact.sym_opp _ hB, h, Exact.opp_opp]
    rw [pow_two]; exact this
  have o : ∀ j, (B ^ q j) r = X.opp r := fun j => by
    obtain ⟨m, hm⟩ := hq j
    rw [hm, pow_succ', pow_mul]; exact (congrArg B (pow_fix h2 m)).trans h
  refine sharp_ne_opp X hr (tendsto_nhds_unique (hl r) ?_)
  simp only [o]; exact tendsto_const_nhds

/-- the statistics of the question of `a` are kept -/
def Keeps (X : W.Exact) (a : W.V) (G : W.Contact) : Prop := ∀ x ∈ W.Ω (W.comp W.cell W.cell),
  W.val (X.e a) (W.condR (W.one _) (G.g x)) = W.val (X.e a) (W.condR (W.one _) x)

section
variable {Z : W.Labels} {X : W.Exact} {a : W.V} {G : W.Contact} (n : ℕ → ℕ)

theorem Keeps.often (hk : Keeps X a G) : Keeps X a (G.often n) := by
  have h1 : ∀ (k : ℕ), ∀ x ∈ W.Ω (W.comp W.cell W.cell),
      W.val (X.e a) (W.condR (W.one _) ((G.g ^ k) x)) = W.val (X.e a) (W.condR (W.one _) x) := by
    intro k
    induction k with
    | zero => exact fun _ _ => rfl
    | succ k ih =>
      intro x hx
      rw [pow_succ]; exact (ih _ ((G.g_mem x).2 hx)).trans (hk x hx)
  intro x hx
  refine tendsto_nhds_unique (lin_late (W.val (X.e a) ∘ₗ W.condR (W.one _)) (G.often_g n x)) ?_
  simp only [LinearMap.comp_apply, h1 _ x hx]
  exact tendsto_const_nhds

/-- a law on the recorder, seen from the pair -/
theorem often_slice {b : W.V} {B : W.V ≃ₗ[ℝ] W.V} (hB : ∀ y, G.g (W.prod b y) = W.prod b (B y))
    {J : W.V → W.V} (hJ : ∀ y, Tendsto (fun j => (B ^ n j) y) late (𝓝 (J y))) (y) :
    (G.often n).g (W.prod b y) = W.prod b (J y) := by
  have : ∀ (k : ℕ) y, (G.g ^ k) (W.prod b y) = W.prod b ((B ^ k) y) := fun k => by
    induction k with
    | zero => exact fun _ => rfl
    | succ k ih => intro y; rw [pow_succ, pow_succ]; exact (congrArg _ (hB y)).trans (ih _)
  refine tendsto_nhds_unique (G.often_g n _) ?_
  simp only [this]
  exact lin_late (W.prod b) (hJ y)

theorem slice_mem {b : W.V} (hb : b ∈ W.K) {B : W.V ≃ₗ[ℝ] W.V} (hB : ∀ y, G.g (W.prod b y) = W.prod b (B y)) (y) :
    B y ∈ W.K ↔ y ∈ W.K := by
  have m : ∀ y, W.prod b y ∈ W.Ω _ ↔ y ∈ W.K := fun y =>
    ⟨fun h => by have := W.condL_one_mem h; rwa [show W.condL (W.one _) (W.prod b y) = y from margR_prod hb y] at this,
      W.prod_mem hb⟩
  rw [← m, ← hB, G.g_mem, m]
end

section core
variable {Z : W.Labels} {X : W.Exact} {a : W.V} {G : W.Contact} (ha : W.Sharp a) (hc : Coherent Z G) (hk : Keeps X a G)
  (h1 : ∀ y, G.g (W.prod a y) = W.prod a y) {B : W.V ≃ₗ[ℝ] W.V}
  (h2 : ∀ y, G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (B y))
  {n : ℕ → ℕ} {J : W.V ≃ₗ[ℝ] W.V} (hJm : ∀ x, J x ∈ W.K ↔ x ∈ W.K)
  (hJ : ∀ y, Tendsto (fun j => (B ^ n j) y) late (𝓝 (J y))) (hJJ : ∀ x, J (J x) = x) (hne : ∃ x, J x ≠ x)

omit ha in
theorem u_sym (hJm : ∀ x, J x ∈ W.K ↔ x ∈ W.K) (y) : W.u _ (J y) = W.u _ y := by
  have : W.u _ ∘ₗ J.toLinearMap = W.u _ := ext_states fun y hy => by
    rw [LinearMap.comp_apply, W.Ω_unit hy]; exact W.Ω_unit ((hJm y).2 hy)
  exact LinearMap.congr_fun this y

include ha hc hk h1 h2 hJm hJ hJJ hne

/-- If repetitions come near to `J`, `J J = 1`, `J ≠ 1`, there is a direction that is reversed, and with it
a start of the recorder that records. -/
theorem rec_of_half : ∃ G' : Rec Z X a, G'.toContact = G.often n ∧ (∀ y, G'.g (W.prod a y) = W.prod a y) ∧
    (∀ y, G'.g (W.prod (X.opp a) y) = W.prod (X.opp a) (J y)) ∧ J G'.r = X.opp G'.r := by
  obtain ⟨x, hx⟩ := hne
  have yes : ∀ y, (G.often n).g (W.prod a y) = W.prod a y := fun y => Contact.often_fix n (h1 y)
  have no := often_slice n h2 hJ
  obtain ⟨t, -, hs⟩ := Blank.ray X (v := x - J x) ha (fun e => hx (sub_eq_zero.1 e).symm)
    (by rw [map_sub, u_sym hJm, sub_self])
  have Js : J (X.c + t • (x - J x)) = X.opp (X.c + t • (x - J x)) := by
    rw [map_add, map_smul, map_sub, hJJ, Exact.sym_c J hJm]; simp only [Exact.opp]; module
  refine ⟨{ G.often n with
    keeps := hk.often n
    r := X.c + t • (x - J x)
    r_sharp := hs
    f := X.e (X.c + t • (x - J x))
    rec_yes := ?_
    rec_no := ?_
    coh := hc.often n }, rfl, yes, no, Js⟩
  · rw [yes]; exact (congrArg _ (margR_prod ha.1 _)).trans (X.yes hs)
  · have := no (X.c + t • (x - J x))
    rw [Js] at this
    exact (congrArg _ ((congrArg _ this).trans (margR_prod (X.opp_sharp ha).1 _))).trans (X.no hs)

/-- If a direction is kept as well, there is a blank start: a record of the full kind. -/
theorem blank_of_half {v : W.V} (h0 : v ≠ 0) (hu : W.u _ v = 0) (hv : J v = v) :
    ∃ G' : Record X a, G'.toContact = G.often n ∧ Coherent Z G'.toContact ∧
      (∀ y, G'.g (W.prod a y) = W.prod a y) ∧ (∀ y, G'.g (W.prod (X.opp a) y) = W.prod (X.opp a) (J y)) ∧
      J G'.r = X.opp G'.r ∧ J G'.w = G'.w := by
  obtain ⟨P, e, yes, no, hr⟩ := rec_of_half ha hc hk h1 h2 hJm hJ hJJ hne
  obtain ⟨p, -, hw⟩ := Blank.ray X ha h0 hu
  have Jw : J (X.c + p • v) = X.c + p • v := by rw [map_add, map_smul, hv, Exact.sym_c J hJm]
  refine ⟨{ P.toPlain with
    w := X.c + p • v
    w_sharp := hw
    none := ?_ }, e, P.coh, yes, no, hr, Jw⟩
  have h1 := no (X.c + p • v)
  rw [Jw] at h1
  exact (congrArg _ (yes _)).trans ((margR_prod ha.1 _).trans
    ((congrArg _ h1).trans (margR_prod (X.opp_sharp ha).1 _)).symm)

/-- Otherwise every direction is reversed, or there is a blank start. -/
theorem half_cases :
    (∃ G' : Record X a, G'.toContact = G.often n ∧ Coherent Z G'.toContact ∧
      (∀ y, G'.g (W.prod a y) = W.prod a y) ∧ (∀ y, G'.g (W.prod (X.opp a) y) = W.prod (X.opp a) (J y)) ∧
      J G'.r = X.opp G'.r ∧ J G'.w = G'.w) ∨
    ∃ G' : Rec Z X a, G'.toContact = G.often n ∧ (∀ y, G'.g (W.prod a y) = W.prod a y) ∧
      ∀ y, G'.g (W.prod (X.opp a) y) = W.prod (X.opp a) ((2 * W.u _ y) • X.c - y) := by
  by_cases hm : ∀ y, W.u _ y = 0 → J y = -y
  · obtain ⟨P, e, yes, no, -⟩ := rec_of_half ha hc hk h1 h2 hJm hJ hJJ hne
    refine .inr ⟨P, e, yes, fun y => (no y).trans (congrArg _ ?_)⟩
    have := hm (y - W.u _ y • X.c) (by
      rw [map_sub, map_smul, W.Ω_unit (Exact.c_mem (X := X)), smul_eq_mul, mul_one, sub_self])
    rw [map_sub, map_smul, Exact.sym_c J hJm, sub_eq_iff_eq_add] at this
    rw [this]; module
  · push Not at hm
    obtain ⟨y, hy, hne'⟩ := hm
    exact .inl (blank_of_half ha hc hk h1 h2 hJm hJ hJJ hne (v := y + J y)
      (fun e => hne' (eq_neg_of_add_eq_zero_right e)) (by rw [map_add, u_sym hJm, hy, add_zero])
      (by rw [map_add, hJJ, add_comm]))
end core

/-- **Blank or universal**, for a contact with a law `B` on the recorder that turns a sharp `r` into its
opposite. Some repetitions of `G` come near to a record with a blank start, or to a record that turns
EVERY start of the recorder into its opposite, if the cell is in the opposite state. -/
theorem blank_or_universal {Z : W.Labels} {X : W.Exact} {a : W.V} (ha : W.Sharp a) {G : W.Contact}
    (hc : Coherent Z G) (hk : Keeps X a G) (h1 : ∀ y, G.g (W.prod a y) = W.prod a y) {B : W.V ≃ₗ[ℝ] W.V}
    (h2 : ∀ y, G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (B y)) {r : W.V} (hr : W.Sharp r) (h : B r = X.opp r) :
    ∃ n : ℕ → ℕ, (∀ j, 1 ≤ n j) ∧
      ((∃ G' : Record X a, G'.toContact = G.often n ∧ Coherent Z G'.toContact ∧
          ∀ y, G'.g (W.prod a y) = W.prod a y) ∨
        ∃ G' : Rec Z X a, G'.toContact = G.often n ∧ (∀ y, G'.g (W.prod a y) = W.prod a y) ∧
          ∀ y, G'.g (W.prod (X.opp a) y) = W.prod (X.opp a) ((2 * W.u _ y) • X.c - y)) := by
  have hB := slice_mem (X.opp_sharp ha).1 h2
  rcases Repeat.halving (W.Ω_compact _) (W.Ω_span _) B hB with ⟨n, J, hn, hJm, hJ, hJJ, hne⟩ | ⟨q, hq, hl⟩
  · refine ⟨n, hn, ?_⟩
    rcases half_cases ha hc hk h1 h2 hJm hJ hJJ hne with ⟨G', e, c, y, -⟩ | H
    · exact .inl ⟨G', e, c, y⟩
    · exact .inr H
  · exact (not_odd X hB hr h hq hl).elim

end World
end OIBridge.Cells

/-! # Laws of a group beside anything, and contacts at chosen places

`Law Z b`: a one-to-one law on the group `b`, together with what it does when `b` is linked to any
further group `s`. A coherent contact is such a law on a pair (`Law.ofContact`, `Law.toContact`).
Such laws can be composed, undone (`inv`), carried to other places (`conj`, `wide`), taken to a limit
(`lim`), and a part that always returns to a given unlinked state can be dropped (`drop`). -/
namespace OIBridge.Cells
namespace World
open Filter Topology
variable {W : World}
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys

namespace Labels
variable (Z : W.Labels)

theorem re {s t : Tree} {σ τ : s.L ≃ t.L} (h : ∀ i, σ i = τ i) (x) : Z.rel s t σ x = Z.rel s t τ x := by
  rw [Equiv.ext h]
theorem rr {s t p : Tree} (σ : s.L ≃ t.L) (τ : t.L ≃ p.L) (x) :
    Z.rel t p τ (Z.rel s t σ x) = Z.rel s p (σ.trans τ) x := Z.rel_trans ..
theorem rid {s : Tree} {σ : s.L ≃ s.L} (h : ∀ i, σ i = i) (x) : Z.rel s s σ x = x := by
  rw [Z.re (τ := Equiv.refl _) h, Z.rel_refl]
/-- two ways to regroup, with the same result -/
theorem sq {s t t' p : Tree} {σ : s.L ≃ t.L} {τ : t.L ≃ p.L} {σ' : s.L ≃ t'.L} {τ' : t'.L ≃ p.L}
    (h : ∀ i, τ (σ i) = τ' (σ' i)) (x) : Z.rel t p τ (Z.rel s t σ x) = Z.rel t' p τ' (Z.rel s t' σ' x) := by
  rw [Z.rr, Z.rr]; exact Z.re h x

/-- `s (t p)` seen as `(s t) p` -/
abbrev asc (s t p : Tree) : W.E ((Tree.node s (.node t p)).sys W) ≃ₗ[ℝ] W.E ((Tree.node (.node s t) p).sys W) :=
  Z.rel (.node s (.node t p)) (.node (.node s t) p) (Equiv.sumAssoc _ _ _).symm
/-- `(s t) p` seen as `s (t p)` -/
abbrev csa (s t p : Tree) : W.E ((Tree.node (.node s t) p).sys W) ≃ₗ[ℝ] W.E ((Tree.node s (.node t p)).sys W) :=
  Z.rel (.node (.node s t) p) (.node s (.node t p)) (Equiv.sumAssoc _ _ _)
/-- the last two parts exchanged -/
def midσ (s t p : Tree) : (Tree.node (.node s t) p).L ≃ (Tree.node (.node s p) t).L :=
  (Equiv.sumAssoc _ _ _).trans (((Equiv.refl _).sumCongr (Equiv.sumComm _ _)).trans
    (Equiv.sumAssoc _ _ _).symm)
/-- `(s t) p` seen as `(s p) t` -/
abbrev mid (s t p : Tree) : W.E ((Tree.node (.node s t) p).sys W) ≃ₗ[ℝ] W.E ((Tree.node (.node s p) t).sys W) :=
  Z.rel _ _ (midσ s t p)
/-- the two parts exchanged -/
abbrev com (s t : Tree) : W.E ((Tree.node s t).sys W) ≃ₗ[ℝ] W.E ((Tree.node t s).sys W) :=
  Z.rel (.node s t) (.node t s) (Equiv.sumComm _ _)

theorem mid_mid (s t p : Tree) (z) : Z.mid s p t (Z.mid s t p z) = z := by
  rw [Z.rr]; exact Z.rid (by rintro ((_ | _) | _) <;> rfl) z
theorem asc_csa (s t p : Tree) (z) : Z.asc s t p (Z.csa s t p z) = z := by
  rw [Z.rr]; exact Z.rid (by rintro ((_ | _) | _) <;> rfl) z
theorem csa_asc (s t p : Tree) (z) : Z.csa s t p (Z.asc s t p z) = z := by
  rw [Z.rr]; exact Z.rid (by rintro (_ | (_ | _)) <;> rfl) z
theorem com_com (s t : Tree) (z) : Z.com t s (Z.com s t z) = z := by
  rw [Z.rr]; exact Z.rid (by rintro (_ | _) <;> rfl) z

theorem csa_prod {s t p : Tree} (x : W.E (s.sys W)) (y : W.E (t.sys W)) (z : W.E (p.sys W)) :
    Z.csa s t p (W.prod (W.prod x y) z) = W.prod x (W.prod y z) := Z.rel_assoc s t p x y z
theorem asc_prod {s t p : Tree} (x : W.E (s.sys W)) (y : W.E (t.sys W)) (z : W.E (p.sys W)) :
    Z.asc s t p (W.prod x (W.prod y z)) = W.prod (W.prod x y) z := by
  rw [← Z.csa_prod, Z.asc_csa]
theorem com_prod {s t : Tree} (x : W.E (s.sys W)) (y : W.E (t.sys W)) :
    Z.com s t (W.prod x y) = W.prod y x := Z.rel_comm s t x y

theorem mid_prod {s t p : Tree} (x : W.E (s.sys W)) (y : W.E (t.sys W)) (z : W.E (p.sys W)) :
    Z.mid s t p (W.prod (W.prod x y) z) = W.prod (W.prod x z) y := by
  rw [← Z.asc_prod x z y, ← Z.rel_comm t p y z]
  have h := Z.rel_prod s (.node t p) s (.node p t) (Equiv.refl _) (Equiv.sumComm _ _) x (W.prod y z)
  rw [Z.rel_refl] at h
  rw [← h, ← Z.rel_assoc s t p, Z.rr, Z.rr]
  exact Z.re (by rintro ((_ | _) | _) <;> rfl) _

/-! ### Readings after regrouping -/

theorem joint_eq {s t p : Tree} (e : W.Read (t.sys W)) (r : W.Read (p.sys W))
    (z : W.E ((Tree.node s (.node t p)).sys W)) :
    W.condR (W.joint e r) z = W.condR e (W.condR r (Z.asc s t p z)) := by
  rw [← Z.cond_assoc]; exact congrArg _ (Z.csa_asc s t p z).symm

theorem one_eq {s t p : Tree} (z : W.E ((Tree.node s (.node t p)).sys W)) :
    W.condR (W.one ((Tree.node t p).sys W)) z = W.condR (W.one _) (W.condR (W.one _) (Z.asc s t p z)) := by
  rw [← Z.one_assoc]; exact congrArg _ (Z.csa_asc s t p z).symm

theorem cond_mid {s t p : Tree} (r : W.Read (t.sys W)) (q : W.Read (p.sys W))
    (z : W.E ((Tree.node (.node s t) p).sys W)) :
    W.condR q (W.condR r (Z.mid s t p z)) = W.condR r (W.condR q z) := by
  refine Eq.trans ?_ (W.mid_cond r q z)
  exact congrArg _ (congrArg _ (Z.rel_mid s t p z))

/-- the last part alone -/
theorem marg_mid {s t p : Tree} (z : W.E ((Tree.node (.node s t) p).sys W)) :
    W.condL (W.one ((Tree.node s t).sys W)) z = W.condL (W.one (s.sys W)) (W.condR (W.one _) (Z.mid s t p z)) :=
  (W.mid_marg z).trans (congrArg _ (congrArg _ (Z.rel_mid s t p z).symm))

/-- a separate part stays separate when another part is read -/
theorem cond_mid_prod {s t p : Tree} (r : W.Read (t.sys W)) (x : W.E ((Tree.node s t).sys W)) (y : W.E (p.sys W)) :
    W.condR r (Z.mid s t p (W.prod x y)) = W.prod (W.condR r x) y := by
  rw [← W.mid_prod]; exact congrArg _ (Z.rel_mid s t p _)

include Z in
/-- every one-cell reading acts like a choice of one reading on each cell -/
theorem fam (t : Tree) (r : W.Read (t.sys W)) (hr : W.Local r) :
    ∃ f : t.L → W.Read W.cell, ∀ (s : Tree) (z : W.E ((Tree.node s t).sys W)),
      W.condR r z = W.condR (t.fam W f) z := by
  have key : ∀ {S} (r : W.Read S), W.Local r → ∀ (t : Tree) (h : S = t.sys W), ∃ f : t.L → W.Read W.cell,
      ∀ (s : Tree) (z : W.E ((Tree.node s t).sys W)), W.condR (h ▸ r) z = W.condR (t.fam W f) z := by
    intro S r hr
    induction hr with
    | one s =>
      intro t h; subst h
      induction t with
      | leaf => exact ⟨fun _ => W.one _, fun _ _ => rfl⟩
      | node a b h1 h2 =>
        obtain ⟨f, hf⟩ := h1; obtain ⟨g, hg⟩ := h2
        exact ⟨Sum.elim f g, fun s z => (Z.one_eq z).trans ((congrArg _ (hg (.node s a) _)).trans
          ((hf s _).trans (Z.joint_eq _ _ z).symm))⟩
    | cell r => intro t h; obtain rfl := Z.groups.1 (a₁ := .leaf) (a₂ := t) h; exact ⟨fun _ => r, fun _ _ => rfl⟩
    | @joint s t e r _ _ ih1 ih2 =>
      intro p h
      obtain ⟨a, rfl⟩ := Z.groups.2 s
      obtain ⟨b, rfl⟩ := Z.groups.2 t
      obtain rfl := Z.groups.1 (a₁ := .node a b) (a₂ := p) h
      obtain ⟨f, hf⟩ := ih1 a rfl; obtain ⟨g, hg⟩ := ih2 b rfl
      exact ⟨Sum.elim f g, fun s z => (Z.joint_eq _ _ z).trans ((congrArg _ (hg (.node s a) _)).trans
        ((hf s _).trans (Z.joint_eq _ _ z).symm))⟩
  exact key r hr t rfl

theorem cond_rel {s s' t : Tree} (σ : s.L ≃ s'.L) {r : W.Read (t.sys W)} (hr : W.Local r) (z) :
    W.condR r (Z.rel (.node s t) (.node s' t) (Equiv.sumCongr σ (Equiv.refl _)) z) =
      Z.rel s s' σ (W.condR r z) := by
  obtain ⟨f, hf⟩ := Z.fam t r hr
  rw [hf, hf]; exact Z.fam_rel s t s' t σ (Equiv.refl _) f z

end Labels

/-- A state of a group that is linked to nothing whenever the group is in it. -/
structure Rigid (c : Tree) (ζ : W.E (c.sys W)) : Prop where
  mem : ζ ∈ W.Ω _
  split : ∀ (t : Tree) (x : W.E ((Tree.node t c).sys W)), x ∈ W.Ω _ → W.condL (W.one _) x = ζ →
    ∃ σ ∈ W.Ω (t.sys W), x = W.prod σ ζ

theorem Rigid.sharp (hU : W.Unlinked) {a : W.V} (ha : W.Sharp a) : Rigid (W := W) .leaf a :=
  ⟨ha.1, fun _ _ hx h => hU.right hx ha h⟩

variable (Z : W.Labels)

include Z in
/-- two separate sharp cells -/
theorem Rigid.pair (X : W.Exact) (hU : W.Unlinked) {y z : W.V} (hy : W.Sharp y) (hz : W.Sharp z) :
    Rigid (W := W) .two (W.prod y z) := by
  refine ⟨W.prod_mem hy.1 hz.1, fun t x hx h => ?_⟩
  obtain ⟨u, rfl⟩ : ∃ u, x = Z.csa t .leaf .leaf u := ⟨Z.asc t .leaf .leaf x, (Z.csa_asc _ _ _ _).symm⟩
  have hu : u ∈ W.Ω _ := (Z.rel_mem _ _ _ _).1 hx
  have key : ∀ e r : W.Read W.cell, W.u _ (W.condR e (W.condR r u)) = W.val e y * W.val r z := fun e r => by
    rw [← Z.cond_assoc t .leaf .leaf e r u, ← W.val_one, ← W.val_joint']
    refine (congrArg (W.val (W.joint e r)) h).trans ?_
    rw [W.val_joint, W.condR_prod, map_smul, smul_eq_mul, mul_comm]
  have uone : ∀ w, W.u _ (W.condR (W.one _) w) = W.u _ w :=
    LinearMap.congr_fun (ext_states (f := W.u _ ∘ₗ W.condR (s := t.sys W) (t := W.cell) (W.one _)) fun w hw => by
      rw [LinearMap.comp_apply, W.Ω_unit (W.condR_one_mem hw), W.Ω_unit hw])
  have h1 : W.condL (W.one _) u = z := by
    refine X.yes_only hz _ (W.condL_one_mem hu) ?_
    rw [W.val_joint', W.val_one]
    refine (uone _).symm.trans ((key _ _).trans ?_)
    rw [X.yes hz, W.val_one, W.Ω_unit hy.1, one_mul]
  obtain ⟨σ, hσ, rfl⟩ := hU.right hu hz h1
  have h2 : W.condL (W.one _) σ = y := by
    refine X.yes_only hy _ (W.condL_one_mem hσ) ?_
    rw [W.val_joint', W.val_one]
    have := key (X.e y) (W.one _)
    rwa [X.yes hy, W.val_one, W.Ω_unit hz.1, one_mul, W.condR_prod, W.val_one, W.Ω_unit hz.1, one_smul] at this
  obtain ⟨τ, hτ, rfl⟩ := hU.right hσ hy h2
  exact ⟨τ, hτ, Z.rel_assoc t .leaf .leaf τ y z⟩

/-! ## Laws of a group beside anything -/

/-- A one-to-one law on the group `b`, also when `b` is linked to a further group `s`. It acts on `b` only. -/
structure Law (b : Tree) where
  L0 : W.E (b.sys W) ≃ₗ[ℝ] W.E (b.sys W)
  mem0 : ∀ x, L0 x ∈ W.Ω _ ↔ x ∈ W.Ω _
  L : ∀ s : Tree, W.E ((Tree.node b s).sys W) ≃ₗ[ℝ] W.E ((Tree.node b s).sys W)
  mem : ∀ s x, L s x ∈ W.Ω _ ↔ x ∈ W.Ω _
  nat : ∀ s (r : W.Read (s.sys W)), W.Local r → ∀ z, W.condR r (L s z) = L0 (W.condR r z)
  move : ∀ (s t : Tree) (τ : s.L ≃ t.L) z,
    L t (Z.rel (.node b s) (.node b t) (Equiv.sumCongr (Equiv.refl _) τ) z) =
      Z.rel (.node b s) (.node b t) (Equiv.sumCongr (Equiv.refl _) τ) (L s z)
  part : ∀ (s t : Tree) (r : W.Read (t.sys W)), W.Local r → ∀ z,
    W.condR r (Z.asc b s t (L (.node s t) z)) = L s (W.condR r (Z.asc b s t z))

namespace Law
variable {Z} {b c : Tree}

/-- **Limits of laws are laws.** -/
theorem lim (U : Ultrafilter ℕ) (M : ℕ → Law Z b) : ∃ N : Law Z b,
    (∀ x, Tendsto (fun k => (M k).L0 x) U (𝓝 (N.L0 x))) ∧
    ∀ s x, Tendsto (fun k => (M k).L s x) U (𝓝 (N.L s x)) := by
  obtain ⟨g, hg, l1, -⟩ := law_late U (fun k => (M k).L0) fun k => (M k).mem0
  choose f hf l2 l3 using fun s : Tree => law_late U (fun k => (M k).L s) fun k => (M k).mem s
  refine ⟨⟨g, hg, f, hf, fun s r hr z => ?_, fun s t τ z => ?_, fun s t r hr z => ?_⟩, l1, l2⟩
  · refine tendsto_nhds_unique (lin_late (W.condR r) (l2 s z)) ?_
    simp only [(M _).nat s r hr]; exact l1 _
  · refine tendsto_nhds_unique (l2 t _) ?_
    simp only [(M _).move s t τ]
    exact lin_late (Z.rel (.node b s) (.node b t) (Equiv.sumCongr (Equiv.refl _) τ)).toLinearMap (l2 s z)
  · refine tendsto_nhds_unique (lin_late (W.condR r ∘ₗ (Z.asc b s t).toLinearMap) (l2 _ z)) ?_
    change Tendsto (fun k => W.condR r (Z.asc b s t ((M k).L (.node s t) z))) _ _
    simp only [(M _).part s t r hr]; exact l2 _ _

/-- nothing happens -/
def one : Law Z b := ⟨.refl ℝ _, fun _ => .rfl, fun _ => .refl ℝ _, fun _ _ => .rfl, fun _ _ _ _ => rfl,
  fun _ _ _ _ => rfl, fun _ _ _ _ _ => rfl⟩

/-- first `M`, then `N` -/
def comp (N M : Law Z b) : Law Z b where
  L0 := M.L0.trans N.L0
  mem0 x := (N.mem0 _).trans (M.mem0 x)
  L s := (M.L s).trans (N.L s)
  mem s x := (N.mem s _).trans (M.mem s x)
  nat s r hr z := by simp only [LinearEquiv.trans_apply]; rw [N.nat s r hr, M.nat s r hr]
  move s t τ z := by simp only [LinearEquiv.trans_apply]; rw [M.move, N.move]
  part s t r hr z := by simp only [LinearEquiv.trans_apply]; rw [N.part s t r hr, M.part s t r hr]

/-- the law undone -/
def inv (M : Law Z b) : Law Z b where
  L0 := M.L0.symm
  mem0 x := by rw [← M.mem0]; simp
  L s := (M.L s).symm
  mem s x := by rw [← M.mem]; simp
  nat s r hr z := by rw [LinearEquiv.eq_symm_apply, ← M.nat s r hr, LinearEquiv.apply_symm_apply]
  move s t τ z := by rw [LinearEquiv.symm_apply_eq, M.move, LinearEquiv.apply_symm_apply]
  part s t r hr z := by rw [LinearEquiv.eq_symm_apply, ← M.part s t r hr, LinearEquiv.apply_symm_apply]

/-- the law `k` times -/
def pow (M : Law Z b) : ℕ → Law Z b
  | 0 => one
  | k + 1 => M.comp (M.pow k)
theorem pow_L0 (M : Law Z b) : ∀ k, (M.pow k).L0 = M.L0 ^ k
  | 0 => rfl
  | k + 1 => by rw [pow_succ', ← M.pow_L0 k]; rfl

/-- the same law, with the cells of the group listed in another way -/
def conj (M : Law Z b) (π : b.L ≃ c.L) : Law Z c where
  L0 := (Z.rel c b π.symm).trans (M.L0.trans (Z.rel b c π))
  mem0 x := by simp only [LinearEquiv.trans_apply]; rw [Z.rel_mem, M.mem0, Z.rel_mem]
  L s := (Z.rel (.node c s) (.node b s) (Equiv.sumCongr π.symm (Equiv.refl _))).trans
    ((M.L s).trans (Z.rel (.node b s) (.node c s) (Equiv.sumCongr π (Equiv.refl _))))
  mem s x := by simp only [LinearEquiv.trans_apply]; rw [Z.rel_mem, M.mem, Z.rel_mem]
  nat s r hr z := by
    simp only [LinearEquiv.trans_apply]; rw [Z.cond_rel _ hr, M.nat s r hr, Z.cond_rel _ hr]
  move s t τ z := by
    simp only [LinearEquiv.trans_apply]
    have e : Z.rel (.node c t) (.node b t) (Equiv.sumCongr π.symm (Equiv.refl _))
        (Z.rel (.node c s) (.node c t) (Equiv.sumCongr (Equiv.refl _) τ) z) =
        Z.rel (.node b s) (.node b t) (Equiv.sumCongr (Equiv.refl _) τ)
          (Z.rel (.node c s) (.node b s) (Equiv.sumCongr π.symm (Equiv.refl _)) z) :=
      Z.sq (by rintro (_ | _) <;> rfl) _
    rw [e, M.move]; exact Z.sq (by rintro (_ | _) <;> rfl) _
  part s t r hr z := by
    simp only [LinearEquiv.trans_apply]
    have e : ∀ {b c : Tree} (π : b.L ≃ c.L) w, Z.asc c s t (Z.rel (.node b (.node s t)) (.node c (.node s t))
        (Equiv.sumCongr π (Equiv.refl _)) w) = Z.rel (.node (.node b s) t) (.node (.node c s) t)
          (Equiv.sumCongr (Equiv.sumCongr π (Equiv.refl _)) (Equiv.refl _)) (Z.asc b s t w) := fun _ _ =>
      Z.sq (by rintro (_ | (_ | _)) <;> rfl) _
    rw [e, Z.cond_rel _ hr, M.part s t r hr, e, Z.cond_rel _ hr]

/-- the law on `b` as a law on the larger group `b c` -/
def wide (M : Law Z b) (c : Tree) : Law Z (.node b c) where
  L0 := M.L c
  mem0 := M.mem c
  L s := (Z.csa b c s).trans ((M.L (.node c s)).trans (Z.asc b c s))
  mem s x := by simp only [LinearEquiv.trans_apply]; rw [Z.rel_mem, M.mem, Z.rel_mem]
  nat s r hr z := by
    simp only [LinearEquiv.trans_apply]; rw [M.part c s r hr, Z.asc_csa]
  move s t τ z := by
    simp only [LinearEquiv.trans_apply]
    have e : Z.csa b c t (Z.rel (.node (.node b c) s) (.node (.node b c) t) (Equiv.sumCongr (Equiv.refl _) τ) z) =
        Z.rel (.node b (.node c s)) (.node b (.node c t)) (Equiv.sumCongr (Equiv.refl _)
          (Equiv.sumCongr (Equiv.refl _) τ)) (Z.csa b c s z) := Z.sq (by rintro ((_ | _) | _) <;> rfl) _
    rw [e, M.move]; exact Z.sq (by rintro (_ | (_ | _)) <;> rfl) _
  part s t r hr z := by
    simp only [LinearEquiv.trans_apply]
    have h1 := M.part (.node c s) t r hr (Z.rel (.node b (.node c (.node s t))) (.node b (.node (.node c s) t))
      (Equiv.sumCongr (Equiv.refl _) (Equiv.sumAssoc _ _ _).symm) (Z.csa b c (.node s t) z))
    rw [M.move (.node c (.node s t)) (.node (.node c s) t) (Equiv.sumAssoc _ _ _).symm] at h1
    have h2 := congrArg (Z.asc b c s) h1
    rw [← Z.cond_rel _ hr] at h2
    refine Eq.trans ?_ (h2.trans ?_)
    · simp only [Z.rr]; congr 1; exact Z.re (by rintro (_ | (_ | (_ | _))) <;> rfl) _
    · rw [← Z.cond_rel _ hr]; simp only [Z.rr]
      congr 3; exact Z.re (by rintro ((_ | _) | (_ | _)) <;> rfl) _

/-- a fresh cell that isn't touched stays separate -/
theorem on_prod (X : W.Exact) (hU : W.Unlinked) (M : Law Z b) (x : W.E (b.sys W)) (y : W.V) :
    M.L .leaf (W.prod x y) = W.prod (M.L0 x) y := by
  have hs : ∀ y, W.Sharp y → (M.L .leaf).toLinearMap ∘ₗ (W.prod (s := b.sys W) (t := W.cell)).flip y =
      (W.prod (s := b.sys W) (t := W.cell)).flip y ∘ₗ M.L0.toLinearMap := fun y hy => ext_states fun x hx => by
    change M.L .leaf (W.prod x y) = W.prod (M.L0 x) y
    have hm := (M.mem .leaf _).2 (W.prod_mem hx hy.1)
    have n := fun r : W.Read W.cell => M.nat .leaf r (.cell r) (W.prod x y)
    have h1 : W.condL (W.one _) (M.L .leaf (W.prod x y)) = y := by
      refine X.yes_only hy _ (W.condL_one_mem hm) ?_
      rw [W.val_joint']
      refine (congrArg _ (n _)).trans ?_
      rw [W.condR_prod, X.yes hy, one_smul, W.val_one, W.Ω_unit ((M.mem0 _).2 hx)]
    obtain ⟨σ, hσ, h2⟩ := hU.right hm hy h1
    have h3 := n (W.one _)
    rw [W.condR_prod, W.val_one, W.Ω_unit hy.1, one_smul] at h3
    rw [← h3, h2, W.condR_prod, W.val_one, W.Ω_unit hy.1, one_smul]
  exact LinearMap.congr_fun (Dim.ext_sharp X (f := (M.L .leaf).toLinearMap ∘ₗ W.prod x) (h := W.prod (M.L0 x))
    fun y hy => LinearMap.congr_fun (hs y hy) x) y

/-! ### Dropping a helper that returns -/

/-- the helper, started in `ζ`, always ends in `ζ1` -/
def Back (M : Law Z (.node b c)) (ζ ζ1 : W.E (c.sys W)) : Prop :=
  ∀ x ∈ W.Ω (b.sys W), W.condL (W.one _) (M.L0 (W.prod x ζ)) = ζ1

/-- One law `Φ` of a group `p` and a helper `c`: if the helper always goes from `ζ` to `ζ1`, and back when `Φ`
is undone, then `Φ` is a one-to-one law `D` of `p` alone. -/
theorem split_law {p : Tree} {ζ ζ1 : W.E (c.sys W)} (h0 : Rigid c ζ) (h1 : Rigid c ζ1)
    (Φ : W.E ((Tree.node p c).sys W) ≃ₗ[ℝ] W.E ((Tree.node p c).sys W)) (hΦ : ∀ x, Φ x ∈ W.Ω _ ↔ x ∈ W.Ω _)
    (h : ∀ x ∈ W.Ω (p.sys W), W.condL (W.one _) (Φ (W.prod x ζ)) = ζ1)
    (h' : ∀ x ∈ W.Ω (p.sys W), W.condL (W.one _) (Φ.symm (W.prod x ζ1)) = ζ) :
    ∃ D : W.E (p.sys W) ≃ₗ[ℝ] W.E (p.sys W), (∀ x, D x ∈ W.Ω _ ↔ x ∈ W.Ω _) ∧
      ∀ z, Φ (W.prod z ζ) = W.prod (D z) ζ1 := by
  have key : ∀ {ζ ζ1 : W.E (c.sys W)}, Rigid c ζ → Rigid c ζ1 →
      ∀ Φ : W.E ((Tree.node p c).sys W) ≃ₗ[ℝ] W.E ((Tree.node p c).sys W), (∀ x, x ∈ W.Ω _ → Φ x ∈ W.Ω _) →
      (∀ x ∈ W.Ω (p.sys W), W.condL (W.one _) (Φ (W.prod x ζ)) = ζ1) →
      ∃ D : W.E (p.sys W) →ₗ[ℝ] W.E (p.sys W), (∀ x ∈ W.Ω _, D x ∈ W.Ω _) ∧
        ∀ z, Φ (W.prod z ζ) = W.prod (D z) ζ1 := by
    intro ζ ζ1 h0 h1 Φ hΦ h
    let D := W.condR (W.one _) ∘ₗ Φ.toLinearMap ∘ₗ (W.prod (s := p.sys W) (t := c.sys W)).flip ζ
    refine ⟨D, fun x hx => W.condR_one_mem (hΦ _ (W.prod_mem hx h0.mem)), fun z => ?_⟩
    refine LinearMap.congr_fun (ext_states (f := Φ.toLinearMap ∘ₗ (W.prod (s := p.sys W) (t := c.sys W)).flip ζ)
      (g := (W.prod (s := p.sys W) (t := c.sys W)).flip ζ1 ∘ₗ D) fun x hx => ?_) z
    obtain ⟨σ, hσ, e⟩ := h1.split p _ (hΦ _ (W.prod_mem hx h0.mem)) (h x hx)
    change Φ (W.prod x ζ) = W.prod (W.condR (W.one _) (Φ (W.prod x ζ))) ζ1
    rw [e]; exact congrArg (fun q => W.prod q ζ1) (margL_prod σ h1.mem).symm
  obtain ⟨D, d1, d2⟩ := key h0 h1 Φ (fun x => (hΦ x).2) h
  obtain ⟨D', d1', d2'⟩ := key h1 h0 Φ.symm (fun x hx => by rw [← hΦ]; simpa using hx) h'
  have i : ∀ z, D' (D z) = z := fun z => (margL_prod _ h0.mem).symm.trans ((congrArg _
    ((d2' _).symm.trans ((LinearEquiv.symm_apply_eq Φ).2 (d2 z).symm))).trans (margL_prod z h0.mem))
  have i' : ∀ z, D (D' z) = z := fun z => (margL_prod _ h1.mem).symm.trans ((congrArg _
    ((d2 _).symm.trans ((LinearEquiv.symm_apply_eq Φ).1 (d2' z)).symm)).trans (margL_prod z h1.mem))
  exact ⟨.ofLinearMap D D' (LinearMap.ext i') (LinearMap.ext i), fun x => ⟨fun hx => i x ▸ d1' _ hx, d1 x⟩, d2⟩

/-- **A helper that always returns can be dropped.** -/
theorem drop {M : Law Z (.node b c)} {ζ ζ1 : W.E (c.sys W)} (h0 : Rigid c ζ) (h1 : Rigid c ζ1)
    (h : M.Back ζ ζ1) (h' : M.inv.Back ζ1 ζ) : ∃ D : Law Z b, (∀ z, M.L0 (W.prod z ζ) = W.prod (D.L0 z) ζ1) ∧
      ∀ s z, Z.mid b c s (M.L s (Z.mid b s c (W.prod z ζ))) = W.prod (D.L s z) ζ1 := by
  have back : ∀ {M : Law Z (.node b c)} {ζ ζ1 : W.E (c.sys W)}, M.Back ζ ζ1 → ∀ s, ∀ x ∈ W.Ω _,
      W.condL (W.one _) (Z.mid b c s (M.L s (Z.mid b s c (W.prod x ζ)))) = ζ1 := fun {M ζ ζ1} h s x hx => by
    refine (Z.marg_mid _).trans ?_
    rw [Z.mid_mid, M.nat s _ (.one _), Z.cond_mid_prod]
    exact h _ (W.condR_one_mem hx)
  obtain ⟨D0, m0, e0⟩ := split_law h0 h1 M.L0 M.mem0 h h'
  choose D m e using fun s => split_law (p := .node b s) h0 h1 ((Z.mid b s c).trans ((M.L s).trans (Z.mid b c s)))
    (fun x => by simp only [LinearEquiv.trans_apply]; rw [Z.rel_mem, M.mem, Z.rel_mem]) (back h s) fun x hx => by
      refine (congrArg _ ((LinearEquiv.symm_apply_eq _).2 ?_)).trans (back h' s x hx)
      change _ = Z.mid b c s (M.L s (Z.mid b s c (Z.mid b c s ((M.L s).symm _))))
      rw [Z.mid_mid, LinearEquiv.apply_symm_apply, Z.mid_mid]
  have c0 : ∀ z, D0 z = W.condR (W.one _) (M.L0 (W.prod z ζ)) := fun z =>
    (margL_prod _ h1.mem).symm.trans (congrArg _ (e0 z).symm)
  have cs : ∀ s z, D s z = W.condR (W.one _) (Z.mid b c s (M.L s (Z.mid b s c (W.prod z ζ)))) := fun s z =>
    (margL_prod _ h1.mem).symm.trans (congrArg _ (e s z).symm)
  refine ⟨⟨D0, m0, D, m, fun s r hr z => ?_, fun s t τ z => ?_, fun s t r hr z => ?_⟩, e0, e⟩
  · rw [cs, c0, Z.cond_mid, M.nat s r hr, Z.cond_mid_prod]
  · rw [cs, cs, ← Z.cond_rel _ (.one _)]
    have e := Z.rel_prod (.node b s) c (.node b t) c (Equiv.sumCongr (Equiv.refl _) τ) (Equiv.refl _) z ζ
    rw [Z.rel_refl] at e
    have e2 : Z.mid b t c (W.prod (Z.rel (.node b s) (.node b t) (Equiv.sumCongr (Equiv.refl _) τ) z) ζ) =
        Z.rel (.node (.node b c) s) (.node (.node b c) t) (Equiv.sumCongr (Equiv.refl _) τ)
          (Z.mid b s c (W.prod z ζ)) := by
      rw [← e]; exact Z.sq (by rintro ((_ | _) | _) <;> rfl) _
    rw [e2, M.move]
    exact congrArg _ (Z.sq (by rintro ((_ | _) | _) <;> rfl) _)
  · rw [cs, cs]
    have e := Z.rel_prod (.node b (.node s t)) c (.node (.node b s) t) c (Equiv.sumAssoc _ _ _).symm (Equiv.refl _) z ζ
    rw [Z.rel_refl] at e
    have e1 : Z.mid b s c (W.prod (W.condR r (Z.asc b s t z)) ζ) =
        W.condR r (Z.asc (.node b c) s t (Z.mid b (.node s t) c (W.prod z ζ))) := by
      rw [← Z.cond_mid_prod, ← Z.cond_rel _ hr, ← e, Z.rr]
      exact congrArg _ (Z.sq (by rintro ((_ | (_ | _)) | _) <;> rfl) _)
    rw [e1, ← M.part s t r hr]
    generalize M.L (.node s t) (Z.mid b (.node s t) c (W.prod z ζ)) = v
    rw [← Z.cond_rel _ hr, ← Z.cond_rel _ (.one _), ← Z.cond_mid]
    refine congrArg _ (congrArg _ ?_)
    rw [Z.rr]; exact Z.sq (by rintro ((_ | _) | (_ | _)) <;> rfl) _

/-! ### Contacts -/

/-- a coherent contact as a law of a pair -/
def ofContact (C : W.Contact) (hC : Coherent Z C) : Law Z .two where
  L0 := C.g
  mem0 := C.g_mem
  L s := C.ext (s.sys W)
  mem _ := C.ext_mem _
  nat _ := C.natural _
  move := hC.move
  part := hC.part

/-- a law of a pair as a coherent contact -/
theorem toContact (M : Law Z .two) :
    ∃ C : W.Contact, Coherent Z C ∧ C.g = M.L0 ∧ ∀ s : Tree, C.ext (s.sys W) = M.L s := by
  obtain ⟨f, hf⟩ : ∃ f : ∀ R, W.E (W.comp (W.comp W.cell W.cell) R) ≃ₗ[ℝ] W.E (W.comp (W.comp W.cell W.cell) R),
      ∀ t : Tree, f (t.sys W) = M.L t := by
    refine ⟨fun R => (Z.groups.2 R).choose_spec ▸ M.L (Z.groups.2 R).choose, fun t => ?_⟩
    have : ∀ t' (h : t'.sys W = t.sys W),
        (h ▸ M.L t' : W.E (W.comp (W.comp W.cell W.cell) (t.sys W)) ≃ₗ[ℝ]
          W.E (W.comp (W.comp W.cell W.cell) (t.sys W))) =
          M.L t := by
      intro t' h; obtain rfl := Z.groups.1 h; rfl
    exact this _ _
  refine ⟨{ g := M.L0, g_mem := M.mem0, ext := f, ext_mem := ?_, natural := ?_ }, ⟨?_, ?_⟩, rfl, hf⟩
  · intro R; obtain ⟨t, rfl⟩ := Z.groups.2 R; rw [hf]; exact M.mem t
  · intro R; obtain ⟨t, rfl⟩ := Z.groups.2 R; rw [hf]; exact M.nat t
  · intro _ _ τ z; simp only [hf]; exact M.move _ _ τ z
  · intro _ _ r hr z
    have := M.part _ _ r hr z
    rw [← hf, ← hf] at this; exact this

end Law
end World
end OIBridge.Cells

/-! # Contacts made with a helper cell that returns

Contacts at the places (1,2), (1,3), (2,3) of three cells (`c12`, `c13`, `c23`); the third cell is a helper.
`Law.returns`: if the helper returns whenever cell 1 has a definite answer, it returns for every state
of cells 1 and 2, linked or not, provided one start of the recorder is blank and one records.
`Law.pack`: then the three-cell law is an ordinary contact with a record and a blank start.
`corrected`: a record can be made to do nothing at all when the cell is in `a`.
`word`: the word of five contacts, with powers and limits. -/
namespace OIBridge.Cells
namespace World
open Filter Topology
variable {W : World}
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys

/-- the opposite of a vector, as a linear map -/
noncomputable def Exact.rev (X : W.Exact) : W.V →ₗ[ℝ] W.V := Strong.rev X

/-- the contact keeps the statistics of the question of `a` -/
def Contact.Keeps (C : W.Contact) (X : W.Exact) (a : W.V) : Prop := ∀ x ∈ W.Ω (W.comp W.cell W.cell),
    W.val (X.e a) (W.condR (W.one _) (C.g x)) = W.val (X.e a) (W.condR (W.one _) x)

/-- a separate cell 1 in `x` beside cell 2 and `s` -/
noncomputable def Labels.beside (Z : W.Labels) (s : Tree) (x : W.V) :
    W.E ((Tree.node .leaf s).sys W) →ₗ[ℝ] W.E ((Tree.node .two s).sys W) :=
  (Z.rel (.node .leaf (.node .leaf s)) (.node .two s) (Equiv.sumAssoc _ _ _).symm).toLinearMap ∘ₗ
    W.prod (s := W.cell) (t := W.comp W.cell (s.sys W)) x

/-- three cells: 1, 2 and the helper -/
abbrev Tree.tri : Tree := .node .two .leaf

/-- A contact that does nothing if the cell is in `a`, and `J` to the recorder if it is in the opposite
state, where `J` keeps `b` and reverses `r`, is a record with blank start `b`. -/
theorem Contact.mkRecord {X : W.Exact} {a b r : W.V} (ha : W.Sharp a) (hb : W.Sharp b) (hr : W.Sharp r)
    (G : W.Contact) (hk : G.Keeps X a) (J : W.V →ₗ[ℝ] W.V) (h1 : ∀ y, G.g (W.prod a y) = W.prod a y)
    (h2 : ∀ y, G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (J y)) (hJb : J b = b) (hJr : J r = X.opp r) :
    ∃ H : Record X a, H.toContact = G ∧ H.w = b :=
  ⟨{ toContact := G
     keeps := hk
     r := r
     r_sharp := hr
     f := X.e r
     rec_yes := by rw [h1]; exact (congrArg _ (margR_prod ha.1 r)).trans (X.yes hr)
     rec_no := by
       rw [h2, hJr]; exact (congrArg _ (margR_prod (X.opp_sharp ha).1 _)).trans (X.no hr)
     w := b
     w_sharp := hb
     none := by
       rw [h1, h2, hJb]
       exact (margR_prod ha.1 b).trans (margR_prod (X.opp_sharp ha).1 b).symm }, rfl, rfl⟩

/-- a direction that is reversed gives a sharp state that is reversed -/
theorem reversed_sharp (X : W.Exact) {a : W.V} (ha : W.Sharp a) (J : W.V →ₗ[ℝ] W.V) (hc : J X.c = X.c)
    {n : W.V} (hn : W.u _ n = 0) (h0 : n ≠ 0) (hJ : J n = -n) : ∃ r, W.Sharp r ∧ J r = X.opp r := by
  obtain ⟨t, -, ht⟩ := Blank.ray X ha h0 hn
  exact ⟨_, ht, by rw [map_add, map_smul, hc, hJ]; simp only [Exact.opp]; module⟩

namespace Law
variable {Z : W.Labels}

/-! ### The three places -/
def c12 (M : Law Z .two) : Law Z .tri := M.wide .leaf
def c13 (M : Law Z .two) : Law Z .tri := (M.wide .leaf).conj (Labels.midσ .leaf .leaf .leaf)
def cyc : (Tree.node .two .leaf).L ≃ Tree.tri.L := (Equiv.sumComm _ _).trans (Equiv.sumAssoc _ _ _).symm
def c23 (M : Law Z .two) : Law Z .tri := (M.wide .leaf).conj cyc

section places
variable (X : W.Exact) (hU : W.Unlinked) (M : Law Z .two)

/-- cell 1 beside cells 2 and 3 -/
theorem beside_prod (x y h : W.V) : Z.beside .leaf x (W.prod y h) = W.prod (W.prod x y) h :=
  Z.asc_prod (s := .leaf) (t := .leaf) (p := .leaf) x y h

include X hU

theorem c13_of {x y h x' h' : W.V} (e : M.L0 (W.prod x h) = W.prod x' h') :
    (c13 M).L0 (W.prod (W.prod x y) h) = W.prod (W.prod x' y) h' := by
  change Z.rel .tri .tri _ (M.L .leaf (Z.rel .tri .tri _ _)) = _
  have e1 : Z.rel .tri .tri (Labels.midσ .leaf .leaf .leaf).symm (W.prod (W.prod x y) h) = W.prod (W.prod x h) y := by
    rw [← Z.mid_prod (s := .leaf) (t := .leaf) (p := .leaf) x y h]
    exact Z.re (by rintro ((_ | _) | _) <;> rfl) _
  rw [e1, M.on_prod X hU, e]; exact Z.mid_prod (s := .leaf) (t := .leaf) (p := .leaf) x' h' y

theorem c23_beside (x : W.V) (k : W.P) : (c23 M).L0 (Z.beside .leaf x k) = Z.beside .leaf x (M.L0 k) := by
  change Z.rel .tri .tri _ (M.L .leaf (Z.rel .tri .tri _ (Z.asc .leaf .leaf .leaf (W.prod x k)))) =
    Z.asc .leaf .leaf .leaf (W.prod x (M.L0 k))
  have e : Z.rel .tri .tri cyc.symm (Z.asc .leaf .leaf .leaf (W.prod x k)) = W.prod k x := by
    rw [← Z.com_prod (s := .leaf) (t := .two) x k, Z.rr]
    exact Z.re (by rintro (_ | (_ | _)) <;> rfl) _
  rw [e, M.on_prod X hU, ← Z.com_prod (s := .leaf) (t := .two) x, Z.rr]
  exact Z.re (by rintro (_ | (_ | _)) <;> rfl) _

theorem c23_of (x : W.V) {y h y' h' : W.V} (e : M.L0 (W.prod y h) = W.prod y' h') :
    (c23 M).L0 (W.prod (W.prod x y) h) = W.prod (W.prod x y') h' := by
  rw [← beside_prod (Z := Z), c23_beside X hU, e, beside_prod]
end places

/-! ### The question of cell 1 is kept -/

/-- the law keeps the statistics of the question of `a` on cell 1 -/
def Keep1 (X : W.Exact) (a : W.V) (M : Law Z .tri) : Prop := ∀ z ∈ W.Ω (Tree.tri.sys W),
  W.val (X.e a) (W.condR (W.one _) (W.condR (W.one _) (M.L0 z))) =
    W.val (X.e a) (W.condR (W.one _) (W.condR (W.one _) z))

section keep
variable {X : W.Exact} {a : W.V}

theorem Keep1.comp {M N : Law Z .tri} (hN : Keep1 X a N) (hM : Keep1 X a M) : Keep1 X a (N.comp M) :=
  fun z hz => (hN _ ((M.mem0 _).2 hz)).trans (hM z hz)
theorem Keep1.inv {M : Law Z .tri} (hM : Keep1 X a M) : Keep1 X a M.inv := fun z hz => by
  have := hM _ ((M.inv.mem0 _).2 hz)
  rw [show M.L0 (M.inv.L0 z) = z from M.L0.apply_symm_apply z] at this; exact this.symm

section
variable (M : Law Z .two) (h : ∀ x ∈ W.Ω (W.comp W.cell W.cell),
  W.val (X.e a) (W.condR (W.one _) (M.L0 x)) = W.val (X.e a) (W.condR (W.one _) x))
include h
theorem keep_c12 : Keep1 X a (c12 M) := by
  intro z hz; change W.val (X.e a) (W.condR _ (W.condR _ (M.L .leaf z))) = _
  rw [M.nat .leaf _ (.one _)]; exact h _ (W.condR_one_mem hz)

theorem keep_c13 : Keep1 X a (c13 M) := by
  intro z hz
  change W.val (X.e a) (W.condR _ (W.condR _ (Z.mid .leaf .leaf .leaf (M.L .leaf (Z.rel .tri .tri _ z))))) = _
  have e : Z.rel .tri .tri (Labels.midσ .leaf .leaf .leaf).symm z = Z.mid .leaf .leaf .leaf z :=
    Z.re (by rintro ((_ | _) | _) <;> rfl) _
  rw [e]
  refine (congrArg _ (Z.cond_mid (s := .leaf) (t := .leaf) (p := .leaf) (W.one _) (W.one _) _)).trans ?_
  refine (congrArg _ (congrArg _ (M.nat .leaf _ (.one _) _))).trans ?_
  refine (h _ (W.condR_one_mem ((Z.rel_mem .tri (.node .two .leaf) _ z).2 hz))).trans (congrArg _ ?_)
  exact Z.cond_mid (s := .leaf) (t := .leaf) (p := .leaf) (W.one _) (W.one _) z

end

theorem u_law {b : Tree} (M : Law Z b) (z) : W.u _ (M.L0 z) = W.u _ z :=
  LinearMap.congr_fun (ext_states (f := W.u _ ∘ₗ M.L0.toLinearMap) fun x hx => by
    change W.u _ (M.L0 x) = _; rw [W.Ω_unit ((M.mem0 x).2 hx), W.Ω_unit hx]) z

theorem keep_c23 (M : Law Z .two) : Keep1 X a (c23 M) := by
  intro z _
  have e : ∀ w : W.E (Tree.tri.sys W), W.condR (W.one W.cell) (W.condR (W.one W.cell) (Z.rel .tri .tri cyc w)) =
      W.condL (W.one _) w := fun w => by
    rw [← Z.cond_comm .two .leaf]
    refine Eq.trans ?_ (Z.one_eq (s := .leaf) (t := .leaf) (p := .leaf) (Z.com .two .leaf w)).symm
    rw [Z.rr]; rfl
  have e2 : z = Z.rel .tri .tri cyc (Z.rel .tri .tri cyc.symm z) := by
    rw [Z.rr]; exact (Z.rid (by rintro ((_ | _) | _) <;> rfl) _).symm
  change W.val (X.e a) (W.condR _ (W.condR _ (Z.rel .tri .tri cyc (M.L .leaf (Z.rel .tri .tri cyc.symm z))))) = _
  conv_rhs => rw [e2]
  rw [e, e, W.val_joint', W.val_joint', W.val_one]
  exact (congrArg _ (M.nat .leaf (X.e a) (.cell _) _)).trans (M.u_law _)
end keep

/-! ### The helper returns -/
section returns
variable {X : W.Exact} (hU : W.Unlinked)

/-- a law of a cell that gives the sharp state `y` for two opposite starts gives it for every start -/
theorem const_state (X : W.Exact) {a y : W.V} (T : W.V →ₗ[ℝ] W.V) (hT : ∀ x ∈ W.K, T x ∈ W.K) (hy : W.Sharp y)
    (h1 : T a = y) (h2 : T (X.opp a) = y) : ∀ x ∈ W.K, T x = y := fun x hx => by
  have ec : X.c = (1/2 : ℝ) • a + (1/2 : ℝ) • X.opp a := by simp only [Exact.opp]; module
  have hc : T X.c = y := by rw [ec, map_add, map_smul, map_smul, h1, h2]; module
  exact X.yes_only hy _ (hT x hx) (Exact.eq_one_of_c (X := X) (φ := W.val (X.e y) ∘ₗ T)
    (fun q hq => val_le_one _ (hT q hq)) ((congrArg _ hc).trans (X.yes hy)) hx)

include hU in
/-- a family of pair states that is the same product of sharp states for two opposite `x` is constant -/
theorem const_pair {a y z : W.V} (T : W.V →ₗ[ℝ] W.P) (hT : ∀ x ∈ W.K, T x ∈ W.Ω _)
    (hy : W.Sharp y) (hz : W.Sharp z) (h1 : T a = W.prod y z) (h2 : T (X.opp a) = W.prod y z) :
    ∀ x ∈ W.K, T x = W.prod y z := fun x hx => by
  have r1 := const_state X (W.condL (W.one _) ∘ₗ T) (fun x hx => W.condL_one_mem (hT x hx)) hz
    ((congrArg _ h1).trans (margR_prod hy.1 z)) ((congrArg _ h2).trans (margR_prod hy.1 z)) x hx
  have r2 := const_state X (W.condR (W.one _) ∘ₗ T) (fun x hx => W.condR_one_mem (hT x hx)) hy
    ((congrArg _ h1).trans (margL_prod y hz.1)) ((congrArg _ h2).trans (margL_prod y hz.1)) x hx
  obtain ⟨σ, hσ, e⟩ := hU.right (hT x hx) hz r1
  rw [LinearMap.comp_apply, e, margL_prod σ hz.1] at r2
  rw [e, r2]

variable {a : W.V} (ha : W.Sharp a)
include hU

/-- After a perfect record, each answer leaves cell 1 in its sharp state, linked to nothing. -/
theorem branch (N : Law Z (.node .leaf .two)) {ζ : W.P} (hζ : ζ ∈ W.Ω _) (f : W.Read (Tree.two.sys W))
    {s : W.V} (hs : W.Sharp s) (q : W.Read W.cell) (only : ∀ x ∈ W.K, W.val q x = 0 → x = s)
    (z1 : W.val q (W.condR f (N.L0 (W.prod a ζ))) = 0)
    (z2 : W.val q (W.condR f (N.L0 (W.prod (X.opp a) ζ))) = 0) {x0 : W.P} (hx : x0 ∈ W.Ω _) :
    ∃ ρ : W.V, W.condR f (Z.mid .leaf .two .leaf (N.L .leaf (Z.mid .leaf .leaf .two (W.prod x0 ζ)))) =
      W.prod s ρ := by
  let T : W.V →ₗ[ℝ] W.V := W.condR f ∘ₗ N.L0.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := Tree.two.sys W)).flip ζ
  have hT : ∀ x, T x = W.condR f (N.L0 (W.prod x ζ)) := fun _ => rfl
  have pos : ∀ x ∈ W.K, 0 ≤ (W.val q ∘ₗ T) x := fun x hx => by
    obtain ⟨p, hp, k, hk, e⟩ := W.condR_mem f ((N.mem0 _).2 (W.prod_mem hx hζ))
    change 0 ≤ W.val q (T x)
    rw [hT, e, map_smul]; exact mul_nonneg hp (W.val_nonneg _ hk)
  have ec : X.c = (1/2 : ℝ) • a + (1/2 : ℝ) • X.opp a := by simp only [Exact.opp]; module
  have hc : (W.val q ∘ₗ T) X.c = 0 := by
    have e1 : (W.val q ∘ₗ T) a = 0 := z1
    have e2 : (W.val q ∘ₗ T) (X.opp a) = 0 := z2
    rw [ec, map_add, map_smul, map_smul, e1, e2]; simp
  have hm : Z.mid .leaf .two .leaf (N.L .leaf (Z.mid .leaf .leaf .two (W.prod x0 ζ))) ∈ W.Ω _ :=
    (Z.rel_mem _ _ _ _).2 ((N.mem _ _).2 ((Z.rel_mem _ _ _ _).2 (W.prod_mem hx hζ)))
  obtain ⟨p, hp, ω, hω, e⟩ := W.condR_mem f hm
  have h1 := Z.cond_mid (s := .leaf) (t := .two) (p := .leaf) f (W.one _)
    (N.L .leaf (Z.mid .leaf .leaf .two (W.prod x0 ζ)))
  rw [N.nat .leaf _ (.one _), Z.cond_mid_prod] at h1
  have h2 := Exact.eq_zero_of_c (X := X) pos hc (W.condR_one_mem hx)
  have h3 : W.val q (T (W.condR (W.one _) x0)) = 0 := h2
  rw [hT] at h3
  have h4 := (congrArg (W.val q) (congrArg (W.condR (W.one _)) e)).symm.trans ((congrArg _ h1).trans h3)
  rw [map_smul, map_smul, smul_eq_mul] at h4
  rcases mul_eq_zero.1 h4 with h | h
  · exact ⟨0, by rw [e, h]; simp⟩
  · obtain ⟨ρ, -, h5⟩ := hU.left hω hs (only _ (W.condR_one_mem hω) h)
    exact ⟨p • ρ, by rw [e, h5, map_smul]⟩

include ha
variable (M : Law Z .tri) {z b r : W.V} (hz : W.Sharp z) (hb : W.Sharp b) (hr : W.Sharp r)
  (J : W.V ≃ₗ[ℝ] W.V) (hJ : ∀ x, J x ∈ W.K ↔ x ∈ W.K) (hJb : J b = b) (hJr : J r = X.opp r)
  (e1 : ∀ y, M.L0 (W.prod (W.prod a y) z) = W.prod (W.prod a y) z)
  (e2 : ∀ y, M.L0 (W.prod (W.prod (X.opp a) y) z) = W.prod (W.prod (X.opp a) (J y)) z)

include hz hb hr hJ hJb hJr e1 e2
/-- **The helper returns for every state of cells 1 and 2, linked or not**, because every such state is
part of a mixture in which cell 1 has a definite answer. -/
theorem returns : M.Back z z := by
  let N : Law Z (.node .leaf .two) := M.conj (Equiv.sumAssoc _ _ _)
  have N0 : ∀ x y h, N.L0 (W.prod x (W.prod y h)) = Z.csa .leaf .leaf .leaf (M.L0 (W.prod (W.prod x y) h)) :=
    fun x y h => congrArg (fun q => Z.csa .leaf .leaf .leaf (M.L0 q))
      (Z.asc_prod (s := .leaf) (t := .leaf) (p := .leaf) x y h)
  have n1 : ∀ y, N.L0 (W.prod a (W.prod y z)) = W.prod a (W.prod y z) := fun y => by
    rw [N0, e1]; exact Z.csa_prod (s := .leaf) (t := .leaf) (p := .leaf) _ _ _
  have n2 : ∀ y, N.L0 (W.prod (X.opp a) (W.prod y z)) = W.prod (X.opp a) (W.prod (J y) z) := fun y => by
    rw [N0, e2]; exact Z.csa_prod (s := .leaf) (t := .leaf) (p := .leaf) _ _ _
  have ha' := X.opp_sharp ha
  -- a recorder with a blank start acts on cell 1 alone
  have back : ∀ (N : Law Z (.node .leaf .two)) {y : W.V}, W.Sharp y →
      N.L0 (W.prod a (W.prod y z)) = W.prod a (W.prod y z) →
      N.L0 (W.prod (X.opp a) (W.prod y z)) = W.prod (X.opp a) (W.prod y z) →
      N.Back (W.prod y z) (W.prod y z) := fun N y hy k1 k2 =>
    const_pair (X := X) hU (a := a)
      (W.condL (W.one _) ∘ₗ N.L0.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := Tree.two.sys W)).flip (W.prod y z))
      (fun x hx => W.condL_one_mem ((N.mem0 _).2 (W.prod_mem hx (W.prod_mem hy.1 hz.1)))) hy hz
      ((congrArg (W.condL (W.one _)) k1).trans (margR_prod (s := W.cell) (t := Tree.two.sys W) ha.1 _))
      ((congrArg (W.condL (W.one _)) k2).trans (margR_prod (s := W.cell) (t := Tree.two.sys W) ha'.1 _))
  have sym : ∀ {x y : W.E ((Tree.node .leaf .two).sys W)}, N.L0 x = y → N.inv.L0 y = x := fun h => by
    rw [← h]; exact N.L0.symm_apply_apply _
  have hb' := X.opp_sharp hb
  have kb : N.L0 (W.prod (X.opp a) (W.prod b z)) = W.prod (X.opp a) (W.prod b z) := by rw [n2, hJb]
  obtain ⟨P1, -, p2⟩ := drop (Rigid.pair Z X hU hb hz) (Rigid.pair Z X hU hb hz) (back N hb (n1 _) kb)
    (back N.inv hb (sym (n1 _)) (sym kb))
  intro x hx
  -- `x` is what the law makes of `x1`, with the recorder started in `b`
  let x1 := (P1.L .leaf).symm x
  have hx1 : x1 ∈ W.Ω _ := (P1.inv.mem .leaf x).2 hx
  let F : W.P →ₗ[ℝ] W.P := W.condR (W.one (Tree.two.sys W)) ∘ₗ (Z.mid .leaf .two .leaf).toLinearMap ∘ₗ
    (N.L .leaf).toLinearMap ∘ₗ (Z.mid .leaf .leaf .two).toLinearMap ∘ₗ
    W.prod (s := Tree.two.sys W) (t := Tree.two.sys W) x1
  have d1 : F (W.prod b z) = x := (congrArg (W.condR (W.one _)) (p2 .leaf x1)).trans
    ((margL_prod (s := Tree.two.sys W) (t := Tree.two.sys W) _ (W.prod_mem hb.1 hz.1)).trans
      ((P1.L .leaf).apply_symm_apply x))
  have hF : F (W.prod (X.opp b) z) ∈ W.Ω _ := W.condR_one_mem (s := Tree.two.sys W) (t := Tree.two.sys W)
    ((Z.rel_mem (.node (.node .leaf .two) .leaf) (.node .two .two) _ _).2 ((N.mem .leaf _).2
      ((Z.rel_mem (.node .two .two) (.node (.node .leaf .two) .leaf) _ _).2 (W.prod_mem hx1 (W.prod_mem hb'.1 hz.1)))))
  -- started in a recording state, the recorder leaves cell 1 with a definite answer
  have split : ∀ {r}, W.Sharp r → J r = X.opp r → ∃ ρ ρ' : W.V,
      F (W.prod r z) = W.prod a ρ + W.prod (X.opp a) ρ' := by
    intro r hr hJr
    have hζ : W.prod r z ∈ W.Ω (Tree.two.sys W) := W.prod_mem hr.1 hz.1
    have v : ∀ (k : W.Read W.cell) (s y : W.V),
        W.condR (W.joint k (W.one W.cell)) (W.prod s (W.prod y z)) = W.val k y • s := fun k s y => by
      rw [W.condR_prod, W.val_joint, W.condR_prod, W.val_one, W.Ω_unit hz.1, one_smul]
    obtain ⟨ρ, h1⟩ := branch (X := X) hU N hζ (W.joint (X.e r) (W.one W.cell)) ha (W.compl (X.e a))
      (fun x hx h => X.yes_only ha x hx (by rw [W.val_compl, LinearMap.sub_apply, W.Ω_unit hx] at h; linarith))
      (by rw [n1, v, map_smul, W.val_compl, LinearMap.sub_apply, X.yes ha, W.Ω_unit ha.1]; simp)
      (by rw [n2, hJr, v, show W.val (X.e r) (X.opp r) = 0 from X.no hr]; simp) hx1
    obtain ⟨ρ', h2⟩ := branch (X := X) hU N hζ (W.joint (W.compl (X.e r)) (W.one W.cell)) ha' (X.e a)
      (fun x hx h => X.no_only ha x hx h)
      (by rw [n1, v, W.val_compl, LinearMap.sub_apply, X.yes hr, W.Ω_unit hr.1]; simp)
      (by rw [n2, v, map_smul, show W.val (X.e a) (X.opp a) = 0 from X.no ha]; simp) hx1
    refine ⟨ρ, ρ', ?_⟩
    rw [← h1, ← h2]
    change W.condR _ (Z.mid .leaf .two .leaf (N.L .leaf (Z.mid .leaf .leaf .two (W.prod x1 (W.prod r z))))) = _
    generalize Z.mid .leaf .two .leaf (N.L .leaf (Z.mid .leaf .leaf .two (W.prod x1 (W.prod r z)))) = v
    refine (Z.one_eq (s := .two) (t := .leaf) (p := .leaf) v).trans (Eq.trans ?_ (congrArg₂ (· + ·)
      (Z.joint_eq (s := .two) (t := .leaf) (p := .leaf) (X.e r) (W.one W.cell) v)
      (Z.joint_eq (s := .two) (t := .leaf) (p := .leaf) (W.compl (X.e r)) (W.one W.cell) v)).symm)
    rw [W.condR_compl]; abel
  let q : W.P →ₗ[ℝ] ℝ := W.val (W.compl (X.e z)) ∘ₗ W.condL (W.one _) ∘ₗ M.L0.toLinearMap ∘ₗ
    (W.prod (s := Tree.two.sys W) (t := W.cell)).flip z
  have hq : ∀ x, q x = W.val (W.compl (X.e z)) (W.condL (W.one _) (M.L0 (W.prod x z))) := fun _ => rfl
  have hqs : ∀ x ∈ W.Ω _, W.condL (W.one _) (M.L0 (W.prod x z)) ∈ W.K := fun x hx =>
    W.condL_one_mem ((M.mem0 _).2 (W.prod_mem hx hz.1))
  have q0 : ∀ x ∈ W.Ω _, 0 ≤ q x := fun x hx => W.val_nonneg _ (hqs x hx)
  have cz : W.val (W.compl (X.e z)) z = 0 := by
    rw [W.val_compl, LinearMap.sub_apply, X.yes hz, W.Ω_unit hz.1, sub_self]
  have q1 : ∀ y, q (W.prod a y) = 0 := fun y => by
    rw [hq, e1, W.condL_prod, map_smul, cz, smul_zero]
  have q2 : ∀ y, q (W.prod (X.opp a) y) = 0 := fun y => by
    rw [hq, e2, W.condL_prod, map_smul, cz, smul_zero]
  have lin : ∀ y y' : W.V, F (W.prod y z) + F (W.prod y' z) = F (W.prod (y + y') z) := fun y y' => by
    rw [map_add, LinearMap.add_apply, map_add]
  have sum := (lin b (X.opp b)).trans ((congrArg (fun k => F (W.prod k z))
    (show b + X.opp b = r + X.opp r by simp only [Exact.opp]; abel)).trans (lin r (X.opp r)).symm)
  obtain ⟨ρ1, ρ1', s1⟩ := split hr hJr
  obtain ⟨ρ2, ρ2', s2⟩ := split (X.opp_sharp hr) (by rw [Exact.sym_opp (X := X) J hJ, hJr])
  have h3 := congrArg q sum
  rw [d1, s1, s2] at h3
  simp only [map_add, q1, q2] at h3
  have h4 : q x = 0 := by linarith [q0 x hx, q0 _ hF]
  refine X.yes_only hz _ (hqs x hx) ?_
  rw [hq, W.val_compl, LinearMap.sub_apply, W.Ω_unit (hqs x hx)] at h4
  linarith

/-- **Package lemma.** Such a law of three cells is an ordinary contact with a blank start. -/
theorem pack (hk : Keep1 X a M) :
    ∃ G : Record X a, Coherent Z G.toContact ∧ G.w = b ∧ (∀ y, G.g (W.prod a y) = W.prod a y) ∧
      ∀ y, G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (J y) := by
  have hz' := Rigid.sharp hU hz
  have B1 := returns hU ha M hz hb hr J hJ hJb hJr e1 e2
  have B2 : M.inv.Back z z := by
    refine returns (X := X) hU ha M.inv hz hb hr J.symm (fun x => by rw [← hJ]; simp)
      (by rw [LinearEquiv.symm_apply_eq, hJb])
      (by rw [LinearEquiv.symm_apply_eq, Exact.sym_opp (X := X) J hJ, hJr, X.opp_opp]) (fun y => ?_) fun y => ?_
    · exact (LinearEquiv.symm_apply_eq _).2 (e1 y).symm
    · refine (LinearEquiv.symm_apply_eq _).2 ?_
      rw [e2]; simp
  obtain ⟨D, hD, -⟩ := drop hz' hz' B1 B2
  have mz : ∀ x : W.P, W.condR (W.one W.cell) (W.prod x z) = x := fun x => margL_prod (s := Tree.two.sys W) x hz.1
  have hD' : ∀ x y, M.L0 (W.prod x z) = W.prod y z → D.L0 x = y := fun x y h => by
    have := congrArg (W.condR (W.one W.cell)) ((hD x).symm.trans h)
    rwa [mz, mz] at this
  obtain ⟨C, hC, hg, -⟩ := toContact D
  have g1 : ∀ y, C.g (W.prod a y) = W.prod a y := fun y => by rw [hg]; exact hD' _ _ (e1 y)
  have g2 : ∀ y, C.g (W.prod (X.opp a) y) = W.prod (X.opp a) (J y) := fun y => by rw [hg]; exact hD' _ _ (e2 y)
  have K : C.Keeps X a := fun x hx => by
    have := hk (W.prod x z) (W.prod_mem hx hz.1)
    rw [hD, mz, mz] at this
    rw [hg]; exact this
  obtain ⟨H, h1, h2⟩ := C.mkRecord ha hb hr K J.toLinearMap g1 g2 hJb hJr
  subst h1
  exact ⟨H, hC, h2, g1, g2⟩
end returns

/-! ### What a contact does to a linked recorder when cell 1 has a definite answer -/
section act
variable (X : W.Exact) (hU : W.Unlinked)
include hU

/-- Whenever cell 1 is in a sharp state `s` that the question of `a` singles out, a contact that keeps this
question acts on the rest as a law `D` of cell 2. -/
theorem act {C : W.Contact} (hC : Coherent Z C) {a s : W.V} (hk : C.Keeps X a) (hs : W.Sharp s)
    (only : ∀ x ∈ W.K, W.val (X.e a) x = W.val (X.e a) s → x = s) :
    ∃ D : Law Z .leaf, (∀ (t : Tree) z, C.ext (t.sys W) (Z.beside t s z) = Z.beside t s (D.L t z)) ∧
      ∀ y, C.g (W.prod s y) = W.prod s (D.L0 y) := by
  let M : Law Z .two := (ofContact C hC).conj (Equiv.sumComm _ _)
  have cm : ∀ w : W.P, W.condL (W.one _) (Z.com .leaf .leaf w) = W.condR (W.one _) w := fun w => by
    rw [← Z.cond_comm .leaf .leaf]; exact congrArg _ (Z.com_com .leaf .leaf w)
  have hs' := Rigid.sharp hU hs
  have M0 : ∀ x, M.L0 (W.prod x s) = Z.com .leaf .leaf (C.g (W.prod s x)) := fun x =>
    congrArg (fun q => Z.com .leaf .leaf (C.g q)) (Z.com_prod (s := .leaf) (t := .leaf) x s)
  have M0' : ∀ x, M.inv.L0 (W.prod x s) = Z.com .leaf .leaf (C.g.symm (W.prod s x)) := fun x => by
    refine (LinearEquiv.symm_apply_eq _).2 ?_
    change _ = Z.com .leaf .leaf (C.g (Z.com .leaf .leaf (Z.com .leaf .leaf (C.g.symm (W.prod s x)))))
    rw [Z.com_com, LinearEquiv.apply_symm_apply, Z.com_prod]
  have B1 : M.Back s s := fun x hx => by
    have hx' := W.prod_mem hs.1 hx
    rw [M0, cm]
    exact only _ (W.condR_one_mem ((C.g_mem _).2 hx')) ((hk _ hx').trans (congrArg _ (margL_prod s hx)))
  have B2 : M.inv.Back s s := fun x hx => by
    have hx' : C.g.symm (W.prod s x) ∈ W.Ω _ := by rw [← C.g_mem]; simpa using W.prod_mem hs.1 hx
    have h := hk _ hx'
    rw [LinearEquiv.apply_symm_apply] at h
    rw [M0', cm]; exact only _ (W.condR_one_mem hx') (h.symm.trans (congrArg _ (margL_prod s hx)))
  obtain ⟨D, k3, k4⟩ := drop hs' hs' B1 B2
  refine ⟨D, fun t z => ?_, fun y => ?_⟩
  · have h := k4 t z
    have e1 : Z.rel (.node .two t) (.node .two t) (Equiv.sumCongr (Equiv.sumComm _ _).symm (Equiv.refl _))
        (Z.mid .leaf t .leaf (W.prod z s)) = Z.beside t s z := by
      change _ = Z.asc .leaf .leaf t (W.prod s z)
      rw [← Z.com_prod (s := .node .leaf t) (t := .leaf) z s, Z.rr, Z.rr]
      exact Z.re (by rintro ((_ | _) | _) <;> rfl) _
    have h2 := congrArg (fun q => Z.asc .leaf .leaf t (Z.com (.node .leaf t) .leaf q)) h
    change Z.asc .leaf .leaf t (Z.com (.node .leaf t) .leaf (Z.mid .leaf .leaf t
      (Z.rel (.node .two t) (.node .two t) (Equiv.sumCongr (Equiv.sumComm _ _) (Equiv.refl _))
        (C.ext (t.sys W) (Z.rel (.node .two t) (.node .two t) (Equiv.sumCongr (Equiv.sumComm _ _).symm (Equiv.refl _))
        (Z.mid .leaf t .leaf (W.prod z s))))))) = Z.asc .leaf .leaf t (Z.com (.node .leaf t) .leaf (W.prod _ s)) at h2
    rw [e1, Z.com_prod, Z.rr, Z.rr, Z.rr] at h2
    refine Eq.trans ?_ h2
    exact (Z.rid (s := .node .two t) (by rintro ((_ | _) | _) <;> rfl) _).symm
  · have h := k3 y
    rw [M0] at h
    have h2 := congrArg (Z.com .leaf .leaf) h
    rw [Z.com_com] at h2
    exact h2.trans (Z.com_prod (s := .leaf) (t := .leaf) _ s)

omit hU in
/-- a law of one cell, applied to the second cell of a pair -/
def c2 (D : Law Z .leaf) : Law Z .two := (D.wide .leaf).conj (Equiv.sumComm _ _)

include X
theorem c2_L0 (D : Law Z .leaf) (s y : W.V) : (c2 D).L0 (W.prod s y) = W.prod s (D.L0 y) := by
  change Z.com .leaf .leaf (D.L .leaf (Z.com .leaf .leaf (W.prod s y))) = _
  rw [Z.com_prod, D.on_prod X hU, Z.com_prod]

theorem c2_beside (D : Law Z .leaf) (s : W.V) (t : Tree) (z) :
    (c2 D).L t (Z.beside t s z) = Z.beside t s (D.L t z) := by
  have h := (D.wide t).on_prod X hU z s
  change Z.asc .leaf t .leaf (D.L (.node t .leaf) (Z.csa .leaf t .leaf (W.prod z s))) = W.prod (D.L t z) s at h
  have h2 := D.move (.node t .leaf) (.node .leaf t) (Equiv.sumComm _ _) (Z.csa .leaf t .leaf (W.prod z s))
  have e1 : Z.csa .leaf .leaf t (Z.rel (.node .two t) (.node .two t)
      (Equiv.sumCongr (Equiv.sumComm _ _).symm (Equiv.refl _))
      (Z.beside t s z)) = Z.rel (.node .leaf (.node t .leaf)) (.node .leaf (.node .leaf t))
        (Equiv.sumCongr (Equiv.refl _) (Equiv.sumComm _ _)) (Z.csa .leaf t .leaf (W.prod z s)) := by
    change Z.csa .leaf .leaf t (Z.rel (.node .two t) (.node .two t) _ (Z.asc .leaf .leaf t (W.prod s z))) = _
    rw [← Z.com_prod (s := .node .leaf t) (t := .leaf) z s, Z.rr, Z.rr, Z.rr, Z.rr]
    exact Z.re (by rintro ((_ | _) | _) <;> rfl) _
  change Z.rel (.node .two t) (.node .two t) (Equiv.sumCongr (Equiv.sumComm _ _) (Equiv.refl _))
    (Z.asc .leaf .leaf t (D.L (.node .leaf t) (Z.csa .leaf .leaf t (Z.rel (.node .two t) (.node .two t)
      (Equiv.sumCongr (Equiv.sumComm _ _).symm (Equiv.refl _)) (Z.beside t s z))))) =
    Z.asc .leaf .leaf t (W.prod s (D.L t z))
  rw [e1, h2, ← Z.com_prod (s := .node .leaf t) (t := .leaf) _ s, ← h, Z.rr, Z.rr, Z.rr, Z.rr]
  exact Z.re (by rintro (_ | (_ | _)) <;> rfl) _

omit hU in
theorem c2_keep (D : Law Z .leaf) (a : W.V) (z : W.P) :
    W.val (X.e a) (W.condR (W.one _) ((c2 D).L0 z)) = W.val (X.e a) (W.condR (W.one _) z) := by
  change W.val (X.e a) (W.condR _ (Z.com .leaf .leaf (D.L .leaf (Z.com .leaf .leaf z)))) = _
  rw [show W.condR (W.one _) z = W.condL (W.one _) (Z.com .leaf .leaf z) by
    rw [← Z.cond_comm .leaf .leaf]; exact congrArg _ (Z.com_com .leaf .leaf z).symm]
  refine (congrArg _ (Z.cond_comm .leaf .leaf _ _)).trans ?_
  rw [W.val_joint', W.val_joint', W.val_one]
  exact (congrArg _ (D.nat .leaf (X.e a) (.cell _) _)).trans (D.u_law _)
end act

/-! ### A law of a pair that acts on the first cell only -/

/-- a sharp state that answers the question of `y` evenly -/
theorem even_sharp (X : W.Exact) {y : W.V} (hy : W.Sharp y) : ∃ r, W.Sharp r ∧ W.val (X.e y) r = 1 / 2 := by
  obtain ⟨x, hx, hn⟩ : ∃ x ∈ W.K, x ∉ segment ℝ y (X.opp y) := by
    by_contra h; push Not at h
    exact X.not_segment _ _ (Set.Subset.antisymm h
      ((W.Ω_convex W.cell).segment_subset hy.1 (X.opp_sharp hy).1))
  set l := W.val (X.e y) x with hl
  have h0 : x - (l • y + (1 - l) • X.opp y) ≠ 0 := fun h => hn ⟨l, 1 - l, W.val_nonneg _ hx,
    by linarith [val_le_one (X.e y) hx], by ring, (sub_eq_zero.1 h).symm⟩
  obtain ⟨t, -, ht⟩ := Blank.ray X hy h0 (by
    rw [map_sub, map_add, map_smul, map_smul, W.Ω_unit hx, W.Ω_unit hy.1, W.Ω_unit (X.opp_sharp hy).1]; simp)
  refine ⟨_, ht, ?_⟩
  rw [map_add, map_smul, map_sub, map_add, map_smul, map_smul, X.yes hy, ← hl,
    show W.val (X.e y) (X.opp y) = 0 from X.no hy, Exact.val_c hy]; simp

theorem rev_rev (X : W.Exact) (y : W.V) : X.rev (X.rev y) = y := by
  change Strong.rev X (Strong.rev X y) = y
  simp only [Strong.rev_apply, map_sub, map_smul, X.u_c]; module

theorem rev_mem (X : W.Exact) {y : W.V} (hy : y ∈ W.K) : X.rev y ∈ W.K := by
  change Strong.rev X y ∈ W.K; rw [Strong.rev_state hy]; exact Exact.opp_mem hy

/-- If the law leaves the second cell alone whenever the first has a definite answer (both cells being
reversed before), it acts on the first cell only, by one symmetry `B`. Uses that a cell isn't a segment. -/
theorem split_off (X : W.Exact) (hU : W.Unlinked) {b : W.V} (hb : W.Sharp b) (Φ : W.P ≃ₗ[ℝ] W.P)
    (hΦ : ∀ x, Φ x ∈ W.Ω _ ↔ x ∈ W.Ω _)
    (h1 : ∀ y, Φ (W.prod (X.rev b) (X.rev y)) = W.prod b y)
    (h2 : ∀ y, Φ (W.prod (X.rev (X.opp b)) (X.rev y)) = W.prod (X.opp b) y) :
    ∃ B : W.V ≃ₗ[ℝ] W.V, (∀ x, B x ∈ W.K ↔ x ∈ W.K) ∧ B b = b ∧
      ∀ x y, Φ (W.prod (X.rev x) (X.rev y)) = W.prod (B x) y := by
  let T : W.V → W.V →ₗ[ℝ] W.P := fun y =>
    Φ.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip (X.rev y) ∘ₗ X.rev
  have hT : ∀ x y, T y x = Φ (W.prod (X.rev x) (X.rev y)) := fun _ _ => rfl
  have hTm : ∀ {x y}, x ∈ W.K → y ∈ W.K → T y x ∈ W.Ω _ := fun hx hy =>
    (hΦ _).2 (W.prod_mem (rev_mem X hx) (rev_mem X hy))
  have hc := Exact.c_mem (X := X)
  have rc : X.rev X.c = X.c := by
    change Strong.rev X X.c = X.c; rw [Strong.rev_state hc]; simp only [Exact.opp]; module
  have s1 : ∀ y, W.Sharp y → ∀ x, T y x = W.prod (W.condR (W.one _) (T y x)) y := fun y hy x => by
    have : T y = (W.prod (s := W.cell) (t := W.cell)).flip y ∘ₗ W.condR (W.one _) ∘ₗ T y :=
      ext_states fun x hx => by
        have r1 := const_state X (a := b) (W.condL (W.one _) ∘ₗ T y) (fun q hq => W.condL_one_mem (hTm hq hy.1)) hy
          ((congrArg _ (h1 y)).trans (margR_prod hb.1 y))
          ((congrArg _ (h2 y)).trans (margR_prod (X.opp_sharp hb).1 y)) x hx
        obtain ⟨σ, hσ, e⟩ := hU.right (hTm hx hy.1) hy r1
        change T y x = W.prod (W.condR (W.one _) (T y x)) y
        rw [e, margL_prod σ hy.1]
    exact LinearMap.congr_fun this x
  let B0 : W.V →ₗ[ℝ] W.V := W.condR (W.one _) ∘ₗ T X.c
  -- the first cell's state doesn't depend on `y`
  have s2 : ∀ y, W.Sharp y → ∀ x, W.condR (W.one _) (T y x) = B0 x := fun y hy x => by
    obtain ⟨r, hr, he⟩ := even_sharp X hy
    have two : ∀ (k : W.Read W.cell) (s : W.V), W.condR k (T s x) + W.condR k (T (X.opp s) x) =
        (2 : ℝ) • W.condR k (T X.c x) := fun k s => by
      simp only [hT, ← map_add]
      rw [show s + X.opp s = (2 : ℝ) • X.c by simp only [Exact.opp]; abel]
      simp only [map_smul]
    have k : ∀ s, W.Sharp s → W.condR (X.e y) (T s x) = W.val (X.e y) s • W.condR (W.one _) (T s x) := fun s hs => by
      conv_lhs => rw [s1 s hs x, W.condR_prod]
    have vo : ∀ s, W.val (X.e y) (X.opp s) = 1 - W.val (X.e y) s := fun s => by
      simp only [Exact.opp, map_sub, map_smul, Exact.val_c hy, smul_eq_mul]; ring
    have m1 := two (X.e y) r
    rw [k r hr, k _ (X.opp_sharp hr), vo, he] at m1
    have m2 := two (X.e y) y
    rw [k y hy, k _ (X.opp_sharp hy), vo, X.yes hy] at m2
    have m3 := two (W.one _) r
    change _ = W.condR (W.one _) (T X.c x)
    linear_combination (norm := module) m2 - m1 + (1/2 : ℝ) • m3
  have s3 : ∀ x y, Φ (W.prod (X.rev x) (X.rev y)) = W.prod (B0 x) y := fun x y =>
    LinearMap.congr_fun (Dim.ext_sharp X (f := Φ.toLinearMap ∘ₗ W.prod (X.rev x) ∘ₗ X.rev) (h := W.prod (B0 x))
      fun y hy => by
        change T y x = _; rw [s1 y hy x, s2 y hy x]) y
  have mc : ∀ x : W.V, W.condR (W.one W.cell) (W.prod x X.c) = x := fun x => margL_prod x hc
  have back : ∀ x, X.rev (W.condR (W.one W.cell) (Φ.symm (W.prod (B0 x) X.c))) = x := fun x => by
    rw [← s3, LinearEquiv.symm_apply_apply, rc, mc, rev_rev]
  refine ⟨LinearEquiv.ofInjectiveEndo B0 fun x y h => by rw [← back x, h, back y], fun x => ⟨fun hx => ?_, fun hx =>
    W.condR_one_mem (hTm hx hc)⟩, (congrArg _ (h1 X.c)).trans (mc b), s3⟩
  rw [← back x]
  exact rev_mem X (W.condR_one_mem (by rw [← hΦ, LinearEquiv.apply_symm_apply]; exact W.prod_mem hx hc))

end Law

/-! ## The results for contacts -/
section results
variable (Z : W.Labels) {X : W.Exact}

/-- a contact that does nothing if cell 1 is in `a`, also to a linked recorder, does nothing to the pair -/
theorem corrected_pair {a : W.V} {C : W.Contact} (_ : Coherent Z C)
    (h1 : ∀ (s : Tree) z, C.ext (s.sys W) (Z.beside s a z) = Z.beside s a z) (y : W.V) :
    C.g (W.prod a y) = W.prod a y := by
  obtain ⟨h, hh⟩ := W.Ω_nonempty W.cell
  have e := C.natural W.cell (W.one _) (.one _) (Z.beside .leaf a (W.prod y h))
  have h2 := h1 .leaf (W.prod y h)
  have m : W.condR (W.one W.cell) (Z.beside .leaf a (W.prod y h)) = W.prod a y := by
    rw [Law.beside_prod]; exact margL_prod (s := Tree.two.sys W) _ hh
  exact ((congrArg C.g m).symm.trans e.symm).trans ((congrArg _ h2).trans m)

/-- **Correction.** Every record can be changed, by a law of the recorder alone, into a contact that does
nothing at all if the cell is in `a`, also when the recorder is linked. -/
theorem corrected (hU : W.Unlinked) {a : W.V} (ha : W.Sharp a) (C : Rec Z X a) :
    ∃ G : W.Contact, Coherent Z G ∧ G.Keeps X a ∧
      (∀ (s : Tree) z, G.ext (s.sys W) (Z.beside s a z) = Z.beside s a z) ∧
      ∃ T T' : W.V ≃ₗ[ℝ] W.V, (∀ y, C.g (W.prod a y) = W.prod a (T y)) ∧
        (∀ y, C.g (W.prod (X.opp a) y) = W.prod (X.opp a) (T' y)) ∧
        ∀ y, G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (T.symm (T' y)) := by
  have hk : C.toContact.Keeps X a := C.keeps
  obtain ⟨D, d1, d2⟩ := Law.act X hU C.coh hk ha fun x hx h => X.yes_only ha x hx (h.trans (X.yes ha))
  obtain ⟨D', -, d2'⟩ := Law.act X hU C.coh hk (X.opp_sharp ha) fun x hx h => X.no_only ha x hx (h.trans (X.no ha))
  obtain ⟨G, hG, g1, g2⟩ := Law.toContact ((Law.c2 D.inv).comp (Law.ofContact C.toContact C.coh))
  refine ⟨G, hG, fun x hx => ?_, fun s z => ?_, D.L0, D'.L0, d2, d2', fun y => ?_⟩
  · rw [g1]
    exact (Law.c2_keep X D.inv a (C.g x)).trans (hk x hx)
  · rw [g2]
    change (Law.c2 D.inv).L s (C.ext (s.sys W) (Z.beside s a z)) = _
    rw [d1, Law.c2_beside X hU]
    exact congrArg _ ((D.L s).symm_apply_apply z)
  · rw [g1]
    change (Law.c2 D.inv).L0 (C.g (W.prod (X.opp a) y)) = _
    rw [d2', Law.c2_L0 X hU]; rfl

/-- **The word of five contacts.** `C` is a contact for `a` that does nothing in the state `a` and reverses
the recorder in the opposite state; `g` is a reversing contact for `b`. The word (1,3), (1,2), `g` undone on
(2,3), (1,2) undone, `g` on (2,3) does nothing if cell 1 is in `a`, and a symmetry `B` of cell 2 that keeps
`b` if it is in the opposite state. If powers of `B` tend to a law that reverses a direction, `a` has a
record with blank start `b`. -/
theorem word (hU : W.Unlinked) {a b : W.V} (ha : W.Sharp a) (hb : W.Sharp b)
    (C : W.Contact) (hCc : Coherent Z C) (hk : C.Keeps X a)
    (h1 : ∀ (s : Tree) z, C.ext (s.sys W) (Z.beside s a z) = Z.beside s a z)
    (h2 : ∀ y, C.g (W.prod (X.opp a) y) = W.prod (X.opp a) (X.rev y))
    (g : W.Contact) (hgc : Coherent Z g) (g1 : ∀ y, g.g (W.prod b y) = W.prod b y)
    (g2 : ∀ y, g.g (W.prod (X.opp b) y) = W.prod (X.opp b) (X.rev y)) :
    ∃ (R : W.P ≃ₗ[ℝ] W.P) (B : W.V ≃ₗ[ℝ] W.V),
      (∀ z, C.ext W.cell (Z.beside .leaf (X.opp a) z) = Z.beside .leaf (X.opp a) (R z)) ∧
      (∀ z, R z ∈ W.Ω _ ↔ z ∈ W.Ω _) ∧
      (∀ x y, R (W.prod x y) = W.prod (X.rev x) y) ∧
      (∀ (r : W.Read W.cell) z, W.condR r (R z) = X.rev (W.condR r z)) ∧
      (∀ x, B x ∈ W.K ↔ x ∈ W.K) ∧ B b = b ∧
      (∀ x y, g.g (R.symm (g.g.symm (W.prod (X.rev x) (X.rev y)))) = W.prod (B x) y) ∧
      ∀ (U : Ultrafilter ℕ) (k : ℕ → ℕ) (J : W.V →ₗ[ℝ] W.V),
        (∀ x, Filter.Tendsto (fun j => (B ^ k j) x) U (nhds (J x))) →
        ∀ n, W.u _ n = 0 → n ≠ 0 → J n = -n →
        ∃ G : Record X a, Coherent Z G.toContact ∧ G.w = b ∧ (∀ y, G.g (W.prod a y) = W.prod a y) ∧
          ∀ y, G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (J y) := by
  have ha' := X.opp_sharp ha
  have hb' := X.opp_sharp hb
  obtain ⟨D, d1, d2⟩ := Law.act X hU hCc hk ha' fun x hx h => X.no_only ha x hx (h.trans (X.no ha))
  have D0 : ∀ y, D.L0 y = X.rev y := fun y => by
    have := congrArg (W.condL (W.one _)) ((d2 y).symm.trans (h2 y))
    rwa [margR_prod ha'.1, margR_prod ha'.1] at this
  let R : W.P ≃ₗ[ℝ] W.P := D.L .leaf
  have R1 : ∀ x y, R (W.prod x y) = W.prod (X.rev x) y := fun x y => by
    rw [← D0]; exact D.on_prod X hU x y
  have R1' : ∀ x y, R.symm (W.prod (X.rev x) y) = W.prod x y := fun x y => by
    rw [LinearEquiv.symm_apply_eq, R1]
  have rb : X.rev b = X.opp b := Strong.rev_state hb.1
  have rb' : X.rev (X.opp b) = b := (Strong.rev_state hb'.1).trans (X.opp_opp b)
  let Φ : W.P ≃ₗ[ℝ] W.P := g.g.symm.trans (R.symm.trans g.g)
  have hΦ : ∀ x, Φ x ∈ W.Ω _ ↔ x ∈ W.Ω _ := fun x => by
    change g.g (R.symm (g.g.symm x)) ∈ _ ↔ _
    rw [g.g_mem]
    refine (D.inv.mem .leaf (g.g.symm x)).trans ?_
    rw [← g.g_mem]; simp
  obtain ⟨B, hB, hBb, hBx⟩ := Law.split_off X hU hb Φ hΦ
    (fun y => by
      change g.g (R.symm (g.g.symm (W.prod (X.rev b) (X.rev y)))) = _
      have e1 : g.g.symm (W.prod (X.rev b) (X.rev y)) = W.prod (X.rev b) y := by
        rw [LinearEquiv.symm_apply_eq, rb, g2]
      rw [e1, R1', g1])
    (fun y => by
      change g.g (R.symm (g.g.symm (W.prod (X.rev (X.opp b)) (X.rev y)))) = _
      have e1 : g.g.symm (W.prod (X.rev (X.opp b)) (X.rev y)) = W.prod (X.rev (X.opp b)) (X.rev y) := by
        rw [LinearEquiv.symm_apply_eq, rb', g1]
      rw [e1, R1', g2, Law.rev_rev])
  refine ⟨R, B, d1 .leaf, D.mem .leaf, R1, fun r z => ?_, hB, hBb, hBx, fun U k J hJ n hn h0 hJn => ?_⟩
  · rw [← D0]; exact D.nat .leaf r (.cell r) z
  let c := Law.ofContact C hCc
  let q := Law.ofContact g hgc
  let M : Law Z .tri := (Law.c23 q).comp ((Law.c12 c).inv.comp ((Law.c23 q.inv).comp ((Law.c12 c).comp (Law.c13 c))))
  have ga : ∀ y, C.g (W.prod a y) = W.prod a y := corrected_pair Z hCc h1
  have M1 : ∀ y z : W.V, M.L0 (W.prod (W.prod a y) z) = W.prod (W.prod a y) z := fun y z => by
    change (Law.c23 q).L0 ((Law.c12 c).L0.symm ((Law.c23 q.inv).L0 ((Law.c12 c).L0 ((Law.c13 c).L0 _)))) = _
    have t1 : ∀ k : W.P, (Law.c12 c).L0 (Z.beside .leaf a k) = Z.beside .leaf a k := fun k => h1 .leaf k
    rw [Law.c13_of X hU c (ga z), ← Law.beside_prod (Z := Z), t1, Law.c23_beside X hU,
      (LinearEquiv.symm_apply_eq _).2 (t1 _).symm, Law.c23_beside X hU]
    exact congrArg _ (g.g.apply_symm_apply _)
  have M2 : ∀ y z : W.V, M.L0 (W.prod (W.prod (X.opp a) y) z) = W.prod (W.prod (X.opp a) (B y)) z := fun y z => by
    change (Law.c23 q).L0 ((Law.c12 c).L0.symm ((Law.c23 q.inv).L0 ((Law.c12 c).L0 ((Law.c13 c).L0 _)))) = _
    have t1 : ∀ k : W.P, (Law.c12 c).L0 (Z.beside .leaf (X.opp a) k) = Z.beside .leaf (X.opp a) (R k) :=
      fun k => d1 .leaf k
    have t2 : ∀ k : W.P, (Law.c12 c).L0.symm (Z.beside .leaf (X.opp a) k) = Z.beside .leaf (X.opp a) (R.symm k) :=
      fun k => by rw [LinearEquiv.symm_apply_eq, t1, LinearEquiv.apply_symm_apply]
    rw [Law.c13_of X hU c (h2 z), ← Law.beside_prod (Z := Z), t1, Law.c23_beside X hU, t2, Law.c23_beside X hU, R1,
      ← Law.beside_prod (Z := Z)]
    exact congrArg _ (hBx y z)
  have K1 : Law.Keep1 X a M := (Law.keep_c23 q).comp ((Law.keep_c12 c hk).inv.comp
    ((Law.keep_c23 q.inv).comp ((Law.keep_c12 c hk).comp (Law.keep_c13 c hk))))
  have P1 : ∀ (j : ℕ) (y z : W.V), (M.pow j).L0 (W.prod (W.prod a y) z) = W.prod (W.prod a y) z := fun j y z => by
    rw [M.pow_L0]; exact pow_fix (M1 y z) j
  have P2 : ∀ (j : ℕ) (y z : W.V), (M.pow j).L0 (W.prod (W.prod (X.opp a) y) z) =
      W.prod (W.prod (X.opp a) ((B ^ j) y)) z := by
    intro j y z
    induction j with
    | zero => rfl
    | succ j ih => rw [pow_succ']; exact (congrArg M.L0 ih).trans (M2 _ z)
  have PK : ∀ j, Law.Keep1 X a (M.pow j) := fun j => by
    induction j with
    | zero => exact fun _ _ => rfl
    | succ j ih => exact K1.comp ih
  obtain ⟨J', j1, j2, -⟩ := law_late U (fun j => B ^ k j) fun j => Repeat.pow_keeps hB (k j)
  have JJ : ∀ x, J' x = J x := fun x => tendsto_nhds_unique (j2 x) (hJ x)
  obtain ⟨N, n1, -⟩ := Law.lim U fun j => M.pow (k j)
  have Jc : J X.c = X.c := by rw [← JJ]; exact Exact.sym_c (X := X) J' j1
  have Jb : J' b = b :=
    tendsto_nhds_unique (j2 b) (by simp only [pow_fix hBb]; exact tendsto_const_nhds)
  obtain ⟨r, hr, hJr⟩ := reversed_sharp X ha J Jc hn h0 hJn
  obtain ⟨G, G1, G2, G3, G4⟩ := Law.pack (X := X) hU ha N hb hb hr J' j1 Jb ((JJ r).trans hJr)
    (fun y => tendsto_nhds_unique (n1 _) (by simp only [P1]; exact tendsto_const_nhds))
    (fun y => tendsto_nhds_unique (n1 _) (by
      simp only [P2]
      exact lin_late ((W.prod (s := Tree.two.sys W) (t := W.cell)).flip b ∘ₗ W.prod (X.opp a)) (j2 y)))
    (fun z hz => by
      have t := ((W.val (X.e a)).continuous_of_finiteDimensional.tendsto _).comp (lin_late
        (W.condR (s := W.cell) (t := W.cell) (W.one _) ∘ₗ W.condR (s := Tree.two.sys W) (t := W.cell) (W.one _)) (n1 z))
      have t2 : Tendsto (fun _ : ℕ => W.val (X.e a) (W.condR (W.one _) (W.condR (W.one _) z))) U (𝓝 _) :=
        t.congr fun j => PK (k j) z hz
      exact tendsto_nhds_unique t2 tendsto_const_nhds)
  exact ⟨G, G1, G2, G3, fun y => by rw [G4, JJ]⟩
end results
end World
end OIBridge.Cells

/-! # A blank recorder for one question gives one for another

`a` has a contact `C` that reverses the recorder if the cell is in the state opposite to `a`, `b` has a record
`g` with a blank start. On three cells (cell, recorder, helper) do `g` backwards on (recorder, helper), `C` on
(cell, helper), `g` on (recorder, helper), `C` on (cell, helper). The helper starts and ends in `g.z`, and the
recorder is given the half turn of `g` exactly if the cell is in the opposite state. -/
namespace OIBridge.Cells
namespace World
variable {W : World}
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys

/-- the half turn sends states to states -/
theorem Record.turn_state {X : W.Exact} {b : W.V} (g : Record X b) (hb : W.Sharp b) (hU : W.Unlinked) {y : W.V}
    (hy : y ∈ W.K) : g.turn y ∈ W.K := by
  have h1 : g.bwd g.z y ∈ W.K := W.condR_one_mem ((g.symm_mem _).2 (W.prod_mem hy (g.z_sharp hb hU).1))
  exact W.condR_one_mem ((g.g_mem _).2 (W.prod_mem h1 (X.opp_sharp g.w_sharp).1))

/-- **One blank recorder is enough.** If `a` has a universal contact `C` and `b` a record with a blank start,
then `a` has a record with blank start `b`, which gives the recorder the half turn about `b`. -/
theorem blank_transfer (Z : W.Labels) {X : W.Exact} (hU : W.Unlinked) {a b : W.V} (ha : W.Sharp a)
    (hb : W.Sharp b) (C : W.Contact) (hCc : Coherent Z C) (hk : C.Keeps X a)
    (h1 : ∀ y, C.g (W.prod a y) = W.prod a y)
    (h2 : ∀ y, C.g (W.prod (X.opp a) y) = W.prod (X.opp a) (X.rev y))
    (g : Record X b) (hg : Coherent Z g.toContact) :
    ∃ G : Record X a, Coherent Z G.toContact ∧ G.w = b ∧ (∀ y, G.g (W.prod a y) = W.prod a y) ∧
      ∀ y, G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (g.turn y) := by
  let MC : Law Z .two := Law.ofContact C hCc
  let Mg : Law Z .two := Law.ofContact g.toContact hg
  let M : Law Z .tri := (Law.c13 MC).comp ((Law.c23 Mg).comp ((Law.c13 MC).comp (Law.c23 Mg.inv)))
  have hz := g.z_sharp hb hU
  have s1 : ∀ x y, (Law.c23 Mg.inv).L0 (W.prod (W.prod x y) g.z) = W.prod (W.prod x (g.bwd g.z y)) g.w :=
    fun x y => Law.c23_of X hU Mg.inv x (g.g_symm_z hb hU y)
  have s3 : ∀ x y, (Law.c23 Mg).L0 (W.prod (W.prod x y) g.w) = W.prod (W.prod x (g.fwd g.w y)) g.z :=
    fun x y => Law.c23_of X hU Mg x (g.g_w hb hU y)
  have s3' : ∀ x y, (Law.c23 Mg).L0 (W.prod (W.prod x y) (X.opp g.w)) =
      W.prod (W.prod x (g.fwd (X.opp g.w) y)) (X.opp g.z) :=
    fun x y => Law.c23_of X hU Mg x (g.g_w' hb hU y)
  have ca : ∀ y h, (Law.c13 MC).L0 (W.prod (W.prod a h) y) = W.prod (W.prod a h) y := fun y h =>
    Law.c13_of X hU MC (h1 y)
  have cb : ∀ y ∈ W.K, ∀ h, (Law.c13 MC).L0 (W.prod (W.prod (X.opp a) h) y) =
      W.prod (W.prod (X.opp a) h) (X.opp y) := fun y hy h =>
    Law.c13_of X hU MC ((h2 y).trans (congrArg _ (Strong.rev_state hy)))
  have m1 : ∀ y, M.L0 (W.prod (W.prod a y) g.z) = W.prod (W.prod a y) g.z := fun y => by
    change (Law.c13 MC).L0 ((Law.c23 Mg).L0 ((Law.c13 MC).L0 ((Law.c23 Mg.inv).L0 _))) = _
    rw [s1, ca, s3, ca, g.fwd_bwd hb hU]
  have m2 : ∀ y, M.L0 (W.prod (W.prod (X.opp a) y) g.z) = W.prod (W.prod (X.opp a) (g.turn y)) g.z :=
    fun y => by
      change (Law.c13 MC).L0 ((Law.c23 Mg).L0 ((Law.c13 MC).L0 ((Law.c23 Mg.inv).L0 _))) = _
      rw [s1, cb _ g.w_sharp.1, s3', cb _ (X.opp_sharp hz).1, Exact.opp_opp]; rfl
  obtain ⟨r, hr, e⟩ := Law.even_sharp X hb
  have uD : ∀ y, W.val (W.compl (X.e b)) y = W.u _ y - W.val (X.e b) y := fun y => by
    rw [W.val_compl, LinearMap.sub_apply]
  have tb : g.turn b = b := by
    rw [g.turn_eq hb hU]; simp [D, uD, X.yes hb, W.Ω_unit hb.1, two_smul]
  have tr : g.turn r = X.opp r := by
    rw [g.turn_eq hb hU]
    simp only [D, LinearMap.add_apply, LinearMap.smulRight_apply, uD, e, W.Ω_unit hr.1, Exact.opp]; module
  let J : W.V ≃ₗ[ℝ] W.V := LinearEquiv.ofInvolutive g.turn fun y => g.turn_turn hb hU y
  have hJ : ∀ y, J y ∈ W.K ↔ y ∈ W.K := fun y =>
    ⟨fun h => by have := g.turn_state hb hU h; rwa [show g.turn (J y) = y from g.turn_turn hb hU y] at this,
      g.turn_state hb hU⟩
  have kC : Law.Keep1 X a (Law.c13 MC) := Law.keep_c13 MC hk
  exact Law.pack hU ha M hz hb hr J hJ tb tr m1 m2
    (kC.comp ((Law.keep_c23 Mg).comp (kC.comp (Law.keep_c23 Mg.inv))))

end World
end OIBridge.Cells
