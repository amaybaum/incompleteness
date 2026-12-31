import Std

/- Probe the hidden kick on each bit parity. A list is an exact finite
   distribution, one entry per incoming assignment, including repeats. -/
namespace Parity
structure Cube (X : Type) where
  zero : X
  plus : X → X → X
  dot : X → X → Bool
  row : ∀ u x y, dot u (plus x y) = (dot u x ^^ dot u y)
  column : ∀ u v x, dot (plus u v) x = (dot u x ^^ dot v x)
  z : ∀ x, dot zero x = false

variable {X : Type} (s : Cube X)
def sign (i : Bool) : Int := if i then -1 else 1
def coef (d : X) (l : List X) : Int :=
  (l.map (fun e => sign (s.dot d e))).sum
def cut (k : X) (b : Bool) (l : List X) := l.filter fun x => s.dot k x == b

theorem shifted (d w : X) (l : List X) :
    coef s d (l.map (fun e => s.plus e w)) =
      if s.dot d w then -coef s d l else coef s d l := by
  induction l with
  | nil => simp [coef]
  | cons x l ih =>
    simp only [coef,List.map_cons,List.sum_cons] at *
    rw [ih, s.row]
    cases s.dot d x <;> cases s.dot d w <;> simp [sign] <;> omega

theorem split (d k : X) (b : Bool) (l : List X) :
    2 * coef s d (cut s k b l) =
      coef s d l + (if b then -coef s (s.plus d k) l else coef s (s.plus d k) l) := by
  induction l with
  | nil => simp [coef,cut]
  | cons x l ih =>
    simp only [coef,cut,List.map_cons,List.sum_cons,List.filter_cons] at *
    rw [s.column]
    cases b <;> cases ex : s.dot d x <;> cases s.dot k x <;>
      simp [sign,ex] at * <;> omega

def select (test : List (X × Bool)) (xs : List X) :=
  test.foldl (fun ys r => cut s r.1 r.2 ys) xs

theorem total (l : List X) : coef s s.zero l = (l.length : Int) := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    simp [coef, s.z, sign] at *
    omega

theorem equalCells (test : List (X × Bool)) (l r : List X)
    (h : ∀ d, coef s d l = coef s d r) :
    (select s test l).length = (select s test r).length := by
  induction test generalizing l r with
  | nil =>
    have := h s.zero
    rw [total,total] at this
    change l.length = r.length
    omega
  | cons t ts ih =>
    apply ih
    intro d
    have hl := split s d t.1 t.2 l
    have hr := split s d t.1 t.2 r
    rw [h d,h (s.plus d t.1)] at hl
    change coef s d (cut s t.1 t.2 l) = coef s d (cut s t.1 t.2 r)
    omega

-- K consists of the displacements that preserve the reported fibre.
def period (F : X → Bool) (d : X) := ∀ x, F (s.plus x d) = F x

theorem invariant (l : List X) (F : X → Bool)
    (kill : ∀ d, ¬period s F d → coef s d l = 0)
    (w : X) (ann : ∀ d, period s F d → s.dot d w = false)
    (tests : List (X × Bool)) :
    (select s tests (l.map (fun x => s.plus x w))).length =
    (select s tests l).length := by
  apply equalCells
  intro d
  rw [shifted]
  by_cases h : period s F d
  · rw [ann d h]; rfl
  · simp [kill d h]

theorem sumPerm {l r : List Int} (h : List.Perm l r) : l.sum = r.sum := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y l => simp [Int.add_left_comm]
  | trans h1 h2 ih jh => exact ih.trans jh

theorem necessity (l : List X) (d w : X) (dw : s.dot d w = true)
    (invar : List.Perm (l.map (fun x => s.plus x w)) l) :
    coef s d l = 0 := by
  have a : coef s d (l.map (fun x => s.plus x w)) = coef s d l :=
    sumPerm (invar.map (fun x => sign (s.dot d x)))
  rw [shifted,dw] at a
  simp only [↓reduceIte] at a
  omega

#print axioms equalCells
#print axioms invariant
#print axioms necessity
end Parity
