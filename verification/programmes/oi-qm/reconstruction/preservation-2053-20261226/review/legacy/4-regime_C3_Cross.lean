/-- cross table (P,(1-P)/4 on the axes): numerator of P'-P after one native triple step (scaled) -/
theorem cross_id (P : Int) : 27*P^3 - 9*P^2 - 3*P + 1 = (3*P-1)^2*(3*P+1) := by grind
/-- homogeneous form P=p/d -/
theorem cross_grow (p d : Int) (h : d < 3*p) (hd : 0 < d) :
    0 < 27*p^3 - 9*p^2*d - 3*p*d^2 + d^3 := by
  have e : 27*p^3 - 9*p^2*d - 3*p*d^2 + d^3 = (3*p-d)*(3*p-d)*(3*p+d) := by grind
  rw [e]; exact Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega)
example : (3:Int) < 3*2 ∧ (0:Int) < 3 := by decide
#print axioms cross_grow
