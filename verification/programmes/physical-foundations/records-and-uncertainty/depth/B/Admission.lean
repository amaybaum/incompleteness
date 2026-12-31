import Std

/- One-step support algebra for the directed-admission contrast.
   The old coordinates are (a,b), where a was chosen for interrogation.
   Output coordinates are normalized to keep the chosen coordinate first.
   All incoming u,v pairs are available uniformly and independently. -/
namespace Admission

inductive Profile
  | square
  | first (bit : Bool)
  | second (bit : Bool)
  | diagonal (bit : Bool)

open Profile

def holds : Profile → Bool → Bool → Prop
  | square, _, _ => True
  | first c, a, _ => a = c
  | second c, _, b => b = c
  | diagonal c, a, b => (a ^^ b) = c

def admissible (l : Profile) (a : Bool) : Prop := ∃ b, holds l a b

def residue : Profile → Bool → Profile
  | square, _ => square
  | first _, _ => square
  | second c, _ => diagonal c
  | diagonal c, a => diagonal (a ^^ c)

def probe (a b u v : Bool) : (Bool × Bool) × (Bool × Bool) :=
  ((a,u),(v,v ^^ b))

theorem uniquePreimage (a b u v c d w z : Bool)
    (e : probe a b u v = probe c d w z) :
    a = c ∧ b = d ∧ u = w ∧ v = z := by
  simp [probe] at e
  rcases e with ⟨⟨rfl,rfl⟩,rfl,h⟩
  simp_all

theorem residualLaw (l : Profile) (a x y : Bool) (h : admissible l a) :
    holds l a (x ^^ y) ↔ holds (residue l a) x y := by
  cases l with
  | square => exact Iff.rfl
  | first c =>
    obtain ⟨b,hb⟩ := h
    simp [holds,residue,show a = c from hb]
  | second c => exact Iff.rfl
  | diagonal c =>
    cases a <;> cases c <;> simp [holds,residue]

/- For an observed a, the output support is exactly a product. Equal weights
   on the input support are preserved by uniquePreimage. -/
theorem outputProduct (l : Profile) (a t u x y : Bool) (h : admissible l a) :
    (∃ b w v, holds l a b ∧ probe a b w v = ((t,u),(x,y))) ↔
    holds (first a) t u ∧ holds (residue l a) x y := by
  rw [← residualLaw l a x y h]
  constructor
  · rintro ⟨b,w,v,hb,he⟩
    simp [probe] at he
    rcases he with ⟨⟨rfl,rfl⟩,rfl,rfl⟩
    simpa [holds] using hb
  · rintro ⟨he,hb⟩
    change t = a at he
    exact ⟨x ^^ y,u,x,hb, by simp [probe,he]⟩

def swap : Profile → Profile
  | square => square
  | first c => second c
  | second c => first c
  | diagonal c => diagonal c

def toggle : Profile → Profile
  | square => square
  | first c => first (!c)
  | second c => second c
  | diagonal c => diagonal (!c)

def shear : Profile → Profile
  | square => square
  | first c => diagonal c
  | second c => second c
  | diagonal c => first c

theorem swapLaw (l : Profile) (a b : Bool) :
    holds (swap l) b a ↔ holds l a b := by
  cases l <;> simp [swap,holds,Bool.xor_comm]

theorem toggleLaw (l : Profile) (a b : Bool) :
    holds (toggle l) (!a) b ↔ holds l a b := by
  cases l <;> simp [toggle,holds]

theorem shearLaw (l : Profile) (a b : Bool) :
    holds (shear l) (a ^^ b) b ↔ holds l a b := by
  cases l <;> simp [shear,holds]

/- If these are the only available tests, the diagonal known parity cannot
   be inferred from the selected bit. After either choice its residual
   profile is again diagonal. -/
theorem diagonalTest (c a : Bool) :
    admissible (diagonal c) a ∧
    (∀ b, holds (diagonal c) a b ↔ b = (a ^^ c)) ∧
    residue (diagonal c) a = diagonal (a ^^ c) := by
  constructor
  · exact ⟨a ^^ c, by simp [holds]⟩
  · constructor
    · intro b
      cases a <;> cases c <;> simp [holds]
    · rfl

theorem feedbackBreaks (b v : Bool) :
    (probe false b false v).1 = (false,false) := rfl

#print axioms uniquePreimage
#print axioms outputProduct
#print axioms swapLaw
#print axioms toggleLaw
#print axioms shearLaw
#print axioms diagonalTest
#print axioms feedbackBreaks

end Admission
