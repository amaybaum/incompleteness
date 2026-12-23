import Std

open Std Lean.Grind Lean.Grind.OrderedRing

namespace SettingShift

/- Time 0 is the intervention. All prior usable data can be
   included in the public setup H. States and observed coordinates
   may be different additive groups. -/
variable {X Y H I J O : Type} [AddCommGroup X] [AddCommGroup Y] {n : Nat}

def hom (P : X → Y) := ∀ x y, P (x+y)=P x+P y
def path (L : Nat → X → X) (b : Nat → X) (x : X) : Nat → X
  | 0 => x
  | t+1 => L t (path L b x t)+b t
def shift (L : Nat → X → X) (d : X) : Nat → X
  | 0 => d
  | t+1 => L t (shift L d t)
def history (n : Nat) (P : Nat → X → Y) (c : Nat → Y)
    (L : Nat → X → X) (b : Nat → X) (x : X) (t : Fin n) :=
  P t.val (path L b x t.val)+c t.val
def delta (n : Nat) (P : Nat → X → Y) (L : Nat → X → X) (d : X) (t : Fin n) :=
  P t.val (shift L d t.val)

theorem shuffle {A : Type} [AddCommGroup A] (x y z : A) :
    x+y+z=x+z+y := by
  rw [AddCommMonoid.add_assoc,AddCommMonoid.add_comm y z,← AddCommMonoid.add_assoc]

theorem propagate {L : Nat → X → X} (lin : ∀ t, hom (L t))
    (b : Nat → X) (x d : X) (t : Nat) :
    path L b (x+d) t=path L b x t+shift L d t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    simp only [path,shift,ih]
    rw [lin t]
    exact shuffle _ _ _

theorem observed {P : Nat → X → Y} {L : Nat → X → X}
    (proj : ∀ t, hom (P t)) (lin : ∀ t, hom (L t))
    (c : Nat → Y) (b : Nat → X) (x d : X) (t : Fin n) :
    history n P c L b (x+d) t=history n P c L b x t + delta n P L d t := by
  unfold history delta
  rw [propagate lin,proj]
  exact shuffle _ _ _

def forward (D : H → Fin n → Y) (r : H × (Fin n → Y)) :=
  (r.1,fun t => r.2 t + D r.1 t)
def back (D : H → Fin n → Y) (r : H × (Fin n → Y)) :=
  (r.1,fun t => r.2 t + -(D r.1 t))

theorem undo (D : H → Fin n → Y) (r : H × (Fin n → Y)) :
    back D (forward D r)=r ∧ forward D (back D r)=r := by
  obtain ⟨h,x⟩ := r
  constructor
  · refine Prod.ext ?_ ?_ <;> first | rfl | skip
    funext t
    change x t+D h t + -(D h t)=x t
    rw [AddCommMonoid.add_assoc,AddCommMonoid.add_comm (D h t),
      AddCommGroup.neg_add_cancel,AddCommMonoid.add_zero]
  · refine Prod.ext ?_ ?_ <;> first | rfl | skip
    funext t
    change x t+ -(D h t) + D h t=x t
    rw [AddCommMonoid.add_assoc,AddCommGroup.neg_add_cancel,AddCommMonoid.add_zero]

/-- b and c may include any matched trial effects. h is recorded.
    Each public setup supplies one displacement and linear schedule. -/
theorem matched {P : H → Nat → X → Y} {L : H → Nat → X → X}
    (proj : ∀ h t, hom (P h t)) (lin : ∀ h t, hom (L h t))
    (h : I → J → H) (b : I → J → Nat → X) (c : I → J → Nat → Y)
    (x : I → J → X) (d : H → X) (n : Nat) :
    ∃ D : H → Fin n → Y, ∀ i j,
      (h i j,history n (P (h i j)) (c i j) (L (h i j)) (b i j) (x i j+d (h i j))) =
      forward D (h i j,history n (P (h i j)) (c i j) (L (h i j)) (b i j) (x i j)) := by
  refine ⟨fun a => delta n (P a) (L a) (d a),?_⟩
  intro i j
  refine Prod.ext ?_ ?_ <;> first | rfl | skip
  funext t
  exact observed (proj (h i j)) (lin (h i j)) (c i j) (b i j) (x i j) (d (h i j)) t

