import Std

/-!
# Two signal slots, two partner slots and the increments on their pooled graph

A column fixes partner transmission, both slots' potential timing edges and
the service tests. The second signal, if present, can delete an old pair
through isolation. A surviving old pair keeps its own service decision.
The late tests include whatever recovery state the old action leaves.
-/

noncomputable section

namespace PooledService

set_option autoImplicit false

def bit (p : Prop) : Int := by
  classical
  exact if p then 1 else 0

private theorem on {p : Prop} (hp : p) : bit p = 1 := by
  simp [bit, hp]

private theorem off {p : Prop} (hp : ¬p) : bit p = 0 := by
  simp [bit, hp]

private theorem binary (p : Prop) : 0 ≤ bit p ∧ bit p ≤ 1 := by
  unfold bit
  split <;> omega

structure Column where
  a : Prop
  b : Prop
  c : Prop
  d : Prop
  accept11 : Prop
  accept12 : Prop
  accept21 : Prop
  accept22 : Prop

namespace Column

variable (j : Column)

/-- a,b are edges from the old signal to the two partners.
c,d are the potential edges from the second signal. -/
def oldOnly : Prop :=
  (j.a ∧ ¬j.b ∧ j.accept11) ∨ (j.b ∧ ¬j.a ∧ j.accept12)

def oldWith : Prop :=
  (j.a ∧ ¬j.b ∧ ¬j.c ∧ j.accept11) ∨ (j.b ∧ ¬j.a ∧ ¬j.d ∧ j.accept12)

def fresh : Prop :=
  (j.c ∧ ¬j.d ∧ ¬j.a ∧ j.accept21) ∨ (j.d ∧ ¬j.c ∧ ¬j.b ∧ j.accept22)

def shared : Prop := (j.a ∧ j.c) ∨ (j.b ∧ j.d)

def spoiled : Prop := j.oldOnly ∧ ¬j.oldWith

def total (s : Prop) : Int := by
  classical
  exact if s then bit j.oldWith + bit j.fresh else bit j.oldOnly

def change : Int := j.total True - j.total False

private theorem survives : j.oldWith → j.oldOnly := by
  rintro (⟨ha, hb, _, gate⟩ | ⟨hb, ha, _, gate⟩)
  · exact Or.inl ⟨ha, hb, gate⟩
  · exact Or.inr ⟨hb, ha, gate⟩

/-- A lost early increment requires an actual shared partner. -/
theorem lost : j.spoiled → j.shared := by
  rintro ⟨(⟨ha, hb, gate⟩ | ⟨hb, ha, gate⟩), gone⟩
  · by_cases hc : j.c
    · exact Or.inl ⟨ha, hc⟩
    · exact False.elim (gone (Or.inl ⟨ha, hb, hc, gate⟩))
  · by_cases hd : j.d
    · exact Or.inr ⟨hb, hd⟩
    · exact False.elim (gone (Or.inr ⟨hb, ha, hd, gate⟩))

theorem blocked : j.shared → ¬j.fresh := by
  rintro (⟨ha, hc⟩ | ⟨hb, hd⟩) (⟨_, nd, na, _⟩ | ⟨_, nc, nb, _⟩)
  · exact na ha
  · exact nc hc
  · exact nd hd
  · exact nb hb

theorem difference : j.change = bit j.fresh - bit j.spoiled := by
  have balance : bit j.oldOnly = bit j.oldWith + bit j.spoiled := by
    by_cases hw : j.oldWith
    · rw [on hw, on (j.survives hw), off (show ¬j.spoiled from fun h => h.2 hw)]
      omega
    by_cases ho : j.oldOnly
    · rw [on ho, off hw, on (show j.spoiled from ⟨ho, hw⟩)]
      omega
    · rw [off ho, off hw, off (show ¬j.spoiled from fun h => ho h.1)]
      omega
  simp only [change, total, if_true, if_false]
  omega

end Column

