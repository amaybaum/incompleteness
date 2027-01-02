import Copies
import Examples
/-! LX: F2's functional with S = 14/5 is a sum of products. So it meets all hypotheses of F2's `quantum_limit` and of FX's `no_partner`. -/
open Finset
namespace Copies
open ClosureFull
/-- F2's dark pair belongs to the class: two ways with amplitudes 1 and -1 … -/
theorem dark_sums : Sums Bool fun c c' => ((dark 1 c c' : ℝ) : ℂ) :=
  sums_eq (fun c c' => by cases c <;> cases c' <;> simp [dark]) (sums_sq 1 zero_le_one fun b => if b then 1 else -1)
theorem r16_sums : Sums H16 fun h k => ((R16 h k : ℝ) : ℂ) := by
  have t : ∀ (c : ℝ), 0 ≤ c → ∀ f : H16 → ℤ, Sums H16 fun h k => ((c * ((sq1 f h k : ℤ) : ℝ) : ℝ) : ℂ) := fun c hc f =>
    sums_eq (fun h k => by rw [sq1, Int.cast_mul]) (sums_sq c hc fun h => (f h : ℝ))
  refine sums_eq (fun h k => ?_) (sums_add (sums_add (sums_add (sums_add (sums_add (sums_add (sums_add (sums_add
    (t (1/25600) (by norm_num) fun h => 10 + 7 * (l 0 h * l 2 h + l 1 h * l 2 h + l 0 h * l 3 h - l 1 h * l 3 h))
    (t (51/25600) (by norm_num) fun h => l 0 h * l 2 h)) (t (51/25600) (by norm_num) fun h => l 1 h * l 2 h))
    (t (51/25600) (by norm_num) fun h => l 0 h * l 3 h)) (t (51/25600) (by norm_num) fun h => l 1 h * l 3 h))
    (t (1/25600) (by norm_num) fun h => 10 * l 0 h + 7 * (l 2 h + l 3 h))) (t (1/25600) (by norm_num) fun h => 10 * l 1 h + 7 * (l 2 h - l 3 h)))
    (t (2/25600) (by norm_num) (l 2))) (t (2/25600) (by norm_num) (l 3)))
  simp only [← Complex.ofReal_add]; congr 1; unfold R16 N16; simp only [Int.cast_add, Int.cast_mul, Int.cast_ofNat]
  generalize ((sq1 _ h k : ℤ) : ℝ) = x1; generalize ((sq1 _ h k : ℤ) : ℝ) = x2; generalize ((sq1 _ h k : ℤ) : ℝ) = x3
  generalize ((sq1 _ h k : ℤ) : ℝ) = x4; generalize ((sq1 _ h k : ℤ) : ℝ) = x5; generalize ((sq1 _ h k : ℤ) : ℝ) = x6
  generalize ((sq1 _ h k : ℤ) : ℝ) = x7; generalize ((sq1 _ h k : ℤ) : ℝ) = x8; generalize ((sq1 _ h k : ℤ) : ℝ) = x9
  ring
theorem r16_sym (h k : H16) : R16 k h = R16 h k := by
  have := sums_closed.herm r16_sums h k; rw [Complex.star_def, Complex.conj_ofReal] at this; exact (Complex.ofReal_inj.1 this).symm
theorem weight_B {α : Type} [Fintype α] [DecidableEq α] (K : α → α → ℝ) (E : Finset α) : (B (fun p q => ((K p q : ℝ) : ℂ)) (ind E) (ind E)).re = weight K E := by
  have t : ∀ i j, (((ind E i : ℝ) : ℂ) * ((K i j : ℝ) : ℂ) * ((ind E j : ℝ) : ℂ)).re = if i ∈ E then (if j ∈ E then K i j else 0) else 0 := by
    intro i j; unfold ind; split_ifs <;> simp
  have u : ∀ i, (∑ j, if i ∈ E then (if j ∈ E then K i j else 0) else 0) = if i ∈ E then ∑ j ∈ E, K i j else 0 := by
    intro i; split_ifs <;> simp
  simp only [B, weight, Complex.re_sum, t, u, sum_ite_mem, univ_inter]
/-- no event of "dark pair + two copies" has negative weight, for F2's functional -/
theorem pos16 (E : Finset (Bool × H16 × H16)) : 0 ≤ weight (comp 1 R16 fun _ _ => 0) E := by
  have h := sums_closed.pos (sums_closed.comp dark_sums (sums_closed.comp r16_sums r16_sums)) E
  rw [← weight_B]
  have e : (fun p q => ((comp 1 R16 (fun _ _ => 0) p q : ℝ) : ℂ)) = tens (fun c c' => ((dark 1 c c' : ℝ) : ℂ)) (tens (fun h k => ((R16 h k : ℝ) : ℂ)) fun h k => ((R16 h k : ℝ) : ℂ)) := by
    funext p q; simp only [tens, comp, mul_zero, sub_zero]; push_cast; ring
  rw [e]; exact h
/-- **All hypotheses of `quantum_limit` together, and S = 14/5 > 2** -/
theorem meets_all : (∀ h k, R16 k h = R16 h k) ∧ (∀ p ∈ [((0 : Fin 4), (2 : Fin 4)), (0,3), (1,2), (1,3)], Ctx R16 (fun _ _ => 0) ans p.1 p.2 (P16 p.1 p.2)) ∧
    (∀ i j, ∑ x, ∑ y, P16 i j x y = 1) ∧ 0 ≤ weight (comp 1 R16 (fun _ _ => 0)) (event 1 ans) ∧ 0 ≤ weight (comp 1 R16 (fun _ _ => 0)) (event (-1) ans) ∧
    avg (P16 0 2) + avg (P16 1 2) + avg (P16 0 3) - avg (P16 1 3) = 14/5 :=
  ⟨r16_sym, ctx16, met.2, pos16 _, pos16 _, met.1⟩
/-- **All hypotheses of `no_partner` together, and S = 14/5 > 2**: the class `Sums`, with `sums_closed` and `r16_sums` -/
theorem no_partner_met : Closed Sums ∧ Sums H16 (fun h k => ((R16 h k : ℝ) : ℂ)) ∧
    ∀ p ∈ [((0 : Fin 4), (2 : Fin 4)), (0,3), (1,2), (1,3)], Ctx (fun h k => ((R16 h k : ℝ) : ℂ).re) (fun h k => ((R16 h k : ℝ) : ℂ).im) ans p.1 p.2 (P16 p.1 p.2) :=
  ⟨sums_closed, r16_sums, fun p hp => by simpa only [Complex.ofReal_re, Complex.ofReal_im] using ctx16 p hp⟩
end Copies
#print axioms Copies.r16_sums
#print axioms Copies.meets_all
#print axioms Copies.no_partner_met
