# K2 on returns4 (law TB = "R1", and the no-slow-body theorem). FIRST4.md sealed before returns4/ was opened; programs my4/a.py, s.py, b.py, c.py, d.py, e.py

## A. False
1. FALSE for long waves (H2; REPORT "sound with a direction-independent speed", "one law has all of"). Each turn-back destroys J, so J decays at rate G = P(lone unit)/(d*variance) per tick, and A obeys a telegraph equation: speed^2 = 1/d - (G/2k)^2. In every state in which lone units occur
   the LONGEST waves do not travel at all. Own runs, d=2, variance 1, axis: wavelength 64: speed .68, decay .018 per tick (formula .68, .019); wavelength 256: 1, .39, .05, -.01, no oscillation; the node rule in the same state: full wave, .70.
   Variance 4: .70 at 64 and 256 (critical wavelength of order 10^4). d=3, variance 1: .58 at 48.
   The return measured only wavelengths 24-32 and does not draw the consequence of its own line "Not kept: momentum, only at lone units".
   Corrected: "waves of intermediate length travel at about 1/sqrt d in all directions, with direction-dependent damping; long waves diffuse, in d=2 at variance 1 already at 256 cells."
   Exception, correct in the return: if all numbers are multiples of 3 (d=2) no lone unit ever occurs; there TB is exactly the node rule and long waves live. The mover does not belong to that sector.

## B. Overclaims
2. "Yes for the ingredients ... one law has all of" : the ingredients occur in different states. My count in warm TB (variance 1 and 4): 0 of 400 objects still there at tick 2. The return says "cannot share a place for long"; correct is "not for two ticks". Thin gas of units: half gone at about 25 ticks at .01 per port.
3. Survival numbers depend on waiting time, which REPORT gives only for some rows. Equal objects head-on, my 30 contacts: two movers out in 8, 12, 20, 28 cases at t=80, 150, 300, 700; from the side 2, 2, 2, 12 of 36. So "36 of 90" and "6 of 108" are values at one time, not final fates, and
   H3 "most collisions destroy it" is not established; for head-on hits it is false when one waits. Lone standing unit: confirmed, 84 of 84 (12 of them as one lump beyond tick 70, out before 250).
4. H5 / docstring "Exact energy and momentum in every cell forbid slow bodies": only for momentum = energy forward minus energy backward, all carried at speed 1. H5's "or" list is incomplete. A further exit with one-cell nodes: rest numbers that carry momentum (a one-cell walker with inner clock and direction label moves
   1 cell in 3 ticks, label sum exact). Also interaction energy, a non-empty vacuum.
5. "Exception by hand" is honestly charged. "Bound" is not: E does not forbid break-up (REPORT says so); call it a compact mover.

## C. Lean
6. `cubic_law` states H1 for Z^d, every d>=2: one tick is bijective on all states; sum of squares kept for finite states; the object returns after 3n ticks displaced by n cells, in every +e_i, for ever. OK. NOT in the final theorem: conservation of A (only the one-cell lemma `sum_node`), sound, survival. H1 "keeps A exactly" is therefore Lean for one cell, paper for the lattice (one line).
7. `no_slow_body` states H4 for ONE axis: bounded extent for all times => the front never passes its start line, or from some tick on every occupied cell stays within W behind a front of speed 1. Any rule per cell and tick, rest part allowed, reversibility not needed. OK and general.
   H4's "stays in its first box" is the same theorem applied to 2d fronts, and "no diagonal motion" follows; both on paper only. Hypotheses to print with it: one energy function >=0, zero only for empty; momentum contains no rest part; empty vacuum.
   Both files compile here, standard axioms only.

## D. The special questions
8. Is H4 empty or trivial? Not empty: the rule (p,p,r,r)->(r,r,p,p) with energy a^2, and the 0/1 gas HPP, are in the class. The proof is short (a lone carrier must go straight on), but the statement is useful. In one reading it is nearly a definition: "momentum = energy flux at unit speed" means that every moving part is massless.
   A stronger corollary shows the price: a body bounded in every direction for all time ends with NO moving number at all (outermost layer has no traffic, then the next). So the class forbids standing bodies with inner motion too (the ring!), not only slow ones. State this; it shows that the class, not matter, is what is excluded.
