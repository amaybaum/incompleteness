import Std

namespace RingRead
abbrev Site := Fin 12
structure State where
  q : Site → Bool
  p : Site → Bool

def wave (s : State) : State :=
  ⟨fun i => (s.q (i-1) ^^ s.q (i+1)) ^^ s.p i, s.q⟩

def run : Nat → State → State
  | 0, s => s
  | n + 1, s => wave (run n s)

def plus (s d : State) : State :=
  ⟨fun i => s.q i ^^ d.q i, fun i => s.p i ^^ d.p i⟩

def ray (s : State) (i : Site) := s.q i ^^ s.p (i-1)

def Stock (s : State) : Prop :=
  s.p 11 = false ∧ ∀ i : Site, i ≠ 0 → i ≠ 11 → s.q i = false

def delta (i : Site) : State :=
  ⟨fun j => decide (j = i), fun j => decide (j = i+1)⟩

theorem ext {s t : State} (a : ∀ i, s.q i = t.q i) (b : ∀ i, s.p i = t.p i) :
    s = t := by
  cases s
  cases t
  simp only [State.mk.injEq]
  exact ⟨funext a, funext b⟩

theorem propagate (s : State) (i : Site) : ray (wave s) i = ray s (i+1) := by
  have h : (i+1)-1 = i := (by decide : ∀ j : Site, (j+1)-1 = j) i
  simp only [ray, wave, h]
  cases s.q (i-1) <;> cases s.q (i+1) <;> cases s.p i <;> rfl

theorem linear (s d : State) : wave (plus s d) = plus (wave s) (wave d) := by
  apply ext
  · intro i
    exact (by decide : ∀ a b c x y z : Bool,
        (((a ^^ x) ^^ (b ^^ y)) ^^ (c ^^ z)) = (((a ^^ b) ^^ c) ^^ ((x ^^ y) ^^ z)))
      (s.q (i-1)) (s.q (i+1)) (s.p i) (d.q (i-1)) (d.q (i+1)) (d.p i)
  · intro i
    rfl

theorem deltaStep (i : Site) : wave (delta i) = delta (i-1) :=
  ext ((by decide : ∀ j k : Site, (wave (delta j)).q k = (delta (j-1)).q k) i)
      ((by decide : ∀ j k : Site, (wave (delta j)).p k = (delta (j-1)).p k) i)

theorem shift (n : Nat) (s : State) (i : Site) :
    run n (plus s (delta i)) = plus (run n s) (run n (delta i)) := by
  induction n with
  | zero => rfl
  | succ n h => rw [run, h, linear, run, run]

theorem atSix : run 6 (delta 0) = delta 6 := by
  simp only [run, deltaStep]
  rfl

theorem admissible {s : State} (h : Stock s) : Stock (plus s (delta 0)) := by
  constructor
  · change (s.p 11 ^^ false) = false
    rw [h.1]
    rfl
  · intro i h0 h11
    simp [plus, delta, h0, h.2 i h0 h11]

theorem involution (s : State) : plus (plus s (delta 0)) (delta 0) = s := by
  apply ext
  · intro i
    exact (by decide : ∀ a b : Bool, ((a ^^ b) ^^ b) = a) (s.q i) ((delta 0).q i)
  · intro i
    exact (by decide : ∀ a b : Bool, ((a ^^ b) ^^ b) = a) (s.p i) ((delta 0).p i)

def Outside67 (read : State → Bool) : Prop :=
  ∀ s t : State, (∀ i : Site, i ≠ 6 → i ≠ 7 → s.q i = t.q i ∧ s.p i = t.p i) →
    read s = read t

theorem opposite (s : State) (read : State → Bool) (h : Outside67 read) :
    (read (run 6 (plus s (delta 0))) = (plus s (delta 0)).q 0) ↔
    ¬ (read (run 6 s) = s.q 0) := by
  rw [shift, atSix]
  have same : read (plus (run 6 s) (delta 6)) = read (run 6 s) := by
    apply h
    intro i h6 h7
    have eq : (6:Site) + 1 = 7 := by decide
    simp [plus, delta, eq, h6, h7]
  rw [same]
  change (read (run 6 s) = (s.q 0 ^^ true)) ↔ _
  cases read (run 6 s) <;> cases s.q 0 <;> decide

#print axioms propagate
#print axioms linear
#print axioms deltaStep
#print axioms shift
#print axioms atSix
#print axioms admissible
#print axioms involution
#print axioms opposite
end RingRead
