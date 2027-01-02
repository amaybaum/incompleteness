# K2 on return I1 (law W). FIRST2.md sealed before returns2/ was opened; programs my2/w.py, a.py, b.py, c.py, d.py

## A. False
1. FALSE: "W no longer carries smooth waves. A smooth pulse stays where it is" (REPORT point 3; F6). Two exact counterexamples, proved and run:
   (a) x=f(n1+...+nd,t): S=d(f(s+1)+f(s-1)) is always divisible, so every profile f(s-t), any integers, moves along the body diagonal exactly and undamped (random profile, 500 ticks; Euclidean speed 1/sqrt d).
   (b) values 2^T * integers (d=2) obey the wave rule exactly for T ticks: pulse 40*2^24 leaves the centre exactly as the real rule does (T=24). So "for all A" cannot be concluded from A=50, 500, 5000.
   What is true: for generic integer data half the cells are divisible, S-2d*before changes sign at the others, and the mean obeys m_{t+1}=neighbour average. This is diffusion, D=1/(2d), not rest: ripple 6.01, 5.29, 4.53, 3.84, 3.21 every 60 ticks
   against 6, 5.09, 4.32, 3.66, 3.11. The return's radius 8.8-11 at t=100 agrees with diffusion (about 11.6), not with "stays".
   Corrected: "generic smooth data in W diffuse; exact waves survive only for divisible data, among them all plane fronts along body diagonals."
2. FALSE without the later caveat: F3's "hence any number of successive impacts is survived". Correct only for one kind of carrier, each arriving after the last one has left, in clean vacuum (PROOFS T5 says this; REPORT point 2 "targets that are restored" does not).
   Own runs: two carriers at nearly the same time: no standing cell left in 69 of 500. Trains of 3 on one line at spacing 10 cells: destroyed in 3 of 24, because most carriers are sent straight back into the next one.

## B. Overclaims
3. "224 and 256 contact cases": counted several times. I rebuilt loop 9a with my own code: 928 runs, 224 contacts, 224 restored, 64 displaced: identical. But they are only 28 DISTINCT collisions (each counted 8 times: target phase with carrier phase, sign with phase).
   For the pair I find 128 distinct over 4 directions (120 back in place, 8 displaced); 256 counts sign and half period twice. The claim stands; write "28 (per direction) and 128 distinct collisions, all listed".
4. "Moves one diagonal cell every 4 ticks for ever (Lean)": the state returns with the OPPOSITE sign after 4 ticks; it recurs after 8 ticks and 2 cells. Lean and PROOFS T4 have the sign, REPORT and F2 do not.
5. "In a reversible law an arriving thing is never absorbed for ever" (REPORT 6, F5): T2 needs bounded width, finitely many reachable values and translation symmetry, and gives "something leaves or it grows", not "the arriving thing leaves". PROOFS has it right.
6. F7 "a small change of the released rule": W is on whole numbers, not mod q; uses S/d; is nonlinear; holds at about half the cells. "Binds": the pair is bound (3 < 4), the standing single cell is only a cell that its neighbours cannot excite, and the carrier is unbound in energy (REPORT says so).
   Corrected: "a different, nonlinear whole-number law with the wave rule's energy has a compact mover in two dimensions."
7. "Two values: no third case" holds for rules with equal response in all 2d directions (T1 states it; F4 and REPORT do not). W itself is outside the class.

## C. Lean
8. Compiles, standard axioms. `glider_forever` states exactly the carrier claim for W, d=2, on the whole plane. `energy_kept` is a one-line identity for one cell; no lattice energy, no reversibility. `no_capture`: injective map + finite set => periodic;
   translations, width, "arrives" and the application to W are on paper. REPORT labels these honestly. Collisions, T1, T3 and the relation to waves are not in Lean.

## D. OK (checked)
9. F1; T1 (both parts; also a simpler proof of the no-carrier theorem for every q); T2; T3 (i)-(iv); T4; the absolute form of T5; the E=11 mover exists. My own search (4x4 box, <=4 cells, E<=8) finds exactly one mover per diagonal. The self-criticism section is good.
10. Every one of my 112 contacts (28 per direction) turns the carrier (80 straight back, 32 by 90 degrees; none continues). So W has no reading by a carrier that goes on.

