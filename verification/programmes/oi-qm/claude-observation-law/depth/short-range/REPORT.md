# RANGE STEP (I1) - DIRECTED WORK (ideas of the coordinator and of CRITIC-TB.md), not blind discovery
Files: SHEET.md..SHEET7.md (each sealed before its runs), xch.py, x3.py, hits.py (exact), m.c (law M'), dg.c (law DG), fit.py. 112 of 125 s used, plus one rerun of hits.py (1.7 s, same numbers) outside run.sh by oversight.
## 1. Answer
Goal 1 reached: a clean symmetric reversible law in d=2 with exact energy AND momentum and slow bound bodies (law M').
Half of goal 2 reached: a second law (DG) in which, in ONE state, sound runs at wavelengths 64 and 256 and a drop lives in its own vapour, longer when larger. But that drop
has no inertia and no momentum of its own; it only diffuses. A slow body that BOTH carries momentum and survives in a warm medium is NOT found.
## 2. Law M'(r,K): 4 bits per cell (one carrier per direction, energy 1, momentum +-e)
Occupied cells joined by axis steps <= r form a group. A group of 2..K cells whose carrier numbers are symmetric under point reflection swaps contents between mirror cells (directions stay); other groups of 2..K
cells: nothing; lone cells and larger groups: HPP rule (head-on pair turns by 90 degrees). Then every carrier moves one cell. No clock, no partition, all lattice symmetries.
PROVED (paper, short):
 a) Reversible: the step changes no carrier number per cell, so groups and symmetry are the same after it; done twice it is the identity. Then a shift.
 b) Exact energy and momentum in every group.
 c) Speed = P/E exactly, for every bound body: the step does not change sum(x * energy), the shift adds P. So 0 < |P| < E gives a slow body.
 d) Body A (r=1, K=4, E=4, P=2): row {+ | +- | +} -> {- + + +} -> {+ | +- | +} one cell on: period 2, speed 1/2.
    Body B (r=2, K=3, E=3, P=1): {+ . +-} -> {+- . +} -> {- . + . +} -> {+ . +-} one cell on: period 3, speed 1/3, the coordinator's example.
CALCULATED: both bodies in 4 directions, 600 ticks exact; gas 200 ticks forward and back exact. Line search (2334 starts, width <=6, 60 ticks, law without HPP): none slower than 1 for
 K=2 at r=1,2,3, or at r=1, K=3. Within this family a mover needs groups of at least 3 cells.
"Bound" holds only in part: B breaks when the partner of the tether is missing, but parts such as {+-} apart in two neighbouring cells stand alone; free flyers go off. No energy holds it.
CALCULATED, one state (gas with filling f per bit, 200 trials; sound: L=256, weak wave; speeds at 64 / 256):
   f     life of A   life of B   sound with A's law        sound with B's law
  .01    8.7 ticks    6.4        none / .71 (misfit .15)   none / none
  .03    4.0          2.3        overdamped / .73          overdamped / .75
  .10    2.5          0.6        .75 / .705                .75 / .72
  .25    2.0          0.0        .73 / .71                 .73 / .71      (diagonal, f=.1: .708 / .706-.708)
 (Up to one period may pass before a loss is counted.) So long-wave sound is real here (no telegraph effect), but at f >= .03 the body dies within a few ticks.
 Hits by one carrier in vacuum: A still there in 3 of 78, B in 10 of 82. ESTIMATE: life ~ mean free time of the gas, and sound needs many of those: without an energy cost no body outlives sound.
