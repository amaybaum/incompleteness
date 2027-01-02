# SHEET-3 (I3) node rule ("integer transmission line"), chosen by criteria: integers, one step local, cubic symmetric, exactly
# reversible, exact positive energy, exact scalar and vector balance, contains the paper's normalised wave rule as its divisible part.
State: 2d integers a_c per cell, a_c travels in direction c. S=sum a_c. If d|S: a_c -> S/d - a_{-c}; else a_c unchanged. Then stream one cell.
R1 rho=sum a_c, j_x=a_x-a_-x, E=sum a_c^2 are conserved at every node; step backward recovers the start. Control: floor(S/d) instead of S/d breaks E.
   If d|S everywhere, V=S/d obeys the normalised wave rule.
R2 plaquette ring (four amplitudes +-m around one square, zero sums) has period 2 for ever, d=2,3, m=1,2,3,5.
R3 sound of rho in a warm background: speed 1/sqrt d within 2 %; amplitude damping (axis) k^2/8 (d=2), k^2/3 (d=3) within 25 %;
   along the body diagonal much smaller (<1/4 of the axis value at the same |k|).
R4 single probe b meets ring in vacuum, all lines, signs, two time parities: b not divisible by d and right parity -> ring gone for ever,
   probe goes on exactly as without ring (m not divisible by d). b divisible by d: ring unchanged. Wrong parity: ring unchanged. Control b=0.
R5 ring in gas of units with density n per port: loss rate 4n (d=2), 8n (d=3) per tick within 25 % for n=0.01.
R6 product law P(a)~exp(-beta a^2) is stationary; if all rings are removed at t=0 the ring count returns to the product value 2 p1^4 p0^k.
Decision: R1 failure voids all; ring claims need the exact periodicity check.
(after the runs, not sealed) R4 wrong for b divisible by d: after one scattering b=2 becomes units, the ring is hit all the same. R5 band missed
over the full run (5.5n, 13.3n): the first 8 ticks give 3.8n and 8.1n, later debris of neighbouring rings adds hits. R6 removal step had an index error
(integer used as mask): no rings were removed; the run only shows stationarity.
