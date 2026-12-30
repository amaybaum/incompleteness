import Std

/- A rational, unnormalised flow argument. Each edge lists the four masses
   in the order ++,+-,-+,--. A history label is available at both wings.
   Thus it is meaningful to impose the no-signalling equations on the
   subdistributions at each label, including labels of weight zero. -/
namespace ContactHistory

structure Cell where
  pp : Rat
  pn : Rat
  np : Rat
  nn : Rat
  hpp : 0 ≤ pp
  hpn : 0 ≤ pn
  hnp : 0 ≤ np
  hnn : 0 ≤ nn

namespace Cell
def left (e : Cell) := e.pp + e.pn
def right (e : Cell) := e.pp + e.np
def loss (e : Cell) := e.pn + e.np
def eqCost (e : Cell) := e.pp + e.nn
def rev (e : Cell) : Cell :=
  ⟨e.pp, e.np, e.pn, e.nn, e.hpp, e.hnp, e.hpn, e.hnn⟩
def flipR (e : Cell) : Cell :=
  ⟨e.pn, e.pp, e.nn, e.np, e.hpn, e.hpp, e.hnn, e.hnp⟩
def negRev (e : Cell) : Cell :=
  ⟨e.nn, e.pn, e.np, e.pp, e.hnn, e.hpn, e.hnp, e.hpp⟩
end Cell

/-- Consecutive signed marginals agree at intermediate settings.
    Signs have been chosen so that each oriented edge wants agreement. -/
inductive Path : Rat → Rat → Rat → Prop where
  | stop (p : Rat) : Path p p 0
  | step (e : Cell) {z c : Rat} (tail : Path e.right z c) :
      Path e.left z (e.loss + c)

theorem pathBound {p q c : Rat} (h : Path p q c) :
    p - q ≤ c ∧ q - p ≤ c := by
  induction h with
  | stop p => grind
  | step e tail ih =>
    have := e.hpn
    have h' := e.hnp
    simp only [Cell.left, Cell.right, Cell.loss] at *
    grind only

structure Four where
  a : Cell  -- 00
  b : Cell  -- 10
  c : Cell  -- 11
  d : Cell  -- 01
  bZero : a.right = b.right
  aOne : b.left = c.left
  bOneNeg : c.pn + c.nn = d.pn + d.nn
  aZeroNeg : d.np + d.nn = a.np + a.nn

def Four.cost (x : Four) := x.a.loss + x.b.loss + x.c.eqCost + x.d.loss

/-- The four correlations need only the indicated four marginal equations.
    The single reversed edge tests 11 for disagreement. -/
theorem fourPath (x : Four) :
    Path x.a.left (x.a.np+x.a.nn) x.cost := by
  have t : Path x.d.negRev.left (x.a.np+x.a.nn) (x.d.negRev.loss + 0) := by
    apply Path.step
    have eq : x.d.negRev.right = x.a.np+x.a.nn := by
      have := x.aZeroNeg
      simp only [Cell.right, Cell.negRev]
      grind only
    rw [eq]
    exact Path.stop _
  have j : x.d.negRev.left = x.c.flipR.right := by
    have := x.bOneNeg
    simp only [Cell.negRev, Cell.flipR, Cell.left, Cell.right]
    grind only
  rw [j] at t
  have u := Path.step x.c.flipR t
  have k : x.c.flipR.left = x.b.rev.right := by
    have := x.aOne
    simp only [Cell.left, Cell.right, Cell.flipR, Cell.rev] at *
    grind only
  rw [k] at u
  have v := Path.step x.b.rev u
  have l : x.b.rev.left = x.a.right := x.bZero.symm
  rw [l] at v
  have w := Path.step x.a v
  have e : x.a.loss + (x.b.rev.loss + (x.c.flipR.loss +
      (x.d.negRev.loss + 0))) = x.cost := by
    simp only [Four.cost, Cell.loss, Cell.eqCost, Cell.rev, Cell.negRev, Cell.flipR]
    grind only
  rw [e] at w
  exact w

/-- Any common label with a signed path from output + to output -.
    Its weight is pos + neg, and its Bayes error mass is min pos neg. -/
structure Slice where
  pos : Rat
  neg : Rat
  cost : Rat
  cert : Path pos neg cost

def ofFour (x : Four) : Slice :=
  ⟨x.a.left, x.a.np+x.a.nn, x.cost, fourPath x⟩

def mass (h : Slice) := h.pos + h.neg
def risk (h : Slice) := if h.pos ≤ h.neg then h.pos else h.neg

theorem commonRecord (h : Slice) : mass h ≤ 2*risk h + h.cost := by
  obtain ⟨hp,hq⟩ := pathBound h.cert
  unfold mass risk
  split <;> grind only

def sum {α : Type} (f : α → Rat) : List α → Rat
  | [] => 0
  | a :: l => f a + sum f l

theorem atLevel (l : List Slice) :
    sum mass l ≤ 2 * sum risk l + sum Slice.cost l := by
  induction l with
  | nil => simp only [sum] <;> grind
  | cons a l ih =>
    have := commonRecord a
    simp only [sum]
    grind only

theorem repeated (levels : List (List Slice)) :
    sum (sum mass) levels ≤ 2 * sum (sum risk) levels +
      sum (sum Slice.cost) levels := by
  induction levels with
  | nil => simp only [sum] <;> grind
  | cons l ls ih =>
    have := atLevel l
    simp only [sum]
    grind only

/-- For total trial mass n and four edge loss totals at most 15n/16,
    any predictor from the shared prefix errs at least n/32 in expectation.
    Levels need not be statistically independent. -/
theorem onePartner (levels : List (List Four)) (n : Rat)
    (hm : sum (sum mass) (levels.map (List.map ofFour)) = n)
    (hc : 16 * sum (sum Slice.cost) (levels.map (List.map ofFour)) ≤ 15 * n) :
    n ≤ 32 * sum (sum risk) (levels.map (List.map ofFour)) := by
  have := repeated (levels.map (List.map ofFour))
  grind only

#print axioms pathBound
#print axioms fourPath
#print axioms commonRecord
#print axioms atLevel
#print axioms repeated
#print axioms onePartner
end ContactHistory
