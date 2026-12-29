# SHEET-2 (I3) the nonlinear integer rules, d=3, integers without wrap (=mod q with background q/2 while no wrap occurs)
Rules: SITE x+=floor((S+1)/3)-x- ; BOND x+=2x-x-+sum_bonds rnd(z/K), z=neighbour minus self, rnd nearest and odd, K=3 or 4;
REFL x+=S/3-x- if 3|S else x+=x- ; LIN floating normalised rule (control).
Q0 (algebra) harmonic energy e=u^2+v^2-u.(S(v)/3) changes per tick by sum r(x+ - x-), r=rounding error. Check exactly in units of 1/3.
Q1 heating from a random background: SITE 2/27=0.074 per cell per tick, BOND(3) 12/27=0.444, within 15 %. REFL exactly 0. LIN 0.
Q2 long wave amplitude 50, L=24, in warm background (+-3 random): fitted speed 1/sqrt3=0.577 (exact lattice value arccos) within 1 % along
   (100),(110),(111) for SITE and BOND(3); 1/2 for BOND(4). REFL: wave gone (<half) within one period.
Q3 BOND conserves sum(x+ - x) exactly; SITE does not.
Q4 growth of the k-mode error (difference from LIN with same start): SITE variance slope (2/27N)/(2 sin^2 w) per tick within a factor 2 (8 seeds).
Q5 vacuum: single cell (0,1) and (1,1) are exact period-4 objects for SITE (|S|<=1 rounds to 0). A pulse (a,a) from one cell: I guess it freezes
   completely (all cells |S|<=1 for 4 ticks, then exactly periodic for ever) for a<=10; unsure above.
Q6 the 3x3x3 window at distance 6 from the pulse keeps for ever a pattern that depends on a; for a=0 stays empty (control).
Decision: Q2 failure in LIN control voids Q2. Q5 "frozen" only claimed when the exact finite criterion is met.
(after the run, not sealed) Q5/Q6 guess wrong: a=3 and a>=5 ignite a growing hot region; a=2,4 stay compact. REFL "gone in one period" wrong (gone in ~6).
BOND4 1 % band missed (0.490 against 0.499): even K has ties, my tie rule biases the force.
