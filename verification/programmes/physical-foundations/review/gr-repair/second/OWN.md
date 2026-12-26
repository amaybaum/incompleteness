# Own derivation (written before opening the first review)

Units: l = de Sitter horizon radius, m = GM/c^2, x = m/l, E = Mc^2, E_u = c^4 l/G.

1. Horizon: 1 - 2m/r - r^2/l^2 = 0. Put r = l(1+d): -2x - 2d - 3d^2 - d^3 = 0, so d = -x - (3/2)x^2 + O(x^3).
   A = 4 pi l^2 (1 - 2x - 2x^2 + O(x^3)).
2. With S = k A c^3/(4 G hbar), S0 = pi k c^3 l^2/(G hbar), and beta = 2 pi l/(hbar c) (= 1/(k T_dS)):
   S/k = S0/k - beta (E + E^2/E_u + ...); S0/k = beta E_u/2; dS/dE = -beta; S''/k = -2 beta/E_u.
   Reservoir sign: entropy falls as the interior mass rises; Boltzmann weight exp(-beta E) at first order.
3. Any exchanged energy e with m(e) = e + b e^2 (units l=1): A/4pi = 1 - 2e - 2(1+b)e^2; slope unchanged,
   curvature -2(1+b) beta/E_u. b = 0: -2 beta/E_u. b = -3/2 would give +beta/E_u. b = -1 gives zero.
   So first-order matching fixes beta only; the sign of the curvature depends on the second-order identification.
4. Exact: r_c = (2/sqrt3) l cos(arccos(-3 sqrt3 x)/3), x from 0 to 1/(3 sqrt3); d(r^2)/dm = 4r/(1-3r^2) -> -2 at r=1,
   infinite at the Nariai end (3r^2=1), so the exact curve exists only up to there.
5. What is needed: (i) hbar and 1/4: first order only (derivative at zero exchange), plus T_cl from the classical ratio
   and Clausius with the area count, and H-count for the count. (ii) correction: identification to second order
   (error o(e^2)) and the vacuum solution to second order. (iii) whole curve: the exact identification.
