import Mathlib.Data.ZMod.Defs
import Mathlib.Data.Fin.VecNotation
import Mathlib.Logic.Equiv.Basic

/-!
# Conditional readiness on the two incident words

The first three definitions transcribe the pointwise hexagonal gas rule
at side 32 (HexLatticeGas.hexDir, hexCollide_apply and hexGas_apply).
The incident words come from the separate flight argument. No coupling
of a lattice occupation to a physical threshold is assumed by the gas.
-/

namespace IssuedPorts
set_option autoImplicit false

abbrev Site := Fin 2 → ZMod 32
abbrev Word := Fin 6 → ZMod 2
abbrev Field := Site → Word
abbrev Bits := ZMod 2 × ZMod 2

def dir : Fin 6 → Fin 2 → ℤ :=
  ![![1, 0], ![0, 1], ![-1, 1], ![-1, 0], ![0, -1], ![1, -1]]

def collide (s : Word) : Word :=
  Equiv.swap ![1, 0, 0, 1, 0, 0] ![0, 1, 0, 0, 1, 0]
    (Equiv.swap ![0, 1, 0, 0, 1, 0] ![0, 0, 1, 0, 0, 1]
      (Equiv.swap ![1, 0, 1, 0, 1, 0] ![0, 1, 0, 1, 0, 1] s))

def step (c : Field) (i : Site) (k : Fin 6) : ZMod 2 :=
  collide (c (fun j => i j - (dir k j : ZMod 32))) k

def ports (c : Field) : Bits := (step c ![3, 1] 1, step c ![2, 0] 3)
def contact : Site := ![3, 0]
def pair : Word := ![1, 0, 0, 1, 0, 0]
def reader : Word := ![0, 0, 0, 1, 0, 0]

theorem project (c : Field) :
    ports c = (collide (c contact) 1, collide (c contact) 3) := by
  have h₁ : (fun j => (![3, 1] : Site) j - (dir 1 j : ZMod 32)) = contact := by decide
  have h₃ : (fun j => (![2, 0] : Site) j - (dir 3 j : ZMod 32)) = contact := by decide
  unfold ports step
  rw [h₁, h₃]

theorem from_pair {c : Field} (h : c contact = pair) : ports c = (1, 0) := by
  rw [project, h]
  decide

theorem from_reader {c : Field} (h : c contact = reader) : ports c = (0, 1) := by
  rw [project, h]
  decide

variable {Q : Type} [LinearOrder Q]

/-- Fixed local gaps for occupied and empty, with increasing stock. -/
structure Map (Q : Type) [LinearOrder Q] where
  onGap : Q
  offGap : Q
  mono : onGap ≤ offGap

def gap (g : Map Q) (b : ZMod 2) : Q := if b = 1 then g.onGap else g.offGap
def separates (g : Map Q) (L : Q) : Prop := g.onGap ≤ L ∧ L < g.offGap

def bothWays (g h : Map Q) (L : Q) (x y : Bits) : Prop :=
  ((gap g x.1 ≤ L ∧ L < gap h x.2) ∧ (L < gap g y.1 ∧ gap h y.2 ≤ L)) ∨
  ((L < gap g x.1 ∧ gap h x.2 ≤ L) ∧ (gap g y.1 ≤ L ∧ L < gap h y.2))

/-- The two distinct incident words suffice for the pooled support. -/
theorem calibration {c d : Field} (hc : c contact = pair) (hd : d contact = reader)
    (g h : Map Q) (L : Q) :
    bothWays g h L (ports c) (ports d) ↔ separates g L ∧ separates h L := by
  rw [from_pair hc, from_reader hd]
  change (((g.onGap ≤ L ∧ L < h.offGap) ∧ (L < g.offGap ∧ h.onGap ≤ L)) ∨
    ((L < g.onGap ∧ h.offGap ≤ L) ∧ (g.offGap ≤ L ∧ L < h.onGap))) ↔ _
  constructor
  · rintro (⟨⟨a, b⟩, c', d'⟩ | ⟨⟨a, _⟩, c', _⟩)
    · exact ⟨⟨a, c'⟩, d', b⟩
    · exact (not_lt_of_ge (g.mono.trans c') a).elim
  · rintro ⟨⟨a, b⟩, c', d'⟩
    exact Or.inl ⟨⟨a, d'⟩, b, c'⟩

/-- On the shifted issued rows neither local map can distinguish the input. -/
theorem shifted {c d : Field} (hc : c contact = pair) (hd : d contact = pair)
    (g h : Map Q) (L : Q) : ¬ bothWays g h L (ports c) (ports d) := by
  rw [from_pair hc, from_pair hd]
  rintro (⟨⟨a, _⟩, b, _⟩ | ⟨⟨a, _⟩, b, _⟩)
  · exact not_lt_of_ge a b
  · exact not_lt_of_ge b a

/-- At a low dose x and effective cumulative doses y and z on silent
sites, each orientation moves as a whole for a fixed pair of maps. -/
theorem protected_tests {c : Field} (hc : c contact = pair ∨ c contact = reader)
    {g h : Map Q} {L x : Q} (hg : separates g L) (hh : separates h L)
    (hx : x ≤ L) (y z : Q) :
    (gap g (ports c).1 ≤ x ↔ c contact = pair ∧ g.onGap ≤ x) ∧
    (gap h (ports c).2 ≤ x ↔ c contact = reader ∧ h.onGap ≤ x) ∧
    (L < gap g (ports c).1 ∧ gap g (ports c).1 ≤ y ↔
      c contact = reader ∧ g.offGap ≤ y) ∧
    (L < gap h (ports c).2 ∧ gap h (ports c).2 ≤ z ↔
      c contact = pair ∧ h.offGap ≤ z) := by
  have different : pair ≠ reader := by decide
  have bits : (0 : ZMod 2) ≠ 1 := by decide
  rcases hc with h₁ | h₂
  · rw [from_pair h₁, h₁]
    simp [gap, bits, different, not_le.mpr (lt_of_le_of_lt hx hh.2), hh.2, not_lt.mpr hg.1]
  · rw [from_reader h₂, h₂]
    simp [gap, bits, different.symm, not_le.mpr (lt_of_le_of_lt hx hg.2), hg.2, not_lt.mpr hh.1]

#print axioms project
#print axioms from_pair
#print axioms from_reader
#print axioms calibration
#print axioms shifted
#print axioms protected_tests

end IssuedPorts
