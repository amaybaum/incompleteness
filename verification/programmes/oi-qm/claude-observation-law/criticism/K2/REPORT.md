# K2 on return I3. (FIRST.md sealed before returns/ was opened; programs my/f1-f9.py)

## A. False or decisive
1. FALSE (natural reading of point 4 (ii) and W7): "for d=2 the sign of a unit is not readable". Place: REPORT "Strongest obstruction (ii)", "Strongest counterexample", "Next test".
   The return's own "next test most likely to change the answer" has the answer YES. Node rule, d=2, six free units (port, start, value):
   +x (-1,0) -1; -x (1,0) -1; -y (1,0) +1; +y (1,0) -1; +x (1,0) -1; -y (2,3) +1; carrier v=+-1 at (-2,1) moving +x.
   (One tick later: -1 at (0,0)+x, -2 at (1,1)+y, +1 at (2,2)-y, carrier at (-1,1).) For BOTH signs the carrier leaves on its own row, on time, with its own value; the device ends in different, diverging
   configurations. Checked to t=200 with a second, independent code; it also works with the units started 12 ticks earlier. For v=+1 the carrier is unchanged at every node; for v=-1 its slot is empty for one tick, then refilled.
   Why n.py (0 of 5057) missed it: only five +-1 units (energy <=5); the example has energy 6. With values up to +-2, 69 of the first 2000 random devices already do it at exit.
   Corrected: "A value that is unchanged AT EVERY NODE leaves only its residue mod d. This is no bound on reading: disturb, copy and restore works in d=2 for the sign of a unit."
