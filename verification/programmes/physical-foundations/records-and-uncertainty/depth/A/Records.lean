import Std

/-! Four-letter memory, reciprocal writing and the cost of a retained readout.
    The gates are H on the first slot of an ordered pair and C on both.
    All arithmetic is over bits. This file needs only Lean 4.33.0 with Std. -/
namespace Records

abbrev Cell := Bool × Bool
def H (x : Cell) : Cell := (x.2, x.1)
def C (x y : Cell) : Cell × Cell := ((x.1, x.2 ^^ y.2), (x.1 ^^ y.1, y.2))
def Q (x y : Cell) : Bool := (x.1 && x.2) ^^ (y.1 && y.2)

theorem H_twice (x : Cell) : H (H x) = x := rfl
theorem C_twice : ∀ x y : Cell, C (C x y).1 (C x y).2 = (x,y) := by
  intro ⟨a,b⟩ ⟨c,d⟩
  revert a b c d
  decide
theorem H_Q : ∀ x y : Cell, Q (H x) y = Q x y := by
  intro ⟨a,b⟩ ⟨c,d⟩
  revert a b c d
  decide
theorem C_Q : ∀ x y : Cell, Q (C x y).1 (C x y).2 = Q x y := by
  intro ⟨a,b⟩ ⟨c,d⟩
  revert a b c d
  decide

def swap (x y : Cell) : Cell × Cell :=
  let a := C x y
  let b := C a.2 a.1
  C b.2 b.1

theorem write_by_exchange : ∀ x y : Cell, swap x y = (y,x) := by
  intro ⟨a,b⟩ ⟨c,d⟩
  revert a b c d
  decide

/-- Two consecutive uses of the same record as a control on arbitrary blanks. -/
def readTwice (x y z : Cell) : Cell × Cell × Cell :=
  let a := C x y
  let b := C a.1 z
  (b.1,a.2,b.2)

theorem copy_twice : ∀ a u v w : Bool,
    readTwice (a,u) (false,v) (false,w) =
    ((a,(u ^^ v) ^^ w),(a,v),(a,w)) := by decide

section Schedules

variable {ι : Type} [DecidableEq ι]

/-- The pair is ordered and its slots must be distinct. -/
structure Step (ι : Type) where
  left : ι
  right : ι
  ne : left ≠ right
  useH : Bool

def port (e : Step ι) : ι := if e.useH then e.left else e.right

def act (e : Step ι) (s : ι → Cell) (k : ι) : Cell :=
  if e.useH then
    if k = e.left then H (s e.left) else s k
  else
    if k = e.left then (C (s e.left) (s e.right)).1
    else if k = e.right then (C (s e.left) (s e.right)).2
    else s k

def run : List (Step ι) → (ι → Cell) → (ι → Cell)
  | [], s => s
  | e :: es, s => run es (act e s)

theorem fixed (e : Step ι) (s : ι → Cell) (k : ι) (hne : k ≠ port e) :
    (act e s k).1 = (s k).1 := by
  cases h : e.useH <;> simp [port,h] at hne
  · by_cases hk : k = e.left
    · simp [act,h,hk,C]
    · simp [act,h,hk,hne]
  · simp [act,h,hne]

theorem persistent (es : List (Step ι)) (s : ι → Cell) (k : ι)
    (safe : ∀ e ∈ es, k ≠ port e) : (run es s k).1 = (s k).1 := by
  induction es generalizing s with
  | nil => rfl
  | cons e es ih =>
    rw [run, ih _ (fun x hx => safe x (by simp [hx]))]
    exact fixed e s k (safe e (by simp))

theorem act_twice (e : Step ι) (s : ι → Cell) : act e (act e s) = s := by
  funext k
  have pair := C_twice (s e.left) (s e.right)
  cases h : e.useH
  · by_cases h₁ : k = e.left
    · simp [act,h,h₁,e.ne.symm,pair]
    · by_cases h₂ : k = e.right
      · simp [act,h,h₂,e.ne.symm,pair]
      · simp [act,h,h₁,h₂]
  · by_cases hk : k = e.left <;> simp [act,h,hk,H_twice]

theorem run_append (a b : List (Step ι)) (s : ι → Cell) :
    run (a ++ b) s = run b (run a s) := by
  induction a generalizing s with
  | nil => rfl
  | cons e es ih => simp [run,ih]

theorem reverse_restores (es : List (Step ι)) (s : ι → Cell) :
    run es.reverse (run es s) = s := by
  induction es generalizing s with
  | nil => rfl
  | cons e es ih => simp [run,run_append,ih,act_twice]

end Schedules

/-- A free read after H and a second H return the source and reveal the old p. -/
theorem free_direct (x : Cell) : (H (H x), (H x).1) = (x,x.2) := rfl

/-- A free read of only the exterior meter after H,C survives reversal in an
    external register. The second output is the same local pair after C again. -/
def passive (x y : Cell) : Bool × (Cell × Cell) :=
  let a := C (H x) y
  (a.2.1, C a.1 a.2)

theorem free_exterior : ∀ a u v : Bool,
    passive (a,u) (false,v) = (u, ((u,a),(false,v))) := by decide

/-- Replace the free record by a copy through C to a third site.
    Only the public meter bit is restored. The inverse of H is included here. -/
def physical (x y r : Cell) : Cell × Cell × Cell :=
  let a := C (H x) y
  let b := C a.2 r
  let c := C a.1 b.1
  (H c.1, c.2, b.2)

theorem physical_exterior : ∀ a u v w : Bool,
    physical (a,u) (false,v) (false,w) =
      ((a ^^ w,u), (false,v ^^ w), (u,w)) := by decide

/-- Even a direct copy H,C,H has the same hidden cost. -/
theorem physical_direct : ∀ a u w : Bool,
    let c := C (H (a,u)) (false,w)
    (H c.1,c.2) = ((a ^^ w,u),(u,w)) := by decide

/-- A lane-separated update preserving the two-site charge and imposing
    the visible write has a unique hidden update. No affinity assumption. -/
theorem unique_reciprocal (f : Bool → Bool → Cell)
    (conserves : ∀ a b u v : Bool,
      Q (a,(f u v).1) (a ^^ b,(f u v).2) = Q (a,u) (b,v)) (u v : Bool) :
    f u v = (u ^^ v,v) := by
  have h₁ := conserves true false u v
  have h₂ := conserves false true u v
  cases h : f u v with
  | mk x y =>
    rw [h] at h₁ h₂
    revert h₁ h₂
    clear h conserves f
    revert u v x y
    decide

def D (x y : Cell) : Cell × Cell :=
  ((x.1, x.2 ^^ (x.1 && y.2)), (x.1 ^^ y.1, y.2))

theorem D_involutive_conserves : ∀ a u b v : Bool,
    let z := D (a,u) (b,v)
    D z.1 z.2 = ((a,u),(b,v)) ∧ Q z.1 z.2 = Q (a,u) (b,v) := by decide

/-- The exterior zero branch is exactly u=false and then the whole
    first site is (false,false), for either v. -/
theorem D_fails : ∀ u v : Bool,
    let z := D (H (false,u)) (false,v)
    z.2.1 = u ∧ (u = false → z.1 = (false,false)) := by decide

#print axioms H_twice
#print axioms C_twice
#print axioms H_Q
#print axioms C_Q
#print axioms write_by_exchange
#print axioms copy_twice
#print axioms persistent
#print axioms reverse_restores
#print axioms free_direct
#print axioms free_exterior
#print axioms physical_exterior
#print axioms physical_direct
#print axioms unique_reciprocal
#print axioms D_involutive_conserves
#print axioms D_fails
end Records
