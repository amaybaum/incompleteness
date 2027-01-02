# Critic on A (own code: a1.py, a2.py, a3.py; 14.9 s). a1 and a3 read A's table.txt as data only.
Recount from the definitions, plane instead of torus; the state space is taken from the table, onto-ness tested separately from one-to-one.

## Verdict per claim
1. **"As stated: no step exists" - holds.** Pair ((0,0),(1,0)), k=1,b=2,P=0,E=0: 5 arriving, 2 leaving (recounted). More in than out, so even a step that is only
   one-to-one is impossible. 12/12 pairs and 184/184 triples unbalanced for all four (k,b).
   Restrictions: (a) "all 184 violated" counts both directions; more in than out (a real two-into-one) only for 2 of 12 pairs and 58 of 184 triples. The rest have
   more out than in: no conflict at that shape alone. (b) The proof line "the same holds with any heat multiplicity" needs: multiplicity independent of the shape and bonds.
   (c) It is a statement about this energy bookkeeping (velocity chosen at fixed positions, energy counted with the new ones, heat >=0), not about binding in general.
2. **Rule G1 - holds with a restriction.** "Must obey this" is right for state spaces closed under this reversal (move run backwards, same E, heat>=0). "Smallest natural change"
   is not shown: no minimality proof, larger one-to-one spaces not closed under reversal weren't examined. Say "the weakest condition compatible with reversal".
   What it means: the kinetic energy of a move must be affordable BEFORE the bond it forms pays out. Two resting particles with no heat can't fall into a bond.
3. **Bent triples - hold.** 56 of 184 under G1. L at P=(2,0), E=-2: 1 in, 0 out; (-2,0): 0/1; b=0: P=(1,1), E=2: 5/3; b=0 bad shapes: 8.
4. **Extra forbidden moves are the exact minimum - holds** for k=1,b=2 in the stated class (linked-to-linked removals, each E and P alone): no improving cycle in any of the
   92 (P,E) cases with removals, 760 moves in E=-4..3. Not checked: the other three (k,b). Restriction: the forbidden set is chosen separately per energy and isn't monotone:
   68, 92, 180 states forbidden at E=0,1,2 are allowed again one heat unit higher, and 16, 8, 8 allowed ones become forbidden. 32 stay forbidden at every higher heat.
   Not invariant under quarter turns (12 of 32 at E=3) or the mirror tried (24 of 32). So the step breaks the lattice symmetry; that belongs in the result line.
5. **Explicit step - holds as an exact bijection for three particles alone in the world.** 948 shapes (184 linked and every shape they can come from), E=-4..5, 427,704 states:
   0 two-to-one, 0 images outside the space, 0 states never reached, 0 errors of P, energy, heat, cell clash, reversal.
   Closed under the step, also when a pair and a single or three singles come in from outside.
   (A's 427,652 is another count: states with some link on the 10x10 torus.)
   **Not trivial:** of 40,356 linked states, E=-4..3, 11,868 change the bond number; in 15,297 the free motion would give another bond number or clash.
   Only 13,904 merely permute the arriving velocities among the cells. Zero-heat breaking 248: confirmed.
   Restrictions: all 248 are of one kind, one bond, 3 movers -> 1, heat 0 -> 0. That is the exact resonance b=2k, put in by the choice k=1,b=2. For b>2k none exists (A says so).
   In 138 of the 248 free motion would give the same bond number (but not the energy); 110 give another.
6. **"Three is the smallest number that breaks a bond at zero heat" - holds** (checked by hand).
7. **Frozen surroundings - holds.** 4/12 and 104/226 recounted; 3-particle count not redone. The task asked for a step for EACH surrounding, so result 5 fills
   the task only for empty surroundings. With fixed neighbours no step exists for P != 0. A result line should say this, it isn't only an extra.

## Main objection: what was given up is concentrated where bodies would live
A sums the loss over E=-4..3 ("47,500 -> 41,116 -> 40,356", "1.8%"). That sum is dominated by E=2,3, where little is lost. Linked-triple states by energy (as stated / G1 / final):
 E=-3: 54/14/6, E=-2: 296/106/90, E=-1: 1120/434/358, E=0: 3142/1276/1116, E=3: 21470/21470/21438.
For E<=0 only 34% of the states remain. At E=-3 (two bonds, one unit above the ground state) all 48 states with P != 0 are gone: a bound triple with one moving
particle isn't a state at all. At E=-2, 24 of 192 with P != 0 are left. The pooled 1.8% and the word "few" must not be used for cold bound matter:
the extra moves alone take 57%, 15%, 18%, 13% of the G1 states at E=-3,-2,-1,0.
This is not "leaving critical states still": the critical states are declared not to exist. Legitimate, because the remaining space is closed, but it is the price and must be named.

## Is it local? No
One heat number belongs to the world. After a break-up two particles that meet far away can use heat released elsewhere. A's report says so under "Open", but its results 4-5 don't.
The task asked for a LOCAL step; that is not delivered. It is also not mere bookkeeping: if each particle or cell owns its heat, the number of heat divisions grows with the heat,
which differs at the two ends of a bond-changing move, so the equal counts under G1 don't carry over by themselves. They need a new count (argument, not computed).

## Controls
A's controls could fail and did where they should. The dynamics control (altered velocity: 0 of 200 return) is weak but not needed: the bijection is exhaustive.

## What may be claimed
"In this setting no one-to-one step exists on all states; two particles already forbid it. If states that can't pay for their own reversal and some further moves of bent triples are
excluded, an exact reversible step for three particles in an empty plane exists (k=1, b=2) that makes and breaks bonds with exact energy and momentum, with one heat store shared by the whole
world. The exclusions remove two thirds of the states at E<=0, depend on the energy level and break the lattice symmetry. A local step, more than three particles and fixed neighbours are not
covered (the last is impossible for P != 0)." Not allowed: "exact conservation with bound matter is solved", "local rule", "impossible in general".
