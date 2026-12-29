# W1, third task: a thick body that holds together?
Start 13:19:20 UTC. Processor time 95 s for this task (219 of 420 in all). Read for it: M2/CROSS.md. Labels as before.

## Answers first
1. **Half of A exists: law F.** One-to-one, finitely many states per place, exact number, momentum and energy. In the plane a thick drop holds together by energy, and even forms by itself from scattered particles; the heat has a place to go. Held 50,000 steps at heat T=0.9; gone at T>=1.4.
2. **The other half fails, and not by accident:** the drop can't take up a push smaller than one unit per particle. It rests, or it moves at a whole speed; anything between splits into two drops. No round sound in the drop. So F is NOT matter with inertia.
3. **Why (theorem C, PROVED).** If the state is "place before, place now, plus any stores", a law exists only if for every present shape the energies at momentum M are the same list as at -M. **No heat store of any kind or size can repair a mismatch.** This sharpens my earlier no-go.
4. **B, stored bonds of limited stretch:** in 28.4 million energy tables there is none under which even a chain of 3 can always take up one unit of push (ALL CASES of the stated ranges).
5. So thick matter with inertia needs a state beyond "before, now, heat": numbers tied to the shape as in M2's rule R. There 3 or more bonds fail on momentum alone, again whatever the heat (PROVED below).

## The count test
**Theorem C.** Class: N particles at whole places; state (y,z,sigma), y = places before, z = places now, sigma = any stores whose own energy and momentum don't depend on the places; next state (z,z',sigma'); momentum sum(z-y) + momentum of stores; energy E(y,z)+energy of stores, with E(y,z)=E(z,y); finitely many states below each energy at given z. Every state allowed.
A one-to-one, onto law with exact momentum and energy exists **iff for every z: A_z(x,q) = A_z(1/x,q)**, where A_z = sum over y of x^(sum(z-y)) q^E(y,z).
*Proof.* The law maps the states with "now"=z one-to-one onto the states with "before"=z. Counted by momentum and energy, the first are A_z(x,q)H(x,q), the second A_z(1/x,q)H(x,q) with the same H of the stores (reverse the pair, E is symmetric). H has a first non-zero term, so it can be cancelled. Conversely equal finite numbers can be paired off (perhaps not locally). QED
- So extra heat, heat that carries momentum, or more heat cells make no difference. Only an energy E with this symmetry helps, or stores tied to the places.
- Whole-number springs pass (y -> 2z-y+F, F whole, sum F = 0). k=1/4 fails: control, fails in the test.
- Locality is NOT part of the test; passing it is necessary only.

## B. Non-linear bond energy
**B1. Stored bonds, stretch limited to L values, energy phi(before, now) per bond, symmetric, whole numbers in half units or "forbidden", heat allowed, bonds not opening, motion energy w^2/2.** All tables: L=2, values 0..40; L=3, 0..14; L=4, 0..3; L=5, 0..1. Bodies: path of 3, star of 3, star of 4, square.
| L | tables | pass on path of 3 | of these: one unit of push always has a state | pass on star 3 / star 4 / square |
|---|---|---|---|---|
| 2 | 5,167 | 85 | 0 | 83 / 83 / 83 |
| 3 | 5,386,591 | 785 | 0 | 723 / 721 / 721 |
| 4 | 8,717,049 | 2,241 | 0 | 387 / 369 / 369 |
| 5 | 14,316,139 | 2,229 | 0 | 251 / 211 / 211 |

The tables that pass are rigid somewhere: in some shape a push of one unit has no state at all. (Runs with smaller ranges came first and are contained in these.) M1 and Q escape by unlimited stretch; R by carriers tied to the shape. Not proved for all tables; bonds that open, other motion energies and energies of three or more particles at once were not searched.
**B2. No stored bonds: free pair energy phi(a,b)**, a,b = distance vector before and now, finite range, in the plane, small against the motion energy. Look at one unit mover, momentum +e or -e. Let f(a)=phi(a-e,a), phi0(a)=phi(a,a), g=f-phi0. The test says: for every shape the row sums and the column sums of the matrix g(z_i-z_j) are the same list.
- ALL CASES: g on the 8 nearest offsets, values 0..2 (6,561 tables), 702 shapes (up to 5 particles in 3x3, 4 in 4x3): exactly 105 pass, namely g even (81), or even plus one single one-sided offset (24).
- If g has this form in general (GUESS beyond the box; the rest is PROVED): f(a)=f(e-a) by symmetry, so f changes along a line in direction e only at one offset A and at -A; finite range forces A along e. Hence **a mover has no energy with neighbours beside its line; free is only phi0, the energy of pairs that move together** (and a head-on term in the same row).
- *PROVED for any number of particles in the energy term:* a local energy that free flight keeps exactly is a sum of separate energies, one for each velocity. (Let it fly: different velocities separate, so their common term is zero, and it was the same at the start.) That is the energy of law F.

