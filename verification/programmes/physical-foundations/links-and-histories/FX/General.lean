import Copies
import ClosureFull
import Mathlib.Algebra.BigOperators.Ring.Finset
/-! FX. (1) F2's two-copies limit for EVERY pair of exclusive ways with weight 0 together: unequal weights and any
imaginary part between the ways. (2) No foreign body at all: a class closed under composition, no negative event,
one joint functional in it: S² ≤ 8. -/
open Finset
namespace Copies
variable {Ω : Type} [Fintype Ω]

omit [Fintype Ω] in
lemma T_swap (s : ℤ) (hs : s = 1 ∨ s = -1) (L : Fin 4 → Ω → Bool) (h k : Ω) : T s L k h = - T s L h k := by
  simp only [T, Fin.sum_univ_four]
  generalize L 0 h = a; generalize L 1 h = b; generalize L 2 h = c; generalize L 3 h = d
  generalize L 0 k = a'; generalize L 1 k = b'; generalize L 2 k = c'; generalize L 3 k = d'
  rcases hs with rfl | rfl <;> revert a b c d a' b' c' d' <;> decide

/-- real part of g ⊗ D ⊗ D, the pair of ways having the Hermitian numbers g + i m -/
def compG (g m : Bool → Bool → ℝ) (R J : Ω → Ω → ℝ) (p q : Bool × Ω × Ω) : ℝ :=
  g p.1 q.1 * (R p.2.1 q.2.1 * R p.2.2 q.2.2 - J p.2.1 q.2.1 * J p.2.2 q.2.2)
  - m p.1 q.1 * (R p.2.1 q.2.1 * J p.2.2 q.2.2 + J p.2.1 q.2.1 * R p.2.2 q.2.2)

def sw : (Bool × Ω × Ω) ≃ (Bool × Ω × Ω) where
  toFun p := (!p.1, p.2.2, p.2.1)
  invFun p := (!p.1, p.2.2, p.2.1)
  left_inv p := by simp
  right_inv p := by simp

