import BinaryRows

/- Correspondence to actual conditional distributions, including the
   coincidence event and the unconditional double-error probability. -/
namespace JointLaw
open Lean.Grind BinaryRows

variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R]
  [Std.IsLinearOrder R] [OrderedRing R]

theorem mean_nonneg (p : Law R) (f : Bool → Bool → R) (h : ∀ x y, 0 ≤ f x y) :
    0 ≤ p.mean f := by
  have h₁ := OrderedRing.mul_nonneg p.nonneg.1 (h true true)
  have h₂ := OrderedRing.mul_nonneg p.nonneg.2.1 (h true false)
  have h₃ := OrderedRing.mul_nonneg p.nonneg.2.2.1 (h false true)
  have h₄ := OrderedRing.mul_nonneg p.nonneg.2.2.2 (h false false)
  unfold Law.mean
  grind

def compose (p k : Bool → Bool → Law R) (s t : Bool) : Law R where
  pp := (p s t).mean (fun x y => (k x y).pp)
  pn := (p s t).mean (fun x y => (k x y).pn)
  np := (p s t).mean (fun x y => (k x y).np)
  nn := (p s t).mean (fun x y => (k x y).nn)
  nonneg :=
    ⟨mean_nonneg _ _ (fun x y => (k x y).nonneg.1),
     mean_nonneg _ _ (fun x y => (k x y).nonneg.2.1),
     mean_nonneg _ _ (fun x y => (k x y).nonneg.2.2.1),
     mean_nonneg _ _ (fun x y => (k x y).nonneg.2.2.2)⟩
  total := by
    have h₁ := (k true true).total
    have h₂ := (k true false).total
    have h₃ := (k false true).total
    have h₄ := (k false false).total
    have hp := (p s t).total
    unfold Law.mean
    grind

omit [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R] in
theorem eq_of_eval (q : R) (hq : 4*q = 1) (p k : Table R)
    (h : ∀ s t, p.eval s t = k.eval s t) : p = k := by
  have he (x y : Column R) (e : ∀ s t, x.eval s t = y.eval s t) : x = y := by
    rw [← eval_transform q hq x, ← eval_transform q hq y, funext (fun s => funext (e s))]
  have a := he p.A k.A (fun s t => congrArg Row.fst (h s t))
  have b := he p.B k.B (fun s t => congrArg Row.snd (h s t))
  have c := he p.C k.C (fun s t => congrArg Row.pair (h s t))
  cases p
  cases k
  grind

theorem actual_composition (q : R) (hq : 4*q = 1) (p k : Bool → Bool → Law R) :
    through (table q p) (table q k) = table q (compose p k) := by
  apply eq_of_eval q hq
  intro s t
  rw [through_laws q hq, table_eval q hq]
  simp only [compose, Law.moments, Law.mean, Row.mk.injEq]
  grind

/-- Equal conditional rates on U=++/-- and V=+-/-+. -/
def SameRate (f : Bool → Bool → R) : Prop :=
  f true true + f false false = f true false + f false true

def Matched (k : Bool → Bool → Law R) : Prop :=
  SameRate (fun x y => (k x y).pp + (k x y).pn) ∧
  SameRate (fun x y => (k x y).pp + (k x y).np)

omit [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R] in
theorem matched_iff (q : R) (hq : 4*q = 1) (k : Bool → Bool → Law R) :
    (table q k).Match ↔ Matched k := by
  have h₁ := (k true true).total
  have h₂ := (k true false).total
  have h₃ := (k false true).total
  have h₄ := (k false false).total
  simp only [table, Table.Match, transform, Law.moments, Matched, SameRate]
  grind

def ObservedHidden (k : Bool → Bool → Law R) : Prop :=
  SameRate (fun x y => (k x y).pp + (k x y).pn) ∧
  SameRate (fun x y => (k x y).pp + (k x y).np) ∧
  SameRate (fun x y => (k x y).pp)

omit [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R] in
theorem hidden_iff (q : R) (hq : 4*q = 1) (k : Bool → Bool → Law R) :
    (table q k).Hidden ↔ ObservedHidden k := by
  have h₁ := (k true true).total
  have h₂ := (k true false).total
  have h₃ := (k false true).total
  have h₄ := (k false false).total
  simp only [table, Table.Hidden, transform, Law.moments, ObservedHidden, SameRate]
  grind

def doubleError (q : R) (k : Bool → Bool → Law R) : R :=
  q*((k true true).nn + (k true false).np + (k false true).pn + (k false false).pp)

theorem error_nonneg (q : R) (hq : 4*q = 1) (k : Bool → Bool → Law R) :
    0 ≤ doubleError q k := by
  have h₁ := (k true true).nonneg
  have h₂ := (k true false).nonneg
  have h₃ := (k false true).nonneg
  have h₄ := (k false false).nonneg
  exact OrderedRing.mul_nonneg (by grind) (by grind)

omit [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R] in
theorem error_identity (q : R) (hq : 4*q = 1) (k : Bool → Bool → Law R) :
    (table q k).A.left + (table q k).B.right + 4 * doubleError q k =
      1 + (table q k).C.mixed := by
  have h₁ := (k true true).total
  have h₂ := (k true false).total
  have h₃ := (k false true).total
  have h₄ := (k false false).total
  simp only [table, transform, Law.moments, doubleError]
  grind

theorem calibrated (q : R) (hq : 4*q = 1) (k : Bool → Bool → Law R) {a b u v : R}
    (h : ObservedHidden k) (hx : (table q k).A.left = a*u) (hy : (table q k).B.right = b*v) :
    0 ≤ doubleError q k ∧ a*u + b*v + 4 * doubleError q k = 1 := by
  have ho := ((hidden_iff q hq k).mpr h).2.2
  have e := error_identity q hq k
  exact ⟨error_nonneg q hq k, by grind⟩

end JointLaw
