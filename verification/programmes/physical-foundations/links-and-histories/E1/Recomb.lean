/-! Nothing is lost when two ways are recombined ⇒ pairs, square, no third order.
Core Lean. Amounts: any commutative group G. Counts: any ordered commutative ring R (real numbers included). -/
set_option linter.unusedSectionVars false
namespace E1
open Lean.Grind
variable {G : Type _} [IntModule G]
variable {R : Type _} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]

/-- A balanced recombiner sends (x, y) to exits with half the count of x+y and half that of x-y.
No run is lost, whatever x and y are, results of earlier recombinations included. -/
def NoLoss (w : G → R) : Prop := ∀ x y, w (x+y) + w (x-y) = 2 * w x + 2 * w y

/-- Three ways, counts only. `f s t`: way 1 open, way 2 and 3 open with relative signs s, t (true = plus).
Four recombination experiments, each of which loses nothing, fix the count with all three ways open. -/
theorem three_ways (f : Bool → Bool → R) (w1 w2 w3 w12 w13 w13m w23 : R)
    (g12_3 : f true true + f true false = 2*w12 + 2*w3)
    (g13m_2 : f true false + f false false = 2*w13m + 2*w2)
    (g1_23 : f true true + f false false = 2*w1 + 2*w23)
    (g1_3 : w13 + w13m = 2*w1 + 2*w3) :
    f true true = w12 + w13 + w23 - w1 - w2 - w3 := by grind

theorem zero {w : G → R} (h : NoLoss w) : w 0 = 0 := by
  have := h 0 0
  rw [show (0:G)+0 = 0 by grind, show (0:G)-0 = 0 by grind] at this; grind

/-- No third order, for any three amounts. -/
theorem third {w : G → R} (h : NoLoss w) (x y z : G) :
    w (x+y+z) = w (x+y) + w (x+z) + w (y+z) - w x - w y - w z := by
  have a := h (x+y) z
  have b := h (x-z) y
  have c := h x (y+z)
  have d := h x z
  rw [show x-z+y = x+y-z by grind] at b
  rw [show x+(y+z) = x+y+z by grind, show x-(y+z) = x-z-y by grind] at c
  grind

/-- Twice the joint functional, read off counts. -/
def D2 (w : G → R) (x y : G) : R := w (x+y) - w x - w y

theorem D2_symm (w : G → R) (x y : G) : D2 w x y = D2 w y x := by
  unfold D2; rw [show x+y = y+x by grind]; grind
theorem D2_add {w : G → R} (h : NoLoss w) (x x' y : G) : D2 w (x+x') y = D2 w x y + D2 w x' y := by
  have := third h x x' y; unfold D2; grind
/-- The weight is the diagonal: the square. -/
theorem D2_self {w : G → R} (h : NoLoss w) (x : G) : D2 w x x = 2 * w x := by
  have a := h x x
  rw [show x-x = 0 by grind, zero h] at a; unfold D2; grind
theorem D2_neg {w : G → R} (h : NoLoss w) (x y : G) : D2 w (-x) y = - D2 w x y := by
  have a := D2_add h x (-x) y
  rw [show x + -x = 0 by grind] at a
  have b : D2 w 0 y = 0 := by unfold D2; rw [show (0:G)+y = y by grind, zero h]; grind
  grind

def total : List G → G | [] => 0 | x :: l => x + total l
def row (w : G → R) (x : G) : List G → R | [] => 0 | y :: l => D2 w x y + row w x l
/-- sum of D2 over all ordered pairs taken from two lists -/
def sq (w : G → R) : List G → List G → R | [], _ => 0 | x :: l, m => row w x m + sq w l m

theorem row_total {w : G → R} (h : NoLoss w) (x : G) (l : List G) : row w x l = D2 w x (total l) := by
  induction l with
  | nil => simp only [row, total]; unfold D2; rw [show x+0 = x by grind, zero h]; grind
  | cons y l ih =>
    simp only [row, total, ih]
    have := D2_add h y (total l) x
    rw [D2_symm w x y, D2_symm w x (total l), D2_symm w x (y + total l)]; grind
theorem sq_total {w : G → R} (h : NoLoss w) (l m : List G) : sq w l m = D2 w (total l) (total m) := by
  induction l with
  | nil => simp only [sq, total]; unfold D2; rw [show (0:G)+total m = total m by grind, zero h]; grind
  | cons x l ih => simp only [sq, total, ih, row_total h, D2_add h]

/-- Strong positivity: for every finite list of amounts, repetitions and reversed signs allowed
(hence every whole-number combination), the double sum is twice a count, so not negative. -/
theorem strong {w : G → R} (h : NoLoss w) (pos : ∀ x, 0 ≤ w x) (l : List G) : 0 ≤ sq w l l := by
  rw [sq_total h, D2_self h]; have := pos (total l); grind

