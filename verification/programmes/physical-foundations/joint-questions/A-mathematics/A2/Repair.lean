import Ball
/-! # Repairs after the opponent's report (AX): capacity without fairness, and the product of the three pair signs.
The combinatorial cores were found independently by AX (`cap4_iff`, `three_signs`); here they are joined to the ball. -/
open Finset
namespace Ball
/-- any two of the three comparisons can show all four joint answers (with any chance, for some preparation) -/
def PairFull (P : Pat → Bool) : Prop := ∀ u v : Bool,
  (P (u,v,true) || P (u,v,false)) = true ∧ (P (u,true,v) || P (u,false,v)) = true ∧ (P (true,u,v) || P (false,u,v)) = true
theorem latin : ∀ a b c d e f g h : Bool, a.toNat + b.toNat + c.toNat + d.toNat + e.toNat + f.toNat + g.toNat + h.toNat ≤ 4 →
    ((a||b) && (c||d) && (e||f) && (g||h) && (a||c) && (b||d) && (e||g) && (f||h) && (a||e) && (b||f) && (c||g) && (d||h)) = true →
    ((b||c||e||h) = false) ∨ ((a||d||f||g) = false) := by decide
/-- **Repaired capacity theorem, first half.** ONE list `P` of at most four patterns for all preparations, pair-full ⇒ the product is one constant σ. -/
theorem capacity_sign (P : Pat → Bool) (cap : ∑ t, (P t).toNat ≤ 4) (full : PairFull P) :
    ∃ σ : ℝ, (σ = 1 ∨ σ = -1) ∧ ∀ t, P t = true → sg t.1 * sg t.2.1 * sg t.2.2 = σ := by
  simp only [Fintype.sum_prod_type, Fintype.sum_bool] at cap
  have tt := full true true; have tf := full true false; have ft := full false true; have ff := full false false
  have q := latin (P (true,true,true)) (P (true,true,false)) (P (true,false,true)) (P (true,false,false))
    (P (false,true,true)) (P (false,true,false)) (P (false,false,true)) (P (false,false,false)) (by omega)
    (by rw [tt.1, tf.1, ft.1, ff.1, tt.2.1, tf.2.1, ft.2.1, ff.2.1, tt.2.2, tf.2.2, ft.2.2, ff.2.2]; rfl)
  simp only [Bool.or_eq_false_iff] at q
  rcases q with ⟨⟨⟨q1, q2⟩, q3⟩, q4⟩ | ⟨⟨⟨q1, q2⟩, q3⟩, q4⟩
  · refine ⟨1, Or.inl rfl, ?_⟩; rintro ⟨a, b, c⟩ h
    cases a <;> cases b <;> cases c <;> first | (norm_num [sg]; done) | (rw [q1] at h; exact absurd h (by decide)) | (rw [q2] at h; exact absurd h (by decide)) | (rw [q3] at h; exact absurd h (by decide)) | (rw [q4] at h; exact absurd h (by decide))
  · refine ⟨-1, Or.inr rfl, ?_⟩; rintro ⟨a, b, c⟩ h
    cases a <;> cases b <;> cases c <;> first | (norm_num [sg]; done) | (rw [q1] at h; exact absurd h (by decide)) | (rw [q2] at h; exact absurd h (by decide)) | (rw [q3] at h; exact absurd h (by decide)) | (rw [q4] at h; exact absurd h (by decide))
/-- **Second half.** With that list, equal independent copies, and the preparation beside its opposite, all with the sum rule ⇒ ball. -/
theorem capacity_ball (P : Pat → Bool) (cap : ∑ t, (P t).toNat ≤ 4) (full : PairFull P) {x y z : ℝ}
    (d : Dist Pat) (sd : ∀ t, d.p t ≠ 0 → P t = true) (md : Means d proj (x*x) (y*y) (z*z))
    (e : Dist Pat) (se : ∀ t, e.p t ≠ 0 → P t = true) (me : Means e proj (x*(-x)) (y*(-y)) (z*(-z))) : x^2 + y^2 + z^2 ≤ 1 := by
  obtain ⟨σ, hσ, h⟩ := capacity_sign P cap full
  have a := (four_of_sgn d proj hσ md (fun t ht => h t (sd t ht))).1
  have b := (four_of_sgn e proj hσ me (fun t ht => h t (se t ht))).1
  rcases hσ with rfl | rfl <;> nlinarith
