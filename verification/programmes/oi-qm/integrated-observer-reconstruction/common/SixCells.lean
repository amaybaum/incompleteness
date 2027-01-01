import PortBudget
namespace Junction
open Integrated.Replacement

/-- The transformed remote answer at each context is carried by remote.
Each term is the count in one actually accessible cell. -/
def cell (ts : List Triple) (p : Triple → Bool) :=
  (ts.map fun t => (p t).toNat).sum

def uz (t : Triple) : Bool := (!t.first) && t.remote
def vz (t : Triple) : Bool := t.second && (!t.remote)
def ux (t : Triple) : Bool := (!t.first) && (!t.remote)
def vx (t : Triple) : Bool := (!t.second) && (!t.remote)

theorem includeCells (t : Triple) :
    flag t ≤ (uz t).toNat + (vz t).toNat ∧
    (ux t).toNat ≤ flag t + (vx t).toNat := by
  rw [flag_bit]
  unfold uz vz ux vx
  cases t.first <;> cases t.second <;> cases t.remote <;> decide

theorem unionBounds (ts : List Triple) :
    flags ts ≤ cell ts uz + cell ts vz ∧
    cell ts ux ≤ flags ts + cell ts vx := by
  induction ts with
  | nil => simp [cell,flags]
  | cons t ts ih =>
    have ht := includeCells t
    simp only [cell,flags,List.map_cons,List.sum_cons] at *
    omega

/-- Six observable cells, without equal marginals or any matching of
the two setting-conditioned hidden distributions. -/
theorem six_cells (z x : List Triple) :
    cell x ux + flags z ≤ cell x vx + cell z uz + cell z vz + flags x := by
  have hx := unionBounds x
  have hz := unionBounds z
  omega

theorem robust_cells (z x : List Triple) (e d : Nat)
    (size : z.length = x.length)
    (a : 50*x.length ≤ 100*(cell x ux + e))
    (b : 100*cell x vx ≤ 32*x.length + 100*e)
    (c : 100*cell z uz ≤ z.length + 100*e)
    (f : 100*cell z vz ≤ 9*z.length + 100*e)
    (leak : flags x ≤ flags z + d) :
    8*z.length ≤ 400*e + 100*d := by
  have h := six_cells z x
  omega
#print axioms robust_cells
#print axioms six_cells
end Junction
