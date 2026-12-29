# M2: how far can one prove it impossible?
## Answers first
1. **No proof that ALL tests exclude each other.** But three small sets of tests do exclude each other (PROVED below), and a rule exists for a restricted
   part of the task on the line (PROVED, checked). So the general impossibility I was asked for is not established, and I doubt that it holds in that form.
2. **Theorem 1 (any dimension, already with 2 bound particles + 1 loose one).** One-to-one + kinetic energy a sum over particles + "in every step each particle moves by its
   velocity" + "every inner state of the cold body takes up the weakest push" is contradictory. At least one cold inner state always lets the push through.
   On the line, for a pair with bond lengths 1..L, a loss of exactly 1 out of L is reachable (flow computation, L=1..5; L=1: everything goes through).
3. **Theorem 2 (positive, line).** Drop only "each particle moves by its velocity in every step". Then a uniform one-to-one rule exists for any number of
   particles and groups, in the sector "all groups cold, one unit of momentum". Every cold shape takes up the push, centre error < 1 cell for ever.
4. **Theorem 3 (two or three dimensions, 3 loose particles suffice).** Weakest push, no energy-free marks, off-axis neighbours take up the push:
   in 2D no such rule is up-down symmetric. In 3D there is none at all, symmetric or not, if three directions out of each other's reach can be pushed.
   Reason: a whole number J would have to be -1/2. Ways out: one two-valued mark without energy, a rule tied to even/odd cells, or no off-axis reaction of loose particles.
   For bodies the same count says: the number of cold inner shapes (rows fixed) must be even.
5. Not decided: many units of momentum at once, heat, breaking, partly overlapping groups. Theorem 2 covers none of these.

## Common assumptions
One rule F, same everywhere (commutes with translations), injective on its legal states, finite reach. Momentum integer, exact. Energy = bond energy + sum k(v_i) + heat,
heat >= 0, k(0)=0, k(v) >= |v|k(1) > 0 (true for v^2/2). Far-apart parts evolve on their own; loose particle: rest, or one cell per step for v=1.
"Weakest push": loose particle with v=1 (along x), everything else cold and at rest. Total energy U_cold+k(1), momentum 1. Hence as long as the bond energy is
not below the cold value: exactly ONE particle holds v=1 (the "token"), all others 0, heat 0. The transfer is then elastic by force, not by choice.
For N >= 3 also assumed: the N+1 particles cannot split into two separate parts with total energy <= U_cold(N) other than body + single. (For N=2 automatic.)
If the loose particle gets into the well and frees heat, those bound states are finitely many (mod translation); they are allowed in the proofs.

## Theorem 1, proof
D = set of cold shapes (rows fixed, x-positions mod translation), finite because bound; g=|D|. "Step = velocity": the holder i of the token moves one cell, so the state
(x,i) is legal for the freely moving body only if x and x+e_i are in D.
Look at the states with the loose particle A behind the body at distance d <= n (n large, d measured to body particle 1); a finite set mod translation.
F maps the region "A behind" into itself if every push is taken up (nothing leaves except a body that moves away from a resting A).
- Entering per step: A holds the token, d goes n+1 -> n, body in any of its shapes: g states.
- Leaving per step: A at rest, body particle 1 holds the token and steps, d goes n -> n+1: #{x in D : x+e_1 in D} <= g-1, because repeated e_1-steps leave the finite set D.
F injective and L the finite set: |L| >= |F(L) in L| + |F(outside) in L| = |L| - leaving + entering, so entering <= leaving, i.e. g <= g-1: false. QED (injective is enough here.)
If particles may change places (A joins, another stays behind) add up the counts over all assignments with the same rows that react; every summand has the same defect.
On the line this cannot happen as long as the order is kept.
**Marks do not help if they depend only on the particle's velocity** (m0 marks at rest, m1 moving): both sides get the same factor m1*m0^N.
Without "step = velocity" the count reads: (number of moving-body states) >= N*(number of resting states), if the moving body has mean speed 1/N.
| Assumption dropped | What happens | Smallest example |
|---|---|---|
| step = velocity | rule exists, equality g1=N*g0 is met exactly | pair, Theorem 2 |
| every inner state reacts | counting permits it with 1 of L states failing | pair, L=2, CALCULATED flow |
| elastic hit (a bound token costs less than a free one, rest becomes 1 heat unit on one of 2 owners) | moving states double; "all pushes taken up, no exit forward" fits only for L=2 | pair, L=2, flow |
| body reacts only to p >= 2 | a rest energy k(2)-2k(1) > 0 becomes heat, the count no longer forbids it | pair, 4L-4 >= 2L |
| one-to-one | trivial (merge states) | |
| finite D (held) | g infinite, no contradiction | |
Consequence: with exact additive energy and step = velocity the weakest hit must either sometimes go through or warm the body.

