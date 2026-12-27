import SignCut

/-!
Finite no-signalling records, with denominators cleared.
Each conditional branch has the same mass n in each of the 25 cells.
The proof uses no independence of the two outcomes. The fixed functions
x, y witness marginal consistency. The predictor sees only the branch
and the Alice setting, so one function g applies to every Bob setting.
-/

namespace Predict

open SignCut Label

structure Cell where
  pp : Nat
  pn : Nat
  np : Nat
  nn : Nat

def Cell.mass (z : Cell) : Nat := z.pp + z.pn + z.np + z.nn
def Cell.alice (z : Cell) : Int := (z.pp : Int) + z.pn - z.np - z.nn
def Cell.bob (z : Cell) : Int := (z.pp : Int) + z.np - z.pn - z.nn
def Cell.prod (z : Cell) : Int := (z.pp : Int) + z.nn - z.np - z.pn
def Cell.right (z : Cell) (g : Bool) : Int :=
  if g then (z.pp : Int) + z.pn else (z.np : Int) + z.nn

structure Branch where
  n : Nat
  cells : Five (Five Cell)
  x : Five Int
  y : Five Int
  g : Five Bool
  norm (i j : Label) : (cells i j).mass = n
  margA (i j : Label) : (cells i j).alice = x i
  margB (i j : Label) : (cells i j).bob = y j

namespace Branch

def mass (r : Branch) : Int := r.n

def corr (r : Branch) (i j : Label) := (r.cells i j).prod
def diag (r : Branch) := total (fun i => r.corr i i)
def off (r : Branch) := total (fun j => total (fun i => if i = j then 0 else r.corr i j))
def L (r : Branch) := 5*r.off - 8*r.diag
def S (r : Branch) := 2*r.off - 3*r.diag

/-- Count successes across the five Alice settings for any fixed Bob setting. -/
def hits (r : Branch) (j : Label) := total (fun i => (r.cells i j).right (r.g i))

/-- Mass of this branch contributing to the all-certain fraction. -/
def fixedMass (r : Branch) := if bias r.x = 5*r.mass then r.mass else 0

theorem boundA (r : Branch) (i : Label) : mag (r.x i) ≤ r.mass := by
  rw [← r.margA i a]
  have hn := r.norm i a
  have hm := mag_cases (r.cells i a).alice
  simp only [mass, Cell.mass, Cell.alice] at hn hm ⊢
  omega

theorem boundB (r : Branch) (j : Label) : mag (r.y j) ≤ r.mass := by
  rw [← r.margB a j]
  have hn := r.norm a j
  have hm := mag_cases (r.cells a j).bob
  simp only [mass, Cell.mass, Cell.bob] at hn hm ⊢
  omega

theorem all_fixed (r : Branch) :
    bias r.x = 5*r.mass ↔ ∀ i, r.x i = r.mass ∨ r.x i = -r.mass := by
  constructor
  · intro h i
    have ha := r.boundA a
    have hb := r.boundA b
    have hc := r.boundA c
    have hd := r.boundA d
    have he := r.boundA e
    simp only [bias, total] at h
    have hi : mag (r.x i) = r.mass := by cases i <;> omega
    have hm := mag_cases (r.x i)
    omega
  · intro h
    have hp : 0 ≤ r.mass := Int.natCast_nonneg _
    have ht (i : Label) : mag (r.x i) = r.mass := by
      have hm := mag_cases (r.x i)
      have hi := h i
      omega
    simp only [bias, ht, total_const]

theorem diag_lower (r : Branch) : -5 * r.mass ≤ r.diag := by
  have h (i : Label) : -r.mass ≤ r.corr i i := by
    have hn := r.norm i i
    simp only [mass, corr, Cell.mass, Cell.prod] at hn ⊢
    omega
  have ht := total_mono (f := fun _ => -r.mass) (g := fun i => r.corr i i) h
  rw [total_const] at ht
  unfold diag
  omega

theorem hit_formula (r : Branch) (i j : Label) :
    2 * (r.cells i j).right (r.g i) =
    r.mass + (if r.g i then r.x i else -r.x i) := by
  have hn := r.norm i j
  have ha := r.margA i j
  simp only [mass, Cell.right, Cell.mass, Cell.alice] at hn ha ⊢
  split <;> omega

