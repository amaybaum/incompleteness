import Decision
open Lean.Grind Std Join T9 T9Mask Assembly Scope Maximal
namespace Arrays

def acc : (a : Layout) → (Ix a → Z) → Z
| .empty, _ => 0
| .single, f => f ()
| .fork a b,f => acc a (fun i => f (.inl i)) + acc b (fun i => f (.inr i))

theorem zeroS (a : Layout) : acc a (fun _ => 0) = 0 := by
  induction a with
  | empty | single => rfl
  | fork a b ih jh => simp only [acc,ih,jh]; rfl

theorem addS (a : Layout) (f g : Ix a → Z) :
    acc a (fun i => f i+g i) = acc a f + acc a g := by
  induction a with
  | empty | single => rfl
  | fork a b ih jh => simp only [acc,ih,jh]; grind

theorem scaleS (a : Layout) (f : Ix a → Z) (k : Z) :
    acc a f*k = acc a (fun i => f i*k) := by
  induction a with
  | empty => simp [acc]; grind
  | single => rfl
  | fork a b ih jh =>
    rw [acc,acc,← ih,← jh]
    grind

theorem interchange (a b : Layout) (f : Ix a → Ix b → Z) :
    acc a (fun i => acc b (f i)) = acc b (fun j => acc a (fun i => f i j)) := by
  induction a with
  | empty => simp only [acc,zeroS]
  | single => rfl
  | fork a c ih jh =>
    simp only [acc,addS]
    rw [← ih (fun i => f (.inl i)),← jh (fun i => f (.inr i))]

theorem dots (a : Layout) (x y : Vec a) :
    dot a x y = acc a (fun i => get a x i * get a y i) := by
  induction a with
  | empty | single => rfl
  | fork a b ih jh => simp only [dot,T9.get,acc,ih,jh]

def tr {a b : Layout} (g : Mat a b) : Mat b a := fun i j => g j i

theorem adj {a b : Layout} (g : Mat a b) (x : Vec a) (y : Vec b) :
    dot b (applyMat a b g x) y = dot a (applyMat b a (tr g) y) x := by
  simp only [dots,applyMat,get_pack,act,tr,scaleS]
  rw [interchange b a]
  apply congrArg (acc a)
  funext i
  apply congrArg (acc b)
  funext j
  grind

theorem back {a b : Layout} (g h : Mat a b)
    (ok : ∀ i j, dot a (pack a (g i)) (pack a (h j)) = kron b i j)
    (x : Vec b) : applyMat a b g (applyMat b a (tr h) x) = x := by
  have e (i : Ix b) : applyMat a b h (pack a (g i)) = basis b i := by
    unfold applyMat
    rw [← pack_get b (basis b i)]
    apply congrArg (pack b)
    funext j
    unfold act
    rw [dot_swap,ok]
    rfl
  unfold applyMat
  rw [← pack_get b x]
  simp only [pack_get]
  have p (i : Ix b) : act a b g (applyMat b a (tr h) x) i = get b x i := by
    rw [act,dot_swap,← adj h,e,dot_swap,dot_basis]
  exact (congrArg (pack b) (funext p)).trans (pack_get b x)

theorem flip {a b : Layout} (g h : Mat a b)
    (ok : ∀ i j, dot a (pack a (g i)) (pack a (h j)) = kron b i j) :
    ∀ i j, dot a (pack a (h i)) (pack a (g j)) = kron b i j := by
  intro i j
  rw [dot_swap,ok]
  unfold kron
  rw [← dot_basis,← dot_basis,dot_swap]

def asSplit {a b : Layout} (g h : Mat a b) (inv : InverseTranspose a b g h) : Split a b where
  width := inv.1
  g := applyMat a b g
  h := applyMat a b h
  gi := applyMat b a (tr h)
  hi := applyMat b a (tr g)
  gl := back (tr h) (tr g) inv.2.2
  hl := back (tr g) (tr h) (flip (tr h) (tr g) inv.2.2)
  gr := back g h inv.2.1
  hr := back h g (flip g h inv.2.1)
  dual x y := by
    rw [adj]
    have e : applyMat b a (tr g) (applyMat a b h y) = y := back (tr g) (tr h) (flip (tr h) (tr g) inv.2.2) y
    rw [e,dot_swap]

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def raw (S : Fam R) := (∀ w, S w → sigma w = 1) ∧
  ∀ (s : Supply R), (∀ w ∈ s.labels, S w) →
    ∀ (b : Layout) (g h : Mat s.layout b), InverseTranspose s.layout b g h →
      ∀ m : Mask b, 0 ≤ fibre s b g h m

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem raw_iff (S : Fam R) : raw S ↔ allPass S := by
  constructor
  · exact fun q => ⟨q.1,fun s e a p => q.2 s e a p.G p.H p.valid⟩
  · intro q
    refine ⟨q.1,?_⟩
    intro s e a g h u m
    let p := asSplit g h u
    have z := q.2 s e a p m
    unfold fibre at z ⊢
    simp only [p.applyG,p.applyH] at z
    exact z

theorem complete (arch : Distill.Arch R) (roots : Roots R) (r : R) (hr : r*r=3) (S : Fam R) :
    (pass S ↔ raw S) ∧ (raw S ↔ below S ord ∨ below S (states r)) := by
  rw [raw_iff,← Classification.operational arch roots r hr]
  exact ⟨Iff.rfl,Classification.classify arch roots r hr S⟩
end Arrays
