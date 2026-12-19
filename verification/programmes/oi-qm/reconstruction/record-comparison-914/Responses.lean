import Observables

/-!
# One committed record and two possible continuations

A true bit is a plus. A kernel specifies a law for each intervention at
the very same incoming point. No preparation argument enters that law.
-/

namespace Records
open Std Lean.Grind Classical
noncomputable section

inductive Setting where
  | path
  | cross
open Setting

variable {X K : Type}

structure Kernel {X K : Type} [CommRing K] [LE K] [LT K] (m : Integral X K) where
  p : Setting → Bool → Bool → X → K
  ok : ∀ j b t, m.ok (p j b t)
  pos : ∀ j b t i, 0 ≤ p j b t i
  full : ∀ j i, p j true true i + p j true false i +
    (p j false true i + p j false false i) = 1
  committed : ∀ b i, p path b true i + p path b false i =
    p cross b true i + p cross b false i

section Ring
variable [CommRing K] [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K]
  [OrderedRing K] {m : Integral X K} (k : Kernel m)

abbrev Kernel.q := k.p path true false
abbrev Kernel.u := k.p cross true true
abbrev Kernel.w := k.p cross true false

theorem Kernel.causal (i : X) :
    0 ≤ k.q i ∧ 0 ≤ k.u i ∧ 0 ≤ k.w i ∧
    k.q i ≤ k.u i + k.w i ∧ k.u i + k.w i ≤ 1 := by
  have := k.pos path true true i
  have := k.pos path true false i
  have := k.pos cross true true i
  have := k.pos cross true false i
  have := k.pos cross false true i
  have := k.pos cross false false i
  have := k.full cross i
  have := k.committed true i
  unfold q u w
  grind

omit [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
/-- Nonnegativity, total mass and commitment survive any common
normalized weighting represented by m. -/
theorem Kernel.observed (hm : m.L (fun _ => 1) = 1) :
    (∀ j b t, 0 ≤ m.L (k.p j b t)) ∧
    (∀ j, m.L (k.p j true true) + m.L (k.p j true false) +
      (m.L (k.p j false true) + m.L (k.p j false false)) = 1) ∧
    (∀ b, m.L (k.p path b true) + m.L (k.p path b false) =
      m.L (k.p cross b true) + m.L (k.p cross b false)) := by
  refine ⟨fun j b t => m.nonneg (k.ok j b t) (k.pos j b t), ?_, ?_⟩
  · intro j
    rw [← m.linear (k.ok j true true) (k.ok j true false),
        ← m.linear (k.ok j false true) (k.ok j false false),
        ← m.linear (m.add (k.ok j true true) (k.ok j true false))
          (m.add (k.ok j false true) (k.ok j false false))]
    simp only [k.full, hm]
  · intro b
    rw [← m.linear (k.ok path b true) (k.ok path b false),
        ← m.linear (k.ok cross b true) (k.ok cross b false)]
    simp only [k.committed]

/-- The three-label inequality before integration. The final hypothesis
is independent of the output kernel and may hold on other input spaces. -/
theorem threePoint {q u w a r x c d : K}
    (hq : 0 ≤ q) (hu : 0 ≤ u) (hw : 0 ≤ w) (hc : q ≤ u + w)
    (ha : 0 ≤ c*a) (hr : 0 ≤ r) (hx : 0 ≤ d*x) (order : c*a ≤ r + d*x) :
    c*(a*q) ≤ r*u + c*(a*w) + d*(x*q) := by
  let v := positive (q-w)
  have hv : 0 ≤ v := positive_nonneg _
  have vu : v ≤ u := by unfold v; grind [positive]
  have vq : v ≤ q := by unfold v; grind [positive]
  have cover : q ≤ w + v := by unfold v; grind [positive]
  have := OrderedRing.mul_le_mul_of_nonneg_left cover ha
  have := OrderedRing.mul_le_mul_of_nonneg_right order hv
  have := OrderedRing.mul_le_mul_of_nonneg_left vu hr
  have := OrderedRing.mul_le_mul_of_nonneg_left vq hx
  grind

theorem Kernel.three {a r x : X → K} {c d : K}
    (aok : m.ok a) (rok : m.ok r) (xok : m.ok x)
    (ha : ∀ i, 0 ≤ c*a i) (hr : ∀ i, 0 ≤ r i) (hx : ∀ i, 0 ≤ d*x i)
    (order : ∀ i, c*a i ≤ r i + d*x i) :
    c*m.L (fun i => a i*k.q i) ≤ m.L (fun i => r i*k.u i) +
      c*m.L (fun i => a i*k.w i) + d*m.L (fun i => x i*k.q i) := by
  have aq := m.mul aok (k.ok path true false)
  have ru := m.mul rok (k.ok cross true true)
  have aw := m.mul aok (k.ok cross true false)
  have xq := m.mul xok (k.ok path true false)
  have h := m.mono (m.smul c aq)
    (m.add (m.add ru (m.smul c aw)) (m.smul d xq)) (by
      intro i
      obtain ⟨hq,hu,hw,hc,_⟩ := k.causal i
      exact threePoint hq hu hw hc (ha i) (hr i) (hx i) (order i))
  rw [m.scale c aq, m.linear (m.add ru (m.smul c aw)) (m.smul d xq),
      m.linear ru (m.smul c aw), m.scale c aw, m.scale d xq] at h
  exact h
end Ring

section Sampling
variable [Field K] [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K]
  [OrderedRing K] {m : Integral X K} (k : Kernel m)

def Kernel.early (b : Bool) (i : X) := k.p path b true i + k.p path b false i

def Kernel.late (j : Setting) (b t : Bool) (i : X) : K :=
  if 0 < k.early b i then k.p j b t i * (k.early b i)⁻¹
  else if t then 1 else 0

theorem Kernel.stages (i : X) :
    (∀ b, 0 ≤ k.early b i) ∧ k.early true i + k.early false i = 1 ∧
    (∀ j b t, 0 ≤ k.late j b t i) ∧
    (∀ j b, k.late j b true i + k.late j b false i = 1) ∧
    (∀ j b t, k.early b i * k.late j b t i = k.p j b t i) := by
  have row (j : Setting) (b : Bool) :
      k.p j b true i + k.p j b false i = k.early b i := by
    cases j
    · rfl
    · exact (k.committed b i).symm
  refine ⟨?_, k.full path i, ?_, ?_, ?_⟩
  · intro b
    have := k.pos path b true i
    have := k.pos path b false i
    unfold early
    grind
  · intro j b t
    unfold late
    split
    · rename_i h
      exact nonnegMul (k.pos j b t i)
        (Field.IsOrdered.inv_nonneg_iff.mpr (Preorder.le_of_lt h))
    · grind
  · intro j b
    by_cases h : 0 < k.early b i
    · simp only [late, if_pos h]
      rw [← Semiring.right_distrib, row j b]
      exact Field.mul_inv_cancel (Preorder.ne_of_gt h)
    · simp [late, h, Semiring.add_zero]
  · intro j b t
    by_cases h : 0 < k.early b i
    · simp only [late, if_pos h]
      have eq := Field.mul_inv_cancel (Preorder.ne_of_gt h)
      grind
    · have := k.pos j b true i
      have := k.pos j b false i
      have := row j b
      have zero : k.early b i = 0 := by grind
      rw [zero, Semiring.zero_mul]
      cases t <;> grind
end Sampling

end
end Records

#print axioms Records.Kernel.causal
#print axioms Records.Kernel.observed
#print axioms Records.Kernel.three
#print axioms Records.Kernel.stages
