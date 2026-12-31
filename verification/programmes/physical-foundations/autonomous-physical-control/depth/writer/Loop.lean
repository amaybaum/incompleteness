import Std

/- Preceding and following C gates are nearest-neighbour copies.
   Row.s is the incoming kick coordinate at this column. -/
namespace Loop
structure Row where
  q : Bool
  p : Bool
  s : Bool

def H (x : Row) : Row := ⟨x.p,x.q,x.s⟩
def C (x y : Row) : Row × Row :=
  (⟨x.q, x.p ^^ y.p, x.s⟩, ⟨y.q ^^ x.q, y.p, y.s⟩)
def shock (incoming : Bool) (x : Row) : Row :=
  ⟨x.q, x.p ^^ x.s ^^ incoming, x.s⟩

-- The current pulse copies x, moves according to its new velocity,
-- meets the right neighbour, and may strike O as a source.
structure Flight where
  r : Bool
  s : Bool
  l : Bool
def cross (x y : Bool) (f : Flight) : Flight :=
  let mid := f.r ^^ x
  ⟨mid ^^ y, f.s, f.l ^^ mid⟩
def receive (f : Flight) (o : Row) : Row × Flight :=
  if f.l then (⟨o.q ^^ f.r, o.p, o.s⟩, ⟨f.r,f.s ^^ o.p,f.l⟩)
  else (o,f)
def detected (x y : Row) (v : Bool) :=
  receive (cross x.q (C x y).2.q ⟨true,x.s,true⟩) ⟨false,v,false⟩

def last (a : Bool) : List Row → Bool
 | [] => a
 | y :: ys => last y.s ys

-- Evaluate the diagonal layer recursively. A finished left control
-- participates in no later forward copy. All kicks use incoming s.
def sweep (a : Bool) (x : Row) : List Row → Row × List Row
 | [] => (shock a x, [])
 | y :: ys =>
    let ab := C x y
    let sub := sweep x.s ab.2 ys
    let undo := C (shock a ab.1) sub.1
    (undo.1,undo.2 :: sub.2)

theorem chain (a : Bool) (x : Row) (xs : List Row) :
    (sweep a x xs).1 = ⟨x.q, x.p ^^ last x.s xs ^^ a,x.s⟩ ∧
    (sweep a x xs).2.map Row.q = xs.map Row.q := by
  induction xs generalizing a x with
  | nil => exact ⟨rfl,rfl⟩
  | cons y ys ih =>
    obtain ⟨h1,h2⟩ := ih x.s (C x y).2
    simp only [sweep,h1,last,List.map_cons,h2]
    constructor
    · apply congrArg (fun b => Row.mk x.q b x.s)
      simp only [C,shock]
      cases x.p <;> cases x.s <;> cases y.p <;> cases a <;> cases last y.s ys <;> rfl
    · simp [C,shock]

theorem ring (x y : Row) (ys : List Row) (v : Bool) (hy : y.q = false) :
    H (sweep (last x.s (y::ys)) (H x) (y::ys)).1 = x ∧
    (sweep (last x.s (y::ys)) (H x) (y::ys)).2.map Row.q = (y::ys).map Row.q ∧
    (detected (H x) y v).1.q = x.p ∧
    (detected (H x) y v).2.s = (x.s ^^ (x.p && v)) := by
  rw [(chain _ _ _).1,(chain _ _ _).2]
  cases x with
  | mk q p u =>
    simp only [H,detected,cross,C,hy]
    cases p <;> simp [receive]

theorem useCopy (x y : Row) (ys : List Row) (v : Bool) (hy : y.q = false)
    (out : Row) (blank : out.q = false) :
    let r := (detected (H x) y v).1
    (C r out).1.q = x.p ∧ (C r out).2.q = x.p := by
  have eq := (ring x y ys v hy).2.2.1
  simp [C,eq,blank]

-- In the open geometry a freely chosen boundary bit and every
-- finite shock profile specify exactly one interior sequence.
def difference (a : Bool) : List Bool → List Bool
  | [] => []
  | b :: bs => (a ^^ b) :: difference b bs

def integrate (a : Bool) : List Bool → List Bool
  | [] => []
  | d :: ds => (a ^^ d) :: integrate (a ^^ d) ds

theorem rightInverse (a : Bool) (ds : List Bool) :
    difference a (integrate a ds) = ds := by
  induction ds generalizing a with
  | nil => rfl
  | cons d ds ih => simp [integrate,difference,ih]

theorem leftInverse (a : Bool) (bs : List Bool) :
    integrate a (difference a bs) = bs := by
  induction bs generalizing a with
  | nil => rfl
  | cons b bs ih => simp [integrate,difference,ih]

theorem block (a : Bool) (ds : List Bool) :
    ∃ bs, bs.length = ds.length ∧ difference a bs = ds ∧
       ∀ other, difference a other = ds → other = bs := by
  refine ⟨integrate a ds, ?_, rightInverse a ds, ?_⟩
  · induction ds generalizing a with
    | nil => rfl
    | cons b ds ih => simp [integrate,ih]
  · intro other ho
    rw [← ho, leftInverse]

#print axioms block
#print axioms chain
#print axioms ring
#print axioms useCopy
end Loop
