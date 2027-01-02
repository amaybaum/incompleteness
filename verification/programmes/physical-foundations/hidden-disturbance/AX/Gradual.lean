import Mathlib.Topology.Homeomorph.Defs
import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Constructions.SumProd
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Instances.Real.Lemmas
/-! AX. Replacement for the first knot: no halves, no separate kicks, any discrete answers.
T P is the change of both contents together at strength P; each may depend on both contents, and everything may move.
If at EVERY strength the comparison m (f a) (g b) is left alone, a single answer never changes, unless the body starts exactly on the border between two answers. -/
theorem gradual {A B α β γ : Type*} [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace α] [DiscreteTopology α] [TopologicalSpace γ] [DiscreteTopology γ]
    [TopologicalSpace β] [DiscreteTopology β] (f : A → α) (g : B → β) (m : α → β → γ) (inj : ∀ v u u', m u v = m u' v → u = u')
    (T : ℝ → (A × B) ≃ₜ (A × B)) (cont : ∀ x, Continuous fun P => T P x) (start : ∀ x, T 0 x = x)
    (gentle : ∀ P x, m (f (T P x).1) (g (T P x).2) = m (f x.1) (g x.2))
    (x : A × B) (hf : ContinuousAt f x.1) (hg : ContinuousAt g x.2) (P : ℝ) : f (T P x).1 = f x.1 := by
  have hm : ContinuousAt (fun y : A × B => m (f y.1) (g y.2)) x := by
    have h1 : ContinuousAt (fun y : A × B => (f y.1, g y.2)) x := (hf.comp continuousAt_fst).prodMk (hg.comp continuousAt_snd)
    exact (continuous_of_discreteTopology (f := fun z : α × β => m z.1 z.2)).continuousAt.comp h1
  have key : ∀ Q, ContinuousAt f (T Q x).1 := fun Q => by
    have h2 : ContinuousAt (fun y : A × B => m (f y.1) (g y.2)) (T Q x) := by
      have e : (fun y : A × B => m (f y.1) (g y.2)) = (fun y => m (f y.1) (g y.2)) ∘ (T Q).symm := by
        funext y; have := gentle Q ((T Q).symm y); rw [Homeomorph.apply_symm_apply] at this; exact this
      rw [e]; refine ContinuousAt.comp ?_ (T Q).symm.continuous.continuousAt
      rw [Homeomorph.symm_apply_apply]; exact hm
    have h3 : ContinuousAt (fun a => m (f a) (g (T Q x).2)) (T Q x).1 :=
      ContinuousAt.comp (g := fun y : A × B => m (f y.1) (g y.2)) (f := fun a => (a, (T Q x).2)) h2 (by fun_prop)
    rw [ContinuousAt, nhds_discrete γ, Filter.tendsto_pure] at h3
    rw [ContinuousAt, nhds_discrete α, Filter.tendsto_pure]
    exact h3.mono fun a h => inj _ _ _ h
  have c : Continuous fun Q => f (T Q x).1 := continuous_iff_continuousAt.2 fun Q =>
    ContinuousAt.comp (f := fun Q => (T Q x).1) (key Q) (continuous_fst.comp (cont x)).continuousAt
  have := PreconnectedSpace.constant (inferInstance : PreconnectedSpace ℝ) c (x := P) (y := 0)
  rw [this, start]
#print axioms gradual
