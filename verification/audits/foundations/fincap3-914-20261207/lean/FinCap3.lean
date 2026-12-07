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

end FinCap3

#print axioms FinCap3.r1
#print axioms FinCap3.r1n_k0
#print axioms FinCap3.pg_law
#print axioms FinCap3.r1n_k1
#print axioms FinCap3.r1n_ctrl
