# M1: a rule for matter with inertia, held by energy

## 1. Answer
A rule was found that is one-to-one, exact in energy and momentum for ANY number of particles in the plane, and whose cold bodies (chains bent as "stairs",
any length) are held by energy, take up every push, hand it on one bond per step, move on with speed P/N exactly, survive weak hits and break under strong ones.
It has **two real shortcomings** and one arguable point:
- **F1. No strict fixed distance.** Speeds have no upper limit, so a bond can be stretched arbitrarily far while it still pulls. Bonds open and close only at
  stretch <= 12 per direction. Hits of speed 4..12 (end) or 7..12 (inside) break the body; faster hits (>= 13) mostly do NOT.
- **F2. Bodies are chains only** (at most two bonds per particle). No sheets, no stars, no cold closed loops. With whole-number places this is forced for this class (3.6).
- **A1. A bond is a stored fact** (hooks), not read off from distance. It costs energy, is shared by a pair, is changed by the rule, names no body, but a strict judge may call it a label.

## 2. The rule (complete)
**Particle:** previous place y and present place z (two whole numbers each), heat h = 0,1,2.. in quarter units (owner: the particle), one front hook, one back hook.
**Bond** (i->j, kind t = x or y): front hook of i joined to back hook of j. Rest vector a_t = 5 along t. A pair has at most one bond.
Velocity w = z-y. Stretch now s = z_j-z_i-a_t; stretch before s' = y_j-y_i-a_t.
**Energy** E = sum |w|^2/2 + sum over bonds (s.s'/2 - D) + sum h/4, with D = 9/4. **Momentum** P = sum w.
Bond force at frozen z: +s on i, -s on j; F_i = sum over the bonds of i.
**One step = C, then B, then H.** No clock, no sublattice, no coins, no order among particles.
- **C (contact), z frozen.** On every site holding exactly two particles i,j not bonded to each other, for each direction c separately:
  q = 2(w_i-w_j)_c + (F_i-F_j)_c; if q is even, add q/2 to y_i,c and subtract it from y_j,c (they swap mean velocities); if odd, nothing.
- **B (bonds open/close), z frozen.** A *candidate* is (t,i,j) with: i and j alone on their sites; s not 0, |s_x|,|s_y| <= 12, s_t >= 0; no particle at z_i-d nor at z_j+d (d = z_j-z_i).
  Treat classes (t,s) one after the other in the fixed order t, s_x, s_y; all candidates of a class at once. For one candidate: skip it if i's front hook or j's back hook is
  taken by another bond, or if j->i is bonded. Else c = t if s_t >= |other component|, otherwise the other direction; sg = sign of s_c;
  Q = 2(w_i-w_j)_c + (F_i-F_j)_c with this bond's own force left out; U = 2 s.s' - 4D (quarter units). "Parting" means sg*Q < 0.
  Two links join an open and a closed state (z frozen, everything else the same):
  - plain: closed(Q,h) <-> open(Q, h+U), if parting(Q), U >= 0, h >= 0.
  - braked: closed(Q,h) <-> open(Q+4sg, h+W), W = U(closed) - 2sg*Q - 4, if parting(Q+4sg), W >= 0, h >= 0; in the open state y_i,c is less by sg, y_j,c more by sg.
    Used only if NEITHER of its two states has a plain link.
  The state goes to its partner if it has one, else stays.
- **H (move).** (y,z) -> (z, 2z - y + F(z)), all particles together.

## 3. Proofs (PROVED unless marked)
**3.1 One-to-one, any number of particles.** H: from (z,z') recover y = 2z-z'+F(z); hooks are untouched. C and B change only y, h and hooks, never z. C: who is paired is read from z and hooks, both
unchanged by C; F does not contain y; q -> -q, so C undoes itself, and different sites share no particle. B: "candidate" is read from z only. Two candidates of one class share no particle
(same tail and same d gives the same head, sites being single; a chain i->j->k with equal d is excluded). One flip reads other particles only through z and through hooks of i and j themselves.
So flips of one class do not disturb each other. The linking is symmetric: every state has at most one plain link, at most one braked link (closed state: Q+4sg; open state: Q-4sg), and a braked link counts only
if both states lack a plain one. Hence each flip undoes itself; B = finitely many self-undoing maps in a row. Inverse step: H^-1, classes in reverse order, C. The rule never uses the listing of particles.
**3.2 Energy and momentum, for any number, locally.** H: w' = w+F, z'-y = w+w'. Change of |w|^2/2 summed = sum_i F_i.(z'_i-y_i)/2 = bond by bond -s.(s_next - s')/2, exactly minus the change of
s.s'/2. So it balances for each bond separately. C, B at frozen z: moving e from y_j,c to y_i,c changes E by e^2 - e q/2 (all neighbouring bonds included, they are linear in y). C has e = q/2: zero.
B: motion energy of the pair is Q^2/16, so the braked link releases -sg*Q/2 - 1, plus U/4: that is W/4, put into h_i. Momentum: forces and shifts are opposite in pairs.
**3.3 Held by energy.** For a chain of N, with link quantities l = s+w_i, m = s'-w_i (i the tail): sum|w|^2/2 + sum s.s'/2 = [ sum(|l|^2+|m|^2) + |w_1|^2 + |w_N|^2 ]/4 >= 0
(multiply out: |l|^2+|m|^2 = 2s.s' + |w_i|^2+|w_j|^2). Zero forces w = 0, then s = 0: the cold body is unique, "whatever its inner state" is one state per shape.
Velocities enter s,s' only by differences, so E(chain) = P^2/2N + (same form with w-P/N) - (N-1)D >= P^2/2N - (N-1)D. **This is the inertia law; heat and bond energy do not add to inertia.**
A closed loop has stretches adding up to -(5a,5b), a+b = N, so stretch energy >= 25(a^2+b^2)/2N >= 6.25N > ND: never cold. So every way of parting a cold body costs at least D per opened bond.
Breaking by a particle of speed v needs v^2(1-1/(N+1))/2 >= D: **impossible for v = 1, 2, every N, every later time.**
(Nor can a bond be traded for another: closing needs heat > 0 because U, W are odd numbers, never 0, and there is no heat before the first opening.)
**3.4 Rest reacts.** Cold body, w = F = 0; a loose particle lands with speed v on a site of the body: q = 2v, always even; it stops, the hit particle gets v. Every size, shape, place, direction, v.
(It must land exactly on a site; a fast one can step over. Vibrating bodies: odd q lets it pass.)
**3.5 Push travels, motion.** While no bond changes only H acts: z'_i depends on i and its bonded neighbours, so the front goes one bond per step. sum(z'-z) = P, so the centre moves by exactly P/N each step,
error 0. (As warned, this is an identity since w is the last displacement; the content is 3.3, 3.4 and: adding a common velocity V gives a solution again, mass N.)
Record, 4 on a line hit by speed 1: 0 5 10 15 | 1 5 10 15 | 1 6 10 15 | 1 6 11 15 | 1 6 11 16 | 1 6 11 17 | 1 6 12 17 | ... : one particle steps at a time, the front turns at the end.
**3.6 Why chains (for a class).** Class: H as above with springs of whole-number strength k>=1, whole-number places, unit mass, x and y not mixed, any bond graph. Bounded inner motion needs all numbers k*lambda of
the graph < 4 (lambda: values of the difference form sum(x_i-x_j)^2/sum x^2). A particle with d bonds gives lambda >= d+1 (test: d at it, -1 at its neighbours). So d >= 4 grows exponentially, energy without lower
bound; d = 3 is borderline or worse; loops of even length have exactly 4 (zigzag growing at zero cost). Chains: lambda = 4 sin^2 < 4. Proofs 3.1, 3.2 for H hold for real places and any k;
sheets would then be stable for k < 1/2. Bond flips and heat for that case were NOT worked out.
**3.7 Break thresholds, first step** (candidate assumed admitted): outward end hit s=v, s'=0, Q=-2v, W = 4v-13 >= 0: v >= 4. Inner hit, stretched side: Q=-v, W = 2v-13 >= 0: v >= 7. Energy alone would allow v = 3.

## 4. Tests
| Test | Result | Control |
|---|---|---|
| One-to-one | PASS: proof. ALL CASES: 652,680 states of 2 on a line, all images different; inverse undoes rule and rule undoes inverse on 1,648,350 states (2, plane; grid) and 5,402,250 (3, line; grid) | clause "neither has a plain link" dropped: 646,968 images of 652,680 |
| Energy, momentum | PASS: proof. CALCULATED: 7,200 steps, hot crowds up to 40, >6,000 bond changes, 0 errors; list order and common velocity don't matter | one heat entry +1: 338 wrong steps of 3,600; force entry changed: 3,480 wrong |
| Held by energy | PASS: proof, >= D per bond | D=0: opens under every push, v=1..12 except some at v=5 (all stairs of 2-4, all places, 4 sides) |
| Rest reacts | PASS: proof; ALL CASES 2..8 particles, all 254 stairs, every place, 4 sides, v=1..12 | |
| Push travels | PASS, one bond per step until a bond changes (0 exceptions for v<=9; v=10 the struck particle itself flies past its neighbour, spacing is 5, and hits the next) | |
| Motion | PASS: 40 runs of 10,000 steps, N=2,3,5,8,30, push 0..3: error 0, bonds unchanged, distortion never above the push | no push: nothing moves |
| Strong hit | PARTLY: v<=3 never (followed 60 steps; v<=2 proved for ever); end v=4..12 breaks (v=5 not always); v=7..12 breaks at every place, inside too (12 exceptions, all v=10, among 43,008 hits); v>=13 mostly not | |
| Same rule | PASS for body, loose particles, fragments. Point A1 | |
| Fixed distance | FAIL strictly (F1). True below any given total energy, with a range that grows with energy and N | |

## 5. Ideas dropped, and why
1. Velocities with bond lengths 1..m and exact swaps at the limits: counting fails for (short, long) neighbours: 2 states in, 1 state out for the same energy and momentum. This is excluded item (ii) again; cured by letting bonds
   stretch softly (energy s.s'/2) with y kept as second place.
2. First version (hooks in 4 directions, D=2): (a) window 4: hits of speed >=5 never broke it; (b) zero-cost ties: cold body caught cold particles and lost its own bond at v=1; cured by D=9/4, which makes U and W never 0
   (cold particles then never bind); (c) square loops grew without end: side 505 after 1,000 steps at push 1. Cured by one front and one back hook.
3. A first image count seemed to show clashes; the key was incomplete (fault in the test, recorded in SHEET-3).

## 6. Open
- Strict locality. A true top speed is needed; common-velocity symmetry then has to go. Refusing single kicks spoils the bond-by-bond balance of 3.2. GUESS: this is the main obstacle left.
- Two-dimensional pieces of matter (3.6); breaking exactly when energy suffices (v = 3; more braked links would be needed).
- Whether a rule can do without stored bonds. GUESS: then heat must record how a pair arrived, and cold bodies lose the one-to-one property.
- Nothing damps the inner motion; heat is only produced when bonds open and only used when they close. Large energy densities were not studied.

## 7. Put in by hand
Rest length 5, D=9/4, window 12, unit spring, unit mass; rest vectors along x and y (hence bodies are stairs up-right only: no full turn or mirror symmetry); fixed order of the bond classes inside a step; heat goes to the tail particle;
hooks; "alone on site" conditions; brake of one unit. Used: whole-number places, but unlimited places and speeds (infinitely many states). Not used: clock, sublattice, chance, equilibrium, quantum theory.
Programs: rule.h (rule and inverse), t1, t1c (one-to-one), t2 (crowds), t3 (hits), t4 (10,000 steps, t4.out), t5 (trace), t6 with old/r.h (square loop). Sheets SHEET-1..7 with hashes. Processor 128 of 140 s.
