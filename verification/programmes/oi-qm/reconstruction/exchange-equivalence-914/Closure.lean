import Exchange

/-!
# Finite observations with a paid continuation

The elements of X describe unnormalised branch states. Each fork lists
the alternatives at a given history, including randomized choices.
-/

namespace Exchange
open Std Lean.Grind

variable {X K J Ω A R : Type} [CommRing K] [LE K] [LT K]

structure Cut (X K : Type) where
  mass : X → K
  first : X → Fin 3 → K

def Cut.same (f : Cut X K) (x y : X) : Prop :=
  f.mass x = f.mass y ∧ f.first x = f.first y

inductive Policy (A R : Type) where
  | halt (r : R)
  | fork (n : Nat) (a : Fin n → A) (r : Fin n → R) (tail : Fin n → Policy A R)

def record (f : Cut X K) (step : A → X → X) :
    Policy A R → X → List (List R × K)
  | .halt r, x => [([r], f.mass x)]
  | .fork n a r tail, x =>
    (List.finRange n).flatMap fun i =>
      (record f step (tail i) (step (a i) x)).map fun w => (r i :: w.1, w.2)

/-- This strong target keeps leaf weights before any optional grouping. -/
def Forward (t : J → Profile Ω K) (f : Cut X K) (step : A → X → X)
    (R : Type) : Prop :=
  (∀ j, (t j).routed) → ∀ x y, f.same x y →
    ∀ π : Policy A R, record f step π x = record f step π y

def eventMass (event : List R → Bool) (entries : List (List R × K)) : K :=
  ((entries.filter (fun w => event w.1)).map Prod.snd).sum

/-- Necessity only uses equality on observable events in the parity test. -/
def Converse (t : J → Profile Ω K) (f : Cut X K) (step : A → X → X)
    (x y : X) (R : Type) : Prop :=
  (∀ π : Policy A R, ∀ event : List R → Bool,
    eventMass event (record f step π x) = eventMass event (record f step π y)) →
  ∀ j, (t j).routed

/-- The branch formula before testing the profiles. A terminal step
can use zero as the first moment of the stopped state. For an exchange
the only unrestricted dependence on the old law has coefficient Q. -/
structure Transport (t : J → Profile Ω K) (f : Cut X K) (step : A → X → X) where
  coeff : A → K
  known : ∀ a, coeff a = 0 ∨ ∃ j, coeff a = (t j).coeff
  weight : A → K → (Fin 3 → K) → K
  base : A → K → (Fin 3 → K) → Fin 3 → K
  rest : A → X → Fin 3 → K
  outMass : ∀ a x, f.mass (step a x) = weight a (f.mass x) (f.first x)
  outFirst : ∀ a x i,
    f.first (step a x) i = base a (f.mass x) (f.first x) i + coeff a * rest a x i

/-- The alphabet carries the request, selected setting, raw sign and
all exposed records at that step. It may include failure and halt. -/
def AgreeOn (legal : Policy A R → Prop) (f : Cut X K) (step : A → X → X)
    (x y : X) : Prop :=
  ∀ π, legal π → ∀ event : List R → Bool,
    eventMass event (record f step π x) = eventMass event (record f step π y)

/-- A direction of the criterion needs a physically available experiment,
including the late path that compares the two registers. The interface
identifies its event in the two laws without assuming a difference. -/
structure Diagonals (legal : Policy A R → Prop) (t : J → Profile Ω K)
    (f : Cut X K) (step : A → X → X) (x y : X) where
  test : J → Policy A R
  possible : ∀ j, legal (test j)
  read : J → List R → Bool
  even : ∀ j, eventMass (read j) (record f step (test j) x) = (t j).even.hit
  odd : ∀ j, eventMass (read j) (record f step (test j) y) = (t j).odd.hit

variable {f : Cut X K} {step : A → X → X} {t : J → Profile Ω K}
  {x y : X} {legal : Policy A R → Prop}

omit [CommRing K] [LE K] [LT K] in
/-- Equality at the leaves includes zero-mass branches and preserves
the complete ordered list even if several records receive one label. -/
theorem trees
    (branch : ∀ a u v, f.same u v → f.same (step a u) (step a v))
    (h : f.same x y) (π : Policy A R) :
    record f step π x = record f step π y := by
  induction π generalizing x y with
  | halt r => simp only [record, h.1]
  | fork n a r tail ih =>
    have rows : (fun i => record f step (tail i) (step (a i) x)) =
        (fun i => record f step (tail i) (step (a i) y)) :=
      funext fun i => ih i (branch (a i) x y h)
    exact congrArg (fun g => (List.finRange n).flatMap fun i =>
      (g i).map fun w => (r i :: w.1, w.2)) rows

variable [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem branch (laws : Transport t f step) (routes : ∀ j, (t j).routed)
    (a : A) (u v : X) (h : f.same u v) : f.same (step a u) (step a v) := by
  have vanish : laws.coeff a = 0 := by
    rcases laws.known a with z | ⟨j, e⟩
    · exact z
    · exact e.trans (zeroCoeff (t j) (routes j))
  constructor
  · rw [laws.outMass, laws.outMass, h.1, h.2]
  · funext i
    rw [laws.outFirst, laws.outFirst, h.1, h.2, vanish]
    grind

theorem forward (laws : Transport t f step) (R : Type) : Forward t f step R :=
  fun routes _ _ h π => trees (branch laws routes) h π

theorem grouped (laws : Transport t f step) (routes : ∀ j, (t j).routed)
    (h : f.same x y) : AgreeOn legal f step x y :=
  fun π _ event => congrArg (eventMass event) (forward laws R routes x y h π)

theorem converseOn (diag : Diagonals legal t f step x y)
    (eq : AgreeOn legal f step x y) : ∀ j, (t j).routed := by
  intro j
  apply converseEvent
  rw [← diag.even, ← diag.odd]
  exact eq (diag.test j) (diag.possible j) (diag.read j)

theorem converse (diag : Diagonals legal t f step x y) :
    Converse t f step x y R :=
  fun eq => converseOn diag (fun π _ => eq π)

end Exchange

#print axioms Exchange.trees
#print axioms Exchange.branch
#print axioms Exchange.forward
#print axioms Exchange.grouped
#print axioms Exchange.converseOn
#print axioms Exchange.converse
