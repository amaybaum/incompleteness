import Mathlib.Order.Fin.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.Field.Basic

/-!
# A return triggered by a persistent edge

A local trace gives drive minus gap at ordered susceptible times.
Pad an inactive site with a negative margin. The proposed orientation
and epoch are verified against both coupled first-crossing equations.
-/

noncomputable section
namespace WriteReturn

set_option autoImplicit false

variable {k n m : ℕ}

abbrev Trace (n : ℕ) := Fin n → ℝ

structure Pulse (n : ℕ) where
  value : Fin n → Trace n
  nonneg : ∀ u t, 0 ≤ value u t
  flight : ∀ u t, t ≤ u → value u t = 0

structure Row (n : ℕ) where
  writer : Trace n
  rival : Trace n
  out : Pulse n
  back : Pulse n
  epoch : Fin n

def net (d : Trace n) (h : Pulse n) (a : ℝ) : Option (Fin n) → Trace n
  | none => d
  | some u => fun t => d t - a * h.value u t

def First (d : Trace n) : Option (Fin n) → Prop
  | none => ∀ t, d t < 0
  | some u => 0 ≤ d u ∧ ∀ t, t < u → d t < 0

def Run (r : Row n) (a : ℝ) (u v : Option (Fin n)) : Prop :=
  First (net r.writer r.back a v) u ∧ First (net r.rival r.out a u) v

def Only (r : Row n) (a : ℝ) : Prop :=
  ∀ u v, Run r a u v ↔ u = some r.epoch ∧ v = none

def Clear (r : Row n) (a : ℝ) : Prop :=
  First r.writer (some r.epoch) ∧ ∀ t, r.rival t < a * r.out.value r.epoch t

theorem unique {d : Trace n} {u v : Option (Fin n)}
    (hu : First d u) (hv : First d v) : u = v := by
  cases u with
  | none =>
    cases v with
    | none => rfl
    | some j => exact (not_lt_of_ge hv.1 (hu j)).elim
  | some i =>
    cases v with
    | none => exact (not_lt_of_ge hu.1 (hv i)).elim
    | some j =>
      apply congrArg some
      rcases lt_trichotomy i j with h | h | h
      · exact (not_lt_of_ge hu.1 (hv.2 i h)).elim
      · exact h
      · exact (not_lt_of_ge hv.1 (hu.2 j h)).elim

/-- A simultaneous or earlier rival cannot be inhibited by this writer.
A later rival cannot influence the writer through its first crossing. -/
theorem only_iff (r : Row n) {a : ℝ} (ha : 0 ≤ a) :
    Only r a ↔ Clear r a := by
  have ready : Run r a (some r.epoch) none ↔ Clear r a := by
    simp only [Run, Clear, net, First, sub_neg]
  constructor
  · intro h
    exact ready.mp ((h _ _).mpr ⟨rfl, rfl⟩)
  intro h u v
  constructor
  · intro run
    have before : ∀ t, t ≤ r.epoch → net r.writer r.back a v t = r.writer t := by
      intro t ht
      cases v with
      | none => rfl
      | some i =>
        have reaches : 0 ≤ r.rival i := by
          have actual : 0 ≤ net r.rival r.out a u i := run.2.1
          cases u with
          | none => exact actual
          | some j => exact actual.trans (sub_le_self _ (mul_nonneg ha (r.out.nonneg j i)))
        have after : r.epoch < i := by
          apply lt_of_not_ge
          intro hi
          have e := h.2 i
          rw [r.out.flight _ _ hi, mul_zero] at e
          exact (not_lt_of_ge reaches) e
        simp only [net, r.back.flight _ _ (ht.trans after.le), mul_zero, sub_zero]
    have matchTime : First (net r.writer r.back a v) (some r.epoch) := by
      refine ⟨?_, ?_⟩
      · rw [before _ le_rfl]
        exact h.1.1
      · intro t ht
        rw [before _ ht.le]
        exact h.1.2 t ht
    have hu := unique run.1 matchTime
    subst u
    exact ⟨rfl, unique run.2 (ready.mpr h).2⟩
  · rintro ⟨rfl, rfl⟩
    exact ready.mpr h

/-- Probe traces are attached to the verified prefix. The first writer
stays disarmed, the old mark survives, and every fresh edge earns one
timely increment. The two paths differ only by the remaining inhibition. -/
structure Probe (m : ℕ) where
  packet : Trace m
  vacancy : Trace m
  live : Trace m
  diverted : Trace m
  nonneg : ∀ t, 0 ≤ diverted t
  weaker : ∀ t, diverted t ≤ live t
  quiet : ∀ t, vacancy t < 0