/-- Without comparing the two columns yet, characterize the unique
direction of failure and the size of its excess. -/
theorem failure (hi lo : Column) :
    (1 < hi.change - lo.change ↔ hi.fresh ∧ lo.spoiled) ∧
    (hi.fresh → lo.spoiled → hi.change - lo.change = 2) := by
  rw [hi.difference, lo.difference]
  have bad (newer : hi.fresh) (older : lo.spoiled) :
      bit hi.fresh - bit hi.spoiled - (bit lo.fresh - bit lo.spoiled) = 2 := by
    have good : ¬hi.spoiled := fun h => hi.blocked (hi.lost h) newer
    rw [on newer, on older, off good, off (lo.blocked (lo.lost older))]
    omega
  refine ⟨⟨?_, fun h => by rw [bad h.1 h.2]; omega⟩, bad⟩
  intro h
  have a := binary hi.fresh
  have b := binary hi.spoiled
  have c := binary lo.fresh
  have d := binary lo.spoiled
  constructor
  · apply Classical.byContradiction
    intro hn
    rw [off hn] at h
    omega
  · apply Classical.byContradiction
    intro hn
    rw [off hn] at h
    omega

/-- Columns may have different gate settings. Only a shared partner
in the lower column needs to remain shared in the higher column. -/
theorem mixed (hi lo : Column) (v u : Prop) (nested : u → v)
    (keep : lo.shared → hi.shared) :
    hi.total v - hi.total u - (lo.total v - lo.total u) ≤ bit v - bit u := by
  by_cases hu : u
  · simp [Column.total, bit, hu, nested hu]
  by_cases hv : v
  · have limit : hi.change - lo.change ≤ 1 := by
      apply Classical.byContradiction
      intro no
      have excess : 1 < hi.change - lo.change := by omega
      obtain ⟨hf, ls⟩ := (failure hi lo).1.mp excess
      exact hi.blocked (keep (lo.lost ls)) hf
    simpa [Column.change, Column.total, bit, hv, hu] using limit
  · simp [Column.total, bit, hv, hu]

/-- The readout may include an old increment. The late request is
considered before testing the register's readiness and capacity. -/
structure Ledger where
  count : Nat
  early : Nat
  missed : Nat

def Ledger.agrees (m : Ledger) (s eligible : Prop) : Prop :=
  (m.count : Int) + m.missed = (m.early : Int) + bit (s ∧ eligible)

private theorem request (v u eligible : Prop) (nested : u → v) :
    0 ≤ bit (v ∧ eligible) - bit (u ∧ eligible) ∧
    bit (v ∧ eligible) - bit (u ∧ eligible) ≤ bit v - bit u := by
  by_cases hu : u
  · have same : (v ∧ eligible) = (u ∧ eligible) := by simp [hu, nested hu]
    rw [same, on hu, on (nested hu)]
    omega
  by_cases hv : v
  · have h := binary (v ∧ eligible)
    have a : ¬(u ∧ eligible) := fun e => hu e.1
    rw [off a, off hu, on hv]
    omega
  · simp [bit, hu, hv]

/-- No stability of old commands is needed if the included early
increments and denied late requests can be bounded separately. -/
theorem audit (v u h l : Prop) (nested : u → v) (hh hl lh ll : Ledger)
    (a : hh.agrees v h) (b : hl.agrees v l)
    (c : lh.agrees u h) (d : ll.agrees u l) :
    (hh.count : Int) - hl.count - lh.count + ll.count ≤
      bit v - bit u + hh.early + ll.early + hl.missed + lh.missed := by
  have hi := request v u h nested
  have lo := request v u l nested
  unfold Ledger.agrees at a b c d
  omega

end PooledService

end

#print axioms PooledService.Column.lost
#print axioms PooledService.Column.blocked
#print axioms PooledService.Column.difference
#print axioms PooledService.failure
#print axioms PooledService.mixed
#print axioms PooledService.audit