## A. Law F
Square lattice, five kinds of particles: at rest, +x, +y, -x, -y; at most one of each kind per place. **Energy:** 1 per mover, -J per pair of neighbouring particles *of the same kind*, plus heat (five fields of whole numbers 0..15 per place, which themselves move one place per step, each its own way). 5 yes/no numbers and 5 heat numbers per place, so finitely many states.
**Step = collisions at fixed places, then flight.** Collisions, one after another in a fixed coloured order: (A) at one place (+x,-x) <-> (+y,-y); (B) on two neighbouring places, a head-on or parting pair <-> two at rest; (C) a resting particle and a mover on neighbouring places exchange kinds. Each is done only if the heat field at that place can pay or take the energy difference (stays in 0..15).
**Proof.** Each exchange undoes itself: the reverse needs the opposite amount, and the store returns to a value that was allowed; the energy difference depends only on the two places and their neighbours, which nobody else changes in the same colour. Flight is a shift; it keeps the energy of each kind and the heat. Number and momentum are kept by A, B, C. QED
**Checks.** ALL CASES two places x heat (1,024 x 16) x 13 exchanges in 6 random surroundings, 1,277,952: all undone by repeating, energy exact. Control without the range test: 28,256 wrong. Whole box 64x64: number, momentum, energy exact at every reading; 10,000 steps run back exactly to the start at T=0.7.
**Held by energy.** Taking a cold drop apart costs J per contact. Largest resting cluster, disc of 616 with thin vapour, J=2 (T = mean of the heat fields at the start, roughly):
| T | step 0 | 500 | 2,500 | 10,000 |
|---|---|---|---|---|
| 0.7 | 616 | 785 | 1,020 | 855 |
| 0.9 | 616 | 732 | 886 | 981 (1,092 at step 50,000) |
| 1.1 | 616 | 722 | 884 | 617 |
| 1.4 | 616 | 493 | 69 | 125 |
| 2.0 | 616 | 18 | 27 | 16 |
| control J=0, 0.9 | 616 | 12 | 9 | 8 |
| scattered start, 0.7 / 0.9 | 10 / 10 | 438 / 296 | 532 / 439 | 921 / 893 |

The limit fits the known value for this pair energy, 0.567 J = 1.13 (from memory). A bare cold disc shows nothing: without vapour no exchange happened at all in 200 steps up to T=1.4; it is frozen, not tested. That is why vapour was added.
This doesn't contradict theorem 6: the drop forms while heat leaves into the fields, in a finite box, and must in principle dissolve again after an enormous time.
**Push.** 250 units of momentum shot as a dense beam at a resting drop of 441, 6 runs each at T=0, 0.7, 0.9: centre shift after 2,000 steps 0.46, -0.05, 0.13 (spread 0.35; without push 0.15, 0.16, 0.10). Shift if the push had been taken up: about 725. **FAIL: the beam goes through.**
PROVED: particles bound in F all have one velocity v, so a bound drop of N has P = N v, v whole. A smaller push can't be carried by the whole drop.
Two kinds scattered (at rest and +x, 1,040 each): at step 15,000 two drops, 690 at rest and 303 moving at speed 1, and none at half speed. J=0: 7 and 14.
PROVED, if the long-run weights are even over all states with the same exact quantities (an assumption): the kinds don't notice each other's places at all, because the energy is a sum over kinds. So a drop with an inner spread of velocities, which sound and slow motion need, can't form in this class.
On the question from 1993: F has a dense and a thin phase, is reversible and keeps momentum. But its phases belong to single velocity kinds. Whether that counts as an answer there I can't judge; it isn't a liquid that flows.

## Numbers tied to the shape (rule R), 3 or more bonds
M2's wall 2 assumed no heat. **Heat doesn't help, PROVED:** numbers travel along bonds and carry momentum equal to their value; at a particle with d bonds the step is w = in_e + out_e for every bond e. Then sum out = d w - sum in, and momentum asks for sum out = sum in, so d w = 2 sum in. One single unit coming in needs w = 2/d, not whole for d >= 3. No successor, with any amount of heat. Momentum would have to go elsewhere at the branch, in units finer than one.

## What this leaves
| | thick | held by energy | takes up every small push, speed P/N | one-to-one, exact | finite states per place |
|---|---|---|---|---|---|
| chains (M1, Q), R | no | yes | yes, with M2's limits | yes | no (R: per particle) |
| snake sheet (THICK.md) | yes | yes, on paper; make/break not worked out | yes, sound along the snakes | yes | no |
| law F | yes | yes, tested | **no** | yes | yes |
GUESS: the clash is general for whole-number places: small pushes need a finer unit of momentum than one per particle; a shared energy between different velocities then breaks the count. Ways not closed: energies of three or more particles at once that mix velocities and still pass the count test; bonds that open during a push; momentum exact but speed equal to P/N only on average.

## By hand, assumed, limits
By hand: five speeds, fixed coloured order of exchanges (an inner clock), one heat field per kind of exchange, heat cap 15, J=2, vapour, random start; box closed on itself. The random start is ordinary chance at the beginning only. Order is not turned by mirror or rotation exactly.
Not tested: round sound in F, larger boxes, more seeds (each holding row is ONE run), exact heat at the end (T is the starting value). SHEET-10 announced smaller tables, SHEET-11 the larger ones; SHEET-11 was extended twice after first results and hashed again.
Files: L1.cpp, L1b.cpp, L2.py, F.c, outF.txt.