## Theorem 2, rule and proof (line)
Reach S >= 7. Every pair at distance 1..S has bond energy -e (so ALL pairs of a cold group are bonded, 2..S+1 particles; taking off one costs at least e(N-1)).
Legal: groups of span <= S, gaps between groups >= S+1, one token anywhere. No labels: groups are read off the distances. The holder i does, in this order:
 (B) right neighbour at distance 1 or S+1: hand the token to it, nobody moves;
 (C) i is last of its group and the group has span S: the whole group moves one cell, token to the group's first particle;
 (A) otherwise i moves one cell.
One-to-one: after (A) the holder has its left neighbour neither at 1 nor at S+1, and is not "first of a group with span S" (before the step the span would have been S+1).
After (B) the holder has its left neighbour at 1 or S+1. After (C) the holder is first of a group with span S and its left neighbour is >= S+2 away or absent.
The three images are disjoint, exhaust the legal states, and each case is undone uniquely. Bond energy never changes (spans stay <= S, gaps >= S+1), token kept: exact.
In every step (sum of all positions) + (index of the holder in line) - time is constant: A:+1,0; B:0,+1; C:+N,-(N-1). So the centre moves at 1/N with error <= (N-1)/N.
A push from behind always arrives by (B) at distance S+1, whatever the shape: always taken up; the same for group on group. QED
Checks: every state in windows of 11-14 cells, N=3..5, S=2,3 (426/1972/1576/3270 states): one-to-one, nothing unreached, invariant exact; control with one changed entry fails.
All 127 cold shapes N=2..8, S=7: 127 pushed on. 10,000 steps, N=2,5,8: error 0.5/0.8/0.875; control without (C)'s motion: error 714/1143/1250.
Worth: momentum is here NOT the sum of the steps (steps are 0, 1 or N), so the speed is a result. Energy is k(1) for every N, not P^2/2N: exact, but not Newton's kinetic
energy of the whole; the difference sits in inner motion. In (B) the token goes to a neighbour; in (C) it goes over the bond last-first (length <= S) and N particles move at once:
if "neighbour by neighbour" means nearest in line, (C) fails that test for N >= 3. For N=2 it passes.