2. FALSE (headline): "A small internal object records a passing unit and leaves it unchanged", as support for the 1 / 0.69 / 0.08 bit test and for the causal-use test. Place: REPORT point 4, "Fixed test", "Causal use"; k.py.
   In exactly the k.py layout (ring m=1, unit +1 on the ring's row, even parity) the ring goes and the UNIT IS DESTROYED TOO: its slot is 0 from two ticks after contact, for S4 and S5. k.py never checks the carrier.
   Vacuum count, all lines, signs, parities: ring gone in 16 of 32; unit unchanged in 8 of these 16 for m=1 and m=3, in 16 of 16 for m=2. Sheet 3 R4 predicted "probe goes on exactly as without ring" for odd m too; this miss is not
   reported. Corrected: "with m=2 (energy 16) the unit is unchanged in every hit; the measured bits were obtained with a unit that is absorbed." The test must be rerun with m=2 and a check on the carrier.
3. FALSE as worded (W6): "four units, one on each cell, zero sums". One unit per cell cannot have zero sums and flies apart. Corrected: one per SIDE; two of opposite value on each of two opposite corners. PROOFS 6 has it right.

## B. Overclaims
4. "Recorder and memory" is not justified. It is a one-shot fuse: no reset shown inside, "record present" = ring absent = the ordinary state of the gas, "blank" = the rare metastable state. Lifetime 1/(4n): 250 ticks at 0.001, 25 at 0.01.
   The bits depend on the reading time: from the return's own formulas at n=0.001: .66 (t=28), .40 (100), .06 (500); at 0.01: .07, .003, 0. Corrected: "a prebuilt, single-use tripwire, read at tick 28 after a source 20 cells away".
5. "Without A: no effect" (130 of 768) is the selection criterion in k.py (f[0][0]==f[0][1]), not a control. Say how many layouts fail without A.
6. "Rings form from the gas (366 predicted, 330-397 seen)" counts instantaneous coincidences at beta=1.2, where PROOFS 7 itself says rings live under one tick. It is a test of the product law, not of formation of a memory.
7. Damping exp(-k^2 t/8), exp(-k^2 t/3): not properties of the rule. Need a hot background with S mod d uniform (p=1/d) and uncorrelated nodes; REPORT states only the second. General share f: (1/f-1)k^2/8 on axis, d=2. Measured: .12-.13 (sigma 2),
   .21 (sigma .35), about 2.2 in gas of .02 per port (ripple 64 cells: .43 left after half a period). So the clean sound and the working ring/straight units live in DIFFERENT states; no one state was shown with all of point 4.
8. Unwanted invariants undercharged. The "undamped planes" are 2^d families of exact integer conserved quantities, one per hyperplane, moving rigidly; plus one sum per lattice line per axis; plus two non-interacting parity halves. All are extensive in number and forbid
   ordinary relaxation (diagonal waves never decay in any state). They belong in "Additional assumptions", as conserved quantities.
9. Point 5 / W8: "no common limiting speed follows" is a non sequitur. Sound slower than the bound does not refute a limiting speed (a relativistic radiation fluid has 1/sqrt d). The "speed 1" bound is an octahedron with Euclidean radius 1/sqrt d on the body
   diagonal, equal to the sound speed there. Corrected: "the bound and the units are direction-dependent; no Lorentz-type symmetry of units and sound is shown."
10. Point 3 "sound in an integer world therefore needs a nonlinear step": the proof's own escapes (no translation symmetry, infinitely many components, wrap mod q) contradict "needs". Add "within finite-component, translation-invariant, exactly linear laws on Z".
11. Point 2 "energy of a region can be read only by reading every digit": holds for linear readings that determine the energy for ALL states and for a nondegenerate region; these conditions are missing in the headline. "Reading = back-action" is reciprocity of the
   Green function (U_t(A) symmetric), with the rest of the world known. PROOFS 3 rightly says it is no uncertainty relation; REPORT does not.

## C. Gaps
12. W2 "only mod q" is asserted, not proved, and false in d=1: the number of cells with x_t(i)-x_{t-1}(i-1) != 0 is an ordinary integer with an exact local balance (checked). For d>=2 it is true, by the no-carrier theorem: a real, finite-range,
   translation-invariant conserved density expands in characters, which the rule permutes; finite range forces finite orbits, hence only constants. Add d>=2 and this proof.
13. W4 is proved for invertible laws with |eigenvalue|=1; the statement says "nothing grows". True also without invertibility (all |lambda|<=1 on the torus -> Mahler measure 0 -> cyclotomic factors in monomials). Add.
14. Lean: compiles, standard axioms only. `local_balance` = the algebraic identity at one cell (no antisymmetric current, no lattice, no y=Dx). `node_energy` = energy only; not reversibility, S, streaming, ring or residue lemma.
   `no_one_way` never mentions B, the released rule or A: its two hypotheses are what remains after B=0, and the reduction is on paper only. Table entry "Lean (zero case)" -> "Lean (matrix lemma used in the zero case)".

## D. OK
15. W1 / PROOFS 2: proof correct for all q>=2, d>=2 (own proof found first; same idea). Diameter tends to infinity, but the support becomes sparse again at t=p^n.
16. W3: correct; own test 300/300. With uniformly random rest the learnt information is also equal, even for non-symmetric A (300/300).
17. PROOFS 4(a), 5, 6 (node conservation, planes, c^2=2/(2d+r), loss 4n, residue lemma as worded with "at every node"): checked, correct. d=3 damping 1/3, 1/12, 0 reproduced in mean field; d=2 loss rate reproduced.
18. Honest: failed guesses, void parts and the weakness of n.py are stated.

## E. Known (from memory, no search)
19. The node map S/d - a_{-c} is the scattering matrix of the transmission-line-matrix method (Johns, Beurle, 1971) and of lattice Boltzmann wave models with full over-relaxation (Chopard, Luthi, Droz). Integer-valued lattice gases: Boghosian, Yepez, Alexander, Margolus.
   Per-line momenta and too many invariants: HPP gas (Hardy, Pomeau, de Pazzis); spurious moving/staggered invariants: Zanetti and others. 1/sqrt d and damping proportional to (1/omega-1/2): standard. W4: Kronecker, Boyd, Lawton, Laurent.
   Reversible second-order rules: Fredkin, Margolus. Possibly new: the "act only if d divides S" rule with exact square energy, the residue lemma, the ring loss numbers. I cannot certify novelty.

## F. Fair comparison, node rule against released rule
| | released | node rule |
|---|---|---|
| cell state | 2 numbers mod q, finite | 2d UNBOUNDED integers, one per direction; no finite alphabet; bounded only by total energy |
| supplied order | neighbour sum | direction labels, streaming, "only if d divides S" (chosen to keep integers and energy), rest frame |
| energy | mod q | positive integer, exact, local (gain) |
| unwanted invariants | infinite quadratic family mod q | line sums, 2^d families of moving planes, two parity halves |
| interaction | none | yes (gain) |
| recording | reciprocal, linear | one-shot, prebuilt, timing supplied, short-lived in gas |
The gain is real but bought by infinite cell state plus a law selected for the wanted wave equation. It says nothing about the released rule.

## G. Verdict
Strongest surviving statement: released rule, d>=2, any q: no nonzero finite disturbance stays compact, moving or not (and hence no real-valued finite-range conserved density). Its strongest counterexamples lie just outside: d=1 gliders, wide beams, finite torus.
For the node rule: exact positive local energy with interaction, straight units and sound 1/sqrt d; strongest counterexample to its "observer" reading: finding 2 (carrier destroyed in the very test) and finding 4.
Most decisive next test: in gas at fixed nonzero density, one finite device that (a) starts from free units, (b) records, (c) returns to its ready state by itself, (d) leaves the carrier unchanged, checked; does its record lifetime grow with its size?
If lifetime stays below const/n for every size, the node rule has no memory and hence no observer. Minimal first step: rerun S4/S5 with m=2 and a carrier check.

## H. Not checked
Rounded, bond and "reflect" rules (b.py, c.py, T4), beams cut, S1/S3 in d=3, T1-T3, W1/X2 size runs, SHEET sealing times, novelty. No return program was rerun in full; d.py and k2.py were reused for finding 2. The smallest possible sign reader was not determined. One of my runs (f7) hit its time limit; its last case is missing.
