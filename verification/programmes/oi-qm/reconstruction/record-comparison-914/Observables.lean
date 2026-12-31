import Std

/-!
# Weighted observations on an arbitrary space

The functional has laws only on the indicated class of functions. In the
sphere application they are bounded measurable functions, and the base
measure has mass four. The densities, individually, have integral one.
-/
namespace Records
open Std Lean.Grind Classical
noncomputable section

variable {K X : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

def positive (x : K) := if 0 < x then x else 0
def hit (x : K) : K := if 0 < x then 1 else 0
def lower (x y : K) := if x < y then x else y
def magnitude (x : K) := if x < 0 then -x else x

theorem nonnegMul {x y : K} (hx : 0 ≤ x) (hy : 0 ≤ y) : 0 ≤ x*y := by
  have := OrderedRing.mul_le_mul_of_nonneg_left hy hx
  grind

theorem squareNonneg (x : K) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact nonnegMul h h
  have hx : 0 ≤ -x := by grind
  have := nonnegMul hx hx
  grind

theorem positive_nonneg (x : K) : 0 ≤ positive x := by grind [positive]
theorem le_positive (x : K) : x ≤ positive x := by grind [positive]
omit [LE K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem hit_binary (x : K) : hit x = 0 ∨ hit x = 1 := by grind [hit]

/-- Values of L outside ok play no role. For example, extend integration
by zero there. No completeness, measurability of arbitrary sets, or
unit mass of the base functional is inferred. -/
structure Integral (X K : Type) [CommRing K] [LE K] [LT K] where
  ok : (X → K) → Prop
  L : (X → K) → K
  const : ∀ a, ok (fun _ => a)
  add : ∀ {f g}, ok f → ok g → ok (fun i => f i + g i)
  sub : ∀ {f g}, ok f → ok g → ok (fun i => f i - g i)
  mul : ∀ {f g}, ok f → ok g → ok (fun i => f i * g i)
  threshold : ∀ {f}, ok f → ok (fun i => hit (f i))
  linear : ∀ {f g}, ok f → ok g → L (fun i => f i + g i) = L f + L g
  scale : ∀ (a : K) {f}, ok f → L (fun i => a * f i) = a * L f
  mono : ∀ {f g}, ok f → ok g → (∀ i, f i ≤ g i) → L f ≤ L g

namespace Integral
variable (m : Integral X K) {f g : X → K}

omit [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem smul (a : K) (h : m.ok f) : m.ok (fun i => a * f i) :=
  m.mul (m.const a) h

omit [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem part (h : m.ok f) : m.ok (fun i => positive (f i)) := by
  have eq : (fun i => positive (f i)) = (fun i => hit (f i) * f i) := by
    funext i
    grind [hit, positive]
  rw [eq]
  exact m.mul (m.threshold h) h

theorem minOk (hf : m.ok f) (hg : m.ok g) : m.ok (fun i => lower (f i) (g i)) := by
  have eq : (fun i => lower (f i) (g i)) =
      (fun i => f i - positive (f i - g i)) := by
    funext i
    grind [lower, positive]
  rw [eq]
  exact m.sub hf (m.part (m.sub hf hg))

omit [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem diff (hf : m.ok f) (hg : m.ok g) :
    m.L (fun i => f i - g i) = m.L f - m.L g := by
  have t := m.linear (m.sub hf hg) hg
  have eq : (fun i => f i - g i + g i) = f := by funext i; grind
  rw [eq] at t
  grind

omit [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem zero : m.L (fun _ => 0) = 0 := by
  have t := m.scale 0 (m.const 1)
  have eq : (fun _ : X => (0:K) * 1) = (fun _ => 0) := by funext i; grind
  rw [eq] at t
  grind

omit [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem nonneg (hf : m.ok f) (h : ∀ i, 0 ≤ f i) : 0 ≤ m.L f := by
  have := m.mono (m.const 0) hf h
  rw [m.zero] at this
  exact this

/-- Sum evaluation at two points with any nonnegative weights. The
ambient space may be infinite. Only the evaluation has finite support. -/
def pair (i j : X) (a b : K) (ha : 0 ≤ a) (hb : 0 ≤ b) : Integral X K where
  ok _ := True
  L f := a * f i + b * f j
  const := by intros; trivial
  add := by intros; trivial
  sub := by intros; trivial
  mul := by intros; trivial
  threshold := by intros; trivial
  linear := by intros; grind
  scale := by intros; grind
  mono := by
    intro f g _ _ h
    have h₁ := OrderedRing.mul_le_mul_of_nonneg_left (h i) ha
    have h₂ := OrderedRing.mul_le_mul_of_nonneg_left (h j) hb
    grind

/-- Integrate after weighting by a fixed admissible density. -/
def weighted (r : X → K) (hr : m.ok r) (pos : ∀ i, 0 ≤ r i) : Integral X K where
  ok := m.ok
  L f := m.L (fun i => r i * f i)
  const := m.const
  add := m.add
  sub := m.sub
  mul := m.mul
  threshold := m.threshold
  linear := by
    intro f g hf hg
    have eq : (fun i => r i * (f i + g i)) =
        (fun i => r i * f i + r i * g i) := by funext i; grind
    rw [eq]
    exact m.linear (m.mul hr hf) (m.mul hr hg)
  scale := by
    intro a f hf
    have eq : (fun i => r i * (a * f i)) = (fun i => a * (r i * f i)) := by
      funext i
      grind
    rw [eq]
    exact m.scale a (m.mul hr hf)
  mono := by
    intro f g hf hg h
    exact m.mono (m.mul hr hf) (m.mul hr hg)
      (fun i => OrderedRing.mul_le_mul_of_nonneg_left (h i) (pos i))

end Integral
end
end Records

#print axioms Records.Integral.pair
#print axioms Records.Integral.weighted
