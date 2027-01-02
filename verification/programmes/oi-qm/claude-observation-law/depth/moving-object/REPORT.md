# DEPTH REPORT I1: one law with exact energy, sound and moving bound matter?
## Answer
**Yes for the ingredients, no for the full demand.** One law has all of: exact positive energy, conserved mass, sound with a direction-independent speed, and a compact mover slower than sound. It works in every d>=2.
It fails the sealed success rule in two places. The mover does not survive most hits by free carriers or by its own kind. Mover and warm sound medium cannot share a place for long.

**LAW R1** = the node rule with one exception, added by hand: *a lone +-1 in a cell turns back* (a_c -> a_(-c)). No extra state, no threshold, no clock.
S = sum of a_c. If d divides S: a_c -> S/d - a_(-c). Else, if the cell holds only a single +-1: it goes back where it came from. Else all pass. Then every a_c moves one cell in direction c.
Kept exactly: sum of S and sum of a_c^2. Reversible (each branch is one-to-one on its own set of cell states). Same in all lattice directions. Not kept: momentum, only at lone units.

## Proved (paper)
**1. The mover, every d>=2.** One cell holds d in direction +e1 and 1 in each of the other 2d-1 directions. E=d^2+2d-1, mass 3d-1.
 Tick 1: S=3d-1 is not divisible by d, so all pass. Tick 2: the lone d at e1 has S/d=1: it becomes +e1:1, -e1:1-d, all sideways 1. The 2d-1 lone units turn back.
 Tick 3: at the start cell +e1:1, -e1:1-d and 2d-2 ones meet. S=d, so the cell sends out d along +e1 and 0 elsewhere. The other 2d-1 units, out beyond e1, turn back. Now e1 holds the starting pattern.
 So: period 3, one cell, speed 1/3 for ever, below the sound speed 1/sqrt d for d<9. Program check d=2..7: exact.
**2. Why the exception is needed.** Take any law whose carriers move one cell along the axes, with empty vacuum, that keeps at each cell the mass S, every p_i=a_(+i)-a_(-i) and sum a_c^2 (also with a rest
 number r of weight m: mass S+mr, energy +mr^2). Then no compact object moves, except free units side by side.
 Proof. Let a lone a!=0 enter an empty cell along +e1 and suppose nothing goes straight on. p_1 forces -a along -e1. This uses all the energy, so all else is 0 and the mass is -a, not a. Contradiction.
 When the front edge of an object advances, the new cells hold only lone +e1 carriers. So the edge advances again at every tick. A compact object must then move at speed 1. Energy times position grows by at most E
 per tick, with equality only if everything moves along +e1: free units. If no edge ever advances, the object stands. QED. This covers the node rule and any rest-number version of it.
**3.** If the lone +-1 passes and S even is reflected (d=2), lone 1, 2 and 4 all run on. So with |a|<=2 no mover exists: "lone 1 returns" is necessary for movers of energy below 9.

## Calculated
- **Class searched (d=2):** S even reflected; S odd: every map keeping S and sum a^2, symmetric, sign-symmetric, one-to-one, no extra state; lone 1 returns. All starts in a 3x3 box, both alignments, 48 ticks.
  E<=4: none, complete (no case undecided). **E=5 is the least: 4 rules.** E=6: 33 distinct rule choices in all, each hit re-run by a second program. In E=5,6 many cases were still undecided at 48 ticks.
  Only two choices need nothing but "pass" besides the lone unit: both are R1.
- **Movers of R1 in d=2** (E<=7, 60 ticks): E=6 with periods 19, 39 (two mirror-unequal starts), 54 (diagonal); E=7 with period 3.
- **Sound in R1**, independent whole numbers of variance V, wave length 24-32, measured speed axis / diagonal:
  | medium | speed | expected | damping times period (axis / diagonal) |
  |---|---|---|---|
  | d=2, V=4 | 0.713 / 0.711 | 0.707 | 0.27 / 0.00 |
  | d=2, V=1 | 0.693 / 0.691 | 0.707 | 1.11 / 0.87 |
  | d=2, V=0.25 (cold) | none | | overdamped |
  | d=3, V=4 | 0.581 / 0.573 | 0.577 | 0.99 / 0.00 |
  | d=3, V=1 | 0.581 / 0.573 | 0.577 | 1.16 / 0.10 |
  d=2: numbers that are all multiples of 3 never meet the exception. That sector is exactly the node rule. A gas of +-3 has sound too (0.69-0.73 at wave length 128).
- **Pulses cross the same empty vacuum in which the mover lives** (d=2, t=100): radius 64 against 66.5 for the linear wave, correlation 0.94-0.95 for heights 500 and 5000; 0.47 for height 50. Law W: radius 11.
- **Is it bound?** One of its numbers removed, turned or shifted: 174 of 180 (d=2) and 548 of 552 (d=3) leave no mover. Its parts alone stand or spread. Energy does not forbid a break-up: it holds by its dynamics.
- **Contacts, d=2:** lone standing unit: mover and unit both come out in 168 of 168 contacts, all four directions, both signs, all lines and phases (complete for one such impact).
  Standing square: mover leaves in 6 of 24. Free carrier +-3: mover present after the hit in 19 of 76 when followed to 1500 ticks; 30 were still one lump. Equal mover head-on 36 of 90, crossing 6 of 108.
  Energy is traded: for example mover + carrier 3 -> two new lumps, E=11 and E=5.
- **Contacts, d=3:** on a lone unit the mover survives in only 24 of 144. The rest break into free 2s and a standing piece.
- **Same surroundings:** in a gas of +-3 with 0.005 carriers per cell and direction the mover lives 13 ticks (median). Sound periods at 0.02 and above are 80-185 ticks.

## Failed or not done
- The rule "survives > 50 % of contacts and shares surroundings with sound" is not met. By the sealed rule the complete answer is NO.
- The cold vacuum itself has no small-amplitude sound. Small waves need a warm medium; only tall pulses cross the vacuum.
- Undamped diagonal waves show that the unwanted plane sums survive almost untouched when warm, and exactly in the multiples-of-3 sector. The two uncoupled halves also remain.
- Energies 8 to 16 were not searched completely. The sampled search S2 and the control with W's glider in the C++ program were not run; the detector was tested instead by the confirmed hits.
- The variant X1 (lone unit bounces with changed sign: W's gliders kept, mass lost) was set up but dropped for R1. With W's rule the node form equals W cell by cell (704 collisions, 0 differences).
- 1 run failed (missing library), 1 was cut by the time limit after its first density (gas test), so mover life at higher density is not measured.

## Predicted wrongly
I expected at best 40 % odds for a hit and a complicated rule; the simplest exception works. I expected 30-60 % survival on lone units: 100 % in d=2, 17 % in d=3. "No slow mover" holds only with local momentum.

## Next test most likely to change the answer
Search the class of point 3 in d=2 and d=3 for a rule in which the mover survives carriers and its own kind in most contacts, and in which the plane sums are broken in the warm state too. Then measure its life in the sound medium again.
