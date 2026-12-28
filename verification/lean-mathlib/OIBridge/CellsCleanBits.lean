import OIBridge.CellsUndo
import OIBridge.CellsFewModel

/-! # Contacts that add no uncertainty: the equivalence and the theorem for `n` cells -/
open Filter Topology
namespace OIBridge.Cells
namespace World
open Module Matrix
open scoped ComplexOrder
variable {W : World}

section clm
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- a law as a continuous map -/
noncomputable abbrev cl (T : Module.End ℝ E) : E →L[ℝ] E := LinearMap.toContinuousLinearMap T

theorem cl_pow (T : Module.End ℝ E) (k : ℕ) (x : E) : (cl T ^ k) x = (T ^ k) x := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih => rw [pow_succ, pow_succ]; exact ih (T x)

theorem cl_inv {T : Module.End ℝ E} (h : Function.Injective T) :
    ∃ S : E →L[ℝ] E, cl T * S = 1 ∧ S * cl T = 1 := by
  let e := LinearEquiv.ofInjectiveEndo T h
  have he : ∀ x, e x = T x := fun x => rfl
  refine ⟨cl e.symm.toLinearMap, ?_, ?_⟩
  · ext x; change T (e.symm x) = x; rw [← he, e.apply_symm_apply]
  · ext x; change e.symm (T x) = x; rw [← he, e.symm_apply_apply]

omit [FiniteDimensional ℝ E] in
theorem apply_lim {T : ℕ → E →L[ℝ] E} {L : E →L[ℝ] E} (h : Tendsto T atTop (𝓝 L)) (x : E) :
    Tendsto (fun j => T j x) atTop (𝓝 (L x)) :=
  ((ContinuousLinearMap.apply ℝ E x).continuous.tendsto L).comp h
end clm

