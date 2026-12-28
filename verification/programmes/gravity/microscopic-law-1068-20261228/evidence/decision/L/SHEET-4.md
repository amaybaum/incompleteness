Question: does Lean accept Theorem A of S1 (support of every non-zero finite orbit tends to infinity along all times, d >= 2, every q)?
Method: a new elementary proof, no function fields. (1) Mod p the rule obeys x_{t+p}(n)+x_{t-p}(n) = sum_i x_t(n ± p e_i), so
w_s(t,n) = v(pt+r, pn+s) is again an orbit, and the support of v at pt+r is the disjoint union over residues s of those of w_s at t.
(2) Orbits with start in a box of radius C >= 3 (two axes) stay in this class. (3) By fronts, for d >= 2 the largest first coordinate is
t + A for late t and |t| + B for early t; k(v) = B - A is bounded on the class. If all non-zero children have the same k, k(v) = p k + 2r.
(4) Double induction on K and L: there is T0 for the class with: at most K cells at tick T >= T0 implies 2T = k(v) mod p^L.
Two non-zero children: each has fewer cells, so their k agree mod a high power, hence are equal. One child: use L - 1.
(5) Both slices T and T-1 with at most K cells gives p^2 | 2. Contradiction.
Prediction: accepted after repair of details. Success: no error, no sorry, axioms only propext, Classical.choice, Quot.sound.
Stop: a statement turns out false, or 150 further seconds used, or 35 minutes.
