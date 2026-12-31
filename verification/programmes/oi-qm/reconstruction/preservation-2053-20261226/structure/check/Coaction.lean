import Std
/- Total executions, including failures with a predeclared binary fallback.
   Scores and contrasts use integer numerators on one list. No coupling of
   two different experiments is assumed or created. -/
namespace Coaction

structure Trial where
  u : Bool
  v : Bool
  x : Bool
  y : Bool

def s (p : Bool) : Int := if p then 1 else -1
def w (t : Trial) := s (t.u == t.v)
def a (t : Trial) := s (t.u == t.x)
def b (t : Trial) := s (t.v == t.y)
def left (t : Trial) := if t.x then w t else 0
def right (t : Trial) := if t.y then w t else 0
def both (t : Trial) := if t.x && t.y then w t else 0
def total (xs : List Trial) (f : Trial → Int) := (xs.map f).sum

theorem local_bound (t : Trial) :
    a t + b t + 2*left t + 2*right t ≤ 1+w t+4*both t := by
  rcases t with ⟨u,v,x,y⟩
  cases u <;> cases v <;> cases x <;> cases y <;> decide

theorem universal (xs : List Trial) :
    total xs a + total xs b + 2*total xs left + 2*total xs right ≤
      xs.length + total xs w + 4*total xs both := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
    have h := local_bound x
    simp only [total,List.map_cons,List.sum_cons,List.length_cons,Int.natCast_add,Int.natCast_one] at *
    omega

/-- With balanced parity, twice the both-yes rate difference bounds
the sum of simultaneous biases minus one if single rates are matched. -/
theorem simultaneous (xs : List Trial) (parity : total xs w=0)
    (x : total xs left=0) (y : total xs right=0) :
    total xs a + total xs b - xs.length ≤ 4*total xs both := by
  have z := universal xs
  omega

/-- Baseline total bias numerators A and B. Loss allowances count on the
same scale. The statement does not assume availability of the joint run. -/
theorem cost (xs : List Trial) (A B da db : Int) (parity : total xs w=0)
    (x : total xs left=0) (y : total xs right=0) (hidden : total xs both=0)
    (ha : A ≤ total xs a + da) (hb : B ≤ total xs b + db) :
    A+B-xs.length ≤ da+db := by
  have z := simultaneous xs parity x y
  omega

def sharp : List Trial :=
  [⟨false,false,false,false⟩,⟨false,true,false,true⟩,
   ⟨true,false,true,false⟩,⟨true,true,true,true⟩]

theorem exposed : total sharp w=0 ∧ total sharp left=0 ∧ total sharp right=0 ∧
    total sharp both=1 ∧ total sharp a=4 ∧ total sharp b=4 := by decide

def inactive : List Trial :=
  [⟨false,false,false,false⟩,⟨false,true,false,false⟩,
   ⟨true,false,true,false⟩,⟨true,true,true,false⟩]

theorem boundary : total inactive w=0 ∧ total inactive left=0 ∧ total inactive right=0 ∧
    total inactive both=0 ∧ total inactive a=4 ∧ total inactive b=0 := by decide
end Coaction

namespace Coaction

def miss (t : Trial) : Int := if t.u != t.x && t.v != t.y then 1 else 0

theorem accounting (t : Trial) :
    a t + b t + 2*left t + 2*right t + 4*miss t = 1+w t+4*both t := by
  rcases t with ⟨u,v,x,y⟩
  cases u <;> cases v <;> cases x <;> cases y <;> decide

theorem exact_cost (xs : List Trial) (parity : total xs w=0)
    (x : total xs left=0) (y : total xs right=0) :
    total xs a + total xs b - xs.length + 4*total xs miss = 4*total xs both := by
  have h : ∀ zs : List Trial, total zs a + total zs b + 2*total zs left +
        2*total zs right + 4*total zs miss = zs.length + total zs w + 4*total zs both := by
    intro zs
    induction zs with
    | nil => simp [total]
    | cons t ts ih =>
      have e := accounting t
      simp only [total,List.map_cons,List.sum_cons,List.length_cons,Int.natCast_add,Int.natCast_one] at *
      omega
  have k := h xs
  omega

end Coaction
