import Std

/- A source has inputs (S,T) and outputs (X,Y). A reader has inputs (X,Y)
   and outputs (A,B). Each table uses the same expansion on two signs.
   The four conditional laws have no source-dependent third argument. -/
namespace BinaryRows
open Lean.Grind

structure Row (R : Type) where
  fst : R
  snd : R
  pair : R

structure Column (R : Type) where
  base : R
  left : R
  right : R
  mixed : R

structure Table (R : Type) where
  A : Column R
  B : Column R
  C : Column R

variable {R : Type} [CommRing R]

def sign (b : Bool) : R := if b then 1 else -1

def Column.eval (f : Column R) (x y : Bool) : R :=
  f.base + f.left * sign x + f.right * sign y + f.mixed * (sign x * sign y)

def Table.eval (k : Table R) (x y : Bool) : Row R :=
  ⟨k.A.eval x y, k.B.eval x y, k.C.eval x y⟩

/-- Uniform-input Walsh coefficients. Supply a quarter q with 4*q = 1. -/
def transform (q : R) (f : Bool → Bool → R) : Column R :=
  ⟨q * (f true true + f true false + f false true + f false false),
   q * (f true true + f true false - f false true - f false false),
   q * (f true true - f true false + f false true - f false false),
   q * (f true true - f true false - f false true + f false false)⟩

theorem transform_eval (q : R) (hq : 4*q = 1) (f : Bool → Bool → R) (x y : Bool) :
    (transform q f).eval x y = f x y := by
  cases x <;> cases y <;> simp [transform, Column.eval, sign] <;> grind

theorem eval_transform (q : R) (hq : 4*q = 1) (c : Column R) :
    transform q c.eval = c := by
  rcases c with ⟨d,l,r,t⟩
  simp [transform, Column.eval, sign]
  grind

/-- Conditional expectation of a column given the intermediate pair. -/
def Column.after (f : Column R) (p : Table R) : Column R :=
  ⟨f.base + f.left*p.A.base + f.right*p.B.base + f.mixed*p.C.base,
   f.left*p.A.left + f.right*p.B.left + f.mixed*p.C.left,
   f.left*p.A.right + f.right*p.B.right + f.mixed*p.C.right,
   f.left*p.A.mixed + f.right*p.B.mixed + f.mixed*p.C.mixed⟩

def through (p k : Table R) : Table R :=
  ⟨k.A.after p, k.B.after p, k.C.after p⟩

theorem after_eval (f : Column R) (p : Table R) (s t : Bool) :
    (f.after p).eval s t = f.base + f.left*(p.eval s t).fst +
      f.right*(p.eval s t).snd + f.mixed*(p.eval s t).pair := by
  unfold Column.after Table.eval Column.eval
  grind

/-- In the balanced uniform source law these are exactly the three hidden
    mixed coefficients of the conditional output moments. -/
def Table.Hidden (p : Table R) : Prop :=
  p.A.mixed = 0 ∧ p.B.mixed = 0 ∧ p.C.mixed = 0

def Table.Match (p : Table R) : Prop := p.A.mixed = 0 ∧ p.B.mixed = 0

/-- Legality of the four joint outcome masses, scaled by four. -/
def Row.Valid [LE R] (r : Row R) : Prop :=
  0 ≤ 1 + r.fst + r.snd + r.pair ∧ 0 ≤ 1 + r.fst - r.snd - r.pair ∧
  0 ≤ 1 - r.fst + r.snd - r.pair ∧ 0 ≤ 1 - r.fst - r.snd + r.pair

def Table.Valid [LE R] (p : Table R) : Prop := ∀ s t, (p.eval s t).Valid

structure Law (R : Type) [CommRing R] [LE R] where
  pp : R
  pn : R
  np : R
  nn : R
  nonneg : 0 ≤ pp ∧ 0 ≤ pn ∧ 0 ≤ np ∧ 0 ≤ nn
  total : pp + pn + np + nn = 1

variable [LE R]

def Law.moments (p : Law R) : Row R :=
  ⟨p.pp+p.pn-p.np-p.nn, p.pp-p.pn+p.np-p.nn, p.pp-p.pn-p.np+p.nn⟩

