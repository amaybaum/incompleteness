import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# Sign access after an earlier paired exposure

The single-step dose and gap convention is that of #1939 L6. Both partner
ports are collected here. Orient the coordinate so z > 0. The first paired
coordinate is c and the second is u in [-1,1]. Write x = c + u.
True denotes the port with dose (1+u)/2. A sole port must cross threshold
while its competitor stays strictly below. Timing and accessibility are
separate physical hypotheses in L5.md.
-/

noncomputable section
namespace PartnerContact

set_option autoImplicit false

structure Quiet where
  a : ℝ
  z : ℝ
  c : ℝ
  g : ℝ
  p : ℝ
  m : ℝ
  slope : 0 < z
  pmax : p ≤ 1
  mmax : m ≤ 1
  signal : a + z * c < g
  plus : (1 + c) / 2 < p
  minus : (1 - c) / 2 < m

namespace Quiet

variable (s : Quiet)

def dose (x : ℝ) : ℝ := 2 * s.a + s.z * x

def sole : Bool → ℝ → Prop
  | true, x => s.p ≤ 1 + x / 2 ∧ 1 - x / 2 < s.m
  | false, x => 1 + x / 2 < s.p ∧ s.m ≤ 1 - x / 2

def accepted (b : Bool) (x : ℝ) : Prop :=
  (s.c - 1 ≤ x ∧ x ≤ s.c + 1) ∧ s.g ≤ s.dose x ∧ s.sole b x

def reaches (b : Bool) : Prop := ∃ x, s.accepted b x

def boundary : ℝ := 2 * s.a - 2 * s.z * (1 - s.p)

theorem sole_iff (x : ℝ) :
    (s.sole true x ↔ 2 * (1 - s.m) < x) ∧
    (s.sole false x ↔ x < 2 * (s.p - 1)) := by
  simp only [sole]
  constructor
  · constructor
    · exact fun h => by linarith only [h.2]
    · intro h
      constructor <;> linarith only [h, s.mmax, s.pmax]
  · constructor
    · exact fun h => by linarith only [h.1]
    · intro h
      constructor <;> linarith only [h, s.mmax, s.pmax]

/-- The adverse side is attainable exactly below a strict stock boundary.
The witness uses the larger of the physical and signal lower endpoints. -/
theorem adverse_iff : s.reaches false ↔ s.g < s.boundary := by
  constructor
  · rintro ⟨x, _, hg, hs⟩
    have hx := ((s.sole_iff x).2).mp hs
    unfold dose at hg
    unfold boundary
    linarith only [hg, mul_lt_mul_of_pos_left hx s.slope]
  · intro h
    unfold boundary at h
    let x := max (s.c - 1) ((s.g - 2 * s.a) / s.z)
    have hi : x < 2 * (s.p - 1) := by
      apply max_lt_iff.mpr
      exact ⟨by linarith only [s.plus], (div_lt_iff₀ s.slope).mpr (by linarith only [h])⟩
    have lo : (s.g - 2 * s.a) / s.z ≤ x := le_max_right _ _
    refine ⟨x, ⟨le_max_left _ _, ?_⟩, ?_, ((s.sole_iff x).2).mpr hi⟩
    · linarith only [hi, s.pmax, s.minus, s.mmax]
    · unfold dose
      linarith only [(div_le_iff₀ s.slope).mp lo]

/-- The other sign is reached at u = 1 whenever the adverse sign is possible. -/
theorem both_iff : (s.reaches true ∧ s.reaches false) ↔ s.g < s.boundary := by
  constructor
  · exact fun h => s.adverse_iff.mp h.2
  · intro h
    have hf := s.adverse_iff.mpr h
    refine ⟨?_, hf⟩
    obtain ⟨x, hx, hg, _⟩ := hf
    refine ⟨s.c + 1, ⟨by linarith, le_rfl⟩, ?_, ((s.sole_iff _).1).mpr ?_⟩
    · unfold dose at hg ⊢
      linarith only [hg, mul_le_mul_of_nonneg_left hx.2 s.slope.le]
    · linarith only [s.minus]

/-- With the original gaps restored, the adverse partner cannot fire on a
second signal edge. A single monotonicity comparison suffices. -/
theorem fresh (u : ℝ) (hit : s.g ≤ s.a + s.z * u) : (1 - u) / 2 < s.m := by
  have later : s.c < u := by
    by_contra h
    linarith only [s.signal, hit, mul_le_mul_of_nonneg_left (le_of_not_gt h) s.slope.le]
  linarith only [later, s.minus]

/-- A second physical input, the side of 2a on which the full signal dose
lies, can substitute for the lead for this fixed orientation. -/
theorem signal_read (b : Bool) (x : ℝ) (h : s.accepted b x) :
    (b = true ↔ 2 * s.a < s.dose x) ∧ (b = false ↔ s.dose x < 2 * s.a) := by
  unfold dose
  cases b with
  | false =>
    have hx : x < 0 := by linarith only [((s.sole_iff x).2).mp h.2.2, s.pmax]
    have hneg : 2 * s.a + s.z * x < 2 * s.a := by
      linarith only [mul_neg_of_pos_of_neg s.slope hx]
    exact ⟨⟨fun e => by contradiction, fun e => (lt_asymm e hneg).elim⟩,
      ⟨fun _ => hneg, fun _ => rfl⟩⟩
  | true =>
    have hx : 0 < x := by linarith only [((s.sole_iff x).1).mp h.2.2, s.mmax]
    have hpos : 2 * s.a < 2 * s.a + s.z * x := by
      linarith only [mul_pos s.slope hx]
    exact ⟨⟨fun _ => hpos, fun _ => rfl⟩,
      ⟨fun e => by contradiction, fun e => (lt_asymm e hpos).elim⟩⟩

end Quiet

/-- Armed slot with spare capacity as in #1939 L5. The two components are
the count and the earliest subsequent tick allowed by recovery. -/
structure Slot where
  count : Nat
  capacity : Nat
  ready : Nat
  tick : Nat
  spacing : Nat
  armed : ready ≤ tick
  spare : count < capacity
  recovery : 0 < spacing

def Slot.after (v : Slot) (enable : Bool) : Nat × Nat :=
  if enable then (v.count + 1, v.tick + v.spacing) else (v.count, v.ready)

/-- A common enable on the anonymous isolated-pair input works exactly
outside the two-sign region, for either requested oriented class. -/
theorem common_gate_iff (s : Quiet) (v : Slot) (want : Bool) :
    (∃ gate : Bool, ∀ b : Bool, s.reaches b → v.after gate = v.after (b == want)) ↔
      s.boundary ≤ s.g := by
  constructor
  · rintro ⟨gate, works⟩
    by_contra h
    obtain ⟨hp, hm⟩ := s.both_iff.mpr (lt_of_not_ge h)
    have eq := (works true hp).symm.trans (works false hm)
    cases want <;> simp [Slot.after] at eq
  · intro h
    refine ⟨true == want, ?_⟩
    intro b hb
    cases b with
    | false => exact False.elim ((not_lt_of_ge h) (s.adverse_iff.mp hb))
    | true => rfl

#print axioms Quiet.sole_iff
#print axioms Quiet.adverse_iff
#print axioms Quiet.both_iff
#print axioms Quiet.fresh
#print axioms Quiet.signal_read
#print axioms common_gate_iff

end PartnerContact
end
