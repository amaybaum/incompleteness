/-! What a memory that repairs itself must satisfy.  `S`: states of the whole world, `F`: one tick, `Near s s'`: s' arises
from s by one allowed fault (for example: at most k cells of the memory changed).  `Holds m`: the set of world states in
which the memory holds message m (the outside may be anything the set allows, so waste may leave).  Lean 4 core only. -/
namespace Memory
variable {S M : Type} (F : S → S) (Near : S → S → Prop) (Holds : M → S → Prop)

def iter (F : S → S) : Nat → S → S
  | 0, s => s
  | n+1, s => iter F n (F s)

theorem iter_add (a b : Nat) (s : S) : iter F (a+b) s = iter F b (iter F a s) := by
  induction a generalizing s with
  | zero => simp [iter]
  | succ a ih => rw [show a+1+b = (a+b)+1 by omega]; exact ih (F s)

/-- the memory keeps every message, and repairs every allowed fault within τ ticks -/
structure Repairs (τ : Nat) : Prop where
  keeps : ∀ m s, Holds m s → Holds m (F s)
  heals : ∀ m s s', Holds m s → Near s s' → Holds m (iter F τ s')

variable {F Near Holds}

theorem keeps_iter {τ} (h : Repairs F Near Holds τ) (m n s) (hs : Holds m s) : Holds m (iter F n s) := by
  induction n generalizing s with
  | zero => exact hs
  | succ n ih => exact ih _ (h.keeps m s hs)

/-- **Messages must lie far apart**: no state is one fault away from two messages. With "at most k cells" as fault this says
that two messages differ in more than 2k cells. -/
theorem far_apart {τ} (h : Repairs F Near Holds τ) (excl : ∀ m m' s, Holds m s → Holds m' s → m = m')
    {m m' s s' e} (hs : Holds m s) (hs' : Holds m' s') (a : Near s e) (b : Near s' e) : m = m' :=
  excl m m' _ (h.heals m s e hs a) (h.heals m' s' e hs' b)

/-- a run with interventions: before the i-th one the world runs τ + g i ticks by itself; `act i` is what the hand does -/
def driven (F : S → S) (τ : Nat) (g : Nat → Nat) (act : Nat → S → S) : Nat → S → S
  | 0, s => s
  | n+1, s => iter F (τ + g n) (act n (driven F τ g act n s))

/-- **A self-repairing memory cannot be written slowly.** Any number of interventions, each no larger than a repaired fault
and at least τ ticks apart, leaves the message as it was. -/
theorem no_slow_write {τ} (h : Repairs F Near Holds τ) (g : Nat → Nat) (act : Nat → S → S)
    (small : ∀ i s, Near s (act i s)) (m s) (hs : Holds m s) (n : Nat) : Holds m (driven F τ g act n s) := by
  induction n with
  | zero => exact hs
  | succ n ih =>
    unfold driven
    rw [iter_add]
    exact keeps_iter h m _ _ (h.heals m _ _ ih (small n _))

/-- **The error is not lost.** If the tick is reversible, two different faulty states never become the same world:
what the memory no longer shows, the outside holds. -/
theorem outside_remembers (inj : ∀ s s', F s = F s' → s = s') {V W : Type} (view : S → V) (rest : S → W)
    (whole : ∀ s s', view s = view s' → rest s = rest s' → s = s') (n : Nat) (e e' : S) (ne : e ≠ e')
    (healed : view (iter F n e) = view (iter F n e')) : rest (iter F n e) ≠ rest (iter F n e') := by
  have it : ∀ n s s', iter F n s = iter F n s' → s = s' := by
    intro n
    induction n with
    | zero => exact fun _ _ h => h
    | succ n ih => exact fun s s' h => inj _ _ (ih _ _ h)
  exact fun h => ne (it n _ _ (whole _ _ healed h))

end Memory
#print axioms Memory.far_apart
#print axioms Memory.no_slow_write
#print axioms Memory.outside_remembers
