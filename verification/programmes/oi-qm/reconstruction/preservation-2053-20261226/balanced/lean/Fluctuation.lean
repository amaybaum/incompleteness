import Five
import Averages
open Lean.Grind Std Lean.Grind.OrderedRing Forecast Five
namespace Batch
variable {R I J : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem column (q : Avg J R) (x : J → Ix → R) (u : J → R) (j : Ix)
    (u2 : q.E (fun t => u t*u t) ≤ 1) :
    10*q.E (fun t => W (x t) j * u t) ≤
    q.E (fun t => W (x t) j * W (x t) j) + 25 := by
  have h := q.mono (fun t => 10*(W (x t) j * u t))
      (fun t => W (x t) j*W (x t) j + 25*(u t*u t)) (by
        intro t
        have k := sq_nonneg (a:=W (x t) j -5*u t)
        grind)
  rw [q.mul,q.add,q.mul] at h
  grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem response (q : Avg J R) (x : J → Ix → R) (u : J → R) (j : Ix) :
    q.E (fun t => W (x t) j * u t) =
    W (fun i => q.E (fun t => x t i * u t)) j := by
  rw [show (fun t => W (x t) j * u t) =
       (fun t => W (fun i => x t i * u t) j) by funext; unfold W total; grind]
  unfold W total
  simp only [q.sub, q.mul, q.add]

theorem direction (a : Ix → R) (k : R) (j : Ix)
    (diag : a j ≤ -k) (off : ∀ i, i ≠ j → k ≤ a i) :
    11*k ≤ W a j := by
  have h0 := off 0
  have h1 := off 1
  have h2 := off 2
  have h3 := off 3
  have h4 := off 4
  have cases : ∀ i : Ix, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 := by decide
  have h := cases j
  unfold W total
  grind

-- Different tag experiments j. Only the observed second moments of the
-- corresponding five transformed scores must agree with the common blank law.
theorem obstruction (p : Avg I R) (q : Ix → Avg J R)
    (x : I → Ix → R) (y : Ix → J → Ix → R) (u : Ix → J → R)
    (t ε δ : R)
    (blank : ∀ i, p.E (fun r => x r i * x r i) ≤ 1+δ)
    (match2 : ∀ j, (q j).E (fun r => W (y j r) j * W (y j r) j) ≤
                  p.E (fun r => W (x r) j * W (x r) j))
    (tag : ∀ j, (q j).E (fun r => u j r * u j r) ≤ 1)
    (diag : ∀ j, (q j).E (fun r => y j r j * u j r) ≤ -(t-ε))
    (off : ∀ j i, i ≠ j → t-ε ≤ (q j).E (fun r => y j r i * u j r)) :
    22*t ≤ 10 + 5*δ + 22*ε := by
  have b (j : Ix) : 110*(t-ε) ≤ p.E (fun r => W (x r) j * W (x r) j) + 25 := by
    have h := column (q j) (y j) (u j) j (tag j)
    rw [response] at h
    have k := direction (fun i => (q j).E (fun r => y j r i*u j r)) (t-ε) j (diag j) (off j)
    have v := match2 j
    grind
  have a : p.E (fun r => norm (W (x r))) = 25 * p.E (fun r => norm (x r)) := by
    simp only [energy, p.mul]
  unfold norm total at a
  simp only [p.add] at a
  have b0 := b 0
  have b1 := b 1
  have b2 := b 2
  have b3 := b 3
  have b4 := b 4
  have d0 := blank 0
  have d1 := blank 1
  have d2 := blank 2
  have d3 := blank 3
  have d4 := blank 4
  grind

theorem half (t ε δ : R) (h : 22*t ≤ 10+5*δ+22*ε) (k : 2*t=1) :
    1 ≤ 5*δ+22*ε := by grind
end Batch
