/- F, 25 Dec 2026. Last step of "second branch at q = 3 is quantum": x,y,z = eigenvalues (times a common factor).
   trace > 0, second symmetric function >= 0 (two copies), product >= 0 (three copies) -> none is negative. -/
theorem neg_case (x y z : Int) (t : 0 < x + y + z) (e2 : 0 ≤ x*y + y*z + z*x) (e3 : 0 ≤ x*y*z) : 0 ≤ x := by
  rcases Int.lt_or_le x 0 with h | h
  · exfalso
    have a : y*z ≤ 0 := by
      rcases Int.lt_or_le 0 (y*z) with p | p
      · have := Int.mul_neg_of_neg_of_pos h p; rw [Int.mul_assoc] at e3; omega
      · exact p
    have b : x*(y+z) < 0 := Int.mul_neg_of_neg_of_pos h (by omega)
    rw [Int.mul_add] at b; rw [Int.mul_comm z x] at e2; omega
  · exact h
theorem all_nonneg (x y z : Int) (t : 0 < x + y + z) (e2 : 0 ≤ x*y + y*z + z*x) (e3 : 0 ≤ x*y*z) :
    0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z :=
  ⟨neg_case x y z t e2 e3,
   neg_case y z x (by omega) (by omega) (by rw [Int.mul_comm, ← Int.mul_assoc]; exact e3),
   neg_case z x y (by omega) (by omega) (by rw [Int.mul_assoc, Int.mul_comm]; exact e3)⟩
example : (0:Int) < 2+1+0 ∧ (0:Int) ≤ 2*1+1*0+0*2 ∧ (0:Int) ≤ 2*1*0 := by decide
/- without the three-copy condition it fails -/
example : (0:Int) < 5+5+(-1) ∧ (0:Int) ≤ 5*5+5*(-1)+(-1)*5 ∧ ¬ (0:Int) ≤ 5*5*(-1) := by decide
#print axioms all_nonneg