/-- Converse: the diagonal of any symmetric additive D loses nothing. -/
theorem converse (D : G → G → R) (sym : ∀ x y, D x y = D y x)
    (add : ∀ x x' y, D (x+x') y = D x y + D x' y) : NoLoss (fun x => D x x) := by
  have z : ∀ y, D 0 y = 0 := by
    intro y; have := add 0 0 y; rw [show (0:G)+0 = 0 by grind] at this; grind
  have n : ∀ x y, D (-x) y = - D x y := by
    intro x y; have := add x (-x) y; rw [show x + -x = 0 by grind, z] at this; grind
  intro x y
  show D (x+y) (x+y) + D (x-y) (x-y) = _
  rw [show x-y = x + -y by grind, add, add, sym x (x+y), sym y (x+y), add, add,
    sym x (x + -y), sym (-y) (x + -y), add, add, n, n, sym y x, sym x (-y), sym y (-y), n, n, sym y x]
  grind

/-- Two descriptions of the same ways that give the same counts for every recombination (equivalently the same
D2) differ only by a map that is additive up to a part no count shows. With G' = G: an act that keeps all
comparisons acts on amounts as on sums; nobody has to assume that it is linear. -/
theorem same_counts {G' : Type _} [IntModule G'] {w : G → R} {w' : G' → R} (h : NoLoss w) (h' : NoLoss w')
    (T : G → G') (keep : ∀ x y, D2 w' (T x) (T y) = D2 w x y) (x y : G) :
    w' (T (x+y) + (-T x + -T y)) = 0 := by
  have e := D2_self h' (T (x+y) + (-T x + -T y))
  have f : ∀ u, D2 w' (T (x+y) + (-T x + -T y)) (T u) = 0 := by
    intro u; rw [D2_add h', D2_add h', D2_neg h', D2_neg h', keep, keep, keep, D2_add h]; grind
  have g : D2 w' (T (x+y) + (-T x + -T y)) (T (x+y) + (-T x + -T y)) = 0 := by
    have s := D2_symm w'
    rw [D2_add h' (T (x+y)), D2_add h' (-T x), D2_neg h', D2_neg h', s (T (x+y)), s (T x), s (T y), f, f, f]; grind
  grind

/-- Signed tokens that are neither made nor lost (N in, net numbers p and q at the exits):
if also nothing is lost in the squares, then there is no split at all. -/
theorem tokens (N p q p' p'' q' q'' : Int) (_ : 0 ≤ p') (_ : 0 ≤ p'') (_ : 0 ≤ q') (_ : 0 ≤ q'')
    (hp : p = p' - p'') (hq : q = q' - q'') (kept : p' + p'' + q' + q'' = N)
    (square : p*p + q*q = N*N) : p = 0 ∨ q = 0 := by
  have sq_le : ∀ a b : Int, 0 ≤ a → 0 ≤ b → (a-b)*(a-b) ≤ (a+b)*(a+b) := by
    intro a b ha hb
    have := Int.mul_nonneg ha hb
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.add_mul, Int.mul_add, Int.mul_add, Int.mul_comm b a]; omega
  have a := sq_le p' p'' (by assumption) (by assumption)
  have b := sq_le q' q'' (by assumption) (by assumption)
  rw [← hp] at a; rw [← hq] at b
  have e : N*N = (p'+p'')*(p'+p'') + (q'+q'')*(q'+q'') + 2*((p'+p'')*(q'+q'')) := by rw [← kept]; grind
  have n := Int.mul_nonneg (show 0 ≤ p'+p'' by omega) (show 0 ≤ q'+q'' by omega)
  have d : (p'+p'') = 0 ∨ (q'+q'') = 0 := Int.mul_eq_zero.mp (by omega)
  omega

/-- Two balls, masses m and n, velocities before u, v and after u', v'. Momentum and energy are kept
and something happens. Then the relative velocity turns round: the new velocities are sums of the old. -/
theorem collision (m n u v u' v' : Int) (hm : 0 < m) (_ : 0 < n) (hit : u' ≠ u)
    (momentum : m*u' + n*v' = m*u + n*v) (energy : m*(u'*u') + n*(v'*v') = m*(u*u) + n*(v*v)) :
    (m+n)*u' = (m-n)*u + 2*n*v ∧ (m+n)*v' = 2*m*u + (n-m)*v := by
  have k : m*(u'-u)*((u'+u) - (v'+v)) = 0 := by grind
  have r : (u'+u) - (v'+v) = 0 := by
    rcases Int.mul_eq_zero.mp k with h | h
    · rcases Int.mul_eq_zero.mp h with h | h <;> omega
    · exact h
  constructor <;> grind

/-- Weak is not strong: this count function obeys NoLoss, is never negative with each of two ways
shut, open or reversed, and is negative when a result (y-x) is recombined once more with x. -/
def bad (a b : Int) : Int := b*b + a*b
theorem bad_weak : (∀ a b c d : Int, bad (a+c) (b+d) + bad (a-c) (b-d) = 2 * bad a b + 2 * bad c d) ∧
    (∀ s ∈ [(-1:Int),0,1], ∀ t ∈ [(-1:Int),0,1], 0 ≤ bad s t) ∧
    bad (0-1) (1-0) = 0 ∧ bad (-1-1) (1-0) = -1 := by
  refine ⟨?_, by decide, by decide, by decide⟩
  intro a b c d; simp only [bad]; grind
end E1
#print axioms E1.three_ways
#print axioms E1.strong
#print axioms E1.converse
#print axioms E1.same_counts
#print axioms E1.tokens
#print axioms E1.collision
#print axioms E1.bad_weak
