import Std

/-!
# Two commitments sharing a finite reference
Goal link (§A.47, #1723). Can the same reader answer both later challenges?
Amplitudes below are in units of one thousandth of the incident amplitude.
These are ordered quantities, with no discretization of the split or decoder.
-/
namespace MeasurementReturn
open Std Lean.Grind
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

theorem sqUp {a b : K} (ha : 0 ≤ a) (hab : a < b) : a*a < b*b := by
  have hb : 0 < b := by grind
  have ha1 := OrderedRing.mul_le_mul_of_nonneg_right (Preorder.le_of_lt hab) ha
  have hb1 := OrderedRing.mul_lt_mul_of_pos_left hab hb
  exact Preorder.lt_of_le_of_lt ha1 hb1

theorem sqLow {a b : K} (_ha : 0 ≤ a) (hb : 0 ≤ b) (hs : a*a < b*b) : a < b := by
  by_cases h : b < a
  · have := sqUp hb h
    grind
  grind

theorem margins {c l : K} (hc : 0 ≤ c) (hl : 0 ≤ l)
    (hc2 : c*c = 93750) (hl2 : l*l = 875000) :
    0 < l-c ∧ 0 < l-250 ∧ 843750 < (l-c)*(l-c) + (l-250)*(l-250) := by
  have ll := sqLow (a := (935 : K)) (by grind) hl (by grind)
  have cc := sqLow hc (b := (307 : K)) (by grind) (by grind)
  have u := sqUp (a := (628 : K)) (b := l-c) (by grind) (by grind)
  have v := sqUp (a := (685 : K)) (b := l-250) (by grind) (by grind)
  grind

variable [DecidableLE K]

/-- At a fixed prefix, absorb global phase and orientation into the names of the two
    signs. A powered gate closes with exactly one threshold bit. -/
def gate (l h d : K) (s : Bool) : Bool :=
  if s then decide (l ≤ h+d) else decide (l ≤ h-d ∨ l ≤ d-h)

/-- A sub-threshold reference collapses both signs to a single powered response. -/
theorem quiet {l d h : K} (hd : 0 ≤ d) (hh : 0 ≤ h) (gap : 0 < l-d)
    (small : h*h < (l-d)*(l-d)) (s : Bool) : gate l h d s = false := by
  have ht := sqLow hh (Preorder.le_of_lt gap) small
  cases s <;> simp [gate] <;> grind

/-- The first answer must be committed before the next sign is released.
    We even let the second policy know the true first sign. -/
def pass (l d e h : K) (k : Bool → K) (first : Bool → Bool)
    (last : Bool → Bool → Bool) (s t : Bool) : Prop :=
  first (gate l h d s) = s ∧ last s (gate l (k s) e t) = t

/-- The successes occupy at most one row or at most one entry in each row.
    This is a two-of-four ceiling even with arbitrary memory and decoding. -/
def Half (p : Bool → Bool → Prop) : Prop :=
  (∃ a, ∀ s t, p s t → s = a) ∨ (∃ b : Bool → Bool, ∀ s t, p s t → t = b s)

theorem dumped {l d e h E : K} {k : Bool → K}
    (hd : 0 ≤ d) (he : 0 ≤ e) (hh : 0 ≤ h) (hk : ∀ s, 0 ≤ k s)
    (gd : 0 < l-d) (ge : 0 < l-e)
    (scarce : E < (l-d)*(l-d) + (l-e)*(l-e))
    (budget : ∀ s, h*h + k s * k s ≤ E)
    (first : Bool → Bool) (last : Bool → Bool → Bool) :
    Half (pass l d e h k first last) := by
  by_cases small : h*h < (l-d)*(l-d)
  · left
    refine ⟨first false, ?_⟩
    intro s t both
    have eq := both.1
    rw [quiet hd hh gd small s] at eq
    exact eq.symm
  · right
    refine ⟨fun s => last s false, ?_⟩
    intro s t both
    have step := budget s
    have small2 : k s * k s < (l-e)*(l-e) := by grind
    have eq := both.2
    rw [quiet he (hk s) ge small2 t] at eq
    exact eq.symm

/-- Both orders at the calibrated powers. No finiteness hypothesis on split choices. -/
theorem bothOrders {c l h : K} {k : Bool → K}
    (hc : 0 ≤ c) (hl : 0 ≤ l) (hc2 : c*c = 93750) (hl2 : l*l = 875000)
    (hh : 0 ≤ h) (hk : ∀ s, 0 ≤ k s)
    (budget : ∀ s, h*h + k s * k s ≤ 843750)
    (first : Bool → Bool) (last : Bool → Bool → Bool) :
    Half (pass l c 250 h k first last) ∧ Half (pass l 250 c h k first last) := by
  obtain ⟨gd,ge,scarce⟩ := margins hc hl hc2 hl2
  have he : 0 ≤ (250 : K) := by grind
  exact ⟨dumped hc he hh hk gd ge scarce budget first last,
         dumped he hc hh hk ge gd (by grind) budget first last⟩

#print axioms sqUp
#print axioms sqLow
#print axioms margins
#print axioms quiet
#print axioms dumped
#print axioms bothOrders
end MeasurementReturn
