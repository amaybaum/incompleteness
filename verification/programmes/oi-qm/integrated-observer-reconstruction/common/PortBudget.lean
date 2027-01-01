import Junction
import Parity

namespace Junction
open Integrated.Replacement

/-- Trigger level 4 at the very same port, for a reversed local polarity. -/
def flag (t : Triple) : Nat :=
  (installed t.first t.second false true == 4).toNat

def positives (ts : List Triple) (f : Triple → Bool) :=
  (ts.map fun u => (f u).toNat).sum

def flags (ts : List Triple) := (ts.map flag).sum

theorem flag_bit (t : Triple) :
    flag t = ((!t.first) && t.second).toNat := by
  unfold flag
  rw [(complete_cone t.first t.second).2.2]
  cases t.first <;> cases t.second <;> decide

theorem ledger (ts : List Triple) :
    agreements ts + 2*flags ts + positives ts Triple.first =
    ts.length + positives ts Triple.second := by
  induction ts with
  | nil => simp [agreements,flags,positives]
  | cons t ts ih =>
    have h : same t + 2*flag t + t.first.toNat = 1 + t.second.toNat := by
      rw [flag_bit]
      unfold same
      cases t.first <;> cases t.second <;> decide
    simp only [agreements,flags,positives,List.length_cons,List.map_cons,List.sum_cons] at *
    omega

/-- Neither an independent joint launch across the two remote settings
nor equality of ordinary marginals is imposed. u and v charge leakage in
the two ordinary response rates, d charges the new one. -/
theorem port_budget (z x : List Triple) (w e u v d : Nat)
    (size : z.length = x.length)
    (first : positives x Triple.first ≤ positives z Triple.first + u)
    (second : positives z Triple.second ≤ positives x Triple.second + v)
    (extra : flags x ≤ flags z + d)
    (score : w ≤ wins false z + wins true x + e) :
    w ≤ 3*z.length + 2*d + u + v + e := by
  have a := ledger z
  have b := ledger x
  have p : agreements z ≤ agreements x + (2*d+u+v) := by omega
  have := parity_price z x w e _ size p score
  omega

/-- Target sum of four win probabilities = 79/25.
If the marginal errors vanish, the normalized statement is
4/25 ≤ 4 ε + 2 δ. -/
theorem serial_witness (z x : List Triple) (e d : Nat)
    (size : z.length = x.length)
    (first : positives x Triple.first = positives z Triple.first)
    (second : positives x Triple.second = positives z Triple.second)
    (extra : flags x ≤ flags z + d)
    (matchScore : 79*z.length ≤ 25*(wins false z + wins true x + 4*e)) :
    4*z.length ≤ 100*e + 50*d := by
  have h := port_budget z x (wins false z + wins true x) 0 0 0 d
    size (by omega) (by omega) extra (by omega)
  omega

#print axioms flag_bit
#print axioms port_budget
#print axioms serial_witness
end Junction
