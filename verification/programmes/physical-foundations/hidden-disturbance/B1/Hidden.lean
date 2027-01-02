import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
/-! Hidden change: when is a real change in single runs invisible in every count?  F is any ordered field. -/
open Finset
variable {F : Type} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
variable {X I Ω : Type} [Fintype X] [Fintype I] [Fintype Ω]

/-- COVERED OR SEEN.  K: a contact as seen in the accessible world X (chance of x → y).  m: an even spread kept by K.
ρ·m: what somebody knows.  The whole law stays as it was exactly when every change that can happen
joins two contents that were equally likely (relative to m).  Nothing can be compensated on average. -/
theorem covered_or_seen (m ρ : X → F) (K : X → X → F) (hm : ∀ x, 0 ≤ m x) (h0 : ∀ x y, 0 ≤ K x y)
    (row : ∀ x, ∑ y, K x y = 1) (inv : ∀ y, ∑ x, m x * K x y = m y) :
    (∀ y, ∑ x, m x * ρ x * K x y = m y * ρ y) ↔ ∀ x y, m x * K x y ≠ 0 → ρ x = ρ y := by
  constructor
  · intro h
    have e : ∑ x, ∑ y, m x * K x y * (ρ x - ρ y)^2 = 0 := by
      have a : ∑ x, ∑ y, m x * K x y * (ρ x)^2 = ∑ x, m x * (ρ x)^2 := by
        refine sum_congr rfl fun x _ => ?_
        rw [← sum_mul, ← mul_sum, row, mul_one]
      have b : ∑ x, ∑ y, m x * K x y * (ρ y)^2 = ∑ y, m y * (ρ y)^2 := by
        rw [sum_comm]; refine sum_congr rfl fun y _ => ?_
        rw [← sum_mul, inv]
      have c : ∑ x, ∑ y, m x * K x y * (ρ x * ρ y) = ∑ y, m y * (ρ y)^2 := by
        rw [sum_comm]; refine sum_congr rfl fun y _ => ?_
        have : ∀ x, m x * K x y * (ρ x * ρ y) = (m x * ρ x * K x y) * ρ y := fun x => by ring
        simp_rw [this]; rw [← sum_mul, h]; ring
      have d : ∀ x y, m x * K x y * (ρ x - ρ y)^2
          = m x * K x y * (ρ x)^2 + m x * K x y * (ρ y)^2 - 2 * (m x * K x y * (ρ x * ρ y)) := fun x y => by ring
      simp_rw [d, sum_sub_distrib, sum_add_distrib, ← mul_sum]
      rw [a, b, c]; ring
    have nn : ∀ x y, 0 ≤ m x * K x y * (ρ x - ρ y)^2 := fun x y => mul_nonneg (mul_nonneg (hm x) (h0 x y)) (sq_nonneg _)
    intro x y p
    have e1 := (sum_eq_zero_iff_of_nonneg fun x _ => sum_nonneg fun y _ => nn x y).1 e x (mem_univ x)
    have e2 := (sum_eq_zero_iff_of_nonneg fun y _ => nn x y).1 e1 y (mem_univ y)
    have e3 := (mul_eq_zero.1 e2).resolve_left p
    exact sub_eq_zero.1 (pow_eq_zero_iff (two_ne_zero) |>.1 e3)
  · intro h y
    have : ∀ x, m x * ρ x * K x y = m x * K x y * ρ y := fun x => by
      by_cases q : m x * K x y = 0
      · rw [q, zero_mul, show m x * ρ x * K x y = (m x * K x y) * ρ x by ring, q, zero_mul]
      · rw [← h x y q]; ring
    simp_rw [this]; rw [← sum_mul, inv]

