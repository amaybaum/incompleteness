import Std

/- Two deliberately prepared receivers. Words are binary pairs with the
   low digit first. This proves data-path equations. Physical installation
   and the meaning assigned to the five requirements are separate. -/
namespace JointRecovery

abbrev Word := Bool × Bool

def plus (s r : Word) : Word := (s.1 ^^ r.1,s.2 ^^ r.2)
def cycle : Word → Word
  | (false,false) => (true,true)
  | (true,false) => (false,true)
  | (false,true) => (false,false)
  | (true,true) => (true,false)
def kick (r : Word) := plus r (cycle r)
def touch (s r : Word) := (plus s (kick r), plus r s)
def read (x : Word) (b : Bool) := if b then x.2 else x.1
def answer (flag : Bool) (r v : Word) (b : Bool) : Word :=
  (flag, flag && read (plus r v) b)

theorem injective :
    ∀ s r t u, touch s r = touch t u → s = t ∧ r = u := by
  simp only [Prod.forall]
  decide +kernel

theorem changed : ∀ s r, (touch s r).1 ≠ s := by
  simp only [Prod.forall]
  decide +kernel

theorem back : ∀ s, (touch s (false,false)).1 ≠ (touch s (false,true)).1 := by
  simp only [Prod.forall]
  decide +kernel

theorem forward : ∀ s t r, (touch s r).2 = (touch t r).2 → s = t := by
  simp only [Prod.forall]
  decide +kernel

theorem both :
    ∀ s r, (touch (touch s r).1 r).1 = s ∧
      ∀ b, answer true r (touch s r).2 b = (true,read s b) ∧
        answer false r (touch s r).2 b = (false,false) := by
  simp only [Prod.forall]
  decide +kernel

/-- Logical lifting only. The physical properties must be witnessed separately. -/
theorem weaken {W : Type} (property : Fin 5 → W → Prop) (perfect : W → Prop)
    (w : W) (all : ∀ i, property i w) (h : perfect w) (req : Fin 5 → Prop) :
    ∃ u, (∀ i, req i → property i u) ∧ perfect u :=
  ⟨w,fun i _ => all i,h⟩

#print axioms injective
#print axioms changed
#print axioms back
#print axioms forward
#print axioms both
#print axioms weaken

end JointRecovery
