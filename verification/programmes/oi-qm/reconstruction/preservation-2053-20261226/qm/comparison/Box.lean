import Wiring
import PairChecks
open Lean.Grind Std Lean.Grind.OrderedRing Forecast Wiring PairChecks
namespace Box
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

inductive Pair
  | pp | pm | mp | mm
open Pair

def legal (x y : R) := 0 ≤ 1+x+y ∧ 0 ≤ 1+x-y ∧ 0 ≤ 1-x+y ∧ 0 ≤ 1-x-y

def prob (h x y : R) : Pair → R
  | pp => h*(1+x+y)
  | pm => h*(1+x-y)
  | mp => h*(1-x+y)
  | mm => h*(1-x-y)

def val (h x y : R) (f : Pair → R) :=
   prob h x y pp*f pp + prob h x y pm*f pm + prob h x y mp*f mp + prob h x y mm*f mm

def avg {h : R} (H : 4*h=1) (x y : R) (k : legal x y) : FiniteAvg Pair R where
  E := val h x y
  atoms := [pp,pm,mp,mm]
  wt := prob h x y
  value f := by simp only [addUp,val]; grind
  cst a := by unfold val; simp only [prob]; grind
  add f g := by unfold val; grind
  mul d f := by unfold val; grind
  mono f g s := by
    have p : 0 ≤ h := by grind
    have i := mul_le_mul_of_nonneg_left (s pp) (mul_nonneg p k.1)
    have j := mul_le_mul_of_nonneg_left (s pm) (mul_nonneg p k.2.1)
    have l := mul_le_mul_of_nonneg_left (s mp) (mul_nonneg p k.2.2.1)
    have m := mul_le_mul_of_nonneg_left (s mm) (mul_nonneg p k.2.2.2)
    unfold val
    simp only [prob]
    grind

def flat {h : R} (H : 4*h=1) := avg H 0 0 (by unfold legal; grind)

def axis (a b : R) : Pair → R
  | pp => a+b
  | pm => a-b
  | mp => -a+b
  | mm => -a-b

def col (f : Pair → R) := f pp + f pm - f mp - f mm
def row (f : Pair → R) := f pp - f pm + f mp - f mm

theorem four {h : R} (H : 4*h=1) (f : Pair → R) :
    4 * (flat H).E f = f pp + f pm + f mp + f mm := by
  simp only [flat,avg,val,prob]
  grind

theorem spread_bound {h : R} (H : 4*h=1) (f : Pair → R) :
    col f * col f + row f * row f ≤ 16 * spread (flat H).toAvg f := by
  have h₁ := four H f
  have h₂ := four H (fun i => f i*f i)
  have e := sq_nonneg (a:=f pp - f pm - f mp + f mm)
  have k : col f * col f + row f * row f + (f pp - f pm - f mp + f mm)^2 = 16 * spread (flat H).toAvg f := by
    unfold spread col row
    grind
  rw [← k]
  grind

theorem conditional {h : R} (H : 4*h=1) (x y : R) (k : legal x y) (f : Pair → R) :
    4*((avg H x y k).E f - (flat H).E f) = x * col f + y * row f := by
  have a := four H f
  change 4*(val h x y f - (flat H).E f) = _
  unfold col row val
  simp only [prob]
  grind

theorem spread_axis {h : R} (H : 4*h=1) (f : Pair → R) (m x y : R)
    (p : ∀ i, 4*(f i-m)=axis x y i) :
    (flat H).E f = m ∧ 16*spread (flat H).toAvg f = x*x+y*y := by
  have q := four H f
  have a := p pp
  have b := p pm
  have c := p mp
  have d := p mm
  simp only [axis] at a b c d
  have z : (flat H).E f = m := by grind
  refine ⟨z,?_⟩
  have g := four H (fun i => f i*f i)
  unfold spread
  grind

theorem simple {h a b c d r : R} (H : 4*h=1)
    (L : ∀ j, legal (axis a b j) (axis c d j))
    (rate : a*a+b*b+c*c+d*d ≤ r) (hr : 0 ≤ r) :
    Single (flat H).toAvg r (flat H)
      (fun j => avg H (axis a b j) (axis c d j) (L j)) := by
  have facts (f : Pair → R) :=
    spread_axis H (fun j => (avg H (axis a b j) (axis c d j) (L j)).E f) ((flat H).E f)
      (a*col f+c*row f) (b*col f+d*row f) (by
        intro j
        rw [conditional]
        cases j <;> simp only [axis] <;> grind)
  constructor
  · intro f
    exact (facts f).1
  · intro f
    have st := (facts f).2
    have e := cs a c (col f) (row f)
    have k := cs b d (col f) (row f)
    have p := mul_le_mul_of_nonneg_left (spread_bound H f) hr
    have m := mul_le_mul_of_nonneg_right rate (show 0 ≤ col f * col f + row f * row f by
      have := PairChecks.square (col f)
      have := PairChecks.square (row f)
      grind)
    grind

end Box
