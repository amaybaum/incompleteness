import Mathlib

/-!
# Two flows that commute up to a relabelling commute exactly

Core of D7, Theorem 7, with a different and shorter proof.  The hypothesis "states without symmetry
are dense" is not needed, and no small-time argument is used.
-/

open Set

namespace GravityDiscreteCommute

/-- **Commuting up to a totally disconnected ambiguity is commuting.**  `U` and `W` are
one-parameter groups of maps of a topological space `X` (real times).  `W t` is continuous for each
`t`, and `U` is jointly continuous.  `O ψ` is the set of states that count as "the same as `ψ`"; it
contains no connected piece larger than a point.  If `U_s W_t ψ ∈ O (W_t U_s ψ)` for all `s, t, ψ`,
then `U_s W_t = W_t U_s` for all `s, t`.
Not assumed: that `O` comes from a group, or that `O` depends continuously on `ψ`; smoothness.
Not stated: anything for whole-number times (there it is false), for flows defined only for some
times, or for continuous relabelling groups. -/
theorem commute_of_commute_up_to {X : Type*} [TopologicalSpace X] {U W : ℝ → X → X}
    (hU0 : ∀ ψ, U 0 ψ = ψ) (hU : ∀ s s' ψ, U (s + s') ψ = U s (U s' ψ))
    (hW0 : ∀ ψ, W 0 ψ = ψ) (hW : ∀ t t' ψ, W (t + t') ψ = W t (W t' ψ))
    (hUc : Continuous fun q : ℝ × X => U q.1 q.2) (hWc : ∀ t, Continuous (W t))
    {O : X → Set X} (hO : ∀ ψ, IsTotallyDisconnected (O ψ))
    (h : ∀ s t ψ, U s (W t ψ) ∈ O (W t (U s ψ))) :
    ∀ s t ψ, U s (W t ψ) = W t (U s ψ) := by
  -- the group commutator `U_{-s} W_t U_s W_{-t} φ` lies in `O φ`
  have key : ∀ t φ s, U (-s) (W t (U s (W (-t) φ))) ∈ O φ := by
    intro t φ s
    have hg := h (-s) t (U s (W (-t) φ))
    rwa [← hU (-s) s, neg_add_cancel, hU0, ← hW t (-t), add_neg_cancel, hW0] at hg
  -- it is a continuous path in `O φ`, so it is constant
  have hconst : ∀ t φ s, U (-s) (W t (U s (W (-t) φ))) = φ := by
    intro t φ s
    have hc : Continuous fun s => U (-s) (W t (U s (W (-t) φ))) :=
      hUc.comp (continuous_neg.prodMk ((hWc t).comp
        (hUc.comp (continuous_id.prodMk continuous_const))))
    have hs := hO φ _ (range_subset_iff.2 (key t φ)) (isPreconnected_range hc)
    have := hs ⟨s, rfl⟩ ⟨0, rfl⟩
    simp only at this
    rw [this, neg_zero, hU0, hU0, ← hW, add_neg_cancel, hW0]
  intro s t ψ
  have := congrArg (U s) (hconst t (W t ψ) s)
  rw [← hU, add_neg_cancel, hU0, ← hW, neg_add_cancel, hW0] at this
  exact this.symm

/-- **The case of D7, Theorem 7:** a finite group `Γ` of relabellings, points closed in `X` (in
particular `X` Hausdorff).  For all `s, t, ψ` there is `g ∈ Γ`, which may depend on everything, with
`U_s W_t ψ = g • W_t U_s ψ`.  Then the flows commute exactly.  Not needed: that states without
symmetry are dense, that `Γ` acts continuously, smoothness. -/
theorem commute_of_commute_up_to_finite {X Γ : Type*} [TopologicalSpace X] [T1Space X] [Group Γ]
    [Finite Γ] [MulAction Γ X] {U W : ℝ → X → X}
    (hU0 : ∀ ψ, U 0 ψ = ψ) (hU : ∀ s s' ψ, U (s + s') ψ = U s (U s' ψ))
    (hW0 : ∀ ψ, W 0 ψ = ψ) (hW : ∀ t t' ψ, W (t + t') ψ = W t (W t' ψ))
    (hUc : Continuous fun q : ℝ × X => U q.1 q.2) (hWc : ∀ t, Continuous (W t))
    (h : ∀ s t ψ, ∃ g : Γ, U s (W t ψ) = g • W t (U s ψ)) :
    ∀ s t ψ, U s (W t ψ) = W t (U s ψ) := by
  refine commute_of_commute_up_to hU0 hU hW0 hW hUc hWc (O := fun ψ => MulAction.orbit Γ ψ)
    (fun ψ => ?_) fun s t ψ => let ⟨g, hg⟩ := h s t ψ; ⟨g, hg.symm⟩
  have hf : (MulAction.orbit Γ ψ).Finite := Set.finite_range _
  intro t ht hpre
  by_contra hns
  rw [Set.not_subsingleton_iff] at hns
  exact hpre.infinite_of_nontrivial hns (hf.subset ht)

/-- **Real times are needed.**  With whole-number times two steps can commute up to a relabelling
without commuting: two permutations of three cells. -/
example : ∃ σ τ : Equiv.Perm (Fin 3), (∀ m n : ℤ, ∀ x : Equiv.Perm (Fin 3),
    ∃ g : Equiv.Perm (Fin 3), σ ^ m * (τ ^ n * x) = g • (τ ^ n * (σ ^ m * x))) ∧
    σ * τ ≠ τ * σ := by
  refine ⟨Equiv.swap 0 1, Equiv.swap 1 2, fun m n x => ?_, by decide⟩
  exact ⟨_, (inv_mul_cancel_right _ (Equiv.swap (1 : Fin 3) 2 ^ n * (Equiv.swap 0 1 ^ m * x))).symm⟩

end GravityDiscreteCommute

#print axioms GravityDiscreteCommute.commute_of_commute_up_to
#print axioms GravityDiscreteCommute.commute_of_commute_up_to_finite
