# K1, last checks: rule R' (M2/REPAIR) and the complete list (S2/REPAIR)
Own programs from the text: rp1-rp4.cpp, eq.py (*.out). 47 s this time, 101.5 of 170 in all. SHEET-3 hashed first. The proofs of one-to-one, energy and momentum stand. What needs repair is five sentences.

## Worst first
1. **S2, "given A1, A4, A5: few equal preparations" is false; needs repair.** Supply (A8) and time (A2) are missing. Counterexample: gentle contacts only, 50 equal copies of a two-bit record, one clean cell, two unknown ones.
   The chance to name both bits stays 1/2, ALL WORDS (eq.py); for any number of copies it is <= 1/2 by S2's own Theorem S. Control with two clean cells: 1. So protection is compatible with endlessly many equal preparations. The same gap is in S2's row 6. *Repair:* "given A1, A2, A4, A5 and A8 for c asks".
2. **S2, "at least one of (i)-(vi)" is not complete word for word.** Four gaps:
   (a) *A kept answer may block the next ask.* Law: an ask on s swaps "blank" and "(s,u_s)" in a cell only while all other cells in reach are blank; results can be copied. One-to-one, closed, all cells clean, d=0, unlimited time, every single s reachable early, results kept and copied.
       Yet the chance to name both bits is 1/2 for ever (ALL WORDS, 3 and 4 cells; control without blocking: 1). Theorem 1 excludes this silently, since its ask looks only at (r,X_i). It breaks if results can be carried out of reach or computed with. *Repair:* (iv) "answers can't be kept or shown, or a kept one hinders later asks".
   (b) (v) "foretold" is narrower than assumption A5. Write "s is not independent of the start".
   (c) The bound with J uses the best guess from N, so A6 (law and prior known, enough computing) must appear, or "misses" must be defined by the best possible guess.
   (d) The max in (iii) holds only if BOTH routes are affordable: m asks for the first bound, k-1 asks for the second. With time or supply for one route only, only that route's bound follows.
   With these the list is right as the reverse of Theorem 1. J "in record AND apparatus together" and g'=g-e are right.
3. **M2, "every landing on a cold body gives up all its momentum": needs "one body, nobody else resting there".** Contact needs exactly two on a site.
   - Two equal cold 3-chains on the same sites: 4608 hits (all shapes, places, 4 sides, speeds 1-6), body changed in **0**. PROVED for ever: every site already holds two, so any arrival makes three. That is cold matter nothing loose can push, the same kind of fault as the folded bodies.
   - One cold loose particle resting on the middle site of a 3-chain makes the middle AND the tail deaf (the tail's slot needs its neighbour alone): only landings on the head react, 1536 of 4608.
   *Repair:* add the clause to the table row "every cold body reacts", or give a contact for three on a site.
4. **M2, "speeds 1, 2, 3 never open anything" is false for diagonal flight.** (3,3) opens a bond in 384 of 832 approaches (c=3, N=2,3, all shapes, all places). First example: N=3, straight cold chain, v=(-3,-3) on the tail. Reason: energy 10 >= 3+|3|+|3|; the proof counts one direction only.
   With my count over both directions: speeds with |v_x|, |v_y| <= 3 other than (3,3) never open (PROVED by the same argument; ALL CASES N=2,3: 0). *Repair:* say "along an axis" or "motion energy below 3+|v_x|+|v_y|".
5. **M2, two of the five exclusions have lost a clause, although they are headed "each only with its full list".**
   - No. 1 omits "for N>=3 no equally cheap other splitting", which M2's own F2 lists.
   - No. 3 omits the step rule "w=in_e+out_e on every bond e". Without it it is false: a particle with 3 bonds that passes the numbers on in a circle (1->2->3->1) keeps both sums for all numbers.
   No. 2, 4 and 5 agree with K3 and W1 as I read them. For no. 4 I checked the argument: rows of G with sum 2 and square sum <= 4 are (2), (1,1) or (1,1,1,-1), and the last is excluded; add "equal and opposite springs, connected". I did not recheck the proofs of 2 and 5.
6. **S2, Theorem S, "reached in general ... min(F,J) digits are known": too strong.** The bound holds. But F may be spread over many half-known cells (two cells each 0 with chance 0.89: F about 1, no cell sure). *Repair:* "reached if the F digits are fully clean cells".
7. **Small gaps in the text of R'.** The sign of the open difference for an odd sum at s=0 (I took +1; any fixed choice works). "|s|>1" with two directions (I took: in at least one; then a bond at s=(-1,-1), sigma=(1,1) stays closed though W=+1).
   Clause 5: its place in the step, "alone on their sites", and that d=z_j-z_i.

## What holds
| claim | verdict |
|---|---|
| R' one-to-one, energy, momentum, bond law, cap | **holds.** Pairs on a line, c=3: 2,276,148 states, each step undone exactly, 0 faults (ALL CASES of the range; 97,508 openings, as many closings, 768 pair-clause events). Plane: 1500 crowds x 14 steps with up to 14 particles, 27,334 openings, 0 faults. Control sigma not flipped: 64 crowds break the bond law |
| "no cold folded bodies" | **holds** for one body: cold steps are >= 0 and never 0, so all sites differ. Overlapping bodies: finding 3 |
| landing on one cold body, empty world | **holds**: 0 not taken up in 21,432 axis hits (N=1-4, N=4 a third of the shapes, speeds 1-6=2c) and 57,152 diagonal ones |
| axis speeds 1-3 never open; 4 sometimes; 5-9 always | **holds** for particles that fly in (3568 per speed, c=5). "Gives up" means at the landing: in 20 of 832 flights at speed 2 the stopped particle is pushed again later by the body |
| S2: Theorem S (bound), the proof for the blind world, G', section 4 | **hold**, read line by line; G' and section 4 now say what is shown |

**By hand, not named:** M2: exactly two on a site as condition for any push, and one projectile per world. S2: asks that depend on nothing but the record and their own batch.
**Not checked:** closed bonds between several bodies as a source of loops, 10,000-step runs, R' with inner digits, D=0, W1's snake sheets.