/-- KICKS: kick k (a one-to-one change π k) comes with chance ν k.  The law μ survives the mixture exactly when it survives
each possible kick alone. -/
theorem no_compensation (ν : I → F) (π : I → Equiv.Perm X) (μ : X → F) (h0 : ∀ k, 0 ≤ ν k) (h1 : ∑ k, ν k = 1) :
    (∀ y, ∑ k, ν k * μ (π k y) = μ y) ↔ ∀ k, ν k ≠ 0 → ∀ y, μ (π k y) = μ y := by
  constructor
  · intro h
    have e : ∑ k, ∑ y, ν k * (μ y - μ (π k y))^2 = 0 := by
      have a : ∑ k, ∑ y, ν k * (μ y)^2 = ∑ y, (μ y)^2 := by
        simp_rw [← mul_sum]; rw [← sum_mul, h1, one_mul]
      have b : ∑ k, ∑ y, ν k * (μ (π k y))^2 = ∑ y, (μ y)^2 := by
        have : ∀ k, ∑ y, ν k * (μ (π k y))^2 = ν k * ∑ y, (μ y)^2 := fun k => by
          rw [← mul_sum, Equiv.sum_comp (π k) fun y => (μ y)^2]
        simp_rw [this]; rw [← sum_mul, h1, one_mul]
      have c : ∑ k, ∑ y, ν k * (μ y * μ (π k y)) = ∑ y, (μ y)^2 := by
        rw [sum_comm]; refine sum_congr rfl fun y _ => ?_
        have : ∀ k, ν k * (μ y * μ (π k y)) = (ν k * μ (π k y)) * μ y := fun k => by ring
        simp_rw [this]; rw [← sum_mul, h]; ring
      have d : ∀ k y, ν k * (μ y - μ (π k y))^2
          = ν k * (μ y)^2 + ν k * (μ (π k y))^2 - 2 * (ν k * (μ y * μ (π k y))) := fun k y => by ring
      simp_rw [d, sum_sub_distrib, sum_add_distrib, ← mul_sum] at *
      rw [a, b, c]; ring
    have nn : ∀ k y, 0 ≤ ν k * (μ y - μ (π k y))^2 := fun k y => mul_nonneg (h0 k) (sq_nonneg _)
    intro k p y
    have e1 := (sum_eq_zero_iff_of_nonneg fun k _ => sum_nonneg fun y _ => nn k y).1 e k (mem_univ k)
    have e2 := (sum_eq_zero_iff_of_nonneg fun y _ => nn k y).1 e1 y (mem_univ y)
    exact (sub_eq_zero.1 (pow_eq_zero_iff (two_ne_zero) |>.1 ((mul_eq_zero.1 e2).resolve_left p))).symm
  · intro h y
    have : ∀ k, ν k * μ (π k y) = ν k * μ y := fun k => by
      by_cases q : ν k = 0
      · simp [q]
      · rw [h k q]
    simp_rw [this]; rw [← sum_mul, h1, one_mul]

/-- MATTER READ BY MATTER OF ITS OWN KIND: the kicks have the same spread μ as the thing kicked.  If reading doesn't show,
every value that can occur at all is as likely as the value 0, and μ is even along each such step. -/
theorem own_kind {G : Type} [AddCommGroup G] [Fintype G] (μ : G → F) (h0 : ∀ k, 0 ≤ μ k) (h1 : ∑ k, μ k = 1)
    (h : ∀ y, ∑ k, μ k * μ (y - k) = μ y) : (∀ k, μ k ≠ 0 → ∀ y, μ (y - k) = μ y) ∧ ∀ k, μ k ≠ 0 → μ k = μ 0 := by
  have a := (no_compensation μ (fun k => Equiv.subRight k) μ h0 h1).1 (by simpa using h)
  exact ⟨fun k p y => by simpa using a k p y, fun k p => by have := a k p k; simpa using this.symm⟩

