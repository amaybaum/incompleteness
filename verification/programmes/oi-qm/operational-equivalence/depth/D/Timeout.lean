import Filter
import Exact

namespace FilterCase
open Joint Joined
open Remote (Mat Probe)
open Exact (Qi q)

def bits : Alphabet Bool := ⟨[false,true],by decide,by intro a; cases a <;> decide⟩
def idle : Alphabet Unit := ⟨[()],by decide,by intro a; cases a; decide⟩

/-- The ket before recombination, in ((marker, idle), path) order.
    Divide the outer product by two instead of introducing √2. -/
def ket (positive : Bool) (k : (Bool × Unit) × Bool) : Qi :=
  if k.2 then ⟨0,(if positive then 1 else -1) * (if k.1.1 then 4/5 else 3/5)⟩
  else if k.1.1 then q 0 else q 1

def D (σ : Bool) : Mat ((Bool × Unit) × Bool) Qi :=
  fun j k => Exact.half * (ket σ j * ⟨(ket σ k).re,-(ket σ k).im⟩)

def timeoutEffect : Mat Bool Qi := Remote.scale (q (1/5)) Remote.ident

def portEffect : Report → Mat Bool Qi
  | .plus => Remote.scale (q (4/5)) (Exact.tests .x)
  | .minus => Remote.scale (q (4/5))
      (Remote.balanced Exact.half (q (-1/2)) (q (-1/2)))
  | .timeout => timeoutEffect

theorem complete :
    Remote.plus (Remote.plus (portEffect .plus) (portEffect .minus)) timeoutEffect =
      Remote.ident := by
  funext a b
  cases a <;> cases b <;> decide +kernel

def incidence (σ : Bool) (b : Report) : Qi :=
  Remote.joint bits.items bits.items (Remote.cut idle.items Remote.ident (Remote.move (D σ)))
    Remote.ident (portEffect b)

theorem rates (σ : Bool) (b : Report) : incidence σ b = q (rate b) := by
  cases σ <;> cases b <;> decide +kernel

def protocol (σ : Bool) : Survey Key Bool Unit Bool Probe Unit Qi where
  sys := bits
  ref := idle
  ptr := bits
  atKey := fun e _ => .inr e
  cast := q
  sysTest := Exact.tests
  refTest := fun _ => Remote.ident
  spans := Exact.frame
  D := D σ
  F := timeoutEffect
  evolve := id
  pull := id
  motion := fun _ => rfl

theorem frame (σ : Bool) : ∀ a b, Remote.Span (protocol σ).refTest (Remote.unit a b) := by
  intro a b
  have e : (Remote.unit a b : Mat Unit Qi) = (protocol σ).refTest () := by
    funext x y
    cases x; cases y; cases a; cases b; rfl
  rw [e]
  exact .basic ()

def choose (e : Probe) : Report → Stop
  | .timeout => some e
  | _ => none

theorem permitted (σ : Bool) (e : Probe) :
    M.legal (.source,σ) (finish () (choose e)) := by
  refine ⟨rfl,?_⟩
  intro b
  cases b
  · exact trivial
  · exact trivial
  · rfl

/-- Independent check between the supplied incident sampler and the
    coherent selection prediction on the four named terminal probes. -/
theorem calibrated (σ : Bool) :
    (protocol σ).Calibration M run (.source,σ) () .timeout := by
  intro e h
  refine ⟨choose e,true,permitted σ e,?_,?_,?_⟩
  · intro hp
    change prob e = prob e * 1
    exact (Rat.mul_one _).symm
  · intro zero
    exact False.elim (nz .timeout zero)
  · cases σ <;> cases e <;> cases h <;> decide +kernel

def Y : Mat (Bool × Unit) Qi := fun a b =>
  if a.1 = b.1 then q (if a.1 then 8/125 else 17/125) else q (6/125)

theorem readY (σ τ : Bool) :
    (protocol σ).Observed M (M.update (.source,τ) () .timeout) Y := by
  intro e h
  change q (prob e * rate .timeout) =
    Remote.joint bits.items idle.items Y (Exact.tests e) (Remote.ident : Mat Unit Qi)
  cases e <;> decide +kernel

theorem delivery (σ τ : Bool) :
    M.mass (M.update (.source,σ) () .timeout) = M.mass (M.update (.source,τ) () .timeout) ∧
    Y = Remote.cut bits.items timeoutEffect (D σ) := by
  have pq : Matched M (.source,σ) (.source,τ) :=
    ⟨trivial,trivial,rfl,by funext g; cases g <;> rfl⟩
  exact ((protocol σ).matched (frame σ) closed comp bal real menus branches pq
    (u := ()) rfl (calibrated σ) (readY σ τ)).2

/-- The same observation law excludes *any* different represented output,
    independently of the hand candidate Y above. -/
theorem unique (σ τ : Bool) (X : Mat (Bool × Unit) Qi)
    (obs : (protocol σ).Observed M (M.update (.source,τ) () .timeout) X) : X = Y := by
  have pq : Matched M (.source,σ) (.source,τ) :=
    ⟨trivial,trivial,rfl,by funext g; cases g <;> rfl⟩
  exact ((protocol σ).matched (frame σ) closed comp bal real menus branches pq
    (u := ()) rfl (calibrated σ) obs).2.2.trans (delivery σ τ).2.symm

def dump (σ : Bool) : Qi :=
  Remote.joint bits.items bits.items (Remote.cut idle.items Remote.ident (Remote.move (D σ)))
    (Exact.tests .y) (Remote.scale (q (1/5)) (Exact.tests .x))

theorem contrast : dump true = q (9/100) ∧ dump false = q (1/100) ∧
    run (finish () (choose .x)) (.source,true) (event .timeout true) = 37/250 ∧
    run (finish () (choose .x)) (.source,false) (event .timeout true) = 37/250 := by
  decide +kernel

/-- This source variant bypasses the marker contact in the same open
    interferometer. It serves only as a separate visible control. -/
def bypass : Mat (Bool × Bool) Qi :=
  let f : Bool × Bool → Qi := fun u =>
    if u.1 then q 0 else if u.2 then Exact.i else q 1
  fun j k => Exact.half * (f j * ⟨(f k).re,-(f k).im⟩)

theorem bypass_test :
    Remote.joint bits.items bits.items bypass (Exact.tests .x) timeoutEffect = q (1/10) ∧
    (1/10 : Rat) ≠ 37/250 := by
  decide +kernel

end FilterCase
#print axioms FilterCase.complete
#print axioms FilterCase.rates
#print axioms FilterCase.bypass_test
#print axioms FilterCase.calibrated
#print axioms FilterCase.delivery
#print axioms FilterCase.unique
#print axioms FilterCase.contrast
