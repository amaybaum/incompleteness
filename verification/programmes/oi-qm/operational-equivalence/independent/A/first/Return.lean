import Std
namespace Delayed
abbrev Site := Fin 12
structure State where
  q : Site → Bool
  p : Site → Bool

def tick (s : State) : State :=
  ⟨fun i => (s.q (i-1) ^^ s.q (i+1)) ^^ s.p i, s.q⟩

def add (s d : State) : State :=
  ⟨fun i => s.q i ^^ d.q i, fun i => s.p i ^^ d.p i⟩

def Prior (s : State) : Prop :=
  s.p 11 = false ∧
    ∀ i : Site, i ≠ 0 → i ≠ 1 → i ≠ 11 → s.q i = false

def d : State :=
  ⟨fun i => decide (i = 1 ∨ i = 11), fun i => decide (i = 0 ∨ i = 2 ∨ i = 10)⟩

def pOnly : State := ⟨fun _ => false, fun i => decide (i = 0)⟩
def qOnly : State := ⟨fun i => decide (i = 0), fun _ => false⟩

theorem ext {s t : State} (a : ∀ i, s.q i = t.q i) (b : ∀ i, s.p i = t.p i) :
    s = t := by
  cases s
  cases t
  simp only [State.mk.injEq]
  exact ⟨funext a, funext b⟩

theorem linear (s a : State) : tick (add s a) = add (tick s) (tick a) := by
  apply ext
  · intro i
    exact (by decide : ∀ a b c x y z : Bool,
        (((a ^^ x) ^^ (b ^^ y)) ^^ (c ^^ z)) = (((a ^^ b) ^^ c) ^^ ((x ^^ y) ^^ z)))
      (s.q (i-1)) (s.q (i+1)) (s.p i) (a.q (i-1)) (a.q (i+1)) (a.p i)
  · intro i
    rfl

theorem admissible {s : State} (h : Prior s) : Prior (add s d) := by
  constructor
  · change (s.p 11 ^^ false) = false
    rw [h.1]
    rfl
  · intro i h0 h1 h11
    simp [add, d, h1, h11, h.2 i h0 h1 h11]

theorem involution (s : State) : add (add s d) d = s := by
  apply ext
  · intro i
    exact (by decide : ∀ a b : Bool, ((a ^^ b) ^^ b) = a) (s.q i) (d.q i)
  · intro i
    exact (by decide : ∀ a b : Bool, ((a ^^ b) ^^ b) = a) (s.p i) (d.p i)

def exteriorEq (s r : State) : Prop :=
  ∀ i : Site, i ≠ 0 → s.q i = r.q i ∧ s.p i = r.p i

theorem reappears (s : State) :
    (add s d).q 1 = !(s.q 1) ∧
    exteriorEq (tick (tick (add s d))) (tick (tick s)) ∧
    exteriorEq (tick (tick (tick (add s d)))) (tick (tick (tick s))) ∧
    (tick (tick (tick (tick (add s d))))).q 1 = !((tick (tick (tick (tick s)))).q 1) := by
  have hp : tick (tick d) = pOnly := ext (by decide) (by decide)
  have hq : tick pOnly = qOnly := ext (by decide) (by decide)
  simp only [linear, hp, hq]
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact (by decide : ∀ a : Bool, (a ^^ true) = !a) (s.q 1)
  · intro i hi
    simp [add, pOnly, hi]
  · intro i hi
    simp [add, qOnly, hi]
  · exact (by decide : ∀ a : Bool, (a ^^ true) = !a) ((tick (tick (tick (tick s)))).q 1)

#print axioms admissible
#print axioms involution
#print axioms reappears

end Delayed
