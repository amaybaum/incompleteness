import Std

/- A Bell test on forecasts made from local transcripts. Group trials by
   both earlier records and by the input tapes with the current pair removed.
   The forecasts have local tables in each group. Counts below can be rational
   masses. They need not come from a local or memoryless outcome mechanism. -/
namespace Forecast

def win (x y a b : Bool) : Rat := if (a != b) == (x && y) then 1 else 0

def miss (a b : Bool) : Rat := if a == b then 0 else 1

theorem comparePlay (x y a b i j : Bool) :
    win x y a b ≤ win x y i j + miss a i + miss b j := by
  cases x <;> cases y <;> cases a <;> cases b <;> cases i <;> cases j <;> simp [win, miss] <;> grind

theorem four (i j k l : Bool) :
    win false false i k + win false true i l + win true false j k +
      win true true j l ≤ 3 := by
  cases i <;> cases j <;> cases k <;> cases l <;> simp [win] <;> grind

structure Play where
  a : Bool
  b : Bool
  wt : Rat
  hw : 0 ≤ wt

def add {α : Type} (f : α → Rat) : List α → Rat
 | [] => 0
 | p :: l => f p + add f l

def achieved (x y : Bool) (l : List Play) :=
  add (fun p => p.wt * win x y p.a p.b) l
def errors (i j : Bool) (l : List Play) :=
  add (fun p => p.wt * (miss p.a i + miss p.b j)) l

theorem compareCell (x y i j : Bool) (l : List Play) :
    achieved x y l ≤ add Play.wt l * win x y i j + errors i j l := by
  induction l with
  | nil => simp [achieved, add, errors] <;> grind
  | cons p l ih =>
    have h := Rat.mul_le_mul_of_nonneg_left (comparePlay x y p.a p.b i j) p.hw
    have h1 : p.wt * (win x y i j + miss p.a i + miss p.b j) =
        p.wt * win x y i j + p.wt * (miss p.a i + miss p.b j) := by grind
    have h2 : (p.wt + add Play.wt l) * win x y i j =
        p.wt * win x y i j + add Play.wt l * win x y i j := by grind
    simp only [achieved, add, errors] at *
    grind only

def over (w r : Rat) := if w ≤ r then 0 else w-r

theorem excess (x y i j : Bool) (r w : Rat) :
    w * win x y i j ≤ r * win x y i j + over w r := by
  unfold win over
  split <;> split <;> grind

structure Group where
  i : Bool -- left prediction for x=0
  j : Bool -- left prediction for x=1
  k : Bool -- right prediction for y=0
  l : Bool -- right prediction for y=1
  a : List Play
  b : List Play
  c : List Play
  d : List Play

def count (g : Group) :=
  add Play.wt g.a + add Play.wt g.b + add Play.wt g.c + add Play.wt g.d
def quarter (g : Group) := count g / 4
def defect (g : Group) :=
  over (add Play.wt g.a) (quarter g) + over (add Play.wt g.b) (quarter g) +
  over (add Play.wt g.c) (quarter g) + over (add Play.wt g.d) (quarter g)
def success (g : Group) :=
  achieved false false g.a + achieved false true g.b +
  achieved true false g.c + achieved true true g.d
def mistakes (g : Group) :=
  errors g.i g.k g.a + errors g.i g.l g.b + errors g.j g.k g.c + errors g.j g.l g.d

theorem nonneg (l : List Play) : 0 ≤ add Play.wt l := by
  induction l with
  | nil => simp [add]
  | cons p l ih => exact Rat.add_nonneg p.hw ih

theorem oneGroup (g : Group) :
    4 * success g ≤ 3 * count g + 4 * (mistakes g + defect g) := by
  have hg : 0 ≤ quarter g := by
    have a := nonneg g.a
    have b := nonneg g.b
    have c := nonneg g.c
    have d := nonneg g.d
    unfold quarter count
    grind
  have a := compareCell false false g.i g.k g.a
  have b := compareCell false true g.i g.l g.b
  have c := compareCell true false g.j g.k g.c
  have d := compareCell true true g.j g.l g.d
  have ea := excess false false g.i g.k (quarter g) (add Play.wt g.a)
  have eb := excess false true g.i g.l (quarter g) (add Play.wt g.b)
  have ec := excess true false g.j g.k (quarter g) (add Play.wt g.c)
  have ed := excess true true g.j g.l (quarter g) (add Play.wt g.d)
  have h := Rat.mul_le_mul_of_nonneg_left (four g.i g.j g.k g.l) hg
  have m (a b c d : Rat) : quarter g * (a + b + c + d) =
      quarter g * a + quarter g * b + quarter g * c + quarter g * d := by grind
  rw [m] at h
  have he : 4 * quarter g = count g := by unfold quarter; grind
  unfold success mistakes defect
  grind only

/-- The sum is over all groups at all dates. Total positive excess
    over uniform cell mass is precisely the joint TV defect. -/
theorem repeatedPlay (l : List Group) :
    4 * add success l ≤ 3 * add count l + 4 * (add mistakes l + add defect l) := by
  induction l with
  | nil => simp [add] <;> grind
  | cons g l ih =>
    have h := oneGroup g
    simp only [add]
    grind only

#print axioms comparePlay
#print axioms four
#print axioms compareCell
#print axioms excess
#print axioms nonneg
#print axioms oneGroup
#print axioms repeatedPlay
end Forecast