theorem sharp_span (X : W.Exact) : Submodule.span ℝ {a : W.V | W.Sharp a} = ⊤ := by
  rw [eq_top_iff, ← W.Ω_span W.cell, Submodule.span_le]
  obtain ⟨a, ha⟩ := X.exists_sharp
  have hc : X.c ∈ Submodule.span ℝ {a : W.V | W.Sharp a} := by
    rw [c_mid X a]
    exact add_mem (Submodule.smul_mem _ _ (Submodule.subset_span ha))
      (Submodule.smul_mem _ _ (Submodule.subset_span (X.opp_sharp ha)))
  intro x hx
  by_cases h : x - X.c = 0
  · rw [sub_eq_zero.1 h]; exact hc
  obtain ⟨t, ht, hz⟩ := Blank.ray X ha h (by rw [map_sub, W.Ω_unit hx, W.Ω_unit (Exact.c_mem (X := X)), sub_self])
  have h1 : x = X.c + t⁻¹ • ((X.c + t • (x - X.c)) - X.c) := by
    rw [add_sub_cancel_left, smul_smul, inv_mul_cancel₀ ht.ne', one_smul]; abel
  rw [SetLike.mem_coe, h1]
  exact add_mem hc (Submodule.smul_mem _ _ (sub_mem (Submodule.subset_span hz) hc))

namespace Clean
variable {X : W.Exact} {a : W.V} (G : Clean X a)

/-- the effect on the recorder has an inverse that is again a law of the body -/
theorem sl_inv {b : W.V} (hb : Sure X a b) (hU : W.Unlinked) (N : W.Notes) (Z : W.Regroup) (ha : W.Sharp a) :
    ∃ S : W.V →L[ℝ] W.V, cl (G.sl b) * S = 1 ∧ ∀ x ∈ W.K, S x ∈ W.K := by
  have hi := G.sl_injective hb hU N Z ha
  obtain ⟨S, h1, h2⟩ := cl_inv hi
  refine ⟨S, h1, fun y hy => ?_⟩
  obtain ⟨x, hx, rfl⟩ := onto X (fun y hy => (G.slice hb hU y hy).1) (fun y hy => G.slice_sharp hb hU hy) hi hy
  have : S (G.sl b x) = x := congrArg (fun T : W.V →L[ℝ] W.V => T x) h2
  rw [this]; exact hx

/-- **The contact has an inverse that is a law, and its repetitions come back to doing nothing.** -/
theorem undo (N : W.Notes) (Z : W.Regroup) (ha : W.Sharp a) :
    ∃ S : W.P →L[ℝ] W.P, cl G.g * S = 1 ∧ S * cl G.g = 1 ∧ (∀ x ∈ W.Ω _, S x ∈ W.Ω _) ∧
      ∃ m : ℕ → ℕ, (∀ j, j + 1 ≤ m j) ∧ Tendsto (fun j => cl G.g ^ m j) atTop (𝓝 1) := by
  have hU := N.unlinked X
  have sa := sure_a (X := X) ha
  have so := sure_opp (X := X) ha
  have := FiniteDimensional.proper ℝ ((W.V →L[ℝ] W.V) × (W.V →L[ℝ] W.V))
  have := FiniteDimensional.proper ℝ (W.P →L[ℝ] W.P)
  have := FiniteDimensional.complete ℝ W.P
  obtain ⟨S1, i1, k1⟩ := G.sl_inv sa hU N Z ha
  obtain ⟨S2, i2, k2⟩ := G.sl_inv so hU N Z ha
  have bd : ∀ T : W.V →L[ℝ] W.V, (∀ x ∈ W.K, T x ∈ W.K) → ∃ C, ∀ k : ℕ, ‖T ^ k‖ ≤ C := fun T hT =>
    OIBridge.Cells.Repeat.bounded (W.Ω_compact _) (W.Ω_span _) hT
  have bd2 : ∀ T T' : W.V →L[ℝ] W.V, (∀ x ∈ W.K, T x ∈ W.K) → (∀ x ∈ W.K, T' x ∈ W.K) →
      ∃ C, ∀ k : ℕ, ‖(T, T') ^ k‖ ≤ C := fun T T' h h' => by
    obtain ⟨C, hC⟩ := bd T h; obtain ⟨D, hD⟩ := bd T' h'
    exact ⟨max C D, fun k => by rw [Prod.pow_mk, Prod.norm_def]; exact max_le_max (hC k) (hD k)⟩
  obtain ⟨m, hm, hl⟩ := OIBridge.Cells.Repeat.back (T := (cl (G.sl a), cl (G.sl (X.opp a)))) (S := (S1, S2))
    (by rw [Prod.mk_mul_mk, i1, i2]; rfl)
    (bd2 _ _ (fun x hx => (G.slice sa hU x hx).1) (fun x hx => (G.slice so hU x hx).1)) (bd2 _ _ k1 k2)
  have l1 : Tendsto (fun j => cl (G.sl a) ^ m j) atTop (𝓝 1) :=
    ((continuous_fst.tendsto _).comp hl).congr fun j => by simp [Prod.pow_mk]
  have l2 : Tendsto (fun j => cl (G.sl (X.opp a)) ^ m j) atTop (𝓝 1) :=
    ((continuous_snd.tendsto _).comp hl).congr fun j => by simp [Prod.pow_mk]
  obtain ⟨C, hC⟩ := OIBridge.Cells.Repeat.bounded (W.Ω_compact _) (W.Ω_span _) (T := cl G.g) G.g_mem
  obtain ⟨L, -, ψ, hψ, hL⟩ := tendsto_subseq_of_bounded (x := fun j => cl G.g ^ m j)
    (s := Metric.closedBall 0 C) Metric.isBounded_closedBall (fun j => mem_closedBall_zero_iff.2 (hC _))
  have hn : ∀ j, j + 1 ≤ m (ψ j) := fun j => (Nat.succ_le_succ (hψ.id_le j)).trans (hm _)
  have hLx : ∀ x, Tendsto (fun j => (G.g ^ m (ψ j)) x) atTop (𝓝 (L x)) := fun x =>
    (apply_lim hL x).congr fun j => cl_pow _ _ _
  have hLk := G.known (fun j => m (ψ j)) L.toLinearMap (fun j => by have := hn j; omega) hLx
  have hLm : ∀ x ∈ W.Ω _, L x ∈ W.Ω _ := fun x hx =>
    (W.Ω_compact _).isClosed.mem_of_tendsto (apply_lim hL x)
      (Eventually.of_forall fun j => OIBridge.Cells.Repeat.maps_pow (T := cl G.g) G.g_mem _ x hx)
  -- the limit leaves both certain slices alone
  have still : ∀ b, Sure X a b → Tendsto (fun j => cl (G.sl b) ^ m j) atTop (𝓝 1) →
      ∀ y, L (W.prod b y) = W.prod b y := fun b hb hl y => by
    refine tendsto_nhds_unique (hLx _) ?_
    have h1 := apply_lim (hl.comp hψ.tendsto_atTop) y
    have h2 := ((W.prod (s := W.cell) (t := W.cell) b).continuous_of_finiteDimensional.tendsto _).comp h1
    exact h2.congr fun j => by
      change W.prod b ((cl (G.sl b) ^ m (ψ j)) y) = _
      rw [cl_pow, G.slice_pow hb hU]
  have La := still a sa l1
  have Lo := still _ so l2
  -- a sharp partner comes back whole, so the limit acts on the cell alone
  have part : ∀ y, W.Sharp y → ∀ v, ∃ x, L x = W.prod v y := by
    intro y hy
    let Q : Module.End ℝ W.V := W.condR (W.one _) ∘ₗ L.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y
    have hQ : ∀ x, Q x = W.condR (W.one _) (L (W.prod x y)) := fun _ => rfl
    have h1 : ∀ x ∈ W.K, L (W.prod x y) = W.prod (Q x) y := by
      intro x hx
      have hx' := Exact.opp_mem (X := X) hx
      have m1 := hLm _ (W.prod_mem hx hy.1)
      have m2 := hLm _ (W.prod_mem hx' hy.1)
      have e : (1 / 2 : ℝ) • W.condL (W.one W.cell) (L (W.prod x y)) +
          (1 / 2 : ℝ) • W.condL (W.one W.cell) (L (W.prod (X.opp x) y)) = y := by
        have e1 : (1 / 2 : ℝ) • W.prod x y + (1 / 2 : ℝ) • W.prod (X.opp x) y =
            (1 / 2 : ℝ) • W.prod a y + (1 / 2 : ℝ) • W.prod (X.opp a) y := by
          have e0 : ∀ v, (1 / 2 : ℝ) • W.prod v y + (1 / 2 : ℝ) • W.prod (X.opp v) y = W.prod X.c y := fun v => by
            conv_rhs => rw [c_mid X v, map_add, map_smul, map_smul, LinearMap.add_apply,
              LinearMap.smul_apply, LinearMap.smul_apply]
          rw [e0, e0]
        have e2 := congrArg (fun z => W.condL (W.one W.cell) (L z)) e1
        simp only [map_add, map_smul, La, Lo, margL' ha.1, margL' (X.opp_sharp ha).1] at e2
        rw [e2]; module
      have e3 := (noFlat X hy _ (W.condL_one_mem m1) _ (W.condL_one_mem m2) _ _ (by norm_num) (by norm_num)
        (by norm_num) e).1
      obtain ⟨q, -, e4⟩ := hU.right m1 hy e3
      rw [hQ, e4, margR' _ hy.1]
    have h2 : ∀ x, L (W.prod x y) = W.prod (Q x) y := fun x => by
      have : L.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y =
          (W.prod (s := W.cell) (t := W.cell)).flip y ∘ₗ Q := ext_states fun x hx => h1 x hx
      exact LinearMap.congr_fun this x
    have hQm : ∀ x ∈ W.K, Q x ∈ W.K := fun x hx => W.condR_one_mem (hLm _ (W.prod_mem hx hy.1))
    have hQs : ∀ x, W.Sharp x → W.Sharp (Q x) := fun x hx => by
      have h3 := hLk _ (prod_known X hU hx (sharp_known X hy))
      change L (W.prod x y) ∈ _ at h3
      rw [h1 x hx.1] at h3
      exact known_sharp X (known_left (hQm _ hx.1) hy.1 h3)
    have hinj : Function.Injective Q := by
      rcases const_or_injective X hQm hQs with ⟨s, -, h⟩ | h
      · have q1 : Q a = a := by rw [hQ, La, margR' _ hy.1]
        have q2 : Q (X.opp a) = X.opp a := by rw [hQ, Lo, margR' _ hy.1]
        have q3 : a = X.opp a := q1.symm.trans ((h _ ha.1).trans ((h _ (X.opp_sharp ha).1).symm.trans q2))
        have q4 := X.no ha
        rw [show (2 : ℝ) • X.c - a = X.opp a from rfl, ← q3, X.yes ha] at q4
        exact absurd q4 one_ne_zero
      · exact h
    intro v
    obtain ⟨x, rfl⟩ := LinearMap.injective_iff_surjective.1 hinj v
    exact ⟨_, h2 x⟩
  have surj : Function.Surjective L.toLinearMap := by
    rw [← LinearMap.range_eq_top, eq_top_iff, ← products_span X N, Submodule.span_le]
    rintro _ ⟨v, y, rfl⟩
    have hy : y ∈ Submodule.span ℝ {a : W.V | W.Sharp a} := by rw [sharp_span X]; trivial
    induction hy using Submodule.span_induction with
    | mem y hy => exact part y hy v
    | zero => rw [map_zero]; exact zero_mem _
    | add y z _ _ h1 h2 => rw [map_add]; exact add_mem h1 h2
    | smul r y _ h1 => rw [map_smul]; exact Submodule.smul_mem _ _ h1
  have Linj : Function.Injective L.toLinearMap := LinearMap.injective_iff_surjective.2 surj
  have Lu : IsUnit L := by
    obtain ⟨M, h1, h2⟩ := cl_inv Linj
    exact ⟨⟨L, M, h1, h2⟩, rfl⟩
  have ginj : Function.Injective G.g := by
    rw [injective_iff_map_eq_zero]
    intro x hx
    apply Linj
    rw [map_zero]
    refine tendsto_nhds_unique (hLx x) (tendsto_const_nhds.congr fun j => ?_)
    have := hn j
    rw [show m (ψ j) = (m (ψ j) - 1) + 1 by omega, pow_succ, Module.End.mul_apply, hx, map_zero]
  obtain ⟨S, h1, h2⟩ := cl_inv ginj
  have Sb := OIBridge.Cells.Repeat.inverse_bounded h2 h1 ⟨C, hC⟩ hn Lu hL
  obtain ⟨m', hm', hl'⟩ := OIBridge.Cells.Repeat.back h1 ⟨C, hC⟩ Sb
  exact ⟨S, h1, h2, OIBridge.Cells.Repeat.inverse_maps (W.Ω_compact _).isClosed G.g_mem h2 hm' hl', m', hm', hl'⟩

/-- the same for a pair that is linked to any system -/
theorem undo_linked (N : W.Notes) (Z : W.Regroup) (ha : W.Sharp a) (R : W.Sys) :
    ∃ S : W.E (W.comp (W.comp W.cell W.cell) R) →L[ℝ] W.E (W.comp (W.comp W.cell W.cell) R),
      cl (G.ext R) * S = 1 ∧ S * cl (G.ext R) = 1 ∧ ∀ x ∈ W.Ω _, S x ∈ W.Ω _ := by
  obtain ⟨Sg, -, hg, -, m, hm, hl⟩ := G.undo N Z ha
  have := FiniteDimensional.proper ℝ (W.E (W.comp (W.comp W.cell W.cell) R) →L[ℝ] W.E (W.comp (W.comp W.cell W.cell) R))
  have nat : ∀ (r : W.Read R), W.Local r → ∀ k z, W.condR r ((G.ext R ^ k) z) = (G.g ^ k) (W.condR r z) := by
    intro r hr k
    induction k with
    | zero => intro z; rfl
    | succ k ih => intro z; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, G.natural R r hr]
  have inj : Function.Injective (G.ext R) := by
    rw [injective_iff_map_eq_zero]
    intro z hz
    refine N _ _ z 0 fun e r _ hr => ?_
    have h1 := G.natural R r hr z
    rw [hz, map_zero] at h1
    have h2 : W.condR r z = 0 := by
      have : Sg (G.g (W.condR r z)) = W.condR r z := congrArg (fun T : W.P →L[ℝ] W.P => T (W.condR r z)) hg
      rw [← this, ← h1, map_zero]
    rw [W.val_joint, h2, map_zero, map_zero]
  obtain ⟨S, h1, h2⟩ := cl_inv inj
  obtain ⟨C, hC⟩ := OIBridge.Cells.Repeat.bounded (W.Ω_compact _) (W.Ω_span _) (T := cl (G.ext R)) (G.ext_mem R)
  obtain ⟨M, -, ψ, hψ, hM⟩ := tendsto_subseq_of_bounded (x := fun j => cl (G.ext R) ^ m j)
    (s := Metric.closedBall 0 C) Metric.isBounded_closedBall (fun j => mem_closedBall_zero_iff.2 (hC _))
  have hM1 : M = 1 := by
    ext z
    refine N _ _ (M z) z fun e r _ hr => ?_
    rw [W.val_joint, W.val_joint]
    congr 1
    have h3 := ((W.condR r).continuous_of_finiteDimensional.tendsto _).comp (apply_lim hM z)
    refine tendsto_nhds_unique h3 ?_
    refine (apply_lim (hl.comp hψ.tendsto_atTop) (W.condR r z)).congr fun j => ?_
    change (cl G.g ^ m (ψ j)) (W.condR r z) = W.condR r ((cl (G.ext R) ^ m (ψ j)) z)
    rw [cl_pow, cl_pow, nat r hr]
  rw [hM1] at hM
  exact ⟨S, h1, h2, OIBridge.Cells.Repeat.inverse_maps (W.Ω_compact _).isClosed (G.ext_mem R) h2
    (fun j => (Nat.succ_le_succ (hψ.id_le j)).trans (hm _)) hM⟩

/-- a law with an inverse law, as an invertible law -/
noncomputable def eqv {s : W.Sys} (T : Module.End ℝ (W.E s)) (S : W.E s →L[ℝ] W.E s) (h1 : cl T * S = 1)
    (h2 : S * cl T = 1) : W.E s ≃ₗ[ℝ] W.E s :=
  LinearEquiv.ofLinearMap T S.toLinearMap (LinearMap.ext fun x => congrArg (fun F : W.E s →L[ℝ] W.E s => F x) h1)
    (LinearMap.ext fun x => congrArg (fun F : W.E s →L[ℝ] W.E s => F x) h2)

theorem eqv_mem {s : W.Sys} {T : Module.End ℝ (W.E s)} {S : W.E s →L[ℝ] W.E s} (h1 : cl T * S = 1)
    (h2 : S * cl T = 1) (hT : ∀ x ∈ W.Ω s, T x ∈ W.Ω s) (hS : ∀ x ∈ W.Ω s, S x ∈ W.Ω s) (x) :
    eqv T S h1 h2 x ∈ W.Ω s ↔ x ∈ W.Ω s := by
  refine ⟨fun h => ?_, hT x⟩
  have h3 : S (T x) = x := congrArg (fun F : W.E s →L[ℝ] W.E s => F x) h2
  rw [← h3]; exact hS _ h

/-- **A clean contact can be undone, also when the pair is linked.** -/
noncomputable def plain (N : W.Notes) (Z : W.Regroup) (ha : W.Sharp a) : Plain X a :=
  have hg := G.undo N Z ha
  have he := G.undo_linked N Z ha
  { g := eqv G.g hg.choose hg.choose_spec.1 hg.choose_spec.2.1
    g_mem := eqv_mem _ _ G.g_mem hg.choose_spec.2.2.1
    ext := fun R => eqv (G.ext R) (he R).choose (he R).choose_spec.1 (he R).choose_spec.2.1
    ext_mem := fun R => eqv_mem _ _ (G.ext_mem R) (he R).choose_spec.2.2
    natural := G.natural
    keeps := G.keeps
    r := G.r
    r_sharp := G.r_sharp
    f := G.f
    rec_yes := G.rec_yes
    rec_no := G.rec_no }

end Clean

/-- **The same theorem without mentioning undoing.** Exact questions; notes on single cells find
everything; for every sharp question a contact that keeps its statistics, treats a linked pair as it
treats the pair alone, records the question perfectly from one sharp start and adds no uncertainty.
Undoing is not assumed. But given the other conditions it is equivalent to adding no uncertainty
(`clean_iff_plain`), so this describes the same worlds as `three_conditions`. -/
theorem clean_conditions (X : W.Exact) (N : W.Notes) (G : ∀ {a}, W.Sharp a → Nonempty (Clean X a)) (Z : W.Regroup) :
    ∃ (ρ : ∀ n, W.E (W.chain n) →ₗ[ℝ] Matrix (Fin (n + 1) → Fin 2) (Fin (n + 1) → Fin 2) ℂ)
      (eff : W.Read W.cell → Matrix (Fin 2) (Fin 2) ℂ),
      (∀ n, Function.Injective (ρ n)) ∧
      (∀ n, ρ n '' W.Ω (W.chain n) = {D | D.PosSemidef ∧ D.trace = 1}) ∧
      (∀ n (r : Fin (n + 1) → W.Read W.cell) (x : W.E (W.chain n)),
        (W.val (W.jr n r) x : ℂ) = (ρ n x * ten fun i => eff (r i)).trace) ∧
      (∀ r, (eff r).PosSemidef ∧ (1 - eff r).PosSemidef) ∧
      ∀ a, W.Sharp a → (ten fun _ : Fin 1 => eff (X.e a)) = ρ 0 a :=
  three_conditions X N (fun ha => ⟨(G ha).some.plain N Z ha⟩) Z

/-- **The converse.** A contact that can be undone adds no uncertainty. So the hypotheses of `clean_conditions`
can be met whenever those of `three_conditions` can. -/
noncomputable def Plain.clean {X : W.Exact} {a : W.V} (P : Plain X a) : Clean X a where
  g := P.g.toLinearMap
  g_mem x hx := (P.g_mem x).2 hx
  ext R := (P.ext R).toLinearMap
  ext_mem R x hx := (P.ext_mem R x).2 hx
  natural := P.natural
  keeps := P.keeps
  r := P.r
  r_sharp := P.r_sharp
  f := P.f
  rec_yes := P.rec_yes
  rec_no := P.rec_no
  known_beside x hx := by
    have := known_equiv (P.ext W.cell).symm (fun z => by
      rw [← P.ext_mem W.cell ((P.ext W.cell).symm z), LinearEquiv.apply_symm_apply]) hx
    rwa [LinearEquiv.symm_symm] at this
  known n L _ hL x hx := by
    have := FiniteDimensional.proper ℝ (W.P →L[ℝ] W.P)
    let S : Module.End ℝ W.P := P.g.symm.toLinearMap
    have hS : ∀ x ∈ W.Ω _, S x ∈ W.Ω _ := fun x hx => (P.g_mem _).1 (by
      change P.g (P.g.symm x) ∈ _; rwa [LinearEquiv.apply_symm_apply])
    have hT : ∀ x ∈ W.Ω _, P.g.toLinearMap x ∈ W.Ω _ := fun x hx => (P.g_mem x).2 hx
    have lim : ∀ (T : Module.End ℝ W.P), (∀ x ∈ W.Ω _, T x ∈ W.Ω _) → ∀ φ : ℕ → ℕ, ∀ x ∈ W.Ω _, ∀ y,
        Tendsto (fun j => (T ^ φ j) x) atTop (𝓝 y) → y ∈ W.Ω _ := fun T hT φ x hx y h =>
      (W.Ω_compact _).isClosed.mem_of_tendsto h (Eventually.of_forall fun j => by
        rw [← cl_pow]; exact OIBridge.Cells.Repeat.maps_pow (T := cl T) hT _ x hx)
    obtain ⟨C, hC⟩ := OIBridge.Cells.Repeat.bounded (W.Ω_compact _) (W.Ω_span _) (T := cl S) hS
    obtain ⟨M, -, ψ, hψ, hM⟩ := tendsto_subseq_of_bounded (x := fun j => cl S ^ n j)
      (s := Metric.closedBall 0 C) Metric.isBounded_closedBall (fun j => mem_closedBall_zero_iff.2 (hC _))
    have hMx : ∀ x, Tendsto (fun j => (S ^ n (ψ j)) x) atTop (𝓝 (M x)) := fun x =>
      (apply_lim hM x).congr fun j => cl_pow _ _ _
    have inv : ∀ k x, (S ^ k) ((P.g.toLinearMap ^ k) x) = x := fun k => by
      induction k with
      | zero => exact fun x => rfl
      | succ k ih =>
        intro x
        rw [pow_succ, pow_succ', Module.End.mul_apply, Module.End.mul_apply]
        change (S ^ k) (P.g.symm (P.g _)) = x
        rw [LinearEquiv.symm_apply_apply, ih]
    have hML : ∀ x, M (L x) = x := fun x => by
      have h1 := ((isBoundedBilinearMap_apply (𝕜 := ℝ) (E := W.P) (F := W.P)).continuous.tendsto
        (M, L x)).comp (hM.prodMk_nhds ((hL x).comp hψ.tendsto_atTop))
      refine tendsto_nhds_unique h1 (tendsto_const_nhds.congr fun j => ?_)
      change x = (cl S ^ n (ψ j)) ((P.g.toLinearMap ^ n (ψ j)) x)
      rw [cl_pow, inv]
    have hLi : Function.Injective L := Function.LeftInverse.injective hML
    have hLM : ∀ x, L (M x) = x := fun x => by
      obtain ⟨y, rfl⟩ := LinearMap.injective_iff_surjective.1 hLi x
      rw [hML]
    have hMm : ∀ x ∈ W.Ω _, M x ∈ W.Ω _ := fun x hx => lim S hS _ x hx _ (hMx x)
    have hLm : ∀ x ∈ W.Ω _, L x ∈ W.Ω _ := fun x hx => lim _ hT _ x hx _ (hL x)
    let e : W.P ≃ₗ[ℝ] W.P := LinearEquiv.ofLinearMap M.toLinearMap L (LinearMap.ext hML) (LinearMap.ext hLM)
    exact known_equiv (s := W.comp W.cell W.cell) (t := W.comp W.cell W.cell) e
      (fun z => ⟨fun h => by rw [← hLM z]; exact hLm _ h, hMm z⟩) hx

/-- Given the other conditions, a clean contact and one that can be undone are the same thing. -/
theorem clean_iff_plain (X : W.Exact) (N : W.Notes) (Z : W.Regroup) {a : W.V} (ha : W.Sharp a) :
    Nonempty (Clean X a) ↔ Nonempty (Plain X a) :=
  ⟨fun ⟨G⟩ => ⟨G.plain N Z ha⟩, fun ⟨P⟩ => ⟨P.clean⟩⟩

/-- Control: the hypotheses of `clean_conditions` can be met. -/
theorem clean_hold : ∃ (W : World) (X : W.Exact), W.Notes ∧
    (∀ {a}, W.Sharp a → Nonempty (Clean X a)) ∧ Nonempty W.Regroup := by
  obtain ⟨W, X, N, G, Z⟩ := OIBridge.Cells.Qu.three_hold
  exact ⟨W, X, N, fun ha => ⟨(G ha).some.clean⟩, Z⟩

end World
end OIBridge.Cells
#print axioms OIBridge.Cells.World.clean_conditions
#print axioms OIBridge.Cells.World.Plain.clean
#print axioms OIBridge.Cells.World.clean_iff_plain
#print axioms OIBridge.Cells.World.clean_hold
