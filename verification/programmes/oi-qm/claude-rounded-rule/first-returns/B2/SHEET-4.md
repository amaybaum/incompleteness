# SHEET 4: how many 3x3x3 movers, and the M2 test
(1) Enumerate 3x3x3, T=5, d=1, |u|<=2 (and 3) by blocking each solution, all symmetry images too; at most 60 solves.
(2) M2 test, engine hit.c (own C code, box 128^3, stops if something reaches the edge). "Slightly disturbed" = one cell of one slice changed by +1 or -1, every cell within margin 1 of the body's box, both slices, both signs (exhaustive, more than 100). 60 ticks = 12 periods = 12 cells = 4 widths, 11.5 sound-crossing times.
Passes if at t=60 the energy in the ball of radius 3 around the expected place (+-2 cells: best of centres) is >= half of the start energy AND it is >= half of the total energy (otherwise it is a heat cloud). Also recorded: exact mover still there (all 27 cells equal), whole pattern compact.
Controls: undisturbed mover passes with ratio 1.000; linear rule (no rounding) from the same start must FAIL (it must disperse); a random 3x3x3 lump with same values shuffled must fail.
(3) the same for bodies that stand still (cube of ones, period 6; ring, period 36; the strength-3 body).
Prediction: movers pass in < 50 % of the disturbances (they sit next to |S|>=2 thresholds and any leak of |u|>=2 heats) -> M2 not reached by the 90 % rule. The standing cube of ones survives more (> 50 %).
Reading: >= 90 % -> M2. Otherwise exact mover exists but M2 as defined is not reached; say so separately.
Addendum before the main M2 runs (after mover no. 1 alone gave 14.8 %): run movers 2-16, cube, ring; plus strong standing bodies found by the solver (sym 5, d=0, T=6, M=3,4,5, demand |u|=M is not forced, only |u|>=2).
