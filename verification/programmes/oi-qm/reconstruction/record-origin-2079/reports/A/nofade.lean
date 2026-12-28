import QMR.Basic
open Filter Topology

/-- **Nothing fades ⇒ onto.** A continuous law maps a compact body into itself; if the distance of
two states never shrinks below a fixed fraction of its start, however often the law is repeated,
the law maps the body onto itself. No linearity, no inverse assumed. -/
theorem onto_of_nothing_fades {E : Type*} [MetricSpace E] {Ω : Set E} (hΩ : IsCompact Ω)
    {f : E → E} (hf : Continuous f) (hm : ∀ x ∈ Ω, f x ∈ Ω) {c : ℝ} (hc : 0 < c)
    (h : ∀ n : ℕ, ∀ x ∈ Ω, ∀ y ∈ Ω, c * dist x y ≤ dist (f^[n] x) (f^[n] y)) :
    f '' Ω = Ω := by
  refine Set.Subset.antisymm (by rintro _ ⟨x, hx, rfl⟩; exact hm x hx) ?_
  intro x hx
  have hit : ∀ n, f^[n] x ∈ Ω := by
    intro n
    induction n with
    | zero => exact hx
    | succ n ih => rw [Function.iterate_succ_apply']; exact hm _ ih
  obtain ⟨l, -, φ, hφ, hl⟩ := hΩ.tendsto_subseq hit
  have hcl : x ∈ closure (f '' Ω) := by
    rw [Metric.mem_closure_iff]
    intro ε hε
    obtain ⟨N, hN⟩ := (Metric.cauchySeq_iff.mp hl.cauchySeq) (c * ε) (by positivity)
    have h1 := hN (N + 1) (by omega) N le_rfl
    have hlt : φ N < φ (N + 1) := hφ (by omega)
    obtain ⟨m, hm'⟩ := Nat.exists_eq_add_of_lt hlt
    refine ⟨f (f^[m] x), ⟨_, hit m, rfl⟩, ?_⟩
    have h2 := h (φ N) x hx (f (f^[m] x)) (hm _ (hit m))
    have h3 : f^[φ N] (f (f^[m] x)) = f^[φ (N + 1)] x := by
      rw [hm', ← Function.iterate_succ_apply' f m x, ← Function.iterate_add_apply]
      rfl
    rw [h3] at h2
    simp only [Function.comp] at h1
    rw [dist_comm] at h1
    exact lt_of_mul_lt_mul_left (lt_of_le_of_lt h2 h1) hc.le
  rwa [(hΩ.image hf).isClosed.closure_eq] at hcl

#print axioms onto_of_nothing_fades
