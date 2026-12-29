# SHEET 2 (is wave momentum conserved? program res.py)
Paper result to test: in V1 the cubic force lets four waves (q_i,w_i), sum q = 0, sum w = 0 mod 2pi, exchange amounts d|A_i|^2 ~ V_i/sin w_i, V_4 = C4 - C1 C23 - C2 C13 - C3 C12 + 2 C1 C2 C3.
A kept quantity with quadratic part sum c(q)|A_q|^2 needs sum_i c_i V_i/sin w_i = 0 for all resonant quartets.
Predictions: (1) c = sin^2 w (energy): 0 to rounding. (2) c = sin(q_j) sin w (wave momentum = total energy current): not 0; relative size does NOT go to 0 for long waves (paper: sum M_ab Q_ab/Omega_ab, = (0,2) in the rational example).
(3) No odd c = S(q) sin w, S = sin(a.q), |a_i| <= 2, d = 2 and |a_i|<=1, d = 3: null space 0. (4) Even c of the same range: null space 1 (energy).
Controls: energy must pass (else V is wrong); a wrong V (drop the 2C1C2C3 term) must break energy.
Method: random quartets, bisection for the resonance; singular values. Null = singular value/largest < 1e-9; if there is a gap less than 100, NOT DECIDED. Stop: one run, max 10 s.