## Theorem 3, proof (three loose particles)
Extra assumptions: in this sector positions change only along x; a loose resting particle B in reach sideways (offset w) always takes up the push of A
coming from behind, and A never gets past it, forwards or backwards in time (else: transparent, no claim); every legal state has exactly one predecessor (stronger than
injective, needed here); no energy-free marks, so a resting single has one state.
B at offset w1, C at offset w2, both in reach of A, not in reach of each other. p=x_B-x_A, q=x_C-x_A. Region "A behind both"; it is closed.
Let J_B = (sum of A's steps over all two-particle token states of A,B with p<=K) - (number of resting positions p<=K). For K beyond the reach J_B no longer changes
(new p: A steps 1, minus 1 position). J_B is an INTEGER. Same for J_C.
Count for the finite box p,q <= n, with K=n/2, h=n-K: entering = leaving, whatever happens inside:
- sources p<=K, q near n: A's steps bring in sum(A's steps), C's token carries out one per resting position: J_B. Likewise J_C for q<=K, p near n.
- sources p,q>K (all free): A enters with max(p,q)=n+1: (h+1)^2-h^2 = 2h+1; B carries out h, C carries out h: +1.
So **J_B + J_C = -1**, whatever happens where all three are close.
2D: offsets +s and -s, mirror symmetry gives J_B=J_C, 2J=-1: impossible.
3D: three offsets, each in reach, pairwise out of reach (e.g. three corners (s,s),(s,-s),(-s,s) of a square reach; or 120 degrees apart for a round one):
J1+J2=J2+J3=J1+J3=-1, so J1=-1/2: impossible without any symmetry assumption. QED
With m0 marks at rest and m1 on a moving particle: J=-m0*m1/2, so an even number of marks is needed. For bodies as targets, all pushes taken up, g_B, g_C cold shapes:
(all pushes taken up means that a freely moving body C crosses a cut g_C times per step in total, as in Theorem 1 with equality; put this factor into the lines above)
g_C*J_B+g_B*J_C=-g_B*g_C, hence (mirror pair in 2D, triple in 3D) J=-g/2: g must be even. A cold body with an odd number of shapes for given rows is excluded there.
Checks (R=2, near zones p,q <= 2,3,5,7, every permitted near rule at once by perfect matching): wall types "hand over, nobody moves" (J=-1) and "hand over, both move" (J=0).
(-1,-1): exactly one state too few; (0,0): exactly one too many; (-1,0) and (0,-1): perfect matching exists. Two-valued token mark choosing the type, mirror symmetric: exists.
| Assumption dropped | Result |
|---|---|
| up-down symmetry (2D) | this obstruction vanishes: hand up = type 0, hand down = type + (matching found for 3 particles; more particles open). Does not help in 3D |
| no marks | one energy-free bit is enough for the count |
| same rule at every cell | even spatial period: count allows it (J summed over two cells = -1 each); GUESS that a rule results |
| (period in time only) | does not help if the legal states are the same at all times: the count holds in every single step |
| loose particles react sideways | then only bodies count; g even is required, N=2 with an even number of lengths passes the count |

## Open
- Whether a 2D rule for any number of particles exists with chirality or a mark. I have only the three-particle count and matching.
- Several tokens, heat, breaking by a strong hit, groups that overlap partly (chains longer than S). Theorem 2's legal states leave them out by hand.
- Whether (C) can be replaced by a rule with nearest-neighbour bonds only. For a chain of 3 with lengths 1..2 and all 12 (shape, holder) states a permutation with every cycle at mean
  speed 1/3 exists (found by search); for lengths 1..3 the search was stopped after 400,000 nodes: no statement. Its embedding for any N is open. An own attempt gets stuck where two neighbouring
  bonds are both fully stretched.
## Put in by hand
Order of cases B, C, A; reach S; legal states (cold, fully bonded groups, gaps > S); token = the unit of v; one push at a time. Theorem 2 uses no clock, no coins, no marks, no waste.
Assumed: flat fixed lattice, whole-number velocities, exact energy, additive k, finitely many shapes, one top speed for tokens. Not assumed: finitely many states in total, equilibrium, linearity.
## Failure noted
First search for a pair rule (u.py, T4) gave perfect matchings, but these contained states that hold momentum near a resting loose particle and never move. Not a pass; Theorem 2 replaces it.
A single-step count also shows: chain of 3, lengths 1..2, step = velocity: shape (1,2) has 2 ways in, 1 way out, so not even all shapes can move.
Programs: t.py (flows), u.py (T4, T5), v.py (Theorem 2 and 3 checks). SHEET-1, SHEET-2 hashed before the programs. Processor time 2.5 s of 90 s.
