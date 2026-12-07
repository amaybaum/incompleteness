/-
  FinCap3.lean -- record-local kernel file of unit FINCAP-3 (#914).

  Finite-horizon representation without a globally finite observer: R1 (the finite-horizon
  equivalence on an arbitrary visible carrier under window finiteness WF), R1n, N4a-c (one-step
  intervention dilation), N2 (readback), W (stochastic inverse under finite forward closure) and
  E1, as targets of the unit plan.

  Check: `lake env lean` (v4.33.0) with the built OIBridge and Mathlib library directories and
  oleans of FINCAP-MIN's `FinCapMin.lean` and FINCAP-2's `FinCap2.lean` on `LEAN_PATH`
  (`comp/verdicts.py` builds them).
-/
import FinCap2

open Finset Real

set_option linter.unusedSectionVars false

namespace FinCap3

open FinCapMin FinCap2 OIBridge.Equivalence OIBridge.FiniteEntropy

/-! ## 1. R1: the finite-horizon equivalence on an arbitrary visible carrier -/

section R1

variable {V : Type} [DecidableEq V] {K : ℕ}

/-- **WF**: a law of `(X_0, ..., X_K)` with finite support. -/
def WF (P : Traj V K → ℝ) : Prop := (∀ τ, 0 ≤ P τ) ∧ HasSum P 1 ∧ (Function.support P).Finite

/-- The visible trajectory of a state under a bijection of `V × H`. -/
def vtraj {H : Type} (φ : Equiv.Perm (V × H)) (s : V × H) : Traj V K :=
  fun k => ((φ ^ (k : ℕ)) s).1

/-- **(D) on `V`**: the visible law of a bijection of `V × H`, `H` finite, from an initial law
supported on a finite set `S`. -/
def GRev (P : Traj V K → ℝ) : Prop :=
  ∃ (H : Type) (_ : Fintype H) (φ : Equiv.Perm (V × H)) (S : Finset (V × H)) (μ : V × H → ℝ),
    (∀ s, 0 ≤ μ s) ∧ ∑ s ∈ S, μ s = 1 ∧ ∀ τ, P τ = ∑ s ∈ S, if vtraj φ s = τ then μ s else 0

/-- **(Q_fb) read into `V`**: the fixed-basis Born law of a finite unitary system `Q`, whose
outcome labels in a finite alphabet `W` are read into `V` by a map `ι`. -/
def GQfb (P : Traj V K → ℝ) : Prop :=
  ∃ (W : Type) (_ : Fintype W) (_ : DecidableEq W) (ι : W → V) (Q : QfbReal W K),
    Q.IsLaw ∧ ∀ τ, P τ = ∑ σ, if (fun k => ι (σ k)) = τ then Q.law σ else 0

/-- A finite combination of trajectories with weights summing to one is a WF law. -/
theorem wf_push {ι : Type*} (S : Finset ι) (f : ι → Traj V K) (c : ι → ℝ) (h0 : ∀ i, 0 ≤ c i)
    (h1 : ∑ i ∈ S, c i = 1) : WF (fun τ => ∑ i ∈ S, if f i = τ then c i else 0) := by
  refine ⟨fun τ => sum_nonneg fun i _ => by split_ifs; exacts [h0 i, le_rfl], h1 ▸ hasSum_sum
    fun i _ => ?_, (S.finite_toSet.image f).subset fun τ hτ => ?_⟩
  · convert hasSum_ite_eq (f i) (c i) using 1
    funext τ; by_cases h : f i = τ <;> simp [h, Ne.symm]
  · by_contra hn
    exact hτ (sum_eq_zero fun i hi => if_neg fun h => hn ⟨i, hi, h⟩)

/-- **R1, ⇐ (D).** -/
theorem grev_wf {P : Traj V K → ℝ} (h : GRev P) : WF P := by
  obtain ⟨H, _, φ, S, μ, h0, h1, hP⟩ := h; rw [show P = _ from funext hP]; exact wf_push S _ μ h0 h1

/-- **R1, ⇐ (Q_fb).** -/
theorem gqfb_wf {P : Traj V K → ℝ} (h : GQfb P) : WF P := by
  obtain ⟨W, _, _, ι, Q, hQ, hP⟩ := h; have hS := Qfb_imp_S Q.law ⟨Q, hQ, rfl⟩
  rw [show P = _ from funext hP]; exact wf_push univ _ _ hS.1 hS.2

theorem transport_pow {α X : Type*} (e : α ↪ X) (pm : Equiv.Perm α) (n : ℕ) (a : α) :
    (transport e pm ^ n) (e a) = e ((pm ^ n) a) := by
  induction n generalizing a with
  | zero => simp
  | succ n ih => rw [pow_succ, Equiv.Perm.mul_apply, transport_apply, ih, ← Equiv.Perm.mul_apply,
      ← pow_succ]

/-- **R1, ⇒.** A WF law is in (D) and in (Q_fb) on `V`: the kernel equivalence on the window
alphabet `W` (`t4_restrict`), extended by the identity off `W × H` (`transport`). -/
theorem wf_r1 {P : Traj V K → ℝ} (h : WF P) : GRev P ∧ GQfb P := by
  classical
  obtain ⟨h0, h1, hf⟩ := h
  set W : Finset V := hf.toFinset.biUnion fun τ => univ.image τ
  have hsupp : ∀ τ, P τ ≠ 0 → ∀ k, τ k ∈ W := fun τ hτ k =>
    mem_biUnion.2 ⟨τ, hf.mem_toFinset.2 hτ, mem_image_of_mem τ (mem_univ k)⟩
  obtain ⟨⟨-, hD, hQ⟩, hres⟩ := t4_restrict P W h0 h1 hsupp
  have hpush : ∀ τ, P τ = marg (fun σ : Traj W K => P fun k => σ k) (fun σ k => (σ k : V)) τ := by
    intro τ; simp only [marg, sum_filter]; rw [hres τ]; split_ifs with hτ
    · rw [sum_eq_single (fun k => ⟨τ k, hτ k⟩) (fun σ _ hσ => if_neg fun h =>
        hσ (funext fun k => Subtype.ext (congrFun h k))) (by simp), if_pos rfl]
    · exact (sum_eq_zero fun σ _ => if_neg fun (h : (fun k => (σ k : V)) = τ) =>
        hτ fun k => congrFun h k ▸ (σ k).2).symm
  obtain ⟨Q, hQl, hQe⟩ := hQ
  obtain ⟨R, ⟨hR0, hR1⟩, hRe⟩ := hD
  refine ⟨?_, ⟨W, inferInstance, inferInstance, Subtype.val, Q, hQl, fun τ => by
    rw [hpush τ, ← hQe]; simp only [marg, sum_filter]⟩⟩
  let e : W × R.Hid ↪ V × R.Hid := (Function.Embedding.subtype _).prodMap (.refl _)
  have hv : ∀ s, vtraj (transport e R.step) (e s) = fun k => ((R.traj s k : W) : V) := fun s => by
    funext k; show ((transport e R.step ^ (k : ℕ)) (e s)).1 = _
    rw [transport_pow]; simp [RevReal.traj, RevReal.states, Equiv.Perm.iterate_eq_pow, e]
  refine ⟨R.Hid, inferInstance, transport e R.step, univ.map e, Function.extend e R.init 0,
    fun s => ?_, ?_, fun τ => ?_⟩
  · by_cases hs : ∃ a, e a = s
    · obtain ⟨a, rfl⟩ := hs; rw [e.injective.extend_apply]; exact hR0 a
    · rw [Function.extend_apply' _ _ _ hs]; exact le_rfl
  · simp [sum_map, e.injective.extend_apply, hR1]
  · rw [hpush τ, ← hRe, RevReal.law, sum_map]
    simp only [marg, sum_filter]
    rw [sum_congr rfl fun σ _ => (show _ = ∑ s, if (fun k => (σ k : V)) = τ then
      (if R.traj s = σ then R.init s else 0) else 0 by split_ifs <;> simp), sum_comm]
    refine sum_congr rfl fun s _ => ?_
    rw [sum_eq_single (R.traj s) (fun σ _ hσ => by simp [Ne.symm hσ]) (by simp)]
    simp [hv, e.injective.extend_apply]

/-- **R1.** On any visible carrier and horizon, WF, (D) on `V` and (Q_fb) read into `V` coincide.
Directions: `wf_r1`; `grev_wf`; `gqfb_wf`. -/
theorem r1 (P : Traj V K → ℝ) : (WF P ↔ GRev P) ∧ (GRev P ↔ GQfb P) ∧ (GQfb P ↔ WF P) :=
  ⟨⟨fun h => (wf_r1 h).1, grev_wf⟩, ⟨fun h => (wf_r1 (grev_wf h)).2,
    fun h => (wf_r1 (gqfb_wf h)).1⟩, ⟨gqfb_wf, fun h => (wf_r1 h).2⟩⟩

/-! ### R1n: WF cannot be weakened to FC3e within finite-`H` realizations -/

/-- **R1n at `K = 0`.** S4 satisfies FC3e (`s4`); no finite readout gives the geometric law
(`t4_fails_fc3e`); the law is neither in (Q_fb) nor in (D) on `ℕ` (R1 ⇐). -/
theorem r1n_k0 : FC3e S4 ∧ (∀ (Ω : Type) [Fintype Ω] (w : Ω → ℝ) (r : Ω → ℕ),
      ¬ ∀ n, ∑ ω ∈ univ.filter (fun ω => r ω = n), w ω = geom n) ∧
      ¬ GQfb (fun τ : Traj ℕ 0 => geom (τ 0)) ∧ ¬ GRev (fun τ : Traj ℕ 0 => geom (τ 0)) := by
  have hn : ¬ WF (fun τ : Traj ℕ 0 => geom (τ 0)) := fun h => Set.infinite_univ (α := ℕ)
    ((h.2.2.image fun τ => τ 0).subset fun n _ => ⟨fun _ => n, by simp [geom], rfl⟩)
  exact ⟨s4.1, fun Ω _ w r => t4_fails_fc3e w r, fun h => hn (gqfb_wf h), fun h => hn (grev_wf h)⟩

/-- The `K = 1` law: `X_0 = 0`, `X_1` geometric. -/
noncomputable def Pg : Traj ℕ 1 → ℝ := fun τ => if τ 0 = 0 then geom (τ 1) else 0

/-- `Pg` is a law, `X_1` has the geometric law, its marginal process `(δ_0, geom, ...)` satisfies
FC3e, and `Pg` is not WF. -/
theorem pg_law : HasSum Pg 1 ∧ (∀ n, HasSum (fun τ => if τ 1 = n then Pg τ else 0) (geom n)) ∧
    FC3e ({fun t => if t = 0 then pt 0 else geom} : Set (Proc ℕ)) ∧ ¬ WF Pg := by
  let j : ℕ → Traj ℕ 1 := fun n => (Fin.cons 0 fun _ => n : Traj ℕ 1)
  have hj : Function.Injective j := fun a b h => by simpa [j] using congrFun h 1
  have hz : ∀ f : Traj ℕ 1 → ℝ, (∀ τ, τ 0 ≠ 0 → f τ = 0) → ∀ τ ∉ Set.range j, f τ = 0 :=
    fun f hf τ hτ => hf τ fun h0 => hτ ⟨τ 1, funext fun k => by fin_cases k <;> simp [j, h0]⟩
  refine ⟨(hj.hasSum_iff (hz Pg fun τ h => if_neg h)).1 ?_, fun n =>
    (hj.hasSum_iff (hz _ fun τ h => by simp [Pg, h])).1 ?_, ⟨2 * Real.log 2, fun μ hμ t => ?_⟩,
    fun h => Set.infinite_univ (α := ℕ) ((h.2.2.image fun τ => τ 1).subset fun n _ =>
      ⟨j n, by simp [Pg, j, geom], by simp [j]⟩)⟩
  · simpa [j, Pg, Function.comp_def] using geom_law.2
  · convert hasSum_ite_eq n (geom n) using 1; funext m; by_cases h : m = n <;> simp [j, Pg, h]
  · rw [Set.mem_singleton_iff.1 hμ]; dsimp only; split_ifs
    · exact ⟨(pt_ent 0).1, (pt_ent 0).2 ▸ by positivity⟩
    · exact ⟨geom_ent.summable, by unfold ent; rw [geom_ent.tsum_eq]⟩

/-- **R1n at `K = 1`.** No bijection of `ℕ × H` with `H` finite, under any initial law, has
visible law `Pg`: at most `|H|` trajectories leave the visible root `0`. -/
theorem r1n_k1 (H : Type) [Fintype H] (φ : Equiv.Perm (ℕ × H)) (μ : ℕ × H → ℝ) :
    ¬ ∀ τ, Pg τ = ∑' s, if vtraj φ s = τ then μ s else 0 := by
  intro h; apply Set.infinite_univ (α := ℕ)
  refine (Set.finite_range fun x : H => vtraj (K := 1) φ (0, x) 1).subset fun n _ => ?_
  let v : Traj ℕ 1 := Fin.cons 0 fun _ => n
  have hne : Pg v ≠ 0 := by simp [v, Pg, geom]
  obtain ⟨s, hs⟩ : ∃ s, (if vtraj φ s = v then μ s else 0) ≠ 0 := by
    by_contra hc; push Not at hc; exact hne (by rw [h]; simp only [hc, tsum_zero])
  have hs' : vtraj φ s = v := by by_contra c; exact hs (if_neg c)
  have h0 : s.1 = 0 := by simpa [vtraj, v] using congrFun hs' 0
  exact ⟨s.2, by dsimp only; rw [show ((0 : ℕ), s.2) = s from Prod.ext h0.symm rfl, hs']; rfl⟩

/-- **R1n countercontrol.** With `H = ℕ`, the coordinate swap under `δ_0 ⊗ geom` has law `Pg`. -/
theorem r1n_ctrl (τ : Traj ℕ 1) : Pg τ =
    ∑' s, if vtraj (Equiv.prodComm ℕ ℕ) s = τ then (if s.1 = 0 then geom s.2 else 0) else 0 := by
  have hv : ∀ s : ℕ × ℕ, vtraj (K := 1) (Equiv.prodComm ℕ ℕ) s =
    (Fin.cons s.1 fun _ => s.2 : Traj ℕ 1) := fun s => by funext k; fin_cases k <;> simp [vtraj]
  rw [tsum_eq_single (τ 0, τ 1) fun s hs => if_neg fun h => hs (by simp [← h, hv]),
    if_pos (by rw [hv]; funext k; fin_cases k <;> rfl)]; rfl

end R1

/-! ## 2. N4: one-step intervention dilation on an arbitrary visible carrier -/

section N4

variable {V : Type} [DecidableEq V]

/-- The law of `X_1` from `X_0 = x`: intervention `I`, then the bijection `φ`, hidden prior `μ`.
Under the initial law `P_0 ⊗ μ`, `P(X_0 = x, X_1 = y) = P_0 x * step1 φ I μ x y`. -/
noncomputable def step1 {H : Type} [Fintype H] (φ I : Equiv.Perm (V × H)) (μ : H → ℝ) (x y : V) :
    ℝ := ∑ h, if (φ (I (x, h))).1 = y then μ h else 0

/-- The marginal of one coordinate of a product law on a finite product. -/
theorem prod_marg {C U : Type} [Fintype C] [DecidableEq C] [Fintype U] [DecidableEq U]
    (f : C → U → ℝ) (hf : ∀ c, ∑ w, f c w = 1) (c₀ : C) (g : U → ℝ) :
    ∑ u : C → U, g (u c₀) * ∏ c, f c (u c) = ∑ w, g w * f c₀ w := by
  have h1 : ∀ u : C → U, g (u c₀) * ∏ c, f c (u c) =
      ∏ c, (if c = c₀ then g (u c) else 1) * f c (u c) := fun u => by
    rw [prod_mul_distrib, prod_ite_eq' univ c₀, if_pos (mem_univ _)]
  rw [sum_congr rfl fun u _ => h1 u,
    ← Fintype.prod_sum (fun c w => (if c = c₀ then g w else 1) * f c w), prod_congr rfl fun c _ =>
    show ∑ w, (if c = c₀ then g w else 1) * f c w = if c = c₀ then ∑ w, g w * f c w else 1 by
      split_ifs <;> simp [hf c], prod_ite_eq' univ c₀, if_pos (mem_univ _)]

/-- **N4a (intervention dilation, one step, Main's form).** On any visible carrier, a finite
action alphabet, an initial law `P_0` and one-step conditionals `T a x` supported in one finite
window `W` (equivalently: `P_0` and the finitely many conditionals are WF) have one realization
by a bijection `φ` and bijections `I a` of `V × H`, `H` finite, with initial law `P_0 ⊗ μ` for one
fixed prior `μ`. -/
theorem n4a {A : Type} [Fintype A] [DecidableEq A] (P0 : V → ℝ) (T : A → V → V → ℝ)
    (W : Finset V) (hP0 : ∀ x ∉ W, P0 x = 0) (hT : ∀ a x, P0 x ≠ 0 →
      (∀ y, 0 ≤ T a x y) ∧ (∀ y ∉ W, T a x y = 0) ∧ ∑ y ∈ W, T a x y = 1) :
    ∃ (H : Type) (_ : Fintype H) (φ : Equiv.Perm (V × H)) (I : A → Equiv.Perm (V × H))
      (μ : H → ℝ), (∀ h, 0 ≤ μ h) ∧ ∑ h, μ h = 1 ∧
        ∀ a x y, P0 x * step1 φ (I a) μ x y = P0 x * T a x y := by
  classical
  let W0 := W.filter (P0 · ≠ 0)
  have hW : ∀ x ∈ W0, x ∈ W := fun x hx => (mem_filter.1 hx).1
  let C := W0 × A
  let H := (C → W) × Option A × Option W
  let f : C → W → ℝ := fun c w => T c.2 c.1 w
  have hf : ∀ c, ∑ w, f c w = 1 := fun c => by
    rw [sum_coe_sort W (T c.2 c.1)]; exact (hT _ _ (mem_filter.1 c.1.2).2).2.2
  let μ : H → ℝ := fun h => if h.2 = (none, none) then ∏ c, f c (h.1 c) else 0
  let inp : C × (C → W) → W × H := fun q => (⟨q.1.1, hW _ q.1.1.2⟩, q.2, some q.1.2, none)
  let out : C × (C → W) → W × H := fun q => (q.2 q.1, q.2, some q.1.2, some ⟨q.1.1, hW _ q.1.1.2⟩)
  have hin : Function.Injective inp := fun p q h => Prod.ext (Prod.ext (Subtype.ext
    (congrArg (fun z : W × H => (z.1 : V)) h)) (Option.some.inj (congrArg (·.2.2.1) h)))
    (congrArg (·.2.1) h)
  have hout : Set.InjOn (Function.extend inp out id) ↑(univ.image inp) := by
    simp only [coe_image, coe_univ, Set.image_univ]
    rintro _ ⟨p, rfl⟩ _ ⟨q, rfl⟩ h
    simp only [hin.extend_apply] at h
    have hx := congrArg (fun z => z.2.2.2.map Subtype.val) h; simp only [out, Option.map_some] at hx
    rw [show p = q from Prod.ext (Prod.ext (Subtype.ext (Option.some.inj hx))
      (Option.some.inj (congrArg (·.2.2.1) h))) (congrArg (·.2.1) h)]
  obtain ⟨σ, hσ⟩ := exists_perm_extending _ _ hout
  let e : W × H ↪ V × H := (Function.Embedding.subtype _).prodMap (.refl _)
  let I : A → Equiv.Perm (V × H) := fun a =>
    (Equiv.refl V).prodCongr ((Equiv.refl _).prodCongr
      ((Equiv.swap none (some a)).prodCongr (.refl _)))
  refine ⟨H, inferInstance, transport e σ, I, μ, fun h => ?_, ?_, fun a x y => ?_⟩
  · simp only [μ]; split_ifs
    exacts [prod_nonneg fun c _ => (hT _ _ (mem_filter.1 c.1.2).2).1 _, le_rfl]
  · rw [Fintype.sum_prod_type, ← show ∏ c, ∑ w, f c w = 1 from prod_eq_one fun c _ => hf c,
      Fintype.prod_sum f]
    exact sum_congr rfl fun u _ => by
      rw [Fintype.sum_eq_single (none, none) fun m hm => by simp [μ, hm]]; simp [μ]
  by_cases hx : P0 x = 0
  · simp [hx]
  congr 1
  have hx0 : x ∈ W0 := mem_filter.2 ⟨by by_contra h; exact hx (hP0 x h), hx⟩
  have hφ : ∀ u, (transport e σ (I a (x, u, none, none))).1 = (u (⟨x, hx0⟩, a) : V) := fun u => by
    have : I a (x, u, none, none) = e (inp ((⟨x, hx0⟩, a), u)) := by
      simp only [I, Equiv.prodCongr_apply, Prod.map, Equiv.refl_apply]; rfl
    rw [this, transport_apply, hσ _ (mem_image_of_mem _ (mem_univ _)), hin.extend_apply]; rfl
  rw [step1, Fintype.sum_prod_type, sum_congr rfl fun u _ => Fintype.sum_eq_single (none, none)
    fun m hm => by simp [μ, hm]]
  simp only [μ, if_true, hφ]
  rw [show (∑ u : C → W, if ((u (⟨x, hx0⟩, a) : W) : V) = y then ∏ c, f c (u c) else 0) =
    ∑ u : C → W, (fun w : W => if (w : V) = y then (1 : ℝ) else 0) (u (⟨x, hx0⟩, a)) *
      ∏ c, f c (u c) by simp [ite_mul],
    prod_marg f hf _ (fun w : W => if (w : V) = y then 1 else 0)]
  by_cases hy : y ∈ W
  · rw [sum_eq_single ⟨y, hy⟩ (fun w _ hw => by simp [Subtype.ext_iff.not.1 hw]) (by simp)]
    simp [f]
  · rw [(hT a x hx).2.1 y hy]; exact sum_eq_zero fun w _ => by simp [show (w : V) ≠ y from
      fun h => hy (h ▸ w.2)]

/-- **N4b.** WF is necessary within finite-`H` realizations: with one action, `P_0 = δ_0` and the
geometric conditional, any finite-`H` realization would give `Pg` (R1n, `r1n_k1`, reused). -/
theorem n4b (H : Type) [Fintype H] (φ I : Equiv.Perm (ℕ × H)) (μ : H → ℝ) :
    ¬ ∀ y, step1 φ I μ 0 y = geom y := by
  classical
  intro h
  refine r1n_k1 H (I.trans φ) (fun s => if s.1 = 0 then μ s.2 else 0) fun τ => ?_
  have hv : ∀ x, vtraj (K := 1) (I.trans φ) ((0 : ℕ), x) = τ ↔ τ 0 = 0 ∧ (φ (I (0, x))).1 = τ 1 :=
    fun x => by rw [funext_iff, Fin.forall_fin_two]; simp [vtraj, eq_comm]
  rw [tsum_eq_sum (s := univ.image fun x => ((0 : ℕ), x)) fun s hs => by
    rcases s with ⟨v, x⟩; by_cases hv0 : v = 0
    · subst hv0; exact absurd (mem_image_of_mem _ (mem_univ x)) hs
    · simp [hv0], sum_image fun x _ y _ hxy => (Prod.mk.inj hxy).2]
  by_cases h0 : τ 0 = 0
  · rw [Pg, if_pos h0, ← h, step1]; simp [hv, h0]
  · simp [Pg, h0, hv]

/-- **N4c.** On a finite carrier, with one prior and one bijection `φ`, an arbitrary action family
realizes only finitely many distinct one-step laws. -/
theorem n4c [Fintype V] {H α : Type} [Fintype H] [DecidableEq H] (φ : Equiv.Perm (V × H))
    (μ : H → ℝ) (I : α → Equiv.Perm (V × H)) : (Set.range fun a => step1 φ (I a) μ).Finite :=
  (Set.finite_range fun ψ : Equiv.Perm (V × H) => step1 φ ψ μ).subset
    (Set.range_comp_subset_range I fun ψ => step1 φ ψ μ)

/-- The laws `L n` on `Bool`: `true` with probability `1/(n+2)`. -/
noncomputable def L (n : ℕ) : Bool → ℝ := fun y => if y then 1 / (n + 2) else 1 - 1 / (n + 2)

/-- **N4c countermodel.** The action alphabet `ℕ` with the pairwise distinct laws `L n` from
`X_0 = false` has no realization on a finite carrier. -/
theorem n4c_ctr {H : Type} [Fintype H] [DecidableEq H] (φ : Equiv.Perm (Bool × H)) (μ : H → ℝ)
    (I : ℕ → Equiv.Perm (Bool × H)) : ¬ ∀ n y, step1 φ (I n) μ false y = L n y := by
  intro h
  refine Set.infinite_range_of_injective (f := L) (fun m n hmn => ?_) (((n4c φ μ I).image
    fun F => F false).subset ?_)
  · have := congrFun hmn true; simp only [L, if_true] at this; field_simp at this
    exact_mod_cast (by linarith : (m : ℝ) = n)
  · rintro _ ⟨n, rfl⟩; exact ⟨_, ⟨n, rfl⟩, funext (h n)⟩

/-- **N4c control.** With all action-indexed laws equal, any action alphabet, `ℕ` included, is
served by one finite realization with `I a = I_0` for every `a` (N4a with one action). -/
theorem n4c_ctrl (P0 : V → ℝ) (T : V → V → ℝ) (W : Finset V) (hP0 : ∀ x ∉ W, P0 x = 0)
    (hT : ∀ x, P0 x ≠ 0 → (∀ y, 0 ≤ T x y) ∧ (∀ y ∉ W, T x y = 0) ∧ ∑ y ∈ W, T x y = 1) :
    ∃ (H : Type) (_ : Fintype H) (φ I₀ : Equiv.Perm (V × H)) (μ : H → ℝ), (∀ h, 0 ≤ μ h) ∧
      ∑ h, μ h = 1 ∧ ∀ (a : ℕ) x y, P0 x * step1 φ ((fun _ => I₀) a) μ x y = P0 x * T x y := by
  obtain ⟨H, _, φ, I, μ, h0, h1, h⟩ := n4a (A := Unit) P0 (fun _ => T) W hP0 fun _ => hT
  exact ⟨H, inferInstance, φ, I (), μ, h0, h1, fun _ => h ()⟩

end N4

end FinCap3

#print axioms FinCap3.r1
#print axioms FinCap3.r1n_k0
#print axioms FinCap3.pg_law
#print axioms FinCap3.r1n_k1
#print axioms FinCap3.r1n_ctrl
#print axioms FinCap3.n4a
#print axioms FinCap3.n4b
#print axioms FinCap3.n4c
#print axioms FinCap3.n4c_ctr
#print axioms FinCap3.n4c_ctrl
