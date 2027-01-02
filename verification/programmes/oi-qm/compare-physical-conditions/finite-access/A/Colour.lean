import Std

/- A second-order rule on a bipartite space. The two colours are
   spacetime colours. The older layer reverses the spatial colouring. -/
namespace AccessColour
variable {V S : Type}

def split (c : V → Bool) (F : (V → S) → (V → S) → V → S) : Prop :=
  ∀ (u v a b : V → S) i, u i = a i →
    (∀ j, c j = !(c i) → v j = b j) → F u v i = F a b i

def state (F : (V → S) → (V → S) → V → S)
    (u v : V → S) : Nat → (V → S) × (V → S)
  | 0 => (u,v)
  | n+1 => let s := state F u v n; (s.2,F s.1 s.2)

def phase (d : Bool) : Nat → Bool
  | 0 => d
  | n+1 => !(phase d n)

theorem isolate {c : V → Bool} {F : (V → S) → (V → S) → V → S}
    (h : split c F) {u v a b : V → S} {d : Bool}
    (old : ∀ i, c i = !d → u i = a i) (now : ∀ i, c i = d → v i = b i) (n : Nat) :
    (∀ i, c i = !(phase d n) → (state F u v n).1 i = (state F a b n).1 i) ∧
    (∀ i, c i = phase d n → (state F u v n).2 i = (state F a b n).2 i) := by
  induction n with
  | zero => exact ⟨old,now⟩
  | succ n ih =>
    simp only [state,phase,Bool.not_not]
    constructor
    · exact ih.2
    · intro i hi
      apply h _ _ _ _ i (ih.1 i hi)
      intro j hj
      exact ih.2 j (by simpa only [hi,Bool.not_not] using hj)

abbrev Point := Int × Int × Int
def colour (p : Point) : Bool := decide ((p.1 + p.2.1 + p.2.2) % 2 = 0)

def cubic (g : S → S → S → S → S → S → S → S)
    (u v : Point → S) (p : Point) : S :=
  let (x,y,z) := p
  g (u p) (v (x+1,y,z)) (v (x-1,y,z)) (v (x,y+1,z)) (v (x,y-1,z))
    (v (x,y,z+1)) (v (x,y,z-1))

theorem lattice (g : S → S → S → S → S → S → S → S) :
    split colour (cubic g) := by
  intro u v a b p ho hn
  rcases p with ⟨x,y,z⟩
  unfold cubic
  simp only [ho]
  congr 1
  all_goals apply hn
  all_goals by_cases hp : (x+y+z) % 2 = 0 <;> simp [colour, hp] <;> omega

end AccessColour
#print axioms AccessColour.isolate
#print axioms AccessColour.lattice