## E. Known (from memory)
11. E is the discrete Gaussian (solid-on-solid) model; "reflect if exact, else hold" is its microcanonical update, the whole-number relative of the Q2R Ising rule (Vichniac; Pomeau; Creutz) and of over-relaxation. Second-order reversible rules: Fredkin, Margolus. Movers in reversible automata are known
   in kind (Margolus, Miller, Fredkin). This particular carrier and its complete collision table may be new; not searched.

## F. W and the node rule: exact relation
Put on every link a_c(n) = x_t(n-c) - x_{t-1}(n). Then A = sum_c a_c(n) = S - 2d x_{t-1}(n), so both rules act at exactly the same cells (d | A). E_W = 1/2 sum a_c^2.
   d | A:      both    a_c -> A/d - a_{-c}
   otherwise:  node rule a_c -> a_c (passes);   W: a_c -> -a_{-c} (is reflected with changed sign).
"Changes nothing" thus means opposite things. The two agree at a non-divisible node only if a_c=-a_{-c} for all c, i.e. A=0, which is divisible: so they differ at EVERY such node. W is NOT the node rule with a constrained start.
W = [node map with the reflecting tie rule] + [start is a difference field]. The reflecting rule keeps that constraint; the node rule breaks it in one tick (checked: 50 ticks identity; defect 0 against 6.5). On the 10x10 torus difference fields fill 198 of 400 dimensions.
They coincide exactly on histories where every node is divisible (diagonal fronts, multiples of high powers of d).
| | W | node rule |
|---|---|---|
| state | 2 whole numbers per cell (differences only) | 2d per cell |
| sum A at a non-divisible node | changes sign: not conserved | conserved |
| generic long waves | diffuse, D=1/(2d) | sound 1/sqrt d, axis damping k^2/8 in hot d=2 background |
| diagonal fronts | exact, undamped | exact, undamped |
| 2^d families of rigidly moving plane sums | broken (gain) | kept in every state (unwanted) |
| line sums a_{+i}-a_{-i} | always 0 for finite objects: no information (gain) | extensive, unwanted |
| two uncoupled parity halves | yes | yes |
| energy | exact, positive, local; single lump costs >= d | exact, positive, local; a single number costs 1 |
| lone excitation | stands still (a lone link number would bounce on its link) | flies straight at speed 1 |
| bound matter | standing cells, pair with binding energy 1, compact movers of speed 1/4 per axis (d=2 only) | standing rings; free units; no bound mover known |
| after impact | target back, carrier deflected | ring destroyed, unit may pass unchanged |
| litter | any sparse +-1 cells stand for ever | units keep flying |
So the tie rule alone decides: "pass" keeps A and buys sound plus too many conserved sums; "reflect" loses A, and with it sound and the plane sums, and gains slow bound matter.
Obstruction for the node rule (short proof): a plane sum moves one plane per tick and a line sum stays on its line, so an object that stays compact with |V|_1 < 1 must have all plane sums zero, and one moving diagonally must have all line sums zero. Rings satisfy this; units do not.

## G. Verdict
Strongest surviving statement: W, d=2, is a reversible whole-number law with exact positive local energy, a compact mover (kernel-checked), and two standing objects that are restored after EVERY single impact of it (independently repeated, complete).
Strongest counterexample to "matter": overlapping or closely spaced impacts, the E=11 mover (return's own count: 18 of 135 change the cell for good) and litter; to "no waves": finding 1.
Most decisive next test: is the trade-off real? In the node map keep d | A as is and search all local, reversible, square-keeping, cube-symmetric tie rules, first those that also keep A (a_c -> a_c is one), for a compact object with |V|_1 < 1 and zero plane and line sums, d=2, energy <= 16,
   with the same sound test on the same law. One hit gives waves and slow bound matter in one law; none (complete to the stated energy) makes the trade-off a result.

## H. Not checked
Law K, rounded rule, d=3 and diamond searches, larger targets (sq2-sq4), 26 absorbed cases, defect and litter statistics, formation, record test, finite alphabet q=5, C programs, sealing times. The E=11 collision counts are quoted, not repeated (I only checked that this mover exists with E=11).
