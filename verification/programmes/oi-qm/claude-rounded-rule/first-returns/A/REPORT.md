# A: a reversible step for three bound particles (counting) - report
Setting: square lattice, indistinguishable particles, at most one per cell after each move (two neighbours may exchange cells), velocity
rest or 4 unit steps, kinetic k per mover, bond -b, one whole-number heat h>=0 without momentum. At fixed positions x the step chooses (v',h'), then x -> x+v'.
State = (x, arrival velocity v, h); energy E = K(v)+B(x)+h. A state is a move x-v -> x plus heat. "Linked" = chained by L1 distance <=3 (all pairs that can touch or bond after one tick).
K, B = kinetic and bond energy. All counts complete up to translation.

## Results
1. **As stated: no step exists (proved; also counted).** At every (x,P,E), arriving and leaving states must be equal in number. Smallest violated count:
   one bonded pair, P=0, E=2k-b: 5 arriving, 2 leaving (two particles already fail; k=1,b=2 checked by program). Holds for every b>0 and k>0.
   k=1,b=2: all 12 linked pairs and all 184 linked triples violated.
2. **Where it sits:** at too little heat. A move that breaks bonds needs heat; the state "just formed a bond but holds less heat than was released" has no partner.
   **Smallest natural change:** such states are not states: a move x->y exists at E only if E >= K + max(B(x),B(y)) (rule G1).
   Proved: any step whose state space is closed under reversal must obey this. Proved: with it, pairs, point-symmetric triples, and P=0 for every shape balance.
3. **Three particles, bent shapes: G1 is still not enough (exact).** 56 of 184 linked triples violated, none point-symmetric, all at P != 0.
   Smallest: L of cells (0,0),(1,0),(0,1), k=1,b=2, P=(2,0), E=-2: 1 arriving, 0 leaving. P=(-2,0): 0 and 1.
   Even b=0 fails for the 4 L orientations, from the one-per-cell rule alone: P=(1,1), E=2k: 5 arriving, 3 leaving.
4. **Repair exists (exact).** Forbidding a few more moves between linked triples balances every count, for (k,b)=(1,1),(1,2),(2,1),(1,3).
   The number is the exact minimum for each (P,E), for reversal-closed spaces with only linked-to-linked moves removed (unit-capacity min-cost flow).
   For k=1,b=2, summed over five P representatives and all levels: 86 entries; typical 4 of 2050 moves at P=(1,0),E=3; 27 of 784 at E=1; at the lowest level all 2 of 2.
5. **Explicit step (k=1,b=2):** `table.txt`, 40,802 rows, made by `table.py`. Independent checker `verify.cpp` (own geometry, reads only the table):
   torus 10x10, all 1,617 triples up to translation, all arrival velocities, E=-4..5: 729,602 states, 427,652 of them linked.
   0 failures of: one-to-one, image is again a state, E, momentum, heat>=0, one per cell, reversal symmetry. (Finite space: into + one-to-one = exact bijection.)
   Bond-breaking steps 43,968, bond-forming 43,968 (equal, as needed), **248 breaking steps from zero heat**. Velocities changed in 150,566 states.
   Example, zero heat before and after: x=(0,0),(0,1),(-1,-1); arriving v = down, right, up (K=3, one bond) -> leaving v = right, rest, rest (K=1, no bond). P=(1,0), E=1.
6. **Three is the smallest number that breaks a bond at zero heat (proved),** and only if b <= 2k. Two particles need heat.
7. **Fixed surroundings (proved + counted).** If occupied cells outside stay frozen, P=0 always balances under G1, P != 0 does not:
   one particle beside one frozen cell, P towards it: 1 arriving, 0 leaving. Cases violated: 4/12 (1 particle), 104/226 (2), 2,680/4,688 (3); at P=0: 0.
   No further restriction cures this if particles stay in a bounded block: momentum classes with P != 0 must then be empty.

## Short proofs
- (1) For fixed x,P the arriving energies are K(v)+B(x)+h, the leaving ones K(v')+B(x+v')+h'. h runs over the same ladder, whose generating series is not a zero divisor, so
  the lists {K(v)} and {K(v')+B(x+v')-B(x)} must agree. At P=0, v -> -v matches allowed arrivals with allowed departures, so both have the same K list. At an x with the most
  possible bonds all shifts are >=0, so the lists agree only if every shift is 0. For a pair, opposite sideways steps break the bond (shift b). Contradiction. The same holds
  with any heat multiplicity and with a heat ceiling. For triples the violation is by enumeration.
