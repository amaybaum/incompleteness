import Ball
/-! # Capacity gives a sign rule -/
open Finset
namespace Ball
/-! ## Capacity gives a sign rule, without naming one -/
def par (t : Pat) : Bool := t.1 ^^ t.2.1 ^^ t.2.2
/-- eight bits: which patterns occur (bit order ttt, ttf, tft, tff, ftt, ftf, fft, fff); both ends of a diagonal on each of the six faces -/
theorem four_patterns : ∀ a b c d e f g h : Bool, a.toNat + b.toNat + c.toNat + d.toNat + e.toNat + f.toNat + g.toNat + h.toNat ≤ 4 →
    ((a && d) || (b && c)) = true → ((e && h) || (f && g)) = true → ((a && f) || (b && e)) = true → ((c && h) || (d && g)) = true →
    ((a && g) || (c && e)) = true → ((b && h) || (d && f)) = true →
    ((a || d || f || g) = false) ∨ ((b || c || e || h) = false) := by decide
/-- **At most four patterns ever occur, and each comparison can be made certain (either way) while the two others stay fair
⇒ the product of the three is one constant.**  `P`: the patterns that can occur. Capacity 4 and repeatability give `cap`. -/
theorem capacity_gives_sign (P : Pat → Bool) (cap : ∑ t, (P t).toNat ≤ 4)
    (ex : ∀ a : Bool, ∃ d : Dist Pat, (∀ t, d.p t ≠ 0 → P t = true) ∧ Means d proj (sg a) 0 0)
    (ey : ∀ b : Bool, ∃ d : Dist Pat, (∀ t, d.p t ≠ 0 → P t = true) ∧ Means d proj 0 (sg b) 0)
    (ez : ∀ c : Bool, ∃ d : Dist Pat, (∀ t, d.p t ≠ 0 → P t = true) ∧ Means d proj 0 0 (sg c)) : ∃ σ : Bool, ∀ t, P t = true → par t = σ := by
  have key : ∀ (d : Dist Pat) (t u : Pat), (∀ t, d.p t ≠ 0 → P t = true) → (P t && P u) = false → d.p t = 0 ∨ d.p u = 0 := fun d t u sup h => by
    by_contra c; rw [not_or] at c; rw [sup _ c.1, sup _ c.2] at h; exact absurd h (by decide)
  have h1 : ((P (true,true,true) && P (true,false,false)) || (P (true,true,false) && P (true,false,true))) = true := by
    obtain ⟨d, sup, m1, m2, m3⟩ := ex true
    have o := d.one
    simp only [Dist.mean, proj, Fintype.sum_prod_type, Fintype.sum_bool, sgt, sgf] at m1 m2 m3 o
    have n0 := d.nn (true,true,true)
    have n1 := d.nn (true,true,false)
    have n2 := d.nn (true,false,true)
    have n3 := d.nn (true,false,false)
    have n4 := d.nn (false,true,true)
    have n5 := d.nn (false,true,false)
    have n6 := d.nn (false,false,true)
    have n7 := d.nn (false,false,false)
    by_contra h; rw [Bool.not_eq_true, Bool.or_eq_false_iff] at h
    rcases key d _ _ sup h.1 with k1 | k1 <;> rcases key d _ _ sup h.2 with k2 | k2 <;> linarith
  have h2 : ((P (false,true,true) && P (false,false,false)) || (P (false,true,false) && P (false,false,true))) = true := by
    obtain ⟨d, sup, m1, m2, m3⟩ := ex false
    have o := d.one
    simp only [Dist.mean, proj, Fintype.sum_prod_type, Fintype.sum_bool, sgt, sgf] at m1 m2 m3 o
    have n0 := d.nn (true,true,true)
    have n1 := d.nn (true,true,false)
    have n2 := d.nn (true,false,true)
    have n3 := d.nn (true,false,false)
    have n4 := d.nn (false,true,true)
    have n5 := d.nn (false,true,false)
    have n6 := d.nn (false,false,true)
    have n7 := d.nn (false,false,false)
    by_contra h; rw [Bool.not_eq_true, Bool.or_eq_false_iff] at h
    rcases key d _ _ sup h.1 with k1 | k1 <;> rcases key d _ _ sup h.2 with k2 | k2 <;> linarith
  have h3 : ((P (true,true,true) && P (false,true,false)) || (P (true,true,false) && P (false,true,true))) = true := by
    obtain ⟨d, sup, m1, m2, m3⟩ := ey true
    have o := d.one
    simp only [Dist.mean, proj, Fintype.sum_prod_type, Fintype.sum_bool, sgt, sgf] at m1 m2 m3 o
    have n0 := d.nn (true,true,true)
    have n1 := d.nn (true,true,false)
    have n2 := d.nn (true,false,true)
    have n3 := d.nn (true,false,false)
    have n4 := d.nn (false,true,true)
    have n5 := d.nn (false,true,false)
    have n6 := d.nn (false,false,true)
    have n7 := d.nn (false,false,false)
    by_contra h; rw [Bool.not_eq_true, Bool.or_eq_false_iff] at h
    rcases key d _ _ sup h.1 with k1 | k1 <;> rcases key d _ _ sup h.2 with k2 | k2 <;> linarith
  have h4 : ((P (true,false,true) && P (false,false,false)) || (P (true,false,false) && P (false,false,true))) = true := by
    obtain ⟨d, sup, m1, m2, m3⟩ := ey false
    have o := d.one
    simp only [Dist.mean, proj, Fintype.sum_prod_type, Fintype.sum_bool, sgt, sgf] at m1 m2 m3 o
    have n0 := d.nn (true,true,true)
    have n1 := d.nn (true,true,false)
    have n2 := d.nn (true,false,true)
    have n3 := d.nn (true,false,false)
    have n4 := d.nn (false,true,true)
    have n5 := d.nn (false,true,false)
    have n6 := d.nn (false,false,true)
    have n7 := d.nn (false,false,false)
    by_contra h; rw [Bool.not_eq_true, Bool.or_eq_false_iff] at h
    rcases key d _ _ sup h.1 with k1 | k1 <;> rcases key d _ _ sup h.2 with k2 | k2 <;> linarith
  have h5 : ((P (true,true,true) && P (false,false,true)) || (P (true,false,true) && P (false,true,true))) = true := by
    obtain ⟨d, sup, m1, m2, m3⟩ := ez true
    have o := d.one
    simp only [Dist.mean, proj, Fintype.sum_prod_type, Fintype.sum_bool, sgt, sgf] at m1 m2 m3 o
    have n0 := d.nn (true,true,true)
    have n1 := d.nn (true,true,false)
    have n2 := d.nn (true,false,true)
    have n3 := d.nn (true,false,false)
    have n4 := d.nn (false,true,true)
    have n5 := d.nn (false,true,false)
    have n6 := d.nn (false,false,true)
    have n7 := d.nn (false,false,false)
    by_contra h; rw [Bool.not_eq_true, Bool.or_eq_false_iff] at h
    rcases key d _ _ sup h.1 with k1 | k1 <;> rcases key d _ _ sup h.2 with k2 | k2 <;> linarith
  have h6 : ((P (true,true,false) && P (false,false,false)) || (P (true,false,false) && P (false,true,false))) = true := by
    obtain ⟨d, sup, m1, m2, m3⟩ := ez false
    have o := d.one
    simp only [Dist.mean, proj, Fintype.sum_prod_type, Fintype.sum_bool, sgt, sgf] at m1 m2 m3 o
    have n0 := d.nn (true,true,true)
    have n1 := d.nn (true,true,false)
    have n2 := d.nn (true,false,true)
    have n3 := d.nn (true,false,false)
    have n4 := d.nn (false,true,true)
    have n5 := d.nn (false,true,false)
    have n6 := d.nn (false,false,true)
    have n7 := d.nn (false,false,false)
    by_contra h; rw [Bool.not_eq_true, Bool.or_eq_false_iff] at h
    rcases key d _ _ sup h.1 with k1 | k1 <;> rcases key d _ _ sup h.2 with k2 | k2 <;> linarith
  simp only [Fintype.sum_prod_type, Fintype.sum_bool] at cap
  have f := four_patterns (P (true,true,true)) (P (true,true,false)) (P (true,false,true)) (P (true,false,false)) (P (false,true,true)) (P (false,true,false)) (P (false,false,true)) (P (false,false,false)) (by omega) h1 h2 h3 h4 h5 h6
  simp only [Bool.or_eq_false_iff] at f
  rcases f with f | f
  all_goals obtain ⟨⟨⟨f1, f2⟩, f3⟩, f4⟩ := f
  · refine ⟨false, ?_⟩; rintro ⟨a, b, c⟩ ht
    cases a <;> cases b <;> cases c <;> first | rfl | (rw [f1] at ht; exact absurd ht (by decide)) | (rw [f2] at ht; exact absurd ht (by decide)) | (rw [f3] at ht; exact absurd ht (by decide)) | (rw [f4] at ht; exact absurd ht (by decide))
  · refine ⟨true, ?_⟩; rintro ⟨a, b, c⟩ ht
    cases a <;> cases b <;> cases c <;> first | rfl | (rw [f1] at ht; exact absurd ht (by decide)) | (rw [f2] at ht; exact absurd ht (by decide)) | (rw [f3] at ht; exact absurd ht (by decide)) | (rw [f4] at ht; exact absurd ht (by decide))

#print axioms capacity_gives_sign
end Ball
