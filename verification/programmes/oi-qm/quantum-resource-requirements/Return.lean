import Std

open Lean.Grind
namespace ReturnGap

variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R]
  [Std.IsLinearOrder R] [OrderedRing R]

theorem lift {a b : R} (h : a^2 ≤ b^2) (pos : 0 ≤ b) : a ≤ b := by
  by_cases e : a ≤ b
  · exact e
  · have n : b < a := by grind
    have p : 0 < a := by grind
    have t := OrderedRing.mul_lt_mul_of_pos_left n p
    have w := OrderedRing.mul_nonneg (show 0 ≤ a-b by grind) pos
    grind

theorem first {a q u : R} (pa : 0 ≤ a) (pq : 0 ≤ q) (h : u^2 ≤ a*q) :
    12*u ≤ 4*a + 9*q := by
  have := OrderedRing.sq_nonneg (a := 4*a - 9*q)
  apply lift <;> grind

theorem rest {a q u : R} (pa : 0 ≤ a) (pq : 0 ≤ q) (h : u^2 ≤ a*q) :
    90*u ≤ 81*a + 25*q := by
  have := OrderedRing.sq_nonneg (a := 81*a - 25*q)
  apply lift <;> grind

theorem separated {a s q b u v w : R}
    (al : 81 ≤ 100*a) (ah : a ≤ s) (sh : s ≤ 1)
    (ql : 0 ≤ q) (qh : 40000*q ≤ 15129) (qb : q ≤ b) (bh : b ≤ 1)
    (h1 : u^2 ≤ a*q) (h2 : v^2 ≤ (s-a)*(b-q))
    (h3 : w^2 ≤ (1-s)*(1-b)) : 10*(u+v+w) < 9 := by
  have j := first (by grind) ql h1
  have k := rest (by grind) (by grind) h2
  have l := rest (by grind) (by grind) h3
  grind

/-- Three squared terms arise from the observable term, Schwarz defect
    and the complement of X². The upper bound on q comes separately
    from real-plane compression and the skew commutator. -/
theorem error_floor {a s q b u v w ε i j y : R}
    (sqx : i^2 ≤ ε) (sqz : j^2 ≤ 2*ε)
    (py : 0 ≤ y) (size : 2*y ≤ 2*i+2*j+3*ε)
    (ae : (1-2*ε)^2 ≤ a) (ah : a ≤ s) (sh : s ≤ 1)
    (ql : 0 ≤ q) (qe : q ≤ y^2) (qb : q ≤ b) (bh : b ≤ 1)
    (h1 : u^2 ≤ a*q) (h2 : v^2 ≤ (s-a)*(b-q))
    (h3 : w^2 ≤ (1-s)*(1-b)) (big : 1-2*ε ≤ u+v+w) : 1 < 20*ε := by
  by_cases e : 1 < 20*ε
  · exact e
  · have f : 10000*i ≤ 2237 := by apply lift <;> grind
    have g : 10000*j ≤ 3163 := by apply lift <;> grind
    have gy : 200*y ≤ 123 := by grind
    have h := OrderedRing.mul_nonneg (show 0 ≤ 123-200*y by grind)
        (show 0 ≤ 123+200*y by grind)
    have qh : 40000*q ≤ 15129 := by grind
    have r := OrderedRing.sq_nonneg (a := 1-20*ε)
    have al : 81 ≤ 100*a := by grind
    have := separated al ah sh ql qh qb bh h1 h2 h3
    grind

#print axioms ReturnGap.lift
#print axioms ReturnGap.first
#print axioms ReturnGap.rest
#print axioms ReturnGap.separated
#print axioms ReturnGap.error_floor
end ReturnGap
