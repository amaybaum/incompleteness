import Mathlib
/-! Why alternatives must cancel. `e`: chance of "yes"; `a'` is the only state with a certain "no".
`h`: the rest of an undoable motion, met half-way at `s`, where the answer is still open.
If the motion ends in a certain "no", then recording the answer half-way must change the end. -/
namespace D2
theorem cancel {V : Type*} [AddCommGroup V] [Module ℝ V] (S : Set V) (e : V →ₗ[ℝ] ℝ) (h : V →ₗ[ℝ] V)
    (pos : ∀ x ∈ S, 0 ≤ e x) (hS : ∀ x ∈ S, h x ∈ S) (undo : Set.InjOn h S)
    {a a' s : V} (ha : a ∈ S) (ha' : a' ∈ S) (ne : a ≠ a') (only : ∀ x ∈ S, e x = 0 → x = a')
    (h0 : 0 < e s) (h1 : e s < 1) (fin : e (h s) = 0) :
    e (h s) ≠ e s * e (h a) + (1 - e s) * e (h a') := by
  intro H
  rw [fin] at H
  have p := pos _ (hS a ha); have q := pos _ (hS a' ha')
  have p0 : e (h a) = 0 := by
    by_contra hn
    have := mul_pos h0 (lt_of_le_of_ne p (Ne.symm hn))
    nlinarith [mul_nonneg (sub_nonneg.mpr h1.le) q]
  have q0 : e (h a') = 0 := by
    by_contra hn
    have := mul_pos (sub_pos.mpr h1) (lt_of_le_of_ne q (Ne.symm hn))
    nlinarith [mul_nonneg h0.le p]
  exact ne (undo ha ha' ((only _ (hS a ha) p0).trans (only _ (hS a' ha') q0).symm))
#print axioms cancel
end D2