def Law.mean (p : Law R) (f : Bool → Bool → R) : R :=
  p.pp*f true true + p.pn*f true false + p.np*f false true + p.nn*f false false

def table (q : R) (k : Bool → Bool → Law R) : Table R :=
  ⟨transform q (fun x y => (k x y).moments.fst),
   transform q (fun x y => (k x y).moments.snd),
   transform q (fun x y => (k x y).moments.pair)⟩

theorem table_eval (q : R) (hq : 4*q = 1) (k : Bool → Bool → Law R) (x y : Bool) :
    (table q k).eval x y = (k x y).moments := by
  simp only [table, Table.eval, transform_eval q hq]

theorem mean_eval (p : Law R) (f : Column R) :
    p.mean f.eval = f.base + f.left*p.moments.fst +
        f.right*p.moments.snd + f.mixed*p.moments.pair := by
  have h := p.total
  simp [Law.mean, Law.moments, Column.eval, sign]
  grind

/-- Actual conditional first moments and parity moment after running
    the same four-row reader on either source. -/
theorem through_laws (q : R) (hq : 4*q = 1) (p k : Bool → Bool → Law R) (s t : Bool) :
    (through (table q p) (table q k)).eval s t =
      ⟨(p s t).mean (fun x y => (k x y).moments.fst),
       (p s t).mean (fun x y => (k x y).moments.snd),
       (p s t).mean (fun x y => (k x y).moments.pair)⟩ := by
  have hm : ∀ f : Bool → Bool → R, (p s t).mean f =
      (transform q f).base + (transform q f).left*(p s t).moments.fst +
      (transform q f).right*(p s t).moments.snd +
      (transform q f).mixed*(p s t).moments.pair := by
    intro f
    have h := mean_eval (p s t) (transform q f)
    rw [show (transform q f).eval = f from funext fun x =>
      funext fun y => transform_eval q hq f x y] at h
    exact h
  unfold Table.eval
  simp only [through, after_eval, table_eval q hq, hm]
  rfl

theorem coincidence_mixed (q : R) (k : Bool → Bool → Law R) :
    4 * (transform q (fun s t => (k s t).pp)).mixed =
      (table q k).A.mixed + (table q k).B.mixed + (table q k).C.mixed := by
  have h₁ := (k true true).total
  have h₂ := (k true false).total
  have h₃ := (k false true).total
  have h₄ := (k false false).total
  simp only [table, transform, Law.moments]
  grind

variable [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]

theorem law_valid (p : Law R) : p.moments.Valid := by
  have h := p.nonneg
  have j := p.total
  simp only [Law.moments, Row.Valid]
  grind

theorem table_valid (q : R) (hq : 4*q = 1) (k : Bool → Bool → Law R) : (table q k).Valid := by
  intro x y
  rw [table_eval q hq]
  exact law_valid _

def lawOf (q : R) (hq : 4*q = 1) (r : Row R) (h : r.Valid) : Law R where
  pp := q*(1+r.fst+r.snd+r.pair)
  pn := q*(1+r.fst-r.snd-r.pair)
  np := q*(1-r.fst+r.snd-r.pair)
  nn := q*(1-r.fst-r.snd+r.pair)
  nonneg := by
    have p : 0 ≤ q := by grind
    exact ⟨OrderedRing.mul_nonneg p h.1, OrderedRing.mul_nonneg p h.2.1,
           OrderedRing.mul_nonneg p h.2.2.1, OrderedRing.mul_nonneg p h.2.2.2⟩
  total := by grind

theorem lawOf_correct (q : R) (hq : 4*q = 1) (r : Row R) (h : r.Valid) :
    (lawOf q hq r h).moments = r := by
  rcases r with ⟨a,b,c⟩
  simp only [lawOf, Law.moments, Row.mk.injEq]
  grind

theorem every_valid_table (q : R) (hq : 4*q = 1) (p : Table R) (h : p.Valid) :
    ∃ k : Bool → Bool → Law R, table q k = p := by
  refine ⟨fun x y => lawOf q hq (p.eval x y) (h x y), ?_⟩
  simp only [table, lawOf_correct]
  change Table.mk (transform q p.A.eval) (transform q p.B.eval) (transform q p.C.eval) = p
  rw [eval_transform q hq, eval_transform q hq, eval_transform q hq]

end BinaryRows
