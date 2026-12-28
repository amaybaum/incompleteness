import OIBridge.CellsLinks
import OIBridge.CellsRepeat
import OIBridge.CellsBlank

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
theorem exists_late [ProperSpace A] {u : ℕ → A} {C : ℝ} (h : ∀ k, ‖u k‖ ≤ C) : ∃ L, Tendsto u late (𝓝 L) := by
  obtain ⟨L, -, hL⟩ := (isCompact_closedBall (0 : A) C).ultrafilter_le_nhds'
    ((Filter.hyperfilter ℕ : Ultrafilter ℕ).map u)
    (Filter.mem_map.2 (Filter.univ_mem' fun k => by simpa using h k))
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
    obtain ⟨J, hJ⟩ := exists_late (u := fun j => T ^ k j) fun j => hC _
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
theorem apply_late {T : ℕ → E →L[ℝ] E} {L : E →L[ℝ] E} (h : Tendsto T late (𝓝 L)) (x : E) :
    Tendsto (fun k => T k x) late (𝓝 (L x)) := ((ContinuousLinearMap.apply ℝ E x).continuous.tendsto L).comp h

/-- One-to-one laws of a body have a limit of the same kind, and the inverses tend to its inverse. -/
theorem exists_equiv (hc : IsCompact Ω) (hs : Submodule.span ℝ Ω = ⊤) (T : ℕ → E ≃ₗ[ℝ] E)
    (hT : ∀ k x, T k x ∈ Ω ↔ x ∈ Ω) : ∃ L : E ≃ₗ[ℝ] E, (∀ x, L x ∈ Ω ↔ x ∈ Ω) ∧
      (∀ x, Tendsto (fun k => T k x) late (𝓝 (L x))) ∧
      ∀ x, Tendsto (fun k => (T k).symm x) late (𝓝 (L.symm x)) := by
  have : ProperSpace (E →L[ℝ] E) := FiniteDimensional.proper ℝ _
  obtain ⟨C, hC⟩ := bounded_all hc hs (T := fun k => cl (T k)) fun k x hx => (hT k x).2 hx
  obtain ⟨D, hD⟩ := bounded_all hc hs (T := fun k => cl (T k).symm) fun k x hx => (keep_symm (hT k) x).2 hx
  obtain ⟨L, hL⟩ := exists_late hC
  obtain ⟨M, hM⟩ := exists_late hD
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
  · obtain ⟨L, k1, k2, -⟩ := exists_equiv hc hs (fun j => T ^ k j) fun j => pow_keeps hT _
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
    [IsTopologicalAddGroup F] [ContinuousSMul ℝ F] (f : W.E s →ₗ[ℝ] F) {u : ℕ → W.E s} {x} (h : Tendsto u late (𝓝 x)) :
    Tendsto (fun k => f (u k)) late (𝓝 (f x)) := (f.continuous_of_finiteDimensional.tendsto x).comp h

/-- nothing is done -/
def Contact.nil (W : World) : W.Contact where
  g := LinearEquiv.refl ℝ _
  g_mem _ := Iff.rfl
  ext _ := LinearEquiv.refl ℝ _
  ext_mem _ _ := Iff.rfl
  natural _ _ _ _ := rfl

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

theorem law_late {s} (T : ℕ → W.E s ≃ₗ[ℝ] W.E s) (hT : ∀ k x, T k x ∈ W.Ω s ↔ x ∈ W.Ω s) :
    ∃ L : W.E s ≃ₗ[ℝ] W.E s, (∀ x, L x ∈ W.Ω s ↔ x ∈ W.Ω s) ∧
      (∀ x, Tendsto (fun k => T k x) late (𝓝 (L x))) ∧
      ∀ x, Tendsto (fun k => (T k).symm x) late (𝓝 (L.symm x)) :=
  Repeat.exists_equiv (W.Ω_compact s) (W.Ω_span s) T hT

/-- the limit of a sequence of contacts, for the pair and for everything it may be linked to at once -/
noncomputable def Contact.lim (C : ℕ → W.Contact) : W.Contact where
  g := (law_late (fun k => (C k).g) fun k => (C k).g_mem).choose
  g_mem := (law_late (fun k => (C k).g) fun k => (C k).g_mem).choose_spec.1
  ext R := (law_late (fun k => (C k).ext R) fun k => (C k).ext_mem R).choose
  ext_mem R := (law_late (fun k => (C k).ext R) fun k => (C k).ext_mem R).choose_spec.1
  natural R r hr z := by
    refine tendsto_nhds_unique (lin_late (W.condR r)
      ((law_late (fun k => (C k).ext R) fun k => (C k).ext_mem R).choose_spec.2.1 z)) ?_
    simp only [(C _).natural R r hr]
    exact (law_late (fun k => (C k).g) fun k => (C k).g_mem).choose_spec.2.1 _

theorem Contact.lim_g (C : ℕ → W.Contact) (x) : Tendsto (fun k => (C k).g x) late (𝓝 ((Contact.lim C).g x)) :=
  (law_late (fun k => (C k).g) fun k => (C k).g_mem).choose_spec.2.1 x
theorem Contact.lim_ext (C : ℕ → W.Contact) (R x) :
    Tendsto (fun k => (C k).ext R x) late (𝓝 ((Contact.lim C).ext R x)) :=
  (law_late (fun k => (C k).ext R) fun k => (C k).ext_mem R).choose_spec.2.1 x
theorem Contact.lim_g_symm (C : ℕ → W.Contact) (x) :
    Tendsto (fun k => (C k).g.symm x) late (𝓝 ((Contact.lim C).g.symm x)) :=
  (law_late (fun k => (C k).g) fun k => (C k).g_mem).choose_spec.2.2 x
theorem Contact.lim_ext_symm (C : ℕ → W.Contact) (R x) :
    Tendsto (fun k => ((C k).ext R).symm x) late (𝓝 (((Contact.lim C).ext R).symm x)) :=
  (law_late (fun k => (C k).ext R) fun k => (C k).ext_mem R).choose_spec.2.2 x

/-- `G`, repeated `n j` times, for ever longer `j` -/
noncomputable def Contact.often (G : W.Contact) (n : ℕ → ℕ) : W.Contact := Contact.lim fun j => G.pow (n j)

section often
variable (G : W.Contact) (n : ℕ → ℕ)
theorem Contact.often_g (x) : Tendsto (fun j => (G.g ^ n j) x) late (𝓝 ((G.often n).g x)) :=
  Contact.lim_g (fun j => G.pow (n j)) x
theorem Contact.often_ext (R x) : Tendsto (fun j => (G.ext R ^ n j) x) late (𝓝 ((G.often n).ext R x)) :=
  Contact.lim_ext (fun j => G.pow (n j)) R x
theorem Contact.often_g_symm (x) : Tendsto (fun j => (G.g ^ n j).symm x) late (𝓝 ((G.often n).g.symm x)) :=
  Contact.lim_g_symm (fun j => G.pow (n j)) x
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

theorem Coherent.nil : Coherent Z (Contact.nil W) := ⟨fun _ _ _ _ => rfl, fun _ _ _ _ _ => rfl⟩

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

/-- the same with a sharp state that is kept -/
theorem blank_of_half' {b : W.V} (hb : W.Sharp b) (hv : J b = b) :
    ∃ G' : Record X a, G'.toContact = G.often n ∧ Coherent Z G'.toContact ∧
      (∀ y, G'.g (W.prod a y) = W.prod a y) ∧ (∀ y, G'.g (W.prod (X.opp a) y) = W.prod (X.opp a) (J y)) ∧
      J G'.r = X.opp G'.r ∧ J G'.w = G'.w := by
  refine blank_of_half ha hc hk h1 h2 hJm hJ hJJ hne (v := b - X.c) (fun e => sharp_ne_opp X hb ?_)
    (by rw [map_sub, W.Ω_unit hb.1, W.Ω_unit (Exact.c_mem (X := X)), sub_self])
    (by rw [map_sub, hv, Exact.sym_c J hJm])
  rw [sub_eq_zero.1 e]; simp only [Exact.opp]; module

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

namespace Plain
variable {X : W.Exact} {a : W.V} (G : Plain X a)

theorem keep_no (ha : W.Sharp a) (x) (hx : x ∈ W.Ω _) (h : margL x = X.opp a) : margL (G.g x) = X.opp a :=
  X.no_only ha _ (W.condR_one_mem ((G.g_mem x).2 hx)) (by
    rw [G.keeps x hx]; exact (congrArg _ h).trans (X.no ha))
theorem keep_no' (ha : W.Sharp a) (x) (hx : x ∈ W.Ω _) (h : margL x = X.opp a) :
    margL (G.g.symm x) = X.opp a :=
  X.no_only ha _ (W.condR_one_mem ((G.inv.g_mem x).2 hx)) (by
    have := G.keeps _ ((G.inv.g_mem x).2 hx)
    simp only [Contact.inv, LinearEquiv.apply_symm_apply] at this
    exact this.symm.trans ((congrArg _ h).trans (X.no ha)))

/-- what the contact does to the recorder when the cell is in the opposite state -/
noncomputable def Vb (ha : W.Sharp a) (hU : W.Unlinked) : W.V ≃ₗ[ℝ] W.V :=
  LinearEquiv.ofLinearMap (U G.g (X.opp a)) (U G.g.symm (X.opp a))
    (LinearMap.ext fun y => by
      simpa using U_symm_U (g := G.g.symm) G.inv.g_mem hU (X.opp_sharp ha) (G.keep_no' ha) y)
    (LinearMap.ext fun y => by simpa using U_symm_U G.g_mem hU (X.opp_sharp ha) (G.keep_no ha) y)

theorem g_no (ha : W.Sharp a) (hU : W.Unlinked) (y : W.V) :
    G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (G.Vb ha hU y) :=
  U_split G.g_mem hU (X.opp_sharp ha) (G.keep_no ha) y

/-- If nothing happens when the cell is in `a`, the start that records is turned into its opposite when
the cell is in the opposite state. -/
theorem Vb_r (ha : W.Sharp a) (hU : W.Unlinked) (h : ∀ y, G.g (W.prod a y) = W.prod a y) :
    G.Vb ha hU G.r = X.opp G.r := by
  have h1 : W.val G.f G.r = 1 := by
    have := G.rec_yes
    rw [h] at this; exact (congrArg _ (margR_prod ha.1 _)).symm.trans this
  have h2 : W.val G.f (G.Vb ha hU G.r) = 0 := G.rec_no
  have hr := G.r_sharp.1
  have hv := (slice_mem (X.opp_sharp ha).1 (G.g_no ha hU) _).2 hr
  have p1 := W.val_nonneg G.f (Exact.opp_mem (X := X) hr)
  have p2 := val_le_one G.f (Exact.opp_mem (X := X) hv)
  have o : ∀ x, W.val G.f (X.opp x) = 2 * W.val G.f X.c - W.val G.f x := fun x => by simp [Exact.opp]
  rw [o, h1] at p1
  rw [o, h2] at p2
  have hc : W.val G.f X.c = 1 / 2 := by linarith
  have v0 : ∀ x ∈ W.K, W.val (W.compl G.f) x = 1 - W.val G.f x := fun x hx => by
    rw [W.val_compl, LinearMap.sub_apply, W.Ω_unit hx]
  have := Exact.zero_unique (X := X) (φ := W.val (W.compl G.f)) (fun x hx => W.val_nonneg _ hx)
    (by rw [v0 _ (Exact.c_mem (X := X)), hc]; norm_num) hr (Exact.opp_mem (X := X) hv)
    (by rw [v0 _ hr, h1, sub_self]) (by rw [v0 _ (Exact.opp_mem (X := X) hv), o, h2, hc]; norm_num)
  have h3 := congrArg X.opp this
  rw [Exact.opp_opp] at h3; exact h3.symm
end Plain

/-- **Blank or universal** for a record that does nothing if the cell is in `a`. -/
theorem Rec.blank_or_universal {Z : W.Labels} {X : W.Exact} {a : W.V} (hU : W.Unlinked) (ha : W.Sharp a)
    (G : Rec Z X a) (h : ∀ y, G.g (W.prod a y) = W.prod a y) :
    ∃ n : ℕ → ℕ, (∀ j, 1 ≤ n j) ∧
      ((∃ G' : Record X a, G'.toContact = G.toContact.often n ∧ Coherent Z G'.toContact ∧
          ∀ y, G'.g (W.prod a y) = W.prod a y) ∨
        ∃ G' : Rec Z X a, G'.toContact = G.toContact.often n ∧ (∀ y, G'.g (W.prod a y) = W.prod a y) ∧
          ∀ y, G'.g (W.prod (X.opp a) y) = W.prod (X.opp a) ((2 * W.u _ y) • X.c - y)) :=
  World.blank_or_universal ha G.coh G.keeps h (G.g_no ha hU) G.r_sharp (G.Vb_r ha hU h)

end World
end OIBridge.Cells
#print axioms OIBridge.Cells.Repeat.halving
#print axioms OIBridge.Cells.World.Coherent.often
#print axioms OIBridge.Cells.World.blank_or_universal
#print axioms OIBridge.Cells.World.Rec.blank_or_universal
