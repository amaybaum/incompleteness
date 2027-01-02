# W1 report: one law for matter, signals, records?
Start 12:57:59 UTC, 2026-12-29. Processor time 98.3 of 100 s. Labels: PROVED / ALL CASES / CALCULATED / GUESS.

## Answers first
1. Plain F4 can never have exact energy (theorem 1), and one step isn't limited to a fixed distance (speed unlimited). F1 without heat dies on the strong-hit test (theorem 2).
2. F4 has an exact core: if the bond force is exactly "stretch" (no rounding) and nobody has more than 2 bonds, a chain only passes 2N whole numbers round a ring (theorem 3). Adding bond bits and local heat >= 0 (that is F2) gives **rule Q**: one-to-one, exact momentum and exact energy bounded below, for any number of particles, on a line or in a plane (theorems 4, 5; PROVED).
3. From ONE law (Q) and ONE start (all heat 0, everything at rest except a kicked train), in ONE run: wave in chain A -> body leaves A whole and moving -> hits a far chain B -> wave in B. Found in 7 of 200 starts on a line (CALCULATED; controls 0). The trace in a chain never fades.
4. Not reached: a fixed distance for all action; breaking of a pair by a hit; a body that lasts out of a random gas; sheets in the plane; anything that protects a record. So this is NOT yet the wanted law.

## Rule Q (exact)
Whole-number positions x_i (vector); p_i = x_i(t+1)-x_i(t); heat H_i >= 0 with owner i; a bond bit for each ordered pair (i,j) and type (offset a along +x, or +y in the plane). Stretch e = x_j-x_i-a, e+ = same one step later. V = e.e+ - w^2. Step = first T, then M.
- **T (make/break).** (i,j) is a candidate iff exactly one of e, e+ lies in the box |.|<=w. A particle in two candidates blocks both. Bonded and H_i+V>=0: remove bond, H_i += V. Unbonded, both with fewer than 2 bonds, H_i-V>=0: make bond, H_i -= V.
- **M (move).** For each bond p_i += e+, p_j -= e+; then x moves by p. Unbonded particles do nothing to one another.
- 2E = sum p^2 + sum_bonds V + sum H. Each bond is worth w^2 (in 2E). Q' = same, but candidate iff not both in the w-box and both in the 3w-box. Runs use a=100, w=30.

