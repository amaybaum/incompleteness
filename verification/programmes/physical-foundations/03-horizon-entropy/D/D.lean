/-- T1. Field and matter states independent; near the surface the matter is calm; the flux sees matter
only near the surface; without matter the flux is z for EVERY field state. Then no body changes it. -/
theorem no_charge {W M Val : Type} (flux : W → M → Val) (calm : M) (near : M → Prop) (z : Val)
    (h2 : ∀ w m, near m → flux w m = flux w calm) (h3 : ∀ w, flux w calm = z) :
    ∀ w m, near m → flux w m = z := fun w m h => (h2 w m h).trans (h3 w)

/-- link value e between places with charges a (start, outflow counts e) and b. -/
structure L where (e a b : Int)
def hop (K : Int) (s : L) : L :=
  if -K ≤ s.e + (s.b - s.a) ∧ s.e + (s.b - s.a) ≤ K then ⟨s.e + (s.b - s.a), s.b, s.a⟩ else s
theorem hop_range (K) (s : L) (h : -K ≤ s.e ∧ s.e ≤ K) : -K ≤ (hop K s).e ∧ (hop K s).e ≤ K := by
  unfold hop; split <;> simp_all
theorem hop_twice (K) (s : L) (h : -K ≤ s.e ∧ s.e ≤ K) : hop K (hop K s) = s := by
  obtain ⟨e, a, b⟩ := s
  simp only at h
  by_cases c : -K ≤ e + (b - a) ∧ e + (b - a) ≤ K
  · have c' : -K ≤ e + (b - a) + (a - b) ∧ e + (b - a) + (a - b) ≤ K := by omega
    simp only [hop, c, c', and_self, if_true, L.mk.injEq, and_true]; omega
  · simp only [hop, c, if_false]
/-- outflow stays charge: with the other outflow of the two ends x, y fixed -/
theorem hop_gauss (K x y) (s : L) (h1 : s.a = x + s.e) (h2 : s.b = y - s.e) :
    (hop K s).a = x + (hop K s).e ∧ (hop K s).b = y - (hop K s).e := by
  unfold hop; split <;> simp_all <;> omega

def Keeps {X R : Type} (r : X → R) (T : X → X) := ∀ x y, r x = r y → r (T x) = r (T y)
theorem keeps_comp {X R} (r : X → R) (S T) (hS : Keeps r S) (hT : Keeps r T) : Keeps r (S ∘ T) :=
  fun x y h => hS _ _ (hT x y h)
/-- converse fails: two steps d += u, d += v each see the hidden part; the composite reads u+v only -/
theorem comp_ok_steps_not : let r := fun s : Int × Int × Int => (s.1 + s.2.1, s.2.2)
    let S := fun s : Int × Int × Int => (s.1, s.2.1, s.2.2 + s.1)
    let T := fun s : Int × Int × Int => (s.1, s.2.1, s.2.2 + s.2.1)
    Keeps r (S ∘ T) ∧ ¬ Keeps r S ∧ ¬ Keeps r T := by
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨a,b,c⟩ ⟨d,e,f⟩ h; simp only [Function.comp, Prod.mk.injEq] at *; omega
  · intro h; have := h (1,-1,0) (0,0,0) rfl; simp at this
  · intro h; have := h (1,-1,0) (0,0,0) rfl; simp at this
#print axioms no_charge
#print axioms hop_twice
#print axioms hop_gauss
#print axioms keeps_comp
#print axioms comp_ok_steps_not
