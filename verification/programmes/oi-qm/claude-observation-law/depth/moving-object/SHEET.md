# DEPTH SHEET (I1), written before any depth run
## Reasoning already done by hand (to be tested, not assumed)
P1 (theorem candidate): if a law on Z^d with carriers moving one cell along +-e_i conserves at every cell the mass S, each momentum p_i=a_(+i)-a_(-i) and the energy sum a_c^2
 (plus m r^2 for a rest number r, mass S+m r), then a lone carrier entering an empty cell always sends a non-zero part straight on. So the edge of an object can only advance by running
 away at speed 1. Hence no compact object moves, except side-by-side free units. Covers the node rule and any rest number.
P2: standing bound objects DO exist in the node rule: four units on the corners of an LxL square, reflected with S=0 at each corner.
P3: law W is the node rule with another "otherwise": W: a_c -> -a_(-c) (bounce with sign); node: a_c -> a_c (pass). W's bounce breaks S -> -S.
Smallest extension by hand, LAW X(theta), d=2: S even: reflect (a_c -> S/2 - a_(-c)). S odd and local energy e=sum a_c^2 <= theta: bounce as in W. S odd, e>theta: pass as in node.
 e and the parity of S are unchanged in every branch, so X is reversible and has exact energy. Added by hand: the number theta.
## Runs
R1 node rule and rest rule (m=1,2,4) d=2: random seeds in 3x3 (even class), values -1..1 or -2..2, 400 ticks, absorbing far boundary. "Bound" = a non-trivial collision still happens after tick 300.
  "Mover" = place of late collisions shifts by >=3 cells between ticks 200-240 and 360-400. PREDICTION: movers 0; standing ones in the node rule >0 (rare).
  CONTROLS: the square of P2 is detected as bound and standing; energy + absorbed energy exact; the same detector on X or W must find the known glider as mover.
R2 X contains W: link form of W's glider and of all collisions with single and pair: largest local energy at odd-S cells decides theta. CONTROL: X run in link form equals W cell by cell.
R3 sound: warm state (independent integers, variance V), small wave in S along axis and along diagonal; node rule, W-branch only, X(theta). Measure omega/|k| and damping.
  PREDICTION: node 0.707 in both directions within 5 %; W none; X like node at V>>theta with extra damping ~ share of cold cells; no sound in X at V<~theta.
R4 pulse in vacuum as sheet 14 (radius against linear rule; axis against diagonal).
R5 matter meets waves in X: glider, single and pair hit by a fast free unit (odd a, a^2>theta) at all offsets, and by a smooth sound pulse; glider launched in warm gas.
  PREDICTION: often destroyed by fast units; always by strong pulses.
## Failure
The question is answered YES only if in one law with one parameter set: energy exact; omega/|k| equal within 5 % along axis and diagonal with at least two visible oscillations; a bound mover
(changing one unit destroys the common motion; parts alone do otherwise) survives >50 % of contacts; and mover and sound can exist in the SAME surroundings. Otherwise NO, and I say which part fails.
