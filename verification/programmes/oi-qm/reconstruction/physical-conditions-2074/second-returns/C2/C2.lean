def par (n : Int) : Int := n % 2
/-- bound |f0+f1| <= 5/3 + z/3 for integer fields, times 3N -/
theorem ten_thirds_plus (a b : Int) :
  3*(2*(a*b) + par (a+b) + a*a - b*b) ≤ 5*(a*a+b*b) + (a*a-b*b) := by
  have h : par (a+b) ≤ (a-b)*(a-b) := by
    unfold par
    by_cases e : a = b
    · subst e; have : (a+a)%2 = 0 := by omega
      simp [this]
    · have h1 : 1 ≤ (a-b)*(a-b) := by
        rcases Int.lt_or_gt_of_ne e with h | h
        · have h2 := Int.mul_pos (a:=b-a) (b:=b-a) (by omega) (by omega)
          have h3 : (b-a)*(b-a) = (a-b)*(a-b) := by grind
          omega
        · have h2 := Int.mul_pos (a:=a-b) (b:=a-b) (by omega) (by omega)
          omega
      omega
  have hb : 0 ≤ b*b := by
    rcases Int.le_total 0 b with h | h
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos h h
  grind
theorem ten_thirds_minus (a b : Int) :
  -(3*(2*(a*b) + par (a+b) + a*a - b*b)) ≤ 5*(a*a+b*b) + (a*a-b*b) := by
  have h : 0 ≤ par (a+b) := by unfold par; omega
  have hs : 0 ≤ (3*a+b)*(3*a+b) := by
    rcases Int.le_total 0 (3*a+b) with h | h
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos h h
  grind
/-- two operator identities, any (noncommutative) ring -/
theorem parallelogram {R : Type} [Lean.Grind.Ring R] (A B : R) :
  (A+B)*(A+B) + (A-B)*(A-B) = 2*(A*A) + 2*(B*B) := by grind
theorem sequential {R : Type} [Lean.Grind.Ring R] (F G : R) :
  (1+F)*G*(1+F) - (1-F)*G*(1-F) = 2*(F*G+G*F) := by grind
#print axioms ten_thirds_plus
#print axioms ten_thirds_minus
#print axioms parallelogram
#print axioms sequential