/-- the counterexample to the unrepaired statement: carrier X = Y = Z = one bit. Two patterns, copies and opposites fit, no ball, not pair-full -/
def bitP (t : Pat) : Bool := decide (t = (true,true,true)) || decide (t = (false,false,false))
theorem one_bit_escapes : (∑ t, (bitP t).toNat = 2) ∧ ¬ PairFull bitP ∧
    (∃ d : Dist Pat, (∀ t, d.p t ≠ 0 → bitP t = true) ∧ Means d proj (1*1) (1*1) (1*1)) ∧
    (∃ d : Dist Pat, (∀ t, d.p t ≠ 0 → bitP t = true) ∧ Means d proj (1*(-1)) (1*(-1)) (1*(-1))) ∧ ¬ ((1:ℝ)^2+1^2+1^2 ≤ 1) := by
  refine ⟨by decide, fun h => absurd (h true false).1 (by decide), ?_, ?_, by norm_num⟩
  · refine ⟨⟨fun t => if t = (true,true,true) then 1 else 0, fun t => by split_ifs <;> norm_num, by simp⟩, fun t h => ?_, ?_⟩
    · by_cases c : t = (true,true,true)
      · simp [bitP, c]
      · simp [c] at h
    · simp [Means, Dist.mean, proj]
  · refine ⟨⟨fun t => if t = (false,false,false) then 1 else 0, fun t => by split_ifs <;> norm_num, by simp⟩, fun t h => ?_, ?_⟩
    · by_cases c : t = (false,false,false)
      · simp [bitP, c]
      · simp [c] at h
    · simp [Means, Dist.mean, proj]
/-- **Product of the three pair signs.** One run on carriers 1, 2, 3 (`true` = −1, products are xor): a = XX·, b = X·X, c = ZZZ, d = ·XX, e = YZY, f = ZYY.
Lines: XX·ZZ with s₁₃ (beside 2) and with s₂₃ (beside 1).  One quarter turn about X on ONE carrier of the couple (1,2), Y ↦ Z, Z ↦ −Y, gives the line
XX, YZ, ZY the sign −s₁₂ (beside 3).  Each sign is the same for all preparations.  Carriers needn't be alike.  Then s₁₂·s₁₃·s₂₃ = −1. -/
theorem pair_signs : ∀ a b c d e f s12 s13 s23 : Bool, d = (a ^^ b) → e = (s13 ^^ (b ^^ c)) → f = (s23 ^^ (d ^^ c)) → f = ((!s12) ^^ (a ^^ e)) →
    (s12 ^^ s13 ^^ s23) = true := by decide
/-- alike couples: then every sign is −1 -/
theorem alike_couples : ∀ s12 s13 s23 : Bool, (s12 ^^ s13 ^^ s23) = true → s12 = s13 → s13 = s23 → s12 = true := by decide
/-- without alikeness a mirrored carrier is consistent: two even couples, one odd -/
theorem mirrored_carrier : ∃ a b c d e f s12 s13 s23 : Bool, d = (a ^^ b) ∧ e = (s13 ^^ (b ^^ c)) ∧ f = (s23 ^^ (d ^^ c)) ∧ f = ((!s12) ^^ (a ^^ e)) ∧
    s12 = false ∧ s13 = false ∧ s23 = true := by decide
#print axioms capacity_sign
#print axioms capacity_ball
#print axioms one_bit_escapes
#print axioms pair_signs
#print axioms alike_couples
#print axioms mirrored_carrier
end Ball
