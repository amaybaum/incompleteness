import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- One common finite record space, with an arbitrary index of opposite pairs.
   Its cells occur once each in xs. The algebra itself tolerates repeated
   entries if they are included in the normalization. Scores sum the correct
   conditional masses, without the uniform prior denominator. -/
namespace LateBalance

variable {I T R : Type} [Field R]

def mass : List T → (T → R) → R
  | [], _ => 0
  | t::ts, f => f t + mass ts f

def pair (P : I → Bool → T → R) (i : I) (t : T) :=
  P i true t + P i false t

def balanced (xs : List T) (P : I → Bool → T → R) :=
  ∀ i j, ∀ t ∈ xs, pair P i t = pair P j t

def separated (xs : List T) (P : I → Bool → T → R) (i : I) :=
  ∀ t ∈ xs, P i true t = 0 ∨ P i false t = 0

def hits (P : I → Bool → T → R) (d : T → I × Bool) (t : T) :=
  P (d t).1 (d t).2 t

theorem pairMass (xs : List T) (P : I → Bool → T → R) (i : I) :
    mass xs (pair P i) = mass xs (P i true) + mass xs (P i false) := by
  induction xs with
  | nil => simp only [mass]; grind
  | cons t ts ih => simp only [mass, ih]; unfold pair; grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
  {xs : List T} {P : I → Bool → T → R} {m : T → R}

def channel (xs : List T) (P : I → Bool → T → R) :=
  ∀ i s, mass xs (P i s) = 1 ∧ ∀ t ∈ xs, 0 ≤ P i s t

def cover (xs : List T) (P : I → Bool → T → R) (m : T → R) :=
  mass xs m ≤ 2 ∧ ∀ i s, ∀ t ∈ xs, P i s t ≤ m t

def cap (xs : List T) (P : I → Bool → T → R) :=
  ∀ d, mass xs (hits P d) ≤ 2

def tests (xs : List T) (P : I → Bool → T → R) (i : I) :=
  ∀ (j : I) (s : Bool) (d : T → I × Bool),
    (∀ t ∈ xs, (d t).1 = i ∨ d t = (j,s)) → mass xs (hits P d) ≤ 2

theorem tight {f g : T → R} (h : ∀ t ∈ xs, f t ≤ g t) :
    mass xs f ≤ mass xs g ∧
    (mass xs g ≤ mass xs f → ∀ t ∈ xs, f t = g t) := by
  induction xs with
  | nil => simp [mass]
  | cons x xs ih =>
    have hx := h x (by simp)
    obtain ⟨ht,he⟩ := ih (fun t ht => h t (by simp [ht]))
    simp only [mass, List.mem_cons]
    grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem normalized (h : channel xs P) (i : I) : mass xs (pair P i) = 2 := by
  rw [pairMass, (h i true).1, (h i false).1]
  grind

theorem commonSum (h : channel xs P) (b : balanced xs P) (i : I) :
    cover xs P (pair P i) := by
  refine ⟨le_of_eq (normalized h i), ?_⟩
  intro j s t ht
  rw [b i j t ht]
  have hp := (h j true).2 t ht
  have hn := (h j false).2 t ht
  unfold pair
  cases s <;> grind

theorem covered (b : cover xs P m) : cap xs P :=
  fun d => le_trans (tight (f := hits P d) (g := m)
    (fun t ht => b.2 (d t).1 (d t).2 t ht)).1 b.1

theorem saturation (h : channel xs P) (b : cover xs P m) (i : I)
    (a : separated xs P i) :
    ∀ t ∈ xs, pair P i t = m t := by
  have q : ∀ t ∈ xs, pair P i t ≤ m t := by
    intro t ht
    have hp := b.2 i true t ht
    have hn := b.2 i false t ht
    have hz := a t ht
    unfold pair
    grind
  apply (tight q).2
  rw [normalized h i]
  exact b.1

theorem fromCover (h : channel xs P) (b : cover xs P m)
    (a : ∀ i, separated xs P i) : balanced xs P := by
  intro i j t ht
  exact (saturation h b i (a i) t ht).trans (saturation h b j (a j) t ht).symm

variable [DecidableLE R]

/-- Switch from the perfectly readable reference pair to one specified new
    label precisely on the cells where it beats the pair sum. -/
def switchTo (P : I → Bool → T → R) (i j : I) (s : Bool) (t : T) :=
  if P j s t ≤ pair P i t then
    if P i true t ≤ 0 then (i,false) else (i,true)
  else (j,s)

theorem anchor (h : channel xs P) (i : I) (a : separated xs P i)
    (v : tests xs P i) : cover xs P (pair P i) := by
  refine ⟨le_of_eq (normalized h i), ?_⟩
  intro j s
  let d := switchTo P i j s
  have c := v j s d (by
    intro t _
    unfold d switchTo
    by_cases e : P j s t ≤ pair P i t <;> by_cases v : P i true t ≤ 0 <;> simp only [e,v,if_true,if_false] <;> grind)
  have top : ∀ t ∈ xs, pair P i t ≤ hits P d t ∧ P j s t ≤ hits P d t := by
    intro t ht
    have hp := (h i true).2 t ht
    have either := a t ht
    by_cases e : P j s t ≤ pair P i t <;> by_cases k : P i true t ≤ 0 <;>
      simp only [hits, d, switchTo, e, k, if_true, if_false] <;> unfold pair at * <;> grind

  have eq := (tight (f:= pair P i) (g:= hits P d)
    (fun t ht => (top t ht).1)).2 (by rw [normalized h i]; exact c)
  intro t ht
  exact le_trans (top t ht).2 (le_of_eq (eq t ht).symm)

theorem enoughTests (h : channel xs P) (i : I) (a : separated xs P i) :
    cap xs P ↔ tests xs P i := by
  constructor
  · exact fun v _ _ d _ => v d
  · exact fun v => covered (anchor h i a v)

theorem equivalence (h : channel xs P) (i : I)
    (a : ∀ j, separated xs P j) : balanced xs P ↔ cap xs P := by
  constructor
  · exact fun b => covered (commonSum h b i)
  · intro v
    exact fromCover h (anchor h i (a i) ((enoughTests h i (a i)).mp v)) a

#check mass
#print axioms mass
#check pair
#print axioms pair
#check balanced
#print axioms balanced
#check separated
#print axioms separated
#check hits
#print axioms hits
#check pairMass
#print axioms pairMass
#check channel
#print axioms channel
#check cover
#print axioms cover
#check cap
#print axioms cap
#check tests
#print axioms tests
#check tight
#print axioms tight
#check normalized
#print axioms normalized
#check commonSum
#print axioms commonSum
#check covered
#print axioms covered
#check saturation
#print axioms saturation
#check fromCover
#print axioms fromCover
#check switchTo
#print axioms switchTo
#check anchor
#print axioms anchor
#check enoughTests
#print axioms enoughTests
#check equivalence
#print axioms equivalence

end LateBalance