theorem hits_independent (r : Branch) (j k : Label) : r.hits j = r.hits k := by
  have h (i : Label) : (r.cells i j).right (r.g i) = (r.cells i k).right (r.g i) := by
    have hj := r.hit_formula i j
    have hk := r.hit_formula i k
    omega
  exact congrArg total (funext h)

theorem hits_bound (r : Branch) (j : Label) : 2*r.hits j ≤ 5*r.mass + bias r.x := by
  have h (i : Label) : 2 * (r.cells i j).right (r.g i) ≤ r.mass + mag (r.x i) := by
    rw [r.hit_formula]
    have hm := mag_cases (r.x i)
    split <;> omega
  have ht := total_mono (f := fun i => 2 * (r.cells i j).right (r.g i))
    (g := fun i => r.mass + mag (r.x i)) h
  rw [total_mul, total_add, total_const] at ht
  exact ht

/-- The only comparison between an individual correlation and the means. -/
theorem cell_cost (r : Branch) (i j : Label) :
    entry i j (r.x i) (r.y j) ≤
      if i = j then 8 * r.mass + 8 * r.corr i j else 5 * r.mass - 5 * r.corr i j := by
  rw [← r.margA i j, ← r.margB i j]
  have hn := r.norm i j
  have hp := mag_cases ((r.cells i j).alice - (r.cells i j).bob)
  have hnz := mag_cases ((r.cells i j).alice - (-(r.cells i j).bob))
  simp only [mass, corr, entry, dist, Cell.mass, Cell.alice, Cell.bob, Cell.prod] at hn hp hnz ⊢
  split <;> omega

theorem col_cost (r : Branch) (j : Label) :
    total (fun i => entry i j (r.x i) (r.y j)) ≤
      28*r.mass - 5*total (fun i => if i = j then 0 else r.corr i j) + 8*r.corr j j := by
  have ht := total_mono (f := fun i => entry i j (r.x i) (r.y j))
    (g := fun i => if i = j then 8 * r.mass + 8 * r.corr i j
      else 5 * r.mass - 5 * r.corr i j) (fun i => r.cell_cost i j)
  rw [replace_one (fun i => 5*r.mass - 5*r.corr i j)
    (fun i => 8*r.mass + 8*r.corr i j) j,
    total_sub, total_const, total_mul] at ht
  rw [replace_one (fun i => r.corr i j) (fun _ => 0) j]
  omega

theorem score_bias (r : Branch) : r.L + 16*bias r.x ≤ 140*r.mass := by
  have ht := total_mono
    (f := fun j => total (fun i => entry i j (r.x i) (r.y j)))
    (g := fun j => 28*r.mass - 5*total (fun i => if i = j then 0 else r.corr i j)
      + 8*r.corr j j) r.col_cost
  rw [total_add, total_sub, total_const, total_mul, total_mul] at ht
  have hl := integer_bound r.x r.y r.n r.boundA r.boundB
  simp only [L, off, diag, cost, mass] at ht hl ⊢
  omega

theorem score_guess (r : Branch) (j : Label) :
    r.L + 32*r.hits j ≤ 220*r.mass := by
  have hb := r.score_bias
  have hg := r.hits_bound j
  omega

theorem score_fixed (r : Branch) : r.L + 80*r.fixedMass ≤ 140*r.mass := by
  have h := r.score_bias
  have hi (i : Label) : 0 ≤ mag (r.x i) := by
    have hm := mag_cases (r.x i)
    omega
  have ht := total_mono (f := fun _ => 0) (g := fun i => mag (r.x i)) hi
  rw [total_const] at ht
  change 5 * 0 ≤ bias r.x at ht
  unfold fixedMass
  split <;> omega

theorem local_bound (r : Branch) (hf : ∀ i, r.x i = r.mass ∨ r.x i = -r.mass) :
    5*r.off - 8*r.diag ≤ 60*r.mass := by
  have hb := r.score_bias
  rw [r.all_fixed.mpr hf] at hb
  exact show r.L ≤ 60*r.mass by omega

end Branch

#check Branch.all_fixed
#check Branch.score_guess
#check Branch.score_fixed
#check Branch.local_bound
#print axioms Branch.all_fixed
#print axioms Branch.hits_independent
#print axioms Branch.score_guess
#print axioms Branch.score_fixed
#print axioms Branch.local_bound
end Predict
