import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/-!
Composition of positive mean actions at a common nonnegative correction.
In the integer progression, index n denotes the (n+1)st harmonic.
-/
namespace ActionSum

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def combine (a x y : R) := (x*y+a)/(x+y)

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem symmetric (a x y : R) : combine a x y = combine a y x := by
  rw [combine, combine, show x*y=y*x by grobner, show x+y=y+x by grobner]

theorem cleared (a x y : R) (hx : 0 < x) (hy : 0 < y) :
    (x+y)*combine a x y = x*y+a := by
  have nz : x+y ≠ 0 := by grind
  have inv := Field.mul_inv_cancel nz
  rw [combine, Field.div_eq_mul_inv]
  grobner

theorem closed (a x y : R) (ha : 0 ≤ a) (hx : 0 < x) (hy : 0 < y) :
    0 < combine a x y := by
  have p : 0 < x+y := by grind
  apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_left p).mp
  rw [Semiring.mul_zero, cleared a x y hx hy]
  have := mul_pos hx hy
  grind

/-- The denominator is shared by every ordering of three positive inputs. -/
theorem three (a x y z : R) (ha : 0 ≤ a) (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) :
    (x*y + y*z + z*x + a) * combine a (combine a x y) z =
      x*y*z + a*(x+y+z) := by
  have s := cleared a x y hx hy
  have t := cleared a _ z (closed a x y ha hx hy) hz
  grobner

theorem associative (a x y z : R) (ha : 0 ≤ a) (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) :
    combine a (combine a x y) z = combine a x (combine a y z) := by
  have u := mul_pos hx hy
  have v := mul_pos hy hz
  have w := mul_pos hz hx
  have p : x*y + y*z + z*x + a ≠ 0 := by grind
  have s := three a x y z ha hx hy hz
  have t := three a y z x ha hy hz hx
  rw [symmetric a x (combine a y z)]
  have e : (x*y + y*z + z*x + a) *
      (combine a (combine a x y) z - combine a (combine a y z) x) = 0 := by grobner
  have := (Field.of_mul_eq_zero e).resolve_left p
  grind

theorem absorbing (b x : R) (hb : 0 < b) (hx : 0 < x) : combine (b^2) x b = b := by
  have h := cleared (b^2) x b hx hb
  have nz : x+b ≠ 0 := by grind
  have e : (x+b) * (combine (b^2) x b - b) = 0 := by grobner
  have := (Field.of_mul_eq_zero e).resolve_left nz
  grind

/-- Exact sensitivity to one daughter width, including the absorbing case. -/
theorem sensitivity (a x y z : R) (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) :
    (x+z)*(y+z)*(combine a x z - combine a y z) = (z^2-a)*(x-y) := by
  have s := cleared a x z hx hz
  have t := cleared a y z hy hz
  grobner

def coeff (a x : R) : Nat → R × R
  | 0 => (x,1)
  | n+1 =>
    let pq := coeff a x n
    (x*pq.1 + a*pq.2, pq.1 + x*pq.2)

theorem positive (a x : R) (ha : 0 ≤ a) (hx : 0 < x) (n : Nat) :
    0 < (coeff a x n).1 ∧ 0 < (coeff a x n).2 := by
  induction n with
  | zero => simp only [coeff]; exact ⟨hx, zero_lt_one⟩
  | succ n ih =>
    have u := mul_pos hx ih.1
    have v := mul_nonneg ha (Std.le_of_lt ih.2)
    have w := mul_pos hx ih.2
    have p := ih.1
    simp only [coeff]
    grind

def Progression (a x : R) (A : Nat → R) : Prop :=
  A 0 = x ∧ ∀ n, (x+A n)*A (n+1) = x*A n+a

/-- The cleared recurrences alone force the predicted widths. -/
theorem integerLaw (a x : R) (A : Nat → R) (ha : 0 ≤ a) (hx : 0 < x)
    (h : Progression a x A) (n : Nat) :
    (coeff a x n).2*A n = (coeff a x n).1 ∧ 0 < A n := by
  induction n with
  | zero =>
    simp only [coeff, h.1, Semiring.one_mul]
    exact ⟨trivial, hx⟩
  | succ n ih =>
    have s := h.2 n
    have t := ih.1
    have e : (coeff a x (n+1)).2*A (n+1) = (coeff a x (n+1)).1 := by
      simp only [coeff]
      grobner
    refine ⟨e, ?_⟩
    have pos := positive a x ha hx (n+1)
    apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_left pos.2).mp
    rw [Semiring.mul_zero, e]
    exact pos.1

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem diagonal (b x : R) (n : Nat) :
    (coeff (b^2) x n).1 + b*(coeff (b^2) x n).2 = (x+b)^(n+1) ∧
    (coeff (b^2) x n).1 - b*(coeff (b^2) x n).2 = (x-b)^(n+1) := by
  induction n with
  | zero =>
    simp only [coeff]
    constructor <;> grobner
  | succ n ih =>
    simp only [coeff, Semiring.pow_succ _ (n+1), ← ih.1, ← ih.2]
    constructor <;> grobner

theorem positiveRoot (b x : R) (A : Nat → R) (hb : 0 < b) (hx : 0 < x)
    (h : Progression (b^2) x A) (n : Nat) :
    0 < (x+b)^(n+1) - (x-b)^(n+1) ∧
    ((x+b)^(n+1) - (x-b)^(n+1))*A n = b*((x+b)^(n+1) + (x-b)^(n+1)) := by
  have nonneg : 0 ≤ b^2 := sq_nonneg
  have w := (integerLaw _ _ _ nonneg hx h n).1
  have pos := mul_pos hb (positive (b^2) x nonneg hx n).2
  obtain ⟨u,v⟩ := diagonal b x n
  rw [← u, ← v]
  exact ⟨by grind, by grobner⟩

attribute [local instance] Semiring.natCast

theorem zeroRoot (x : R) (A : Nat → R) (hx : 0 < x) (h : Progression 0 x A) (n : Nat) :
    ((n:R)+1)*A n = x := by
  have aux : ∀ k : Nat, (coeff 0 x k).1 = x^(k+1) ∧
      (coeff 0 x k).2 = ((k:R)+1)*x^k ∧ 0 < x^k := by
    intro k
    induction k with
    | zero =>
      simp only [coeff, Semiring.pow_zero, Semiring.natCast_zero]
      exact ⟨by grobner, by grobner, zero_lt_one⟩
    | succ k ih =>
      simp only [coeff, ih.1, ih.2, Semiring.natCast_succ, Semiring.pow_succ]
      exact ⟨by grobner, by grobner, mul_pos ih.2.2 hx⟩
  have w := (integerLaw 0 x A (Std.le_refl _) hx h n).1
  obtain ⟨p,q,r⟩ := aux n
  rw [p,q,Semiring.pow_succ] at w
  have e : x^n*(((n:R)+1)*A n - x) = 0 := by grobner
  have := (Field.of_mul_eq_zero e).resolve_left (Std.ne_of_lt r).symm
  grind

#check combine
#print axioms combine
#check symmetric
#print axioms symmetric
#check cleared
#print axioms cleared
#check closed
#print axioms closed
#check three
#print axioms three
#check associative
#print axioms associative
#check absorbing
#print axioms absorbing
#check sensitivity
#print axioms sensitivity
#check coeff
#print axioms coeff
#check positive
#print axioms positive
#check Progression
#print axioms Progression
#check integerLaw
#print axioms integerLaw
#check diagonal
#print axioms diagonal
#check positiveRoot
#print axioms positiveRoot
#check zeroRoot
#print axioms zeroRoot

end ActionSum
