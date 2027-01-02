import Std

/- Matrix-free core of the midpoint test. Scalars can be nonnegative reals
   with their usual addition. The conditional-state and apparatus arguments
   in REPORT.md justify the premises, not axioms of this file. -/
namespace Record
structure Costs (R : Type) [Add R] [LE R] where
  mono : ∀ {a b c d : R}, a ≤ b → c ≤ d → a + c ≤ b + d
  trans : ∀ {a b c : R}, a ≤ b → b ≤ c → a ≤ c
  refl : ∀ a : R, a ≤ a
  assoc : ∀ a b c : R, (a + b) + c = a + (b + c)
  comm : ∀ a b : R, a + b = b + a

variable {R S : Type} [Add R] [LE R]

/-- Pointwise conditional losses lower-bound the cost on a rotated input.
    w and v include the outcome weights. -/
theorem branchBound (c : Costs R) (k w v m₁ m₂ d₁ d₂ : R)
    (split : k = w + v) (hw : w ≤ m₁ + d₁) (hv : v ≤ m₂ + d₂) :
    k ≤ (m₁ + m₂) + (d₁ + d₂) := by
  rw [split]
  have h := c.mono hw hv
  rw [c.assoc m₁ d₁ (m₂ + d₂), ← c.assoc d₁ m₂ d₂, c.comm d₁ m₂,
      c.assoc m₂ d₁ d₂, ← c.assoc m₁ m₂ (d₁ + d₂)] at h
  exact h

/-- Total disturbance plus readout error controls the separation witness,
    with a separate covariance defect for each rotated input. -/
theorem midpointBound (c : Costs R) (a b x y : S) (m : S → R)
    (kx ky dx dy ra rb da db cx cy : R)
    (midpoint : m x + m y = m a + m b)
    (cutX : kx ≤ m x + dx) (cutY : ky ≤ m y + dy)
    (errA : m a ≤ ra + da) (errB : m b ≤ rb + db)
    (covX : dx ≤ da + cx) (covY : dy ≤ db + cy) :
    kx + ky ≤ ((ra + da) + (rb + db)) + ((da + cx) + (db + cy)) := by
  have h := branchBound c (kx + ky) kx ky (m x) (m y) dx dy rfl cutX cutY
  rw [midpoint] at h
  exact c.trans h (c.mono (c.mono errA errB) (c.mono covX covY))

/-- Deterministic zero-error specialization. A conditional state selected
    with positive probability must answer both questions with certainty. -/
theorem impossible {A : Type} [Zero A] [Add A]
    (nonneg : ∀ u v : A, u + v = 0 → u = 0)
    (zero : (0 : A) + 0 = 0)
    (a b x y : S) (m : S → A) (e f : S → Prop)
    (midpoint : m x + m y = m a + m b)
    (left : m a = 0) (right : m b = 0)
    (conditional : m x = 0 → ∃ z, f z ∧ e z)
    (sharp : ∀ z, f z → z = x) (interior : ¬e x) : False := by
  rw [left, right, zero] at midpoint
  obtain ⟨z, hf, he⟩ := conditional (nonneg _ _ midpoint)
  exact interior ((sharp z hf) ▸ he)
end Record

#print axioms Record.branchBound
#print axioms Record.midpointBound
#print axioms Record.impossible
