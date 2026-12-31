import Std

/- Supply geometry and arbitrary two-bit reversible response.
   A moving meter, instruction and charge can use the same ports again
   only in the collinear case here. -/
namespace Transport
abbrev Point := Int × Int
def transverse (p : Point) (t : Int) : Point := (p.1,p.2+t)
def collinear (p : Point) (t : Int) : Point := (p.1+t,p.2)

theorem uniqueCrossing (p : Point) (x y t u : Int)
    (left : transverse p t = (x,0)) (right : transverse p u = (y,0)) :
    t = u ∧ x = y := by
  simp [transverse] at left right
  omega

theorem incoming (x t : Int) :
    transverse (x,-t) t = (x,0) ∧
      (∀ p, transverse p t = (x,0) → p = (x,-t)) := by
  constructor
  · simp [transverse]
    omega
  · rintro ⟨a,b⟩ h
    simp [transverse] at h
    simp
    omega

theorem coflow (x t : Int) : collinear (x,0) t = (x+t,0) := rfl

abbrev Pair := Bool × Bool
abbrev Row := Pair → Pair
abbrev Table := Bool → Bool → Row
def Inj (f : Row) : Prop := ∀ x y, f x = f y → x = y
def Valid (f : Table) : Prop := ∀ q c, Inj (f q c)

private def index (x : Pair) := 2*x.1.toNat + x.2.toNat
private theorem bound (x : Pair) : index x < 4 := by
  rcases x with ⟨(_|_),(_|_)⟩ <;> decide
private theorem faithful (x y : Pair) : index x = index y ↔ x = y := by
  rcases x with ⟨(_|_),(_|_)⟩ <;> rcases y with ⟨(_|_),(_|_)⟩ <;> decide

private theorem collide (a b c d e : Pair) :
    b=a ∨ c=a ∨ d=a ∨ e=a ∨ c=b ∨ d=b ∨ e=b ∨ d=c ∨ e=c ∨ e=d := by
  simp only [← faithful]
  have ha := bound a
  have hb := bound b
  have hc := bound c
  have hd := bound d
  have he := bound e
  omega

def run {α : Type} (g : α → α) : Nat → α → α
  | 0, x => x
  | n+1, x => g (run g n x)

/-- Common exponent for every reversible two-bit permutation. -/
theorem twelfth {g : Row} (inj : Inj g) (x : Pair) : run g 12 x = x := by
  have period : g x = x ∨ g (g x) = x ∨ g (g (g x)) = x ∨ g (g (g (g x))) = x := by
    rcases collide x (g x) (g (g x)) (g (g (g x))) (g (g (g (g x)))) with
      h|h|h|h|h|h|h|h|h|h
    · exact .inl h
    · exact .inr (.inl h)
    · exact .inr (.inr (.inl h))
    · exact .inr (.inr (.inr h))
    · exact .inl (inj _ _ h)
    · exact .inr (.inl (inj _ _ h))
    · exact .inr (.inr (.inl (inj _ _ h)))
    · exact .inl (inj _ _ (inj _ _ h))
    · exact .inr (.inl (inj _ _ (inj _ _ h)))
    · exact .inl (inj _ _ (inj _ _ (inj _ _ h)))
  rcases period with h|h|h|h <;> simp only [run,h]

/-- Fixed q on the travelling meter. State is (control,(meter p,charge)). -/
def visit (f : Table) (q : Bool) (x : Bool × Pair) : Bool × Pair :=
  (x.1 ^^ q, f q x.1 x.2)
def twice (f : Table) (q c : Bool) (x : Pair) :=
  f q (c ^^ q) (f q c x)

theorem paired (f : Table) (q c : Bool) (x : Pair) (n : Nat) :
    run (visit f q) (2*n) (c,x) = (c,run (twice f q c) n x) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Nat.mul_succ,run,run,ih,run]
    simp [visit,twice]

theorem return24 {f : Table} (hf : Valid f) (q c : Bool) (x : Pair) :
    run (visit f q) 24 (c,x) = (c,x) := by
  have hi : Inj (twice f q c) :=
    fun a b h => hf q c _ _ (hf q (c ^^ q) _ _ h)
  exact (paired f q c x 12).trans (congrArg (fun z => (c,z)) (twelfth hi x))

def H (x : Pair) : Pair := (x.2,x.1)
def C (x y : Pair) : Pair × Pair :=
  ((x.1,x.2 ^^ y.2),(x.1 ^^ y.1,y.2))

/-- The first side detector starts at (0,w), with donor (1,d).
    Its updated q is kept, never used to drive the rest of the train. -/
def detect (c d w : Bool) : Bool :=
  if c then (C (true,d) (false,w)).2.1 else false

def train (f : Table) (t : Pair) (v r d w : Bool) : Pair × Pair × Bool × Bool :=
  let e := C (H t) (false,v)
  let start := (false,e.2.2,r)
  let first := visit f e.2.1 start
  let finish := run (visit f e.2.1) 24 start
  let z := C e.1 (e.2.1,finish.2.1)
  (H z.1,z.2,finish.2.2,detect first.1 d w)

theorem coflowWins {f : Table} (hf : Valid f) (t : Pair) (v r d w : Bool) :
    train f t v r d w = (t,(false,v),r,t.2) := by
  simp only [train,return24 hf]
  rcases t with ⟨a,u⟩
  cases u <;> simp [visit,H,C,detect]

#print axioms uniqueCrossing
#print axioms incoming
#print axioms coflow
#print axioms twelfth
#print axioms return24
#print axioms coflowWins
end Transport