/-- A HIDDEN CHANGE COSTS KNOWLEDGE: a, b = answer before and after, same chance of "yes" (given any record).
Then changes in single runs are at most twice as frequent as the error of the best guess. -/
theorem change_needs_ignorance (d : Ω → F) (h0 : ∀ w, 0 ≤ d w) (a b : Ω → Bool)
    (same : (∑ w, if a w then d w else 0) = ∑ w, if b w then d w else 0) :
    (∑ w, if a w = b w then 0 else d w) ≤ 2 * (∑ w, if a w then d w else 0) ∧
    (∑ w, if a w = b w then 0 else d w) ≤ 2 * (∑ w, if a w then 0 else d w) := by
  have s2 : (∑ w, if a w then 0 else d w) = ∑ w, if b w then 0 else d w := by
    have t : ∀ c : Ω → Bool, (∑ w, if c w then d w else 0) + (∑ w, if c w then 0 else d w) = ∑ w, d w := fun c => by
      rw [← sum_add_distrib]; exact sum_congr rfl fun w _ => by split_ifs <;> simp
    have := t a; have := t b; linarith
  constructor
  · rw [two_mul]; nth_rw 2 [same]; rw [← sum_add_distrib]
    exact sum_le_sum fun w _ => by have := h0 w; cases a w <;> cases b w <;> simp [this]
  · rw [two_mul]; nth_rw 2 [s2]; rw [← sum_add_distrib]
    exact sum_le_sum fun w _ => by have := h0 w; cases a w <;> cases b w <;> simp [this]

/-- NO RECORD FORETELLS ALL NINE.  Nine comparisons in a square; six runs (rows and columns); in each run the product is t c,
and the six products multiply to −1 (true = minus).  e: chance that an answer differs from a guess g; gentle reading: the same
in both runs in which a comparison occurs.  Then in some run the three chances of error add up to at least 1. -/
def cell (c : Fin 6) (i : Fin 3) : Fin 9 := if c.val < 3 then Fin.ofNat 9 (3 * c.val + i.val) else Fin.ofNat 9 (3 * i.val + (c.val - 3))
theorem parity : ∀ g : Fin 9 → Bool, ∀ t : Fin 6 → Bool, (t 0 ^^ t 1 ^^ t 2 ^^ t 3 ^^ t 4 ^^ t 5) = true →
    ∃ c, (g (cell c 0) ^^ g (cell c 1) ^^ g (cell c 2)) ≠ t c := by
  intro g t h; by_contra q; push Not at q
  have q0 : (g 0 ^^ g 1 ^^ g 2) = t 0 := q 0
  have q1 : (g 3 ^^ g 4 ^^ g 5) = t 1 := q 1
  have q2 : (g 6 ^^ g 7 ^^ g 8) = t 2 := q 2
  have q3 : (g 0 ^^ g 3 ^^ g 6) = t 3 := q 3
  have q4 : (g 1 ^^ g 4 ^^ g 7) = t 4 := q 4
  have q5 : (g 2 ^^ g 5 ^^ g 8) = t 5 := q 5
  rw [← q0, ← q1, ← q2, ← q3, ← q4, ← q5] at h
  revert h
  cases g 0 <;> cases g 1 <;> cases g 2 <;> cases g 3 <;> cases g 4 <;> cases g 5 <;> cases g 6 <;> cases g 7 <;> cases g 8 <;> decide
theorem no_record_foretells (d : Ω → F) (h0 : ∀ w, 0 ≤ d w) (h1 : ∑ w, d w = 1) (u : Ω → Fin 6 → Fin 3 → Bool) (t : Fin 6 → Bool)
    (prod : ∀ w c, (u w c 0 ^^ u w c 1 ^^ u w c 2) = t c) (odd : (t 0 ^^ t 1 ^^ t 2 ^^ t 3 ^^ t 4 ^^ t 5) = true)
    (g : Fin 9 → Bool) (e : Fin 9 → F) (gentle : ∀ c i, (∑ w, if u w c i = g (cell c i) then 0 else d w) = e (cell c i)) :
    ∃ c, 1 ≤ e (cell c 0) + e (cell c 1) + e (cell c 2) := by
  obtain ⟨c, hc⟩ := parity g t odd
  refine ⟨c, ?_⟩
  rw [← gentle, ← gentle, ← gentle, ← h1, ← sum_add_distrib, ← sum_add_distrib]
  refine sum_le_sum fun w _ => ?_
  have p := prod w c; have n := h0 w
  rw [← p] at hc; revert hc
  cases u w c 0 <;> cases u w c 1 <;> cases u w c 2 <;> cases g (cell c 0) <;> cases g (cell c 1) <;> cases g (cell c 2) <;> simp [n]
#print axioms covered_or_seen
#print axioms no_compensation
#print axioms own_kind
#print axioms change_needs_ignorance
#print axioms no_record_foretells
