import RegimeGeometry
import Parity

namespace Integrated.Replacement
open RegimeGeometry RegimeGeometry.Station

/-- The remote sign is encoded after any prescribed analytical relabelling. -/
def event (L : Int) (single : Bool) (t : Triple) :=
  if fourth (prior L) (tritAsk L single (Station.load L t.first t.second)) 0 0 0 = 4
  then 1 else 0

def count (L : Int) (single : Bool) (ts : List Triple) :=
  (ts.map (event L single)).sum

theorem complement (L : Int) (h : L=4 ∨ L=12) (single : Bool) (ts : List Triple) :
    agreements ts + count L single ts = ts.length := by
  induction ts with
  | nil => simp [agreements,count]
  | cons t ts ih =>
    have part : same t + event L single t = 1 := by
      unfold same event
      simp only [trit_parity t.first t.second single h]
      cases t.first <;> cases t.second <;> decide
    simp only [count,agreements,List.map_cons,List.sum_cons,List.length_cons] at *
    omega

/-- Unlike the first polarity witness this requires no constraint
on ordinary local marginals. Target raw win sum = 79/25. -/
theorem serial_trit (L : Int) (h : L=4 ∨ L=12) (single : Bool)
    (z x : List Triple) (e d : Nat)
    (size : z.length = x.length)
    (shift : count L single x ≤ count L single z + d)
    (fit : 79*z.length ≤ 25*(wins false z + wins true x + 4*e)) :
    4*z.length ≤ 100*e + 25*d := by
  have a := complement L h single z
  have b := complement L h single x
  have p := parity_price z x (wins false z + wins true x) 0 d size (by omega) (by omega)
  omega

#print axioms complement
#print axioms serial_trit
end Integrated.Replacement
