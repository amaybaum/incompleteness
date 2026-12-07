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
import Mathlib.Analysis.Complex.ExponentialBounds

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

/-! ## 3. N2: the readback lemma on arbitrary alphabets -/

section N2

/-- The pointwise Pinsker step in `t = x/y`: `3(t-1)^2 ≤ 2(t+2)(t log t - t + 1)` for `t > 0`.
With `m t = (t+1) log t - 2(t-1)`, the difference `k` has `k' = 4m`, and
`m' = log t + 1/t - 1 ≥ 0`. -/
theorem pin_t {t : ℝ} (ht : 0 < t) : 3 * (t - 1) ^ 2 ≤ 2 * (t + 2) * (t * log t - t + 1) := by
  let m : ℝ → ℝ := fun t => (t + 1) * log t - 2 * (t - 1)
  let k : ℝ → ℝ := fun t => 2 * (t + 2) * (t * log t - t + 1) - 3 * (t - 1) ^ 2
  have dm : ∀ x, 0 < x → HasDerivAt m (log x + (x + 1) / x - 2) x := fun x hx => by
    exact ((((hasDerivAt_id x).add_const 1).mul (hasDerivAt_log hx.ne')).sub
      (((hasDerivAt_id x).sub_const 1).const_mul 2)).congr_deriv (by simp; field_simp)
  have dk : ∀ x, 0 < x → HasDerivAt k (4 * m x) x := fun x hx => by
    have h1 : HasDerivAt (fun t => t * log t - t + 1) (log x) x := by
      exact ((((hasDerivAt_id x).mul (hasDerivAt_log hx.ne')).sub (hasDerivAt_id x)).add_const
        1).congr_deriv (by simp [hx.ne'])
    exact (((((hasDerivAt_id x).add_const 2).const_mul 2).mul h1).sub
      ((((hasDerivAt_id x).sub_const 1).pow 2).const_mul 3)).congr_deriv (by simp [m]; ring)
  have hm : MonotoneOn m (Set.Ioi 0) := monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ioi 0)
    (fun x hx => (dm x hx).continuousAt.continuousWithinAt)
    (fun x hx => (dm x (by simpa using hx)).hasDerivWithinAt) fun x hx => by
      have hx : 0 < x := by simpa using hx
      have := one_sub_inv_le_log_of_pos hx
      rw [add_div, div_self hx.ne', one_div]; linarith
  have hm1 : m 1 = 0 := by simp [m]
  have hk1 : k 1 = 0 := by simp [k]
  rcases le_total 1 t with h | h
  · have := monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici 1) (fun x hx =>
      (dk x (by simp at hx; linarith)).continuousAt.continuousWithinAt)
      (fun x hx => (dk x (by simp at hx; linarith)).hasDerivWithinAt) (fun x hx => by
        simp at hx; nlinarith [hm (by simp : (1 : ℝ) ∈ Set.Ioi 0) (by simp; linarith : x ∈ _)
          hx.le]) (Set.self_mem_Ici) h h
    simp only [k, hk1] at this ⊢; simp at this; linarith
  · have := antitoneOn_of_hasDerivWithinAt_nonpos (convex_Ioc 0 1) (fun x hx =>
      (dk x hx.1).continuousAt.continuousWithinAt)
      (fun x hx => (dk x (by simp at hx; exact hx.1)).hasDerivWithinAt) (fun x hx => by
        simp at hx; nlinarith [hm (by simp; exact hx.1 : x ∈ Set.Ioi 0)
          (by simp : (1 : ℝ) ∈ Set.Ioi 0) hx.2.le]) ⟨ht, h⟩ ⟨one_pos, le_rfl⟩ h
    simp only [k] at this; simp at this; linarith

/-- **Pointwise Pinsker bound.** `3(x-y)^2 / (2(x+2y)) ≤ x log(x/y) - x + y` for `x, y ≥ 0` with
`y > 0` wherever `x > 0`. -/
theorem pin_pt {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (hxy : 0 < x → 0 < y) :
    3 * (x - y) ^ 2 / (2 * (x + 2 * y)) ≤ x * log (x / y) - x + y := by
  rcases hy.eq_or_lt with rfl | hy
  · obtain rfl : x = 0 := by by_contra h; exact lt_irrefl _ (hxy (lt_of_le_of_ne hx (Ne.symm h)))
    simp
  rcases hx.eq_or_lt with rfl | hx
  · rw [div_le_iff₀ (by positivity)]; simp; nlinarith
  have h := pin_t (div_pos hx hy)
  rw [div_le_iff₀ (by positivity)]
  have e : x * log (x / y) - x + y = y * (x / y * log (x / y) - x / y + 1) := by field_simp
  have e2 : x - y = y * (x / y - 1) := by field_simp
  have e3 : x + 2 * y = y * (x / y + 2) := by field_simp
  rw [e, e2, e3]; nlinarith [mul_pos hy hy]

variable {α β γ : Type*} [Fintype α] [Fintype β] [Fintype γ] [DecidableEq α] [DecidableEq β]
  [DecidableEq γ]

/-- The conditionally independent law `q(a,b,c) = p(a,b) p(c,b) / p(b)`. -/
noncomputable def qci (J : α × β × γ → ℝ) (s : α × β × γ) : ℝ :=
  mAB J (s.1, s.2.1) * mCB J (s.2.2, s.2.1) / mB J s.2.1

theorem marg_pos {J : α × β × γ → ℝ} (h0 : ∀ s, 0 ≤ J s) {s : α × β × γ} (h : 0 < J s) :
    0 < mAB J (s.1, s.2.1) ∧ 0 < mCB J (s.2.2, s.2.1) ∧ 0 < mB J s.2.1 := by
  rw [mAB_apply, mCB_apply, mB_apply]
  exact ⟨h.trans_le (single_le_sum (fun c _ => h0 (s.1, s.2.1, c)) (mem_univ s.2.2)),
    h.trans_le (single_le_sum (fun a _ => h0 (a, s.2.1, s.2.2)) (mem_univ s.1)),
    h.trans_le ((single_le_sum (fun c _ => h0 (s.1, s.2.1, c)) (mem_univ s.2.2)).trans
      (single_le_sum (fun a _ => sum_nonneg fun c _ => h0 (a, s.2.1, c)) (mem_univ s.1)))⟩

/-- **The mixture-divergence identity.** `I(A; C | B) = Σ_s [p log(p/q) - p + q]`, a sum of
nonnegative terms. -/
theorem cmi3_eq (J : α × β × γ → ℝ) (h0 : ∀ s, 0 ≤ J s) (h1 : ∑ s, J s = 1) :
    cmi3 J = ∑ s, (J s * log (J s / qci J s) - J s + qci J s) := by
  have hq : ∑ s, qci J s = 1 := by
    rw [← h1, ← sum_marg J (fun s => s.2.1)]
    simp only [Fintype.sum_prod_type, qci]
    rw [sum_comm]; refine sum_congr rfl fun b _ => ?_
    simp_rw [← sum_div, ← mul_sum, sum_mCB, ← sum_mul, sum_mAB, mul_self_div_self]
  have hlog : ∀ s, J s * log (J s / qci J s) = J s * log (J s) - J s * log (mAB J (s.1, s.2.1))
      - J s * log (mCB J (s.2.2, s.2.1)) + J s * log (mB J s.2.1) := fun s => by
    rcases (h0 s).eq_or_lt with h | h
    · simp [← h]
    obtain ⟨ha, hc, hb⟩ := marg_pos h0 h
    rw [qci, log_div h.ne' (by positivity), log_div (by positivity) hb.ne',
      log_mul ha.ne' hc.ne']; ring
  simp only [sum_add_distrib, sum_sub_distrib, hlog, hq, h1]
  rw [sum_mul_comp J (fun s => (s.1, s.2.1)) (fun x => log (mAB J x)),
    sum_mul_comp J (fun s => (s.2.2, s.2.1)) (fun x => log (mCB J x)),
    sum_mul_comp J (fun s => s.2.1) (fun x => log (mB J x)), sum_mul_log_eq_neg_entropy,
    sum_mul_log_eq_neg_entropy, sum_mul_log_eq_neg_entropy, sum_mul_log_eq_neg_entropy, cmi3]
  ring

/-- **N2 on finite alphabets (the readback lemma, in nats).** Two histories `a₁ ≠ a₂` with a
common present `b`, each of weight at least `p₀`, whose next-step laws are at total-variation
distance at least `δ` (L1 distance at least `2δ`), give `I(A; C | B) ≥ p₀ δ^2`. -/
theorem n2_cmi3 (J : α × β × γ → ℝ) (h0 : ∀ s, 0 ≤ J s) (h1 : ∑ s, J s = 1) {a₁ a₂ : α}
    (hne : a₁ ≠ a₂) (b : β) {p₀ δ : ℝ} (hp : 0 < p₀) (hδ : 0 ≤ δ) (hw₁ : p₀ ≤ mAB J (a₁, b))
    (hw₂ : p₀ ≤ mAB J (a₂, b))
    (htv : 2 * δ ≤ ∑ c, |J (a₁, b, c) / mAB J (a₁, b) - J (a₂, b, c) / mAB J (a₂, b)|) :
    p₀ * δ ^ 2 ≤ cmi3 J := by
  have hqn : ∀ s, 0 ≤ qci J s := fun s => div_nonneg (mul_nonneg (marg_nonneg h0 _ _)
    (marg_nonneg h0 _ _)) (marg_nonneg h0 _ _)
  let T := fun s => J s * log (J s / qci J s) - J s + qci J s
  have hT : ∀ s, 3 * (J s - qci J s) ^ 2 / (2 * (J s + 2 * qci J s)) ≤ T s := fun s =>
    pin_pt (h0 s) (hqn s) fun h => by
      obtain ⟨ha, hc, hb⟩ := marg_pos h0 h; exact div_pos (mul_pos ha hc) hb
  have hTn : ∀ s, 0 ≤ T s := fun s => le_trans (div_nonneg (by positivity)
    (by linarith [h0 s, hqn s])) (hT s)
  let X := fun a => ∑ c, |J (a, b, c) / mAB J (a, b) - mCB J (c, b) / mB J b|
  have blk : ∀ a, 0 < mAB J (a, b) → mAB J (a, b) * X a ^ 2 / 2 ≤ ∑ c, T (a, b, c) := by
    intro a hw
    have hb : mAB J (a, b) ≤ mB J b := by
      rw [← sum_mAB J b]
      exact single_le_sum (f := fun a' => mAB J (a', b)) (fun _ _ => marg_nonneg h0 _ _)
        (mem_univ a)
    have hbp : 0 < mB J b := hw.trans_le hb
    have hd : ∀ c, J (a, b, c) - qci J (a, b, c) =
        mAB J (a, b) * (J (a, b, c) / mAB J (a, b) - mCB J (c, b) / mB J b) := fun c => by
      simp only [qci]; field_simp
    have hS : ∑ c, |J (a, b, c) - qci J (a, b, c)| = mAB J (a, b) * X a := by
      simp only [X, hd, abs_mul, abs_of_pos hw, mul_sum]
    have h3 : ∑ c, (J (a, b, c) + 2 * qci J (a, b, c)) = 3 * mAB J (a, b) := by
      simp only [sum_add_distrib, ← mul_sum, qci, ← sum_div, sum_mCB, ← mAB_apply]
      field_simp; ring
    let F := univ.filter fun c => 0 < J (a, b, c) + 2 * qci J (a, b, c)
    have hz : ∀ c ∉ F, J (a, b, c) = 0 ∧ qci J (a, b, c) = 0 := fun c hc => by
      simp only [F, mem_filter, mem_univ, true_and, not_lt] at hc
      constructor <;> linarith [h0 (a, b, c), hqn (a, b, c)]
    have hsed := sq_sum_div_le_sum_sq_div F (fun c => |J (a, b, c) - qci J (a, b, c)|)
      (g := fun c => J (a, b, c) + 2 * qci J (a, b, c)) fun c hc => (mem_filter.1 hc).2
    rw [sum_subset (subset_univ F) fun c _ hc => by simp [(hz c hc).1, (hz c hc).2], hS,
      sum_subset (subset_univ F) fun c _ hc => by simp [(hz c hc).1, (hz c hc).2], h3] at hsed
    calc mAB J (a, b) * X a ^ 2 / 2 = 3 / 2 * ((mAB J (a, b) * X a) ^ 2 / (3 * mAB J (a, b))) := by
          field_simp
      _ ≤ 3 / 2 * ∑ c ∈ F, |J (a, b, c) - qci J (a, b, c)| ^ 2 / (J (a, b, c) +
          2 * qci J (a, b, c)) := by gcongr
      _ ≤ ∑ c, T (a, b, c) := by
          rw [mul_sum]; refine (sum_le_sum_of_subset_of_nonneg (subset_univ F)
            fun c _ _ => mul_nonneg (by norm_num) (div_nonneg (sq_nonneg _)
              (by linarith [h0 (a, b, c), hqn (a, b, c)]))).trans
              (sum_le_sum fun c _ => le_trans (le_of_eq ?_) (hT _))
          rw [sq_abs, mul_comm 2, ← div_div]; ring
  have htri : 2 * δ ≤ X a₁ + X a₂ := htv.trans (by
    rw [← sum_add_distrib]; exact sum_le_sum fun c _ => by
      rw [abs_sub_comm (J (a₂, b, c) / _)]; exact abs_sub_le _ _ _)
  have hX : ∀ a, 0 ≤ X a := fun a => sum_nonneg fun c _ => abs_nonneg _
  have hsum : ∑ c, T (a₁, b, c) + ∑ c, T (a₂, b, c) ≤ ∑ s, T s := by
    rw [Fintype.sum_prod_type]
    refine le_trans (add_le_add ?_ ?_) (add_le_sum (f := fun a => ∑ x : β × γ, T (a, x))
      (fun a _ => sum_nonneg fun x _ => hTn _) (mem_univ a₁) (mem_univ a₂) hne) <;>
    · rw [Fintype.sum_prod_type]
      exact single_le_sum (f := fun b' => ∑ c, T (_, b', c)) (fun b' _ => sum_nonneg fun c _ =>
        hTn _) (mem_univ b)
  have e1 := blk a₁ (hp.trans_le hw₁)
  have e2 := blk a₂ (hp.trans_le hw₂)
  rw [cmi3_eq J h0 h1]
  nlinarith [mul_le_mul_of_nonneg_right hw₁ (sq_nonneg (X a₁)), mul_le_mul_of_nonneg_right hw₂
    (sq_nonneg (X a₂)), sq_nonneg (X a₁ - X a₂), mul_nonneg hp.le (sq_nonneg (X a₁ - X a₂)),
    mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by linarith) htri 2) hp.le]

/-- Recoding a variable injectively leaves its law unchanged. -/
theorem marg_inj {σ τ τ' : Type*} [Fintype σ] [DecidableEq τ] [DecidableEq τ'] (w : σ → ℝ)
    (e : σ → τ) {f : τ → τ'} (hf : Function.Injective f) (x : τ) :
    marg w (fun s => f (e s)) (f x) = marg w e x := by
  simp only [marg, hf.eq_iff]

variable {Ω : Type*} [Fintype Ω] [DecidableEq Ω] {α' β' γ' : Type*} [DecidableEq α']
  [DecidableEq β'] [DecidableEq γ']

/-- **N2 (the readback lemma, in nats), arbitrary alphabets.** On a finite sample space with
variables `a, b, c` valued in arbitrary types: two histories `x₁ ≠ x₂` with a common present
`y`, each of weight at least `p₀`, whose next-step laws are at total-variation distance at least
`δ`, give `cmiG ≥ p₀ δ^2`. No finiteness of the alphabets is assumed. -/
theorem n2 (w : Ω → ℝ) (hw0 : ∀ ω, 0 ≤ w ω) (hw1 : ∑ ω, w ω = 1) (a : Ω → α') (b : Ω → β')
    (c : Ω → γ') {x₁ x₂ : α'} (hne : x₁ ≠ x₂) (y : β') {p₀ δ : ℝ} (hp : 0 < p₀) (hδ : 0 ≤ δ)
    (hw₁ : p₀ ≤ marg w (fun ω => (a ω, b ω)) (x₁, y))
    (hw₂ : p₀ ≤ marg w (fun ω => (a ω, b ω)) (x₂, y))
    (htv : 2 * δ ≤ ∑ z ∈ univ.image c, |marg w (fun ω => (a ω, b ω, c ω)) (x₁, y, z) /
      marg w (fun ω => (a ω, b ω)) (x₁, y) - marg w (fun ω => (a ω, b ω, c ω)) (x₂, y, z) /
        marg w (fun ω => (a ω, b ω)) (x₂, y)|) :
    p₀ * δ ^ 2 ≤ cmiG w a b c := by
  have mem : ∀ {x}, 0 < marg w (fun ω => (a ω, b ω)) (x, y) →
      x ∈ univ.image a ∧ y ∈ univ.image b := fun h => by
    obtain ⟨ω, hω, -⟩ := exists_ne_zero_of_sum_ne_zero h.ne'
    obtain ⟨h1, h2⟩ := Prod.mk.inj (mem_filter.1 hω).2
    exact ⟨mem_image.2 ⟨ω, mem_univ _, h1⟩, mem_image.2 ⟨ω, mem_univ _, h2⟩⟩
  obtain ⟨hx₁, hy⟩ := mem (hp.trans_le hw₁)
  obtain ⟨hx₂, -⟩ := mem (hp.trans_le hw₂)
  let J := marg w (fun ω => (cod a ω, cod b ω, cod c ω))
  have eAB : ∀ x (hx : x ∈ univ.image a), mAB J (⟨x, hx⟩, ⟨y, hy⟩) =
      marg w (fun ω => (a ω, b ω)) (x, y) := fun x hx => by
    rw [mAB, marg_marg]
    exact (marg_inj w (fun ω => (cod a ω, cod b ω))
      (Subtype.val_injective.prodMap Subtype.val_injective) (⟨x, hx⟩, ⟨y, hy⟩)).symm
  have eJ : ∀ x (hx : x ∈ univ.image a) (z : Img c), J (⟨x, hx⟩, ⟨y, hy⟩, z) =
      marg w (fun ω => (a ω, b ω, c ω)) (x, y, z.1) := fun x hx z =>
    (marg_inj w (fun ω => (cod a ω, cod b ω, cod c ω))
      (Subtype.val_injective.prodMap (Subtype.val_injective.prodMap Subtype.val_injective))
      (⟨x, hx⟩, ⟨y, hy⟩, z)).symm
  show p₀ * δ ^ 2 ≤ cmi3 J
  refine n2_cmi3 J (marg_nonneg hw0 _) (by rw [sum_marg]; exact hw1) (a₁ := ⟨x₁, hx₁⟩)
    (a₂ := ⟨x₂, hx₂⟩) (fun h => hne (congrArg Subtype.val h)) ⟨y, hy⟩ hp hδ
    (by rw [eAB]; exact hw₁) (by rw [eAB]; exact hw₂) ?_
  simp only [eAB, eJ]
  exact htv.trans_eq (sum_coe_sort (univ.image c) _).symm

end N2

/-! ## 4. W: the stochastic-inverse step under finite forward closure -/

section W

variable {ι : Type*} [DecidableEq ι]

/-- FCR: every state lies in a finite set closed under the support of `A`. -/
def FCR (A : ι → ι → ℝ) : Prop := ∀ i, ∃ S : Finset ι, i ∈ S ∧ ∀ k ∈ S, ∀ j, A k j ≠ 0 → j ∈ S

/-- **W.** On any carrier, stochastic `A`, `B` with `AB = I` and FCR for `A` make `A` a
permutation matrix. -/
theorem w_perm {A B : ι → ι → ℝ} (hA : RowStoch A) (hB : RowStoch B) (hAB : RInv A B)
    (hF : FCR A) : IsPerm A := by
  choose κ hκ using fun i => hasSum_one_ne_zero (hA i).2
  have hinj : Function.Injective κ := fun i i' h => disjoint_rows hA hB hAB (hκ i) (h ▸ hκ i')
  have hsurj : Function.Surjective κ := fun i => by
    obtain ⟨S, hi, hS⟩ := hF i
    have hS' : S.image κ = S := eq_of_subset_of_card_le (fun j hj => by
      obtain ⟨k, hk, rfl⟩ := mem_image.1 hj; exact hS k hk _ (hκ k))
      (card_image_of_injective _ hinj).ge
    obtain ⟨k, -, hk⟩ := mem_image.1 (hS'.symm ▸ hi); exact ⟨k, hk⟩
  have honly : ∀ i k, A i k ≠ 0 → k = κ i := fun i k hk => by
    obtain ⟨i'', rfl⟩ := hsurj k; rw [disjoint_rows hA hB hAB (hκ i'') hk]
  have hone : ∀ i, A i (κ i) = 1 := fun i =>
    (hasSum_single (κ i) (fun k hk => by by_contra h; exact hk (honly i k h))).unique (hA i).2
  exact ⟨Equiv.ofBijective κ ⟨hinj, hsurj⟩, fun i => point_of_one (hA i).1 (hA i).2 (hone i)⟩

/-- FCR is strictly weaker than a finite carrier: the identity on `ℕ` has it. -/
theorem w_id_fcr : FCR (fun i j : ℕ => if i = j then (1 : ℝ) else 0) := fun i =>
  ⟨{i}, mem_singleton_self i, fun k hk j h => by
    simp only [mem_singleton] at hk ⊢; subst hk; by_contra hj; exact h (if_neg fun e => hj e.symm)⟩

/-- FCR is not necessary: the translation on `ℤ` is a permutation matrix failing FCR. -/
theorem w_zshift : IsPerm (fun i j : ℤ => if i + 1 = j then (1 : ℝ) else 0) ∧
    ¬ FCR (fun i j : ℤ => if i + 1 = j then (1 : ℝ) else 0) := by
  refine ⟨⟨Equiv.addRight 1, fun i j => rfl⟩, fun h => ?_⟩
  obtain ⟨S, h0, hS⟩ := h 0
  have : ∀ n : ℕ, (n : ℤ) ∈ S := fun n => Nat.rec (motive := fun n : ℕ => (n : ℤ) ∈ S) h0
    (fun n ih => hS _ ih ((n + 1 : ℕ) : ℤ) (by push_cast; simp)) n
  exact Set.infinite_of_injective_forall_mem Nat.cast_injective this S.finite_toSet

/-- **W countercontrol.** The shift on `ℕ` has `AB = I` and one-point row supports, and fails
FCR (it is not a permutation, `t1_one_sided_fails`). -/
theorem w_shift : (∀ i, {j | shiftP i j ≠ 0}.Finite) ∧ ¬ FCR shiftP := by
  obtain ⟨hP, hQ, hPQ, hn⟩ := t1_one_sided_fails
  exact ⟨fun i => (Set.finite_singleton (i + 1)).subset fun j hj => by
    by_contra h; exact hj (if_neg h), fun h => hn (w_perm hP hQ hPQ h)⟩

end W

/-! ## 5. E1: a finite visible carrier does not give eventual periodicity -/

section E1

open Classical in
/-- `sq h`: `h` is a perfect square. -/
noncomputable def sq (h : ℤ) : Bool := decide (∃ m : ℕ, (m : ℤ) * m = h)

theorem sq_iff (h : ℤ) : sq h = true ↔ ∃ m : ℕ, (m : ℤ) * m = h := by
  unfold sq; simp only [decide_eq_true_eq]

/-- `φ(x, h) = (x ⊕ b(h), h + 1)` on `Bool × ℤ`, with `b(h) = sq(h+1) ⊕ sq(h)`. -/
noncomputable def eφ : Equiv.Perm (Bool × ℤ) :=
  ⟨fun p => (xor p.1 (xor (sq (p.2 + 1)) (sq p.2)), p.2 + 1),
    fun p => (xor p.1 (xor (sq p.2) (sq (p.2 - 1))), p.2 - 1), fun p => by simp,
    fun p => by simp⟩

theorem eφ_pow (t : ℕ) (x : Bool) (h : ℤ) :
    (eφ ^ t) (x, h) = (xor x (xor (sq (h + t)) (sq h)), h + t) := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [pow_succ', Equiv.Perm.mul_apply, ih]
    simp only [eφ, Equiv.coe_fn_mk, Nat.cast_succ, ← add_assoc, Prod.mk.injEq, and_true]
    cases x <;> cases sq h <;> cases sq (h + t) <;> cases sq (h + t + 1) <;> rfl

/-- The rooted system: step `eφ`, hidden prior `δ_0`. -/
noncomputable def eR : GRoot Bool ℤ := ⟨eφ, {0}, fun _ => 1, fun _ => zero_le_one, by simp⟩

/-- **E1.** On the finite visible carrier `Bool`, the rooted maps of `eR` are not eventually
periodic: the visible bit started at `false` is `true` at time `t` exactly when `t` is not a
perfect square, and the gaps between squares grow. -/
theorem e1 : ¬ ∃ T M : ℕ, 0 < M ∧ ∀ t, T ≤ t → gMap eR (t + M) = gMap eR t := by
  rintro ⟨T, M, hM, hp⟩
  have hg : ∀ t : ℕ, gMap eR t false true = if sq t = true then 0 else 1 := fun t => by
    have : sq 0 = true := (sq_iff 0).2 ⟨0, by simp⟩
    simp [gMap, eR, eφ_pow, this]
  let n := T + M
  have := congrFun (congrFun (hp (n * n) (show T ≤ (T + M) * (T + M) by nlinarith)) false) true
  have hsq : sq ((n * n : ℕ) : ℤ) = true := (sq_iff _).2 ⟨n, by push_cast; ring⟩
  rw [hg, hg, hsq, if_pos rfl] at this
  obtain ⟨m, hm⟩ := (sq_iff ((n * n + M : ℕ) : ℤ)).1
    (by by_contra h; rw [if_neg h] at this; exact one_ne_zero this)
  push_cast at hm
  have h1 : (n : ℤ) + 1 ≤ m := by nlinarith
  have hn : (M : ℤ) ≤ n := by simp [n]
  nlinarith [mul_self_le_mul_self (by positivity : (0 : ℤ) ≤ n + 1) h1]

end E1

/-! ## 6. Controls: specializations to the kernel's finite settings (C3), and a countercontrol -/

/-- R1 at `Fintype V`: WF is the kernel's class (S), and R1's classes are its (D) and (Q_fb). -/
theorem c3_r1 {V : Type} [Fintype V] [DecidableEq V] {K : ℕ} (P : Traj V K → ℝ) :
    (WF P ↔ Stochastic P) ∧ (GRev P ↔ RevRealizable P) ∧ (GQfb P ↔ QfbRealizable P) := by
  have h : WF P ↔ Stochastic P := ⟨fun h => ⟨h.1, (tsum_fintype P).symm.trans h.2.1.tsum_eq⟩,
    fun h => ⟨h.1, h.2 ▸ hasSum_fintype P, Set.toFinite _⟩⟩
  have e := finite_horizon_equivalence P
  exact ⟨h, (r1 P).1.symm.trans (h.trans e.1), (r1 P).2.2.trans (h.trans e.2.2.symm)⟩

/-- N2 on finite alphabets is a bound on the kernel's `cmi` (`g0_alph`). -/
theorem c3_n2 {Ω α β γ : Type*} [Fintype Ω] [DecidableEq Ω] [Fintype α] [DecidableEq α]
    [Fintype β] [DecidableEq β] [Fintype γ] [DecidableEq γ] (w : Ω → ℝ) (a : Ω → α) (b : Ω → β)
    (c : Ω → γ) {r : ℝ} (h : r ≤ cmiG w a b c) : r ≤ cmi w a b c := g0_alph w a b c ▸ h

/-- W at a finite carrier: FCR holds, so W gives `n1c_fin`'s conclusion. -/
theorem c3_w {ι : Type*} [Fintype ι] [DecidableEq ι] {A B : ι → ι → ℝ} (hA : RowStoch A)
    (hB : RowStoch B) (hAB : RInv A B) : IsPerm A :=
  w_perm hA hB hAB fun i => ⟨univ, mem_univ i, fun _ _ _ _ => mem_univ _⟩

/-- E1 against N5: `eR` is not periodic, and N5's condition fails for `Bool × ℤ`. -/
theorem c3_e1 : ¬ GPer (gMap eR) ∧ ¬ (Finite Bool ∧ (Finite ℤ ∨ Subsingleton Bool)) :=
  ⟨fun ⟨M, hM, h⟩ => e1 ⟨0, M, hM, fun t _ => h t⟩, fun ⟨_, h⟩ => h.elim
    (fun _ => not_finite ℤ) fun _ => Bool.false_ne_true (Subsingleton.elim _ _)⟩


/-- **N2 countercontrol (units).** Two histories of weight `1/2`, a common present, next-step laws
Bern(0.6) and Bern(0.4) (`δ = 1/5`): `cmiG < p₀ δ^2 / log 2`. The bound in bits fails in nats. -/
theorem n2_ctr : cmiG (fun s : Bool × Bool => if s.1 = s.2 then (3 / 10 : ℝ) else 1 / 5) Prod.fst
    (fun _ => ()) Prod.snd < 1 / 2 * (1 / 5) ^ 2 / log 2 := by
  rw [g0_alph, cmi_eq]
  simp [entropy, marg, Fintype.sum_prod_type, Finset.sum_filter, negMulLog]; norm_num
  have e1 : log (3 / 10) = log (6 / 5) - 2 * log 2 := by
    rw [show (3 / 10 : ℝ) = 6 / 5 / 2 ^ 2 by norm_num,
      log_div (x := 6 / 5) (by norm_num) (by norm_num), log_pow]; push_cast; ring_nf
  have e2 : log 5 = 2 * log 2 - log (24 / 25) + log (6 / 5) := by
    rw [show (5 : ℝ) = 2 ^ 2 / (24 / 25) * (6 / 5) by norm_num,
      log_mul (x := 2 ^ 2 / (24 / 25)) (by norm_num) (by norm_num),
      log_div (x := 2 ^ 2) (by norm_num) (by norm_num), log_pow]; push_cast; ring_nf
  have b1 := log_le_sub_one_of_pos (show (0 : ℝ) < 6 / 5 by norm_num)
  have b2 := log_le_sub_one_of_pos (show (0 : ℝ) < 24 / 25 by norm_num)
  rw [e1, e2, one_div, log_inv, lt_div_iff₀ (log_pos one_lt_two)]
  nlinarith [mul_le_mul_of_nonneg_right b1 (log_pos one_lt_two).le, log_two_lt_d9,
    mul_le_mul_of_nonneg_right b2 (log_pos one_lt_two).le]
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
#print axioms FinCap3.pin_pt
#print axioms FinCap3.cmi3_eq
#print axioms FinCap3.n2_cmi3
#print axioms FinCap3.n2
#print axioms FinCap3.w_perm
#print axioms FinCap3.w_id_fcr
#print axioms FinCap3.w_zshift
#print axioms FinCap3.w_shift
#print axioms FinCap3.e1
#print axioms FinCap3.c3_r1
#print axioms FinCap3.c3_n2
#print axioms FinCap3.c3_w
#print axioms FinCap3.c3_e1
#print axioms FinCap3.n2_ctr