def Can (p : Probe m) (a : ℝ) (h : Trace m) : Prop :=
  (∃ t, a * h t ≤ p.packet t) ∧ ∀ t, p.vacancy t < a * h t

def Changed (p : Probe m) (a : ℝ) : Prop :=
  ¬ (Can p a p.live ↔ Can p a p.diverted)

theorem changed_iff (p : Probe m) {a : ℝ} (ha : 0 ≤ a) :
    Changed p a ↔ (∃ i, a * p.diverted i ≤ p.packet i) ∧
      ∀ j, p.packet j < a * p.live j := by
  have d (t) := (p.quiet t).trans_le (mul_nonneg ha (p.nonneg t))
  have w (t) := mul_le_mul_of_nonneg_left (p.weaker t) ha
  have l (t) := (d t).trans_le (w t)
  constructor
  · intro diff
    have yes : ∃ i, a * p.diverted i ≤ p.packet i := by
      by_contra no
      apply diff
      constructor
      · rintro ⟨⟨i, hi⟩, _⟩
        exact ⟨⟨i, (w i).trans hi⟩, d⟩
      · intro hit
        exact (no hit.1).elim
    refine ⟨yes, ?_⟩
    intro j
    apply lt_of_not_ge
    intro hj
    exact diff ⟨fun _ => ⟨yes, d⟩, fun _ => ⟨⟨j, hj⟩, l⟩⟩
  · rintro ⟨yes, all⟩ eqv
    obtain ⟨⟨i, hi⟩, _⟩ := eqv.mpr ⟨yes, d⟩
    exact (not_le_of_gt (all i)) hi

def cap (p : Probe m) (b : ℝ) (i : Fin m) : ℝ :=
  if p.diverted i = 0 then b else min b (p.packet i / p.diverted i)

theorem endpoint (p : Probe m) (b : ℝ) (i : Fin m) :
    cap p b i ≤ b ∧ ∀ a, a ≤ b → a * p.diverted i ≤ p.packet i →
      a ≤ cap p b i ∧ cap p b i * p.diverted i ≤ p.packet i := by
  by_cases h : p.diverted i = 0
  · rw [cap, if_pos h]
    refine ⟨le_rfl, ?_⟩
    intro a ha hit
    exact ⟨ha, by simpa only [h, mul_zero] using hit⟩
  have pos := lt_of_le_of_ne (p.nonneg i) (Ne.symm h)
  rw [cap, if_neg h]
  exact ⟨min_le_left _ _, fun _ ha hit =>
    ⟨le_min ha ((le_div_iff₀ pos).mpr hit), (le_div_iff₀ pos).mp (min_le_right _ _)⟩⟩

/-- One common strength across all first slots and a change on at least
one eligible continuation. The list for an ineligible prefix is empty. -/
theorem common (r : Fin k → Row n) (tails : Fin k → List (Probe m))
    {lo hi : ℝ} (hlo : 0 ≤ lo) :
    (∃ a, lo ≤ a ∧ a ≤ hi ∧ (∀ x, Only (r x) a) ∧
      ∃ x, ∃ p ∈ tails x, Changed p a) ↔
    ∃ x, ∃ p ∈ tails x, ∃ i, let c := cap p hi i
      lo ≤ c ∧ c * p.diverted i ≤ p.packet i ∧
        (∀ y, Clear (r y) c) ∧ ∀ j, p.packet j < c * p.live j := by
  constructor
  · rintro ⟨a, low, high, rows, x, p, hp, diff⟩
    have ha := hlo.trans low
    obtain ⟨⟨i, hit⟩, blocked⟩ := (changed_iff p ha).mp diff
    obtain ⟨inc, ok⟩ := (endpoint p hi i).2 a high hit
    refine ⟨x, p, hp, i, low.trans inc, ok, ?_, ?_⟩
    · intro y
      obtain ⟨f, g⟩ := (only_iff (r y) ha).mp (rows y)
      exact ⟨f, fun t => (g t).trans_le
        (mul_le_mul_of_nonneg_right inc ((r y).out.nonneg _ _))⟩
    · intro j
      exact (blocked j).trans_le
        (mul_le_mul_of_nonneg_right inc ((p.nonneg j).trans (p.weaker j)))
  · rintro ⟨x, p, hp, i, low, hit, rows, blocked⟩
    have hc := hlo.trans low
    exact ⟨cap p hi i, low, (endpoint p hi i).1,
      fun y => (only_iff (r y) hc).mpr (rows y), x, p, hp,
      (changed_iff p hc).mpr ⟨⟨i, hit⟩, blocked⟩⟩

#print axioms unique
#print axioms only_iff
#print axioms changed_iff
#print axioms endpoint
#print axioms common

end WriteReturn
end
