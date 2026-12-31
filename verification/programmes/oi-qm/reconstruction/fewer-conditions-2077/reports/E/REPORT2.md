# E, second stage: T18's case division without representation theory
**No error found in T18.** Two small points: (a) with further numbers present, the coupling back to the joint local readings is minus the transposed one only up to positive scales; A5/A6 write equal scales. Harmless: Lean has arbitrary positive scales. (b) For d=4 the pair {i,j} can't be told from {k,l} by flips, and needn't be.

## Main Lean theorem (E2.lean `only_turns`, compiled, no sorry; propext, Classical.choice, Quot.sound)
Any finite index type in which every three indices have a fourth (d>=4; `fourth4` shows d=4 included, `fourth_fails3` d=3 not); any finite number of further numbers. G = set of generators that
- contains the turn part of each member (Laws.turns), is closed under sums, multiples and conjugation by 180-degree turns of either cell in any coordinate plane;
- has C*: these turns give the further numbers no sign (`chi`);
- has antisymmetric turn indices, and gives no negative second-order rate for (a, not b), (not a, b), (not a, not b) on the products e_i x e_k.
**Then every generator is a turn of cell 1 plus a turn of cell 2, plus motion of further numbers among themselves that no joint local reading feels.** So T18's "d>=4: no non-local law" AND "no further number couples" are one theorem. It covers both no-coupling and no-contact, stronger than asked.
`laws_turns`: the premises can be met (all pairs of turns). `order01`: probability and first-order rate really are 0, so second order must be >=0.

## Couplings T18 needs, and coverage (entries of a generator)
| coupling | flip type (cell 1, cell 2) | d>=4 | d=3 |
|---|---|---|---|
| Q: turn x boost | ij ; m | 0, Lean | size tied to R, paper + exact check |
| R: boost x turn | p ; kl | 0, Lean | as Q |
| P: turn x turn | ij ; kl | 0, Lean | 0, paper + exact check |
| h: correlations -> further | p ; m | 0, Lean | 0, paper + exact check |
| f, g: one-cell readings -> further | p ; - and - ; m | 0, Lean | 0, paper |
Separation lemmas in Lean, any index type: `one_two` (p against ij: also F: V -> antisymmetric matrices is 0), `zero_two`, `zero_one`, `one_one`. All Q/R/P/f/g/h separations go through them.

## Projection step (Lean `project`)
X -> (X + c sXs)/2 along any list of flips stays in G, keeps the chosen entry, removes every entry a flip tells apart. For generators written as entries over Rat.

## How the proof runs
1. Subtract the turns. 2. Project on Q_ijm; R, P, f, g, h and every Q_abk with k≠m vanish; on e_i x e_k the reading (a, not b) has second-order rate -(sum of squares of Q_i..)/4, so Q=0. 3. R mirrored. 4. h by (not a, not b), rate -sum h^2/4. 5. f, g likewise. 6. P: rate -(sum of squares)/4.
Difference from `turn_boost`/`turn_turn` in R0: those treat pure tensors A x w. Here all entries are treated together, so R0 isn't imported.

## d=3 (paper; formulas checked exactly in 45 cases, check2.py; NOT in Lean)
Axes i,j,p and k,l,m all different. Flips leave together: alpha=Q_ijm, beta=R_pkl, gamma=P_ijkl, eta=h_pm. On e_i x e_k the rates times 4 are -a^2+b^2-c^2 and a^2-b^2-c^2 (a,b,c = alpha,beta,gamma); on e_p x e_m, (not a, not b): -eta^2. So gamma=eta=0 and |alpha|=|beta|: reaction equals action, no representation theory. One sign for all: quarter turns carry any component to any other; two components with opposite signs would add up to a one-sided contact, excluded. A Lean attempt ran into the CPU limit with 5 open errors: E2-d3-UNFINISHED.txt, counts for nothing.

## Consequence for the first stage
T-E4 (action/reaction selects d=3) becomes elementary: project on an action entry Q_ijm; for d≠3 every reaction entry has another flip type and vanishes, so an action without reaction remains. (d=2: the only flip changes V and not the turn.) Paper; the separation for d>=4 is `one_two`.

## Links still missing between Lean and T18
1. First order: that a generator non-negative on products has exactly these entries (aut x aut, normalisation, centre fixed). Paper: A6 P2(a).
2. That connected compact laws have a set of generators with these closure properties, and that the couplings back are minus transposed up to scales (invariant inner product). Standard, paper.
3. From "generators are turns" to "laws are products of turns" (connectedness). Standard.
4. d=3: the formulas above, su(4), and that the body is exactly the density matrices. d=2: not touched.
Physical premises unchanged: connectedness and C* enter as closure under the flips without sign for further numbers.

CPU of this stage: Lean about 57 s of 60, other 0.03 s.
