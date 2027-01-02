# SHEET 1 (local balance; program bal.py)
Question: are these balances exact? State (x now, y before), n~m neighbours.
 e_n = sum_m [1-cos(x_n-y_m)], J(n->m) = cos(x_m-y_n)-cos(x_n-y_m); p_n = sum_m sin(x_n-y_m), K(n->m) = sin(x_n-y_m)-sin(x_m-y_n).
 Claim: e' - e + div J = 0 and p' - p + div K = 0 in every cell, V1, also where the neighbour sum is 0.
 V2 (rounded, q = 64): energy residue = |z|(cos(phi-y) - cos(x'-phi)), not 0. V3 (one register, integer table): e+D balances exactly in integers; charge does not.
 Total current G_i = sum_n J(n->n+i): one-tick change = 2 sum_n cos(y-phi)[cos(x_{n-i}-phi)-cos(x_{n+i}-phi)], not 0 (V1); 0 for the wave rule.
 Long wave, amplitude 1e-3: e = 2d T00, J = 2d T0i with T00 = (v^2+c^2 grad^2)/2, T0i = -c^2 v d_i phi, c^2 = 1/d, at centres (n,t-1), (link,t-1/2); relative error ~ k^2.
Prediction: V1 residues < 1e-13; controls fail by > 1e-2.
Controls that must fail: (a) J with reversed sign, (b) current from present values only: sin(x_n-y_n) sin(x_n-x_m)*2 (right long-wave limit, not exact), (c) 5 % other rule: linear sum rounding (V2) breaks energy.
Method: d = 3, L = 4 (hot, random) and a state with z = 0 exactly; 1 run each. Stop: one run, max 8 s.