9. Does my gas-type rule obey it? Yes: 3000 random seeds, 0 violations of the front lemma; also by its J and A (point 11). So it cannot be the law with slow matter, and the "next test" I proposed in REPORT3 (slow bodies in that rule) is answered: none, except inert boxes. That proposal is withdrawn.
10. Does law K escape by its force range? Yes, that is the essential exit: the leading particle is pulled back by a particle up to R cells behind, so the front may recede. But K is outside the hypotheses in two more ways: carriers with other speeds and no energy at all; its momentum is only mod m. So K is not an example of "energy + momentum + slow body".
   Sums over several cells: NOT excluded. Explicit reversible example on one axis: forward carrier energy 2, backward carrier energy 1; isolated pair map (F at x, B at x-3) <-> (F at x-1, B at x), else nothing; then stream. Energy and momentum are exact for each block of 4 cells, both positive energies; the pair keeps bounded width and
   moves at speed 1/2 for ever (1000 ticks). ("Isolated" needs a further empty margin of fixed size, taken symmetrically, so that overlapping blocks cannot act together.) So the theorem is about range one, not about exact momentum as such.

## E. The best thing in the return is under-sold
11. REPORT point 2 (paper): if every cell keeps A, every J_i and sum a_c^2 (rest numbers allowed), no compact object moves except free units side by side. I checked the proof: a lone a that did not go on would need -a backward (J), which uses all energy and gives A=-a. Correct. Not in Lean, not in H4 (whose momentum is quadratic).
   It covers the node rule N completely. So the open question "a slow mover with A=J=0 in N" (gravity report section 6; my REPORT2 and REPORT3) is closed: none, at any energy. The 77-million search was not needed.
   It is sharp: drop J and keep A, E: TB has a slow mover. Drop A and keep J, E: W's rule has one. Keep all three: none.
12. Suggested consequence, NOT proved: with A and E kept, a slow mover needs a cell that breaks J; if that cell state has positive density in the warm state, J decays and the longest waves diffuse. Then "slow matter + true long-wave sound" is impossible for ergodic one-cell laws of this family; only special sectors (multiples of 3) escape.

## F. OK
13. Proof 1 (mover, all d), proof 3 not checked in detail; "1/3 below 1/sqrt d for d<9" correct; self-criticism ("complete answer is NO") correct and should stay the headline.

## G. Known (memory)
14. Lattice gases with exact momentum have no bound states of this kind: common knowledge in form; "a lone particle goes straight on" is the usual collision-rule remark. Loss of J giving diffusion instead of sound: standard (telegraph equation). The three-way sharpness in 11 I have not seen; not searched.

## H. Verdict on the whole round
Strongest surviving statement: for laws "any rule inside one cell, then one step along the axes", exact A, J and square energy in every cell exclude every slow compact mover; giving up J alone (TB, kernel-checked mover in every d>=2) or A alone (W, kernel-checked mover in d=2) allows one. For the quadratic momentum the exclusion is kernel-checked.
   For the released rule itself: no finite disturbance stays compact for d>=2, any q.
Strongest counterexample to its larger reading ("exact conservation forbids matter"): the pair of point 10, exact block energy and momentum with range 4, speed 1/2.
Next test: a cube-symmetric, reversible d=2 law with nodes of two to four cells that keeps A, J, energy and momentum per block, built around such a pair. In one and the same state measure (a) sound at wavelengths 64 and 256, (b) survival after hits followed until the pieces separate, (c) life of the pair. If long-wave sound and a lasting slow pair occur together, the one-cell trade-off is only a matter of range.

## I. Not checked
The rule search (4 rules at E=5, 33 choices), movers with periods 19, 39, 54, hits by +-3, d=3 contacts, gas of +-3 sound, pulse table, W cell-by-cell control, sheets and seals (not supplied). My sound runs: one run per case, d=3 only at variance 1. Point 12 is a conjecture. The block law was run for the isolated pair only.
