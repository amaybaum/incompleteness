import Std

/- Local reversible row classification and exact restoration circuit.
   Pair means (q,p) on work and (p,r) inside the reversible row. -/
namespace Control
abbrev Pair := Bool × Bool
abbrev Row := Pair → Pair
abbrev Table := Bool → Bool → Row
def Inj (f : Row) : Prop := ∀ x y, f x = f y → x = y
def Valid (f : Table) : Prop := ∀ q c, Inj (f q c)
def Balanced (f : Row) : Prop := ∀ p, (f (p,false)).1 ≠ (f (p,true)).1
def Rigid (f : Row) (k : Bool) : Prop := ∀ p r, (f (p,r)).1 = (p ^^ k)

private theorem third (x y z : Pair) (xy : x ≠ y) (xz : x ≠ z) (yz : y ≠ z)
    (first : x.1 = y.1) : z.1 ≠ x.1 := by
  rcases x with ⟨a,b⟩
  rcases y with ⟨d,e⟩
  rcases z with ⟨g,h⟩
  change a = d at first
  subst d
  intro eq
  change g = a at eq
  subst g
  cases b <;> cases e <;> cases h <;> simp_all

private theorem apart {f : Row} (hi : Inj f) {x y : Pair} (h : x ≠ y) :
    f x ≠ f y := fun eq => h (hi _ _ eq)

theorem dichotomy {f : Row} (hi : Inj f) :
    ¬ Balanced f ↔ ∃ k, Rigid f k := by
  constructor
  · intro bad
    simp only [Balanced,Classical.not_forall,Decidable.not_not,ne_eq] at bad
    obtain ⟨p,hp⟩ := bad
    refine ⟨p ^^ (f (p,false)).1, ?_⟩
    intro q r
    by_cases pq : p = q
    · subst q
      cases r <;> simp [← hp]
    · have ne : (f (q,r)).1 ≠ (f (p,false)).1 :=
        third _ _ _ (apart hi (by simp)) (apart hi (by simp [pq]))
          (apart hi (by simp [pq])) hp
      revert pq ne
      cases p <;> cases q <;> simp
      all_goals
        cases (f (false,false)).1 <;> cases (f (true,false)).1 <;>
          cases (f (false,r)).1 <;> cases (f (true,r)).1 <;> decide
  · rintro ⟨k,rk⟩ bal
    apply bal false
    exact (rk false false).trans (rk false true).symm

/-- Both values have exactly one preimage, even with incoming p fixed. -/
def Count (f : Bool → Bool) (y : Bool) : Nat :=
  (if f false = y then 1 else 0) + (if f true = y then 1 else 0)

private theorem binary (f : Bool → Bool) (y : Bool) :
    Count f y = 1 ↔ f false ≠ f true := by
  unfold Count
  cases f false <;> cases f true <;> cases y <;> decide

theorem fair {f : Row} :
    Balanced f ↔ ∀ p y, Count (fun r => (f (p,r)).1) y = 1 := by
  constructor
  · intro h p y
    exact (binary _ _).mpr (h p)
  · intro h p
    exact (binary _ _).mp (h p false)

def H (x : Pair) : Pair := (x.2,x.1)
def C (x y : Pair) : Pair × Pair :=
  ((x.1,x.2 ^^ y.2),(x.1 ^^ y.1,y.2))

/-- S emits the altered work and the altered (control,charge) pair. -/
def sense (f : Table) (w : Pair) (c r : Bool) : Pair × Pair :=
  let z := f w.1 c (w.2,r)
  ((w.1,z.1),(c ^^ w.1,z.2))

def gate (s b : Bool) (d t : Pair) : Pair :=
  if s = b then (C d t).2 else t

/-- A second station receives the moving S instruction. Its own
    meter has visible zero, donor one, target and recipient zero. -/
def receive (f : Table) (s b l j r e v : Bool) : Bool :=
  let z := sense f (false,j) s r
  let t := gate z.2.1 b (true,l) (false,e)
  (C t (false,v)).2.1

theorem receiver (f : Table) (u c l j r e v : Bool) :
    receive f (c ^^ u) (!c) l j r e v = u := by
  cases u <;> cases c <;> rfl

/-- The first station. T=(a,u), M=(0,v), stationary donor (d,h),
    moving donor (k,w). The remote instruction leaves with c xor u. -/
def body (f : Table) (c d k a u v h w r : Bool) : Pair × Bool :=
  let z := C (H (a,u)) (false,v)
  let m := sense f z.2 c r
  let t := gate m.2.1 (!c) (d,h) (H z.1)
  let t' := (C (k,w) t).2
  let y := C (H t') m.1
  (H y.1,m.2.1)

def flip (d k u : Bool) : Bool := k ^^ (d && u)

theorem formula (f : Table) (c d k a u v h w r : Bool) :
    body f c d k a u v h w r =
      ((a ^^ v ^^ flip d k u ^^ (f u c (v,r)).1,u),c ^^ u) := by
  simp only [body,sense,C,H,gate,flip]
  cases c <;> cases u <;> simp
  all_goals cases d <;> cases k <;> cases a <;> cases v <;> simp

def Guaranteed (f : Table) (c d k u : Bool) : Prop :=
  ∀ a v h w r, body f c d k a u v h w r = ((a,u),c ^^ u)

theorem givenDigit (f : Table) (c d k u : Bool) :
    Guaranteed f c d k u ↔ Rigid (f u c) (flip d k u) := by
  constructor
  · intro h v r
    have e := h false v false false r
    rw [formula] at e
    have out := congrArg (fun x : Pair × Bool => x.1.1) e
    simp at out
    revert out
    cases v <;> cases flip d k u <;> cases (f u c (false,r)).1 <;>
      cases (f u c (true,r)).1 <;> decide
  · intro h a v x y r
    rw [formula,h v r]
    simp

theorem allStarts {f : Table} (hf : Valid f) :
    (∃ c d k, ∀ u, Guaranteed f c d k u) ↔
    ∃ c, ∀ u, ¬ Balanced (f u c) := by
  constructor
  · rintro ⟨c,d,k,h⟩
    exact ⟨c, fun u => (dichotomy (hf u c)).mpr
      ⟨_,(givenDigit _ _ _ _ _).mp (h u)⟩⟩
  · rintro ⟨c,h⟩
    obtain ⟨i,hi⟩ := (dichotomy (hf false c)).mp (h false)
    obtain ⟨j,hj⟩ := (dichotomy (hf true c)).mp (h true)
    refine ⟨c, i ^^ j, i, ?_⟩
    intro u
    apply (givenDigit _ _ _ _ _).mpr
    cases u
    · simpa [flip] using hi
    · simpa [flip] using hj

#print axioms dichotomy
#print axioms fair
#print axioms receiver
#print axioms formula
#print axioms givenDigit
#print axioms allStarts
end Control