## Families
| | exact rule | added | what would kill it | on paper |
|---|---|---|---|---|
| F1 | pair passes d with d^2-ud+DV=0, u=p_i-p_j; else swap | turn order | fast hit can't pay a step | dead without heat: theorem 2 |
| F2 | rule Q | bond bits, heat, max 2 bonds, fixed offsets | action beyond a fixed distance | alive, fails "fixed distance" |
| F3 | contact at fixed distance, swap or heat | heat, inner "bound" bit | "turn back at the edge if you can't pay" isn't one-to-one once steps exceed 1 (e and u -> -u may differ in "next step leaves") | open; the T-step of Q is its harmless part (no momentum passed) |
| F4 | x+ = 2x-x- + rounded pair force | resolution, step | exact energy | dead for exact energy: theorem 1 |
## Proofs
**Theorem 1 (class: two equal particles, x_i+ = 2x_i-x_i- +- F(r), F not identically 0, F=0 for |r|>rho, all whole-number momenta allowed; no heat).** Any conserved quantity that for distant particles depends only on relative momentum u, g(u), satisfies g(u)=g(u+2F(s)) for all large u, for every s with F(s)!=0. So energy growing with |u| can't be exact. *Proof.* Take u > rho+|s|+2|F(s)|. Start at r=s-u: no force, next r=s; kick makes the relative momentum u+2F(s); next r=s+u+2F(s), out of range on the other side. Before and after only g counts. QED. Ways out: heat, a speed limit, or bond bits.
**Theorem 2 (class F1: line, energy p^2/2 each, whole-number momenta, two-body step with potential change DV!=0, no heat).** A paying step exists only if |u| <= |DV|+1. *Proof.* Momentum d passed: u'=u-2d and u^2-u'^2=4DV, so ((u-u')/2)((u+u')/2)=DV with whole factors k, DV/k; u=k+DV/k. QED. A faster particle can neither enter nor leave a bond: strong hits never break it.
**Theorem 3 (ring).** Cold path 1..N, u_k = x_k minus rest place, no bond changes. Put R_k(t)=u_k(t+1)-u_{k+1}(t), L_k(t)=u_{k+1}(t+1)-u_k(t). From u_k(t+2)=u_{k-1}(t+1)+u_{k+1}(t+1)-u_k(t) and, at the end, u_1(t+2)=u_1(t+1)+u_2(t+1)-u_1(t): R_k(t+1)=R_{k-1}(t), L_k(t+1)=L_{k+1}(t), p_1(t+1)=L_1(t), R_1(t+1)=p_1(t), and likewise at N. So the 2N numbers (p_1,R_1..R_{N-1},p_N,L_{N-1}..L_1) move one place per step round a ring. Hence: signals run exactly one bond per step without spreading; the inner pattern returns exactly after 2N steps and never fades; the body never cools; the centre moves exactly P/N (identity) while each particle's distance from it stays bounded for ever. In the plane each component does this separately, for bent chains too.
**Theorem 4 (Q and Q' one-to-one, exact).** *T is its own inverse:* candidates, blocks and V depend only on (x(t),x(t+1)), which T leaves alone; each particle is in at most one unblocked candidate, so H_i and bond counts change independently. Bond removed: afterwards both have fewer than 2 bonds and H_i-V = old H_i >= 0, so T restores it; the other way is the same. *M has an inverse:* the forces depend only on the middle position. *Momentum:* T keeps p, M passes equal and opposite amounts. *Energy, T:* by construction. *Energy, M:* change of sum p^2 = sum_bonds e+.[(p_i+p_i')-(p_j+p_j')]; change of sum e.e+ is e+.(e++ - e) = e+.[(p_j'-p_i')+(p_j-p_i)]; they cancel bond by bond. *Time reversal:* exchanging x(t) and x(t+1) turns the law into its inverse. *Boosts x_i -> x_i+vt+c* are an exact symmetry. No labels of membership are used; renaming particles changes nothing. QED
**Theorem 5 (binding and inertia).** In every state 2E >= P^2/N - w^2*(number of bonds), N = all particles. *Proof.* 2 sum p^2 + 2 sum e.e+ = sum_bonds[(p_i-e)^2+(p_j+e)^2] + sum_i(2-deg_i)p_i^2, true for any bond graph (e+ - e = p_j-p_i). With deg<=2 these are 2N squares whose bases (p_i counted 2-deg_i times) sum to 2P; Cauchy gives >= 2P^2/N. H>=0. QED.
Consequences: (a) taking apart a cold body costs at least w^2 per bond, whichever way; with bond energy 0 it costs nothing. (b) The lowest energy at momentum P of a bound chain is P^2/2N minus binding: its inertia is N. (c) A resting cold body kicked by d on any particle never loses a bond, ever, if d^2(1-1/N) < w^2. (d) More than 2 bonds: a body holding a particle with 3 bonds has a vibration at or beyond the limit 4 where this step rule stops being stable (largest Laplacian value >= largest bond number + 1); so unit springs give no sheets (whole-number forces can't be weaker than 1).
**Theorem 6 (nothing gathers for good alone).** One-to-one law with boost and shift symmetry; N particles alone. If from some time on the inner state (relative places, moves, heat, bonds) stays in a finite set, then it is periodic, in the past as well. *Proof.* A one-to-one map inside a finite set on the forward orbit is a cycle; the state before is unique. QED. In Q bounded shape means bounded inner state (heat is bounded by the exact inner energy). So particles that came from far apart never form one lasting body unless something leaves for good. By time reversal, "a hit knocks a cold body into pieces" and "pieces build that cold body and throw one out" are the same runs.
**Two exact silences in Q.** (i) From a cold start, unbonded particles act on each other only when a pair enters the box: a wave that never brings a chain's end that near does exactly nothing to the body. (ii) A body in which everyone has 2 bonds, at rest (closed square in the plane), neither feels nor affects any loose particle: all make-conditions fail and nothing else acts between unbonded particles.

## Checks
- ALL CASES: 3 particles, a=2, w=1, places -2..2, p -1..1, H 0..1, 30 bond sets: 162,000 states, images all different, inverse right, E and P exact. Controls: heat not updated -> E wrong 8,880 times and not one-to-one; block rule dropped -> not one-to-one. (Dropping the 2-bond limit does NOT spoil one-to-one; my sheet had that control wrong. It protects the energy bound.)
- ALL CASES N=2..8, every particle, |d| in {1,30}: no break, stretch never above d.
- Bound of theorem 5 on 1,440,660 states of random runs: 0 violations; with 2P^2/N instead: 367,800.
- CALCULATED, rule Q, 400 steps, all heat 0; sample run-backs exact (not done for the loose-particle row, the lasting-pair part and the trace):

| | result | controls |
|---|---|---|
| wave -> body (1 to 4 particles), single kick | pushed: 0 of 800; joined for a while, then given back, or still joined | |
| wave -> body, trains of 1-6 kicks | whole, apart and moving in 59, 51, 48, 45 of 480 (none for 1 kick) | no wave 0; bonding off 0 |
| same with heat 300, 900 on everyone | 20-117 of 480, but the body is changed in 294-426 of 480 (cold: 51-84) | no wave 0 |
| body -> chain | body whole and turned/slowed, chain carries a wave: 38-43 of 115 | bonding off 0 |
| loose particle -> resting body N=2..8 | pushed and whole: 26-42 of 129 for every N | bonding off 0 |
| plane, loose particle -> L of 4 | pushed and whole: 2,188 of 18,297 (2,101 in both directions) | closed square: 0 |
| hit breaks | N=3 from d=57, N=4 from d=52 (bound 34.6, 33.5); pair: never in 4,100 shots | none below the bound |
| gas, 10x60, line | 62 bonds at step 100, one pair at 2,000, no lasting pair by 20,000 (warm: none either) | bonding off 0 |
| broken-up triple turned round | pieces -> cold triple + thrown-out particle, whole 10,000 steps later | |
| trace in the chain | 42 clean hits with speeds 31..90 leave 41 different inner states, unchanged a period later | |
| relay chain-body-chain | Q: 7 of 200; Q': 1 of 200 | no body 0, no train 0; bonding off 0 (run before the repair) |
Relay: my first count (10) was wrong. Control "no body" failed because the kicked chain itself drifts to B. I repaired the test twice (SHEET-7); now every run is judged when A first comes near B.
## F4 with rounded smooth force (R cells per bond length, step tau; well depth eps) - energy only nearly conserved, kept apart
- Momentum and run-back exact in all runs. Energy creeps up steadily: gain per bond = steps/(6 R^2 tau^2). Reason: each rounding is an error of variance 1/12; that they are independent is a GUESS. 20,000 steps, R=1e4, tau=0.2: 0.036, 0.030, 0.032 eps per bond for 7, 19, 37 particles; formula 0.033. A smaller time step makes it WORSE. 7-body broke up at R<=1000 for all three steps, and at R=1e4 with tau=0.05; not at R=1e6.
- Plane, sheet 14x7: gap 1.5: wave reaches the body and pushes it (P 0.12), no wave: stays put. With attraction body and sheet then stay stuck (distance about 1.1) in all cases. At gap 2.0 contact comes late, mixed with the drift of the kicked sheet: no clean statement. Attraction off: sheet and body disperse, so that control says little.
- Moving body on resting sheet: sticks, the sheet takes the momentum, its far column moves. Gas of 36: 1-2 groups of 3 or more still there after 20,000 steps, energy error <= 0.15 eps; attraction off: 0. So F4 does what Q doesn't (lasting bodies from gas, sheets), at the price of energy.

## Which start does each need, and which needs clash
| need | start |
|---|---|
| body that lasts | cold or cool (known) |
| wave that keeps its shape | ordered chain, cold |
| wave pushes body | end of the chain near the body, known gap, train of kicks; warm works with one kick |
| body forms | loose particles, not alone: room into which something leaves for good |
| record | clean chain at rest with a free end |
- **Lasting formation against isolation** (theorem 6, whole class).
- **Exact energy against a purely position-made finite-range force** at unlimited speed without heat (theorem 1, class).
- **Weak signals against a separate body** (Q only): apart means exactly deaf, near means bonding.
- **Warm start against keeping the body's identity** (Q, CALCULATED).
- **Out of reach against readable** (Q only): full bonds hide a body completely, and then nobody can use it, late or early. That isn't selective protection.

## Smallest honest statement, and what is missing
"There is one exactly one-to-one law with exact momentum and exact, bounded-below energy for any number of particles, and one kind of cold, fully known start, in which chains carry waves, a wave can set a whole separate body moving, and that body leaves a wave in another chain which doesn't fade." Line only; the push also works in the plane (L of 4).
Missing: (1) fixed distance: a bond that can't pay for breaking stretches on; speed is limited only by the energy present. (2) Pair broken by a hit; hits of loose particles act only by bonding. (3) Lasting body from a random gas in Q. (4) Push for closed bodies: "every resting body reacts" FAILS in the plane. (5) Bodies thicker than a chain. (6) Records: only a trace is shown, no reading by an insider, no late question, no attack tested. Nothing here suggests protection.
## Put in by hand
Unit spring and unit mass; offsets a along the axes (the law resists turning, angular momentum isn't kept); at most 2 bonds; w, a; heat owned by the left end; order "T then M"; flat space; unlimited whole numbers for place, momentum, heat; kicks as outside pushes at the start; known gaps, cold particles; open space as the place where waste goes. Used: reversibility. Not used: finite total states, equilibrium, coins, anything quantum.
Faults: rule Q in q.c had a one-sided range test at first; fixed, runs repeated (SHEET-6). Exception: mode 7 (gas, speeds and warm starts) not repeated and not used here. First F4 core too soft, repeated. While listing ../ I saw the names of other folders; I opened none.
Files: q.py, t1.py, t1b.py, t2.py, tr.py (independent small version), q.c, f4.c, out*.txt, SHEET-1..7 (6 and 7 extended later and hashed again), PROGRAMS.sha.