def possible {R : Type} (p : I → J → R) (g : I → J → O) :=
  ∃ k : R → O, ∀ i j, k (p i j)=g i j

theorem sameDecisions {D : H → Fin n → Y} {p q : I → J → H × (Fin n → Y)}
    (matched : ∀ i j, q i j=forward D (p i j)) (g : I → J → O) :
    possible p g ↔ possible q g := by
  constructor
  · rintro ⟨k,e⟩
    refine ⟨fun r => k (back D r),?_⟩
    intro i j
    rw [matched]
    exact (congrArg k (undo D (p i j)).1).trans (e i j)
  · rintro ⟨k,e⟩
    refine ⟨fun r => k (forward D r),?_⟩
    intro i j
    exact (congrArg k (matched i j).symm).trans (e i j)

theorem sameTests {D : H → Fin n → Y} {p q : I → J → H × (Fin n → Y)}
    (matched : ∀ i j, q i j=forward D (p i j)) (test : (I → J → O) → Prop) :
    (∀ k : H × (Fin n → Y) → O, test (fun i j => k (p i j))) ↔
    (∀ k : H × (Fin n → Y) → O, test (fun i j => k (q i j))) := by
  constructor
  · intro h k
    have e : (fun i j => k (q i j)) = fun i j => k (forward D (p i j)) := by
      funext i j
      rw [matched]
    rw [e]
    exact h (fun r => k (forward D r))
  · intro h k
    have e : (fun i j => k (p i j)) = fun i j => k (back D (q i j)) := by
      funext i j
      rw [matched,(undo D _).1]
    rw [e]
    exact h (fun r => k (back D r))

/-- Lossy observation of an integer coordinate before and after +1. -/
def detect (x : Int) : Bool := decide (x=2)

theorem hiddenTranslation :
    detect 0=detect 1 ∧ detect (0+1)=false ∧ detect (1+1)=true ∧
    ¬∃ k : Bool → Bool, ∀ x : Int, k (detect x)=detect (x+1) := by
  refine ⟨rfl,rfl,rfl,?_⟩
  rintro ⟨k,h⟩
  have a : k false=false := h 0
  have b : k false=true := h 1
  grind

theorem halfCost {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
    (g : Bool → R) (err : R)
    (a : g (detect 0) ≤ err) (b : 1-g (detect 1) ≤ err) :
    1 ≤ 2*err := by
  rw [hiddenTranslation.1] at a
  grind

/-- On the allowed rows of a deterministic table, simulation
    is equivalent to constancy on the old observation fibers. -/
theorem fiber {U V W : Type} (old : U → V) (new : U → W) (blank : W) :
    (∃ k : V → W, ∀ u, k (old u)=new u) ↔
    (∀ u v, old u=old v → new u=new v) := by
  constructor
  · rintro ⟨k,h⟩ u v e
    rw [← h u,← h v,e]
  · intro agree
    classical
    let k (y : V) := if h : ∃ u, old u=y then new (Classical.choose h) else blank
    refine ⟨k,?_⟩
    intro u
    have ex : ∃ v, old v=old u := ⟨u,rfl⟩
    unfold k
    rw [dif_pos ex]
    exact agree _ _ (Classical.choose_spec ex)

#check hom
#print axioms hom
#check path
#print axioms path
#check shift
#print axioms shift
#check history
#print axioms history
#check delta
#print axioms delta
#check shuffle
#print axioms shuffle
#check propagate
#print axioms propagate
#check observed
#print axioms observed
#check forward
#print axioms forward
#check back
#print axioms back
#check undo
#print axioms undo
#check matched
#print axioms matched
#check possible
#print axioms possible
#check sameDecisions
#print axioms sameDecisions
#check sameTests
#print axioms sameTests
#check detect
#print axioms detect
#check hiddenTranslation
#print axioms hiddenTranslation
#check halfCost
#print axioms halfCost
#check fiber
#print axioms fiber

end SettingShift