- (2) h'>=0 gives E>=K+B(y); the reversed move y->x must be a state too, giving E>=K+B(x). Conversely with the max rule, move and reversed move have the same threshold, so
  arrivals(x,P,E) = departures(x,-P,E). Point reflection of x turns P into -P: equal counts for point-symmetric x (every pair). For P=0 nothing more is needed, also with frozen neighbours.
- (6) P fixes the number of movers up to an even number. For two particles K differs only at P=0 (0 or 2k), and leaving at rest breaks nothing; so breaking always costs
  b or more with no kinetic gain. For three, K can drop by at most 2k, so breaking from h=0 needs b<=2k.
- (7) Each move adds P to the sum of positions. In a bounded region with P != 0 the moves contain no cycle, but a finite nonempty move graph with equal in- and out-counts has one.

## The step
- All pairwise L1 distances >=4: free motion. A linked pair or triple: table at its positions and E. A linked pair with a far single: pair table with the pair's own P and energy, single moves on.
- Table: if no bond exists before, at and after, and v is allowed both ways, v'=v. The rest are paired in reversed order (few movers in <-> many movers out).
  -P is defined from P by reversal. This pairing is put in by hand; any other pairing within the equal counts is as good.
- Row format: n, cells (first at origin), E, arrival code, leaving code; code per cell 0 rest, 1 +x, 2 -x, 3 +y, 4 -y. For E above the last level (2 for pairs, 3 for triples) use the last.
- Not trivial: of 15,304 bonded linked-triple rows (E=-4..3), 12,002 leave with a velocity set that is neither the same nor straight back; 108 stay at rest, 184 go straight back.
  Bonded states with low energy do stay still (ground state): at rest with h=0 there is nothing to pay with.
- States given up per linked triple, E=-4..3 summed: 47,500 as stated -> 41,116 (heat rule) -> 40,356 (extra forbidden moves).

## Controls
- Counting code: b=0 without the one-per-cell rule: 0 violations. G1 at P=0: 0 violations. Both could have failed.
- Checker: a table with one altered entry was rejected (1 two-to-one, 2 reversal failures); the table without the extra forbidden moves was rejected
  (172 two-to-one, 398 images that are no states, 72 cell clashes, 80 negative heats).
- Dynamics (simulation, torus 16x16, seed 1): 200 of 200 runs of 400 steps returned exactly after reversal, 16,141 bond-changing steps in 114 runs; with one velocity altered at the turn 0 of 200 returned.

## Wrong predictions
- Extra forbidden moves cost 1.8% of the linked-triple states at E=-4..3, predicted <1%.
- Predicted that (k,b)=(1,1) needs more removals than (1,2): both 86; (1,3) needs 113.
- The violation by the one-per-cell rule alone (b=0) was not foreseen.
- SHEET-1 asked for a repair invariant under rotations and mirrors. No integer-program solver was available; SHEET-2 dropped this before the run.

## Put in by hand
Heat ladder in units of 1, table range L1<=3 (particles at distance 2-3 exchange momentum without touching), allowed exchange of neighbours, the extra forbidden moves, the pairing.

## Open / not checked
- **Neighbouring blocks.** Groups are read off the positions, which do not change while velocities are chosen, and different groups cannot collide or bond within one tick
  (distance >=4 before gives >=2 after), so all groups can step at once without conflict. Missing for many particles: (a) balanced tables for linked groups of 4 or more;
  (b) **who owns the heat** when a group splits or two merge. Here one heat number belongs to the whole three-particle world and is used by the only linked group;
  after full break-up it is held by nobody in particular. That is a non-local bookkeeping. This is the main gap before any body can be simulated.
- The forbidden set is reversal-symmetric but not fully mirror-symmetric (mirror image also forbidden for 69 of 75 checked cases). Whether a fully symmetric minimum exists is open.
- State spaces that are not closed under reversal could be larger; not examined.
- No table was built for b values other than 2 (only the counts); no Lean proof. No statement about bodies or motion of matter.

## Files
SHEET-1..3.md with .sha, count.py, repair.py (writes removed.pkl), table.py (writes table.txt and both control tables; the latter deleted), verify.cpp, surround.py, FILES.sha. Processor time 7.9 s of 60.
