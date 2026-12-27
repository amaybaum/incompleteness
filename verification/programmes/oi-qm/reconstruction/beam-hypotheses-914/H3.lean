import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# Two contacts with the same spent capacitor

MissedTrim.share with the other endpoint explicit, at difference retention
one half. Inputs and doses use one fixed gap unit. The nominal blocked dose
k is allowed to vary throughout the stated common calibration interval.
The circuit and the preparation of the counted starts are conditional.
-/

namespace SpentReference
set_option autoImplicit false

def share (g t p r : ℝ) : Prop :=
  p + r = g + t ∧ 2 * (p - r) = g - t

variable {g t p r u v k : ℝ}

/-- The first reference endpoint r enters the second exchange. -/
theorem endpoints :
    share g t p r ∧ share p r u v ↔
      4*p = 3*g + t ∧ 4*r = g + 3*t ∧
      8*u = 5*g + 3*t ∧ 8*v = 3*g + 5*t := by
  unfold share
  constructor
  · rintro ⟨⟨a, b⟩, c, d⟩
    exact ⟨by linarith, by linarith, by linarith, by linarith⟩
  · rintro ⟨a, b, c, d⟩
    exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩

def lowTest (k x : ℝ) (hit : Prop) : Prop :=
  0 < x ∧ x ≤ 2*k ∧ (x ≤ k ↔ hit)

/-- Sham, one contact and two. Include equality at the lower calibration
limit. The upper limit would admit an extra hit for g = 3 and t = 6. -/
theorem low (path : share g t p r ∧ share p r u v)
    (old : g = 3 ∨ g = 5) (ref : t = 2 ∨ t = 4 ∨ t = 6)
    (lo : 31 ≤ 8*k) (hi : 8*k < 33) :
    lowTest k g (g = 3) ∧ lowTest k p (g = 3) ∧
    lowTest k u (t = 2 ∨ t = 4 ∧ g = 3) := by
  obtain ⟨e, _, f, _⟩ := endpoints.mp path
  have gl : 3 ≤ g := by rcases old with a | a <;> linarith only [a]
  have gh : g ≤ 5 := by rcases old with a | a <;> linarith only [a]
  have tl : 2 ≤ t := by rcases ref with a | a | a <;> linarith only [a]
  have th : t ≤ 6 := by rcases ref with a | a | a <;> linarith only [a]
  refine ⟨⟨by linarith, by linarith, ?_⟩, ⟨by linarith, by linarith, ?_⟩,
    by linarith, by linarith, ?_⟩
  · constructor
    · intro h
      exact old.resolve_right (by intro a; linarith)
    · intro a
      linarith
  · constructor
    · intro h
      exact old.resolve_right (by intro a; linarith)
    · intro a
      linarith
  · constructor
    · intro h
      rcases ref with a | a | a
      · exact Or.inl a
      · exact Or.inr ⟨a, old.resolve_right (by intro b; linarith)⟩
      · linarith
    · rintro (a | ⟨a, b⟩) <;> linarith

/-- The other site misses the blocked, balanced and long residual doses,
takes the bright dose and still recalls its own stock at the short dose. -/
theorem high (path : share g 12 p r ∧ share p r u v)
    (old : g = 11 ∨ g = 13) (lo : 31 ≤ 8*k) (hi : 8*k < 33)
    {x : ℝ} (slot : x = g ∨ x = p ∨ x = u) :
    5*k < 2*x ∧ x ≤ 4*k ∧ (x ≤ 3*k ↔ g = 11) := by
  obtain ⟨e, _, f, _⟩ := endpoints.mp path
  have left (a : g = 11) : 11 ≤ x ∧ 8*x ≤ 91 := by
    rcases slot with b | b | b <;> constructor <;> linarith
  have right (a : g = 13) : 101 ≤ 8*x ∧ x ≤ 13 := by
    rcases slot with b | b | b <;> constructor <;> linarith
  rcases old with a | a
  · obtain ⟨l, h⟩ := left a
    exact ⟨by linarith, by linarith, fun _ => a, by intro; linarith⟩
  · obtain ⟨l, h⟩ := right a
    exact ⟨by linarith, by linarith, by intro; linarith, by intro; linarith⟩

/-- In the port-zero low orientation a,b,c are counts by initial reference
level. Inside each, i,j,m count old gaps of 3. The same tickets give the
sham (also one-contact) count P and the two-contact count Q. -/
theorem joint_counts {a b c P Q : ℕ} :
    (∃ i j m : ℕ, i ≤ a ∧ j ≤ b ∧ m ≤ c ∧ P = i+j+m ∧ Q = a+j) ↔
    a ≤ Q ∧ Q ≤ a+b ∧ Q ≤ P+a ∧ P ≤ Q+c := by
  constructor
  · rintro ⟨i, j, m, ha, hb, hc, hp, hq⟩
    omega
  · rintro ⟨l, h, s, t⟩
    by_cases e : P ≤ Q
    · refine ⟨P+a-Q, Q-a, 0, ?_⟩
      omega
    · refine ⟨a, Q-a, P-Q, ?_⟩
      omega

#print axioms endpoints
#print axioms low
#print axioms high
#print axioms joint_counts

end SpentReference
