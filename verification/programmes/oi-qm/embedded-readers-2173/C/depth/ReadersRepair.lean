import Std

/- Two-slice exact repair for an arbitrary arrangement of six neighbours.
   Coordinates of a slice are raw integers, interpreted modulo eight at
   the output. Nothing in the theorem assumes that the controller has the
   information needed to choose the two corrections. -/

namespace ReadersRepair

variable {S : Type}

abbrev Slice (S : Type) := S → Int

structure Contacts (S : Type) where
  a : S → S
  b : S → S
  c : S → S
  d : S → S
  e : S → S
  f : S → S

def total (n : Contacts S) (x : Slice S) (i : S) :=
  x (n.a i) + x (n.b i) + x (n.c i) + x (n.d i) + x (n.e i) + x (n.f i)

def q (n : Contacts S) (x : Slice S) (i : S) := (1 + total n x i) / 3

def step (n : Contacts S) (old now drive : Slice S) : Slice S :=
  fun i => (q n now i - old i + drive i) % 8

def add (x y : Slice S) : Slice S := fun i => x i + y i

theorem recover (n : Contacts S) (old now drive : Slice S) (i : S) :
    old i % 8 = (q n now i + drive i - step n old now drive i) % 8 := by
  unfold step
  omega

theorem first (n : Contacts S) (old now faulty drive c : Slice S) :
    step n old faulty (add drive c) = step n old now drive ↔
      ∀ i, c i % 8 = (q n now i - q n faulty i) % 8 := by
  rw [funext_iff]
  constructor <;> intro h i <;> specialize h i <;> unfold step add at * <;> omega

theorem exact_pair (n : Contacts S) (old now faulty drive more c d : Slice S) :
    let good := step n old now drive
    let fixed := step n old faulty (add drive c)
    (fixed = good ∧ step n faulty fixed (add more d) = step n now good more) ↔
    ((∀ i, c i % 8 = (q n now i - q n faulty i) % 8) ∧
     (∀ i, d i % 8 = (faulty i - now i) % 8)) := by
  dsimp only
  constructor
  · rintro ⟨h,h'⟩
    refine ⟨(first ..).mp h, ?_⟩
    rw [h] at h'
    intro i
    have e := congrFun h' i
    simp only [step,add] at e
    omega
  · rintro ⟨h,h'⟩
    have e := (first n old now faulty drive c).mpr h
    refine ⟨e, ?_⟩
    rw [e]
    funext i
    specialize h' i
    simp only [step,add]
    omega

/-- A single actuation cannot repair a unit deficit at one neighbour in
    both contexts with nominal sums 18 and 20. -/
theorem blind (c : Int) :
    ¬ (c % 8 = ((1+18)/3 - (1+17)/3) % 8 ∧
       c % 8 = ((1+20)/3 - (1+19)/3) % 8) := by
  omega

def rounded (t : Int) := (1+t)/3

theorem signed (l r old v : Int) (sign : Int) (s : sign = 1 ∨ sign = -1)
    (lo : -3 ≤ rounded (l+r) - old + v)
    (hi : rounded (l+r) - old + v ≤ 3) :
    ((1 + ((3+sign*l)+(3+sign*r)+12))/3 - (3+sign*old) + sign*v) % 8 =
    3 + sign*(rounded (l+r)-old+v) := by
  rcases s with rfl | rfl <;> simp only [Int.one_mul, Int.neg_mul,rounded] at * <;> omega

/-- An off-stripe residual of magnitude at most one causes no leakage. -/
theorem quiet (r : Int) (a : -1 ≤ r) (b : r ≤ 1) :
    ((1+(18+r))/3 - 3) % 8 = 3 := by omega

theorem copy (g : Int) (h : g = 0 ∨ g = 1) :
    ((1 + ((3+g)+4+12))/3 - 3) % 8 = 3+g := by omega

/-- Two shells of allowed deviations do not both touch a single rounded
    sum if their starting times are at least 91 ticks apart. -/
theorem separation (r s t u : Int) (gap : t+91 ≤ u)
    (newer : 3*r ≤ t+16) (older : u-68 ≤ 3*s) : r+3 ≤ s := by omega

end ReadersRepair

#print axioms ReadersRepair.recover
#print axioms ReadersRepair.first
#print axioms ReadersRepair.exact_pair
#print axioms ReadersRepair.blind
#print axioms ReadersRepair.signed
#print axioms ReadersRepair.quiet
#print axioms ReadersRepair.copy
#print axioms ReadersRepair.separation
