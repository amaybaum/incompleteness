import Junction
import RegimeBound

/- A common numerical interface connecting the raw port and arbitrary
two-by-two positive trace models. No data-dependent receiver reference. -/
namespace Junction
open Lean Grind Std RegimeBound
inductive Query where | first | second | equal

def output (q : Query) (u v : Bool) :=
  match q with
  | .first => installed u v false false
  | .second => installed u v true false
  | .equal => installed u v false true

def ideal (q : Query) (u v : Bool) :=
  match q with
  | .first => u
  | .second => v
  | .equal => u == v

def delivered (q : Query) (u v : Bool) :=
  match q with
  | .first => u
  | .second => v
  | .equal => u || !v

theorem read (q : Query) (u v : Bool) :
    output q u v = 4-(delivered q u v).toNat := by
  have h := complete_cone u v
  cases q
  · exact h.1
  · exact h.2.1
  · exact h.2.2

def correct (q : Query) (g h i j : Bool) : Nat :=
  (output q (i ^^ g) (j ^^ h) == 4-(ideal q i j).toNat).toNat

def four (q : Query) (g h : Bool) :=
  correct q g h false false + correct q g h false true +
  correct q g h true false + correct q g h true true

def table (q : Query) (g h : Bool) :=
  match q with
  | .first => if g then 0 else 4
  | .second => if h then 0 else 4
  | .equal => if g == h then 3 else 1

theorem tally4 (q : Query) (g h : Bool) : four q g h = table q g h := by
  simp only [four,correct,read]
  cases q <;> cases g <;> cases h <;> decide

variable {R : Type} [CommRing R]

def liftN : Nat → R
  | 0 => 0
  | n+1 => liftN n + 1

/-- Scale by 80. w = 20 times the chance of a double flip. -/
def weighted (q : Query) (w : R) : R :=
  (14+w)*(liftN (four q false false) : R) + (3-w)*(liftN (four q false true) : R)
  + (3-w)*(liftN (four q true false) : R) + w*(liftN (four q true true) : R)

theorem calibration (w : R) :
    weighted .first w = 68 ∧ weighted .second w = 68 ∧ weighted .equal w = 48+4*w := by
  simp only [weighted,tally4,table]
  simp [liftN]
  grind

variable [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

/-- f and g are the effects for digit 4, h for digit 3. The three
scores may each have fallen by 1/320 from the calibrated value. -/
theorem no_common_qubit {a b c d f g h : H2 R} {p q r w : R}
    (ha : State2 a) (hb : State2 b) (hc : State2 c) (hd : State2 d)
    (hf : Binary2 f) (hg : Binary2 g) (hh : Binary2 h)
    (ep : 4*p = hits f a b c d) (eq : 4*q = hits g a c b d) (er : 4*r = hits h a d b c)
    (hw : 0 ≤ w) (_hw' : w ≤ 3)
    (x : 4*weighted .first w ≤ 320*p+1)
    (y : 4*weighted .second w ≤ 320*q+1)
    (z : 4*weighted .equal w ≤ 320*r+1) : False := by
  have hq := matrix_possible ha hb hc hd hf hg hh ep eq er
  have hcal := calibration w
  exact one_contact (by grind) (by grind) (by grind) hq

#print axioms calibration
#print axioms no_common_qubit
end Junction
