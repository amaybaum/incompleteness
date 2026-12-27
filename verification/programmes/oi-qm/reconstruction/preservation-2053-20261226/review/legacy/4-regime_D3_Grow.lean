-- D3 part 2. Inversion-symmetric one-cell table, q = 3: P at 0; a, b, c, d one point of each antipodal class
-- (a: x-axis, b: y-axis, c: diagonal (1,1), d: diagonal (1,2)). e1 = a+b+c+d, P + 2 e1 = 1.
-- Triple joining (keep a1+a2+a3 = 0, b1+b2+b3 = 0): unnormalised new values
-- P' = P^3 + 2(a^3+b^3+c^3+d^3), a' = 3(P a^2 + 2 b c d), and cyclically.
theorem triple_factor (P a b c d : Int) :
    (P^3 + 2*(a^3+b^3+c^3+d^3)) - (3*(P*a^2+2*b*c*d) + 3*(P*b^2+2*a*c*d) + 3*(P*c^2+2*a*b*d) + 3*(P*d^2+2*a*b*c))
    = (P-(a+b+c+d)) * ((P-(a+b+c+d))*(P+2*(a+b+c+d)) + 6*(a*b+a*c+a*d+b*c+b*d+c*d)) := by grind
-- x-agree (keep x2-x1 = 0, kept cell (x1, y1+y2)): P' = P^2+2b^2, b' = 2Pb+b^2, a' = a^2+2cd, c' = 2ac+d^2, d' = 2ad+c^2.
theorem xagree_factor (P a b c d : Int) :
    (P^2+2*b^2) - ((2*P*b+b^2) + (a^2+2*c*d) + (2*a*c+d^2) + (2*a*d+c^2))
    = (P-(a+b+c+d)) * (P - b + a + c + d) := by grind
-- example meeting the hypotheses: integer weights P=5, a=b=c=d=1 (total 13, P > e1): both factors positive
example : (5-(1+1+1+1)) * ((5-(1+1+1+1))*(5+2*(1+1+1+1)) + 6*6) > (0:Int) := by decide
example : (5-(1+1+1+1)) * (5 - 1 + 1 + 1 + 1) > (0:Int) := by decide
#print axioms triple_factor
#print axioms xagree_factor