## 3. Law DG (drop + gas): per cell four whole numbers (node rule) and one matter bit; total energy = sum a^2 - 2 * (occupied neighbour pairs)
A gate swaps matter between two neighbour cells; the bond cost D is paid by q=(a1+a2)-(a3+a4) in one cell: q'^2 = q^2-4D, q'=q mod 4, S and p unchanged; else no swap. 16 sub-lattices one after the other, then node rule, then shift.
PROVED (paper): every gate is its own inverse; total energy and matter number exact; mass S and linear momentum J exact in every gate and node (so no turn-back damping).
CALCULATED: 300 ticks forward and back exact, all sums exact, 2369 paid swaps. T=.9 (Onsager Tc=1.135), vapour .0216 (coexistence value):
 Everything in one run (L=256, drop radius 24, first 20000 ticks alone): drop 1793 -> 1729 atoms, then sound .708 at 64 and .708 at 256 (damping per period .11 / .03), drop still there (1585);
 diagonal waves (45, 181) .708 / .708, drop 1793 -> 1800 -> 1734.
 Life (to half size), box 64, own vapour, 4 seeds, limit 100000: R=5: 5700-9200; R=6: 2900-28600; R=7: 41000-63000, one alive; R=8: all 4 alive. T=.8: R=5 3900-18700, R=8 alive (2 of 2). T=1.0: R=5 2000-2700, R=8 2900-11000.
 Into vacuum, box 128: R=5, 8, 12: about 780, 2260, 7700 ticks (roughly R^2.6). Above Tc (T=1.4, R=12) with bonds: gone after 950.
 Order of gates changed (two other orders): R=8 alive 6 of 6; R=5 dead 5 of 6. No push: in a gas with mean flow .2, 20000 ticks, 3 seeds: drift along the flow -6, 4, 1 cells, same as without flow.
WHY NO PUSH (paper, if correlations decay): J contains no matter, so the flux of J does not depend on the matter density, and by the symmetry of the current susceptibilities the flow drags no matter.
## 4. Why the two do not simply join, and the smallest open statement
Counting condition (paper; atoms that always move or turn, gate = the atom's two cells and their heat): a reversible gate with exact E and P exists iff, for each fixed surrounding, each (E,P) has as many incoming as outgoing states.
A matter atom with momentum +1 at the edge of a drop, bond to the left OUTSIDE the gate, no heat in the gate: 1 incoming state, 0 outgoing (it cannot pay to leave, and turning back needs momentum 2 from the gas). So no such gate (if atoms may wait at no cost, waiting and moving states balance and the mean drift is zero):
 the recoil must go, in the same gate, to the atoms that attract. If the gate contains all bonds concerned and is mirror symmetric, the counts agree (reflection plus time reversal), e.g. two atoms with one bond.
OPEN, smallest form: a finite-range reversible law in d=2 with energy = heat >= 0 + bonds, momentum carried by the matter atoms, whose gates satisfy the counting condition for MORE than two atoms (overlapping bonds); then: does its drop move at P/E and live longer with size?
## 5. Failed, void, weak
- M(2,3) as first written lost body B (HPP turned its head-on pair); rule changed AFTER this result, all checks repeated. Prediction "life about 1/(10 f)" was right in order of magnitude only.
- Control "bonds 0" is weak (without bonds the gates carry all matter away by their order); T=1.4 is the real control. Palindrome control void (it is the identity on matter); replaced by two other orders.
- X2 (swaps of unequal contents) has a body with E=3, P=1 at speed 1/2: exact, but speed is not P/E; dropped. No Lean here. No wave-imprint at half amplitude.
- Lives in DG hold for finite boxes and finite times; "R=8 lives for ever" is not claimed. In endless vapour a drop below critical size evaporates.
## 6. Added by hand
M': r, K, the group rule, HPP. DG: matter bits, bond strength 2, choice of q as purse, 16 sub-lattices and their order (breaks translation by one cell and the axis symmetry inside a tick), start near coexistence.
## 7. Known (from memory, not looked up)
HPP gas; Q2R (Vichniac) and the Creutz demon: reversible Ising dynamics with exact energy, DG is of this kind with a wave gas as demon; liquid-gas lattice gases (Appert, Zaleski and others): momentum swapped over a distance, as in M',
early ones not reversible, later reversible ones with an energy store: they are the natural place to look for section 4. Conserved spurious line sums and direction-dependent damping of HPP (seen here: no damping on the diagonal).
