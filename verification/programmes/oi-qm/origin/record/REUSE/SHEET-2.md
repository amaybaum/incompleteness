# SHEET-2 (before both.py)
D1 all centre-free nearest-neighbour rules F(l,r) on a ring >=5, q=2 (16), q=3 (19683): those with mutual single-site changes (change of f_i when v_j steps = change of f_j when v_i steps) are exactly the q*q rules a(l+r)+b; no nonlinear one. Proof idea: S multilinear with monomials on cliques; ring and cube have no triangles.
D2 range two: S has x_{i-1}x_i x_{i+1}: f_i = v_{i-1}+v_{i+1} + v_{i-2}v_{i-1}+v_{i-1}v_{i+1}+v_{i+1}v_{i+2} mod 2: mutual, not linear, mirror symmetric. As a store: parity bias falling with N like OI's example (guess), linear control 1.
D3 limit with such a three-cell gate p_i += x_j x_k in KICK plans, everything kept: I am unsure; guess: it can break "one of two" (exact pairing only for affine). Control linear gates: never above 1/2.
D4 others feed unknown digits: linear attack right fraction falls to 1/3 (one per tick), stays 1 with none.