variable [DecidableEq Ω]
theorem any_dark_pair (g m : Bool → Bool → ℝ) (hm : ∀ c c', m c c' = - m c' c)
    (dark0 : g true true + g false false + g true false + g false true = 0)
    (R J : Ω → Ω → ℝ) (s : ℤ) (hs : s = 1 ∨ s = -1) (L : Fin 4 → Ω → Bool) :
    weight (compG g m R J) (event s L) = weight (comp ((g true true + g false false) / 2) R J) (event s L) := by
  have mem : ∀ p : Bool × Ω × Ω, p ∈ event s L ↔ sw p ∈ event s L := by
    rintro ⟨c, h, k⟩
    have := T_swap s hs L h k
    simp only [event, sw, mem_filter, mem_univ, true_and, Equiv.coe_fn_mk, this]
    cases c <;> simp <;> omega
  have flip : weight (compG g m R J) (event s L) = ∑ p ∈ event s L, ∑ q ∈ event s L, compG g m R J (sw p) (sw q) := by
    unfold weight
    exact (sum_equiv sw mem fun p _ => (sum_equiv sw mem fun q _ => rfl)).symm
  have two : 2 * weight (compG g m R J) (event s L) = 2 * weight (comp ((g true true + g false false) / 2) R J) (event s L) := by
    rw [two_mul]; nth_rewrite 2 [flip]
    simp only [weight, mul_sum, ← sum_add_distrib]
    refine sum_congr rfl fun p _ => sum_congr rfl fun q _ => ?_
    obtain ⟨c, h, k⟩ := p; obtain ⟨c', h', k'⟩ := q
    have m1 := hm true true; have m2 := hm false false; have m3 := hm true false
    have m1' : m true true = 0 := by linarith
    have m2' : m false false = 0 := by linarith
    have g1 : g true false = -(g true true + g false false) - g false true := by linarith
    cases c <;> cases c' <;> simp [compG, comp, dark, sw, m1', m2', m3, g1] <;> ring
  linarith

/-- Two copies and ANY pair of exclusive ways, not both of weight 0, with weight 0 together. -/
theorem limit_any (g m : Bool → Bool → ℝ) (hm : ∀ c c', m c c' = - m c' c)
    (dark0 : g true true + g false false + g true false + g false true = 0) (lit : 0 < g true true + g false false)
    (R J : Ω → Ω → ℝ) (L : Fin 4 → Ω → Bool)
    (hR : ∀ h k, R k h = R h k) (hJ : ∀ h k, J k h = - J h k) (P : Fin 4 → Fin 4 → Bool → Bool → ℝ)
    (c02 : Ctx R J L 0 2 (P 0 2)) (c03 : Ctx R J L 0 3 (P 0 3))
    (c12 : Ctx R J L 1 2 (P 1 2)) (c13 : Ctx R J L 1 3 (P 1 3)) (n : ∀ i j, ∑ x, ∑ y, P i j x y = 1)
    (pos1 : 0 ≤ weight (compG g m R J) (event 1 L)) (pos2 : 0 ≤ weight (compG g m R J) (event (-1) L)) :
    (avg (P 0 2) + avg (P 1 2) + avg (P 0 3) - avg (P 1 3)) ^ 2 ≤ 8 := by
  rw [any_dark_pair g m hm dark0 R J 1 (Or.inl rfl) L] at pos1
  rw [any_dark_pair g m hm dark0 R J (-1) (Or.inr rfl) L] at pos2
  exact quantum_limit _ (by linarith) R J L hR hJ P c02 c03 c12 c13 n pos1 pos2

/-- No foreign body: closure and a joint functional are enough. -/
theorem no_partner {𝒞 : ∀ (ι : Type) [Fintype ι], (ι → ι → ℂ) → Prop} (C : ClosureFull.Closed 𝒞)
    {D : Ω → Ω → ℂ} (hD : 𝒞 Ω D) (L : Fin 4 → Ω → Bool) (P : Fin 4 → Fin 4 → Bool → Bool → ℝ)
    (c02 : Ctx (fun h k => (D h k).re) (fun h k => (D h k).im) L 0 2 (P 0 2))
    (c03 : Ctx (fun h k => (D h k).re) (fun h k => (D h k).im) L 0 3 (P 0 3))
    (c12 : Ctx (fun h k => (D h k).re) (fun h k => (D h k).im) L 1 2 (P 1 2))
    (c13 : Ctx (fun h k => (D h k).re) (fun h k => (D h k).im) L 1 3 (P 1 3))
    (n : ∀ i j, ∑ x, ∑ y, P i j x y = 1) :
    (avg (P 0 2) + avg (P 1 2) + avg (P 0 3) - avg (P 1 3)) ^ 2 ≤ 8 := by
  set R : Ω → Ω → ℝ := fun h k => (D h k).re with hR
  obtain ⟨r00, r22, r02, r20, -⟩ := ctx_moments c02 (n 0 2)
  obtain ⟨-, r33, r03, r30, -⟩ := ctx_moments c03 (n 0 3)
  obtain ⟨r11, -, r12, r21, -⟩ := ctx_moments c12 (n 1 2)
  obtain ⟨-, -, r13, r31, -⟩ := ctx_moments c13 (n 1 3)
  have sym : G R L 1 0 = G R L 0 1 := by
    rw [G_apply, G_apply, sum_comm]
    exact sum_congr rfl fun h _ => sum_congr rfl fun k _ => by
      have := congrArg Complex.re (C.herm hD h k); simp at this; simp only [hR, this]; ring
  by_cases neg : ∃ h k, R h k < 0
  · obtain ⟨h, k, hk⟩ := neg
    have one : ∀ a b : Ω, ClosureFull.B D (ClosureFull.ind {a}) (ClosureFull.ind {b}) = D a b := by
      intro a b; simp [ClosureFull.B, ClosureFull.ind, apply_ite ((↑) : ℝ → ℂ)]
    have ne : h ≠ k := by
      rintro rfl
      have := C.pos hD {h}; rw [one] at this; simp only [hR] at hk; linarith
    have dis : Disjoint ({h} : Finset Ω) {k} := by simpa using ne
    have dk : ClosureFull.Dark D {h} {k} := by unfold ClosureFull.Dark; rw [one]; exact hk
    have q : ∀ (i : Fin 4) (e t : ℝ), 0 ≤ G R L 0 0 + G R L 1 1 + e * (G R L 0 1 + G R L 1 0) * e * e
        - t * (G R L 0 i + G R L i 0) - t * e * (G R L 1 i + G R L i 1) + t ^ 2 * G R L i i ∨ e ^ 2 ≠ 1 := by
      intro i e t
      by_cases he : e ^ 2 = 1
      · left
        have := ClosureFull.real_pos C hD dis dk hD fun h => (sg (L 0 h) : ℝ) + e * sg (L 1 h) - t * sg (L i h)
        have ex : (ClosureFull.B D (fun h => (sg (L 0 h) : ℝ) + e * sg (L 1 h) - t * sg (L i h))
            (fun h => (sg (L 0 h) : ℝ) + e * sg (L 1 h) - t * sg (L i h))).re
            = G R L 0 0 + e ^ 2 * G R L 1 1 + e * (G R L 0 1 + G R L 1 0)
              - t * (G R L 0 i + G R L i 0) - t * e * (G R L 1 i + G R L i 1) + t ^ 2 * G R L i i := by
          simp only [G_apply, ClosureFull.B, Complex.re_sum, mul_sum, ← sum_add_distrib, ← sum_sub_distrib, hR]
          refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => ?_
          rw [Complex.mul_re, Complex.mul_re]
          simp only [Complex.ofReal_re, Complex.ofReal_im, Complex.mul_im]; ring
        rw [ex, he] at this
        have e3 : e * (G R L 0 1 + G R L 1 0) * e * e = e ^ 2 * (e * (G R L 0 1 + G R L 1 0)) := by ring
        rw [e3, he]; linarith
      · right; exact he
    have a1 := (q 2 1 (avg (P 0 2) + avg (P 1 2))).resolve_right (by norm_num)
    have a2 := (q 3 (-1) (avg (P 0 3) - avg (P 1 3))).resolve_right (by norm_num)
    rw [r00, r11, sym, r02, r20, r12, r21, r22] at a1
    rw [r00, r11, sym, r03, r30, r13, r31, r33] at a2
    nlinarith [sq_nonneg (avg (P 0 2) + avg (P 1 2) - (avg (P 0 3) - avg (P 1 3)))]
  · push Not at neg
    have tot : ∑ h, ∑ k, R h k = 1 := by
      have := split R L 0 2 (fun _ _ => 1) (fun _ _ => 1)
      simp only [one_mul, mul_one] at this
      rw [this]; simp only [Fintype.sum_bool, (c02 _ _ _ _).1]; simp
      have := n 0 2; simp only [Fintype.sum_bool] at this; linarith
    have b : ∀ h k, (sg (L 0 h) : ℝ) * sg (L 2 k) + sg (L 1 h) * sg (L 2 k) + sg (L 0 h) * sg (L 3 k) - sg (L 1 h) * sg (L 3 k) ≤ 2
        ∧ -2 ≤ (sg (L 0 h) : ℝ) * sg (L 2 k) + sg (L 1 h) * sg (L 2 k) + sg (L 0 h) * sg (L 3 k) - sg (L 1 h) * sg (L 3 k) := by
      intro h k; cases L 0 h <;> cases L 1 h <;> cases L 2 k <;> cases L 3 k <;> norm_num [sg]
    have e : avg (P 0 2) + avg (P 1 2) + avg (P 0 3) - avg (P 1 3) = ∑ h, ∑ k, R h k *
        ((sg (L 0 h) : ℝ) * sg (L 2 k) + sg (L 1 h) * sg (L 2 k) + sg (L 0 h) * sg (L 3 k) - sg (L 1 h) * sg (L 3 k)) := by
      rw [← r02, ← r12, ← r03, ← r13]; simp only [G_apply, ← sum_add_distrib, ← sum_sub_distrib]
      exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
    have up : avg (P 0 2) + avg (P 1 2) + avg (P 0 3) - avg (P 1 3) ≤ 2 := by
      rw [e, ← mul_one (2:ℝ), ← tot, mul_sum]; simp_rw [mul_sum]
      exact sum_le_sum fun h _ => sum_le_sum fun k _ => by nlinarith [neg h k, (b h k).1]
    have lo : -2 ≤ avg (P 0 2) + avg (P 1 2) + avg (P 0 3) - avg (P 1 3) := by
      rw [e, ← mul_one (-2:ℝ), ← tot, mul_sum]; simp_rw [mul_sum]
      exact sum_le_sum fun h _ => sum_le_sum fun k _ => by nlinarith [neg h k, (b h k).2]
    nlinarith
end Copies
#print axioms Copies.limit_any
#print axioms Copies.no_partner
