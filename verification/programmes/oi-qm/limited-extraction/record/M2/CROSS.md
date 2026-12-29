# M2, second task: attack on M1's rule; a rule with a strict top speed; which price is physical
## Answers first
- **A.** M1's rule stands: no fault found in one-to-one, energy, momentum (proof read line by line, rebuilt from the text with my own code). Two claims are narrower than they sound:
  "never breaks" holds for ONE weak hit, not for several; "every push taken up" holds for a cold body that is really landed on.
- **B.** **Yes, such a rule exists** ("rule R" below): top speed 2c, bonds never stretched beyond 2c, one-to-one, exact local energy and momentum, held by energy, E >= P^2/2N - bonds*D,
  for chains AND closed loops of every size. So M1's F1 is not a wall. Two walls remain, both proved for stated classes: a body with speed P/N and a top speed can carry only a
  limited momentum; and particles with 3 or more bonds don't fit (so no sheets).
- **C.** The price furthest from the known world is no longer the missing top speed, but P = N*V up to the top speed: heat and motion have no inertia.

## A. M1's rule, claim by claim
| Claim | Verdict |
|---|---|
| H one-to-one | PROVED (y = 2z - z' + F(z); hooks fixed) |
| C undoes itself | PROVED: pairs read from z and hooks; q -> -q. Three on one site: nothing happens, harmless |
| B is a product of self-undoing maps | PROVED. The critical point is "same class shares no particle": same d and single sites give one partner; i->j->k with equal d is barred. A bond of the other class on the same pair blocks the hook |
|  | in both states alike. A flip changes y of i,j; it changes Q,U of a neighbour bond, but that one comes in another class, i.e. earlier or later, not at the same time |
| Energy, momentum | PROVED (e^2-eq/2 checked by hand, neighbour bonds included) |
| Own code (m1x.py) | CALCULATED: 1,200 steps, 6-22 particles, chains, loops, double sites, 409 openings, 246 closings: 0 faults in energy, momentum, back(step), step(back) |
| Held by energy, every N | PROVED for one hit with v=1,2, as stated. NOT for repeated hits: N=8, pushes of speed 2 one after another: a bond opened after at most 5 had been taken up. Physically fine, but say "one hit" |
| Every push taken up | Only cold body + landing exactly. A speed-3 particle misses a cold pair in 1 of 3 phases, speed 4 in 3 of 4, a single particle in v-1 of v. A vibrating body lets odd q pass |
| Range grows with energy and N | Sharper: with energy K above "all bonds, all cold" every speed and stretch is <= 4K for a chain, WITHOUT N (below) |
**What M1's chain really does (PROVED, checked in 200 random chains).** The 2N numbers w_N, l_{N-1}..l_1, w_1, -m_1..-m_{N-1} (l_i=z_{i+1}-y_i-a, m_i=y_{i+1}-z_i-a) form a ring; one step
rotates the ring by one place. Energy = sum(u^2)/4 - bonds*D, sum u = 2P. This gives P^2/2N at once. Whole numbers: sum|u| <= sum u^2 = 4K, hence the bound without N.
**Which assumption of my Theorem 1 does M1 drop?** Not step = velocity, not additive motion energy, not "every cold state". It drops "the bond energy is a function of the present shape": with s.s'/2 a
stretched bond costs nothing if s'=0. So the shapes of the moving body are more than the cold shapes at rest (there: 1), and my line "legal only if x and x+e_i are cold shapes" is false.
The coordinator's reading is right. My Theorem 1 wrongly sounds general where it says "bond energy": the clause "depends on present distances only" must be added to it. Theorem 3: M1 drops "loose particles react off-axis".

## B. Rule R: strict top speed
**Particle:** place z (plane), two whole-number vectors rho (goes to the front neighbour) and lam (goes to the back neighbour), every component between -c and c; heat h >= 0; one front hook, one back hook.
**Bond** i->j with rest vector a (one of (5,0),(0,5),(-5,0),(0,-5)) is legal only if **z_j - z_i = a + lam_i - rho_j**. So its stretch s = lam_i - rho_j never exceeds 2c.
**Step length** w = rho + lam, never above 2c per direction. **Momentum** P = sum(rho+lam). **Energy** E = sum(rho^2+lam^2) + sum h - 3 per bond. (Loose particle with rho=lam=p: speed v=2p, energy v^2/2.)
**One step = contact, then bonds, then move.**
- Move: z += rho+lam; then every rho goes to the front neighbour, every lam to the back neighbour; at a free front end rho becomes the new lam, at a free back end lam becomes the new rho.
- Contact, on sites with exactly two particles not bonded to each other. Each brings a slot pair (r,l): with a back bond k->i: (rho_i, lam_k); without back bond but with front bond i->m: (rho_m, lam_i),
  only if m is alone on its site; loose: (rho_i, lam_i). Per direction, if the sums r+l of the two slot pairs differ by an even number 2e: add e to r and l of the one, subtract e from r and l of the other
  (the sums change places), unless a component would exceed c.
- Bonds, z frozen, i and j alone on their sites, s = z_j-z_i-a, classes (a,s) in fixed order. W = sum over directions of (s^2 - (1 if s odd))/2 - 3; only classes with W >= 0 act.
  Closed (lam_i-rho_j = s, heat h) <-> open (same sum lam_i+rho_j, difference 0 or sign(s), heat h+W). Back only if hooks are free, h >= W, components <= c.
**Proofs.**
1. *Move keeps the bond law:* new s = s + w_j - w_i = lam_i-rho_j+rho_j+lam_j-rho_i-lam_i = lam_j - rho_i = new lam_i - new rho_j; ends included (rho_N -> lam_N, lam_1 -> rho_1). It permutes numbers: E, P, cap kept.
   Inverse: undo the permutation, then subtract w.
2. *Contact:* r and l of a slot pair change by the same e, so lam_i-rho_j of the bond stays. r^2+l^2 = (sum^2+difference^2)/2: sums change places, so E is exact, P too. Doing it twice undoes it. Different sites use different slots (a head uses its
   front bond only if the neighbour is in no contact).
3. *Bonds:* s is read from z, sum lam_i+rho_j is kept, so the closed numbers are fixed by (sum, s), the open ones by (sum, s) too: the link is one to one. Energy: (s^2-parity)/2 released, 3 paid, the rest is heat. In one class each particle is at most once
   tail and once head, and tail (lam_i,h_i) and head (rho_j) use different numbers. So: finitely many self-undoing maps in a row. QED (any number of particles, chains, loops, overlaps)
4. *Inertia:* a body of N holds 2N numbers with sum P: E >= P^2/2N - bonds*3 (per direction, summed). Centre speed P/N exactly in every step.
5. *Held:* cold = all numbers 0, one state per shape; every opened bond costs 3. W is always odd (terms 0,2,4,8,12,.. minus 3), never 0. One loose cold particle of speed 2 (energy 2 < 3) never opens a bond: every N, for ever.
6. *Fixed distance:* bonds reach 5+2c, steps 2c; the bond classes are a fixed finite number. All reach is a fixed number (large in the worst case, from the ordered classes).
**Checks (own code r.py, r2.py, r5.py).** 78,750 states of 2 on a line (|d|<=9, c=2, heat 0-2/0-1): 78,750 images (ALL CASES of that range). Crowds up to about 25, 1,500 + 1,800 steps: 0 faults in energy, momentum, bond law, cap, both inverses.
Controls: contact ignoring the bond law -> illegal; flip without heat -> energy wrong. Hits, all stairs N=2..5, every place, 4 sides: speeds 2..10 all taken up (landing); speed 2: 0 of 512 open; speed 4: 32 of 512;
speed 6: all with N>=3 open; speeds 8, 10 open mostly (some closed again at the end). D=0 opens at speed 2 for N=3 always, for N=2 in 9 of 16. Closed squares of 4, 8, 12: speeds 2, 4 never open, 6, 8 always; stretch <= p. 10,000 steps N=2,5,8: centre error 0.
**Relation to M1.** The free motion is the same (z' + y = sum of the neighbours' places); R keeps the right-going and left-going parts separately and lets them cost energy. That removes the zigzag motion that is
nearly free in M1, which is why M1 cannot be cut off: |u| <= c on M1's ring does not bound w (alternating sums grow with N), a bound on w is not kept by the rotation. (Suggested case 1: only per total energy, not locally.)
**Weak points of R.** (a) Stepping over a site: as in M1. Worse than M1: loose particles of ODD speed always pass through a cold body (sums differ by an odd number); "every push" means even speeds. (b) N=2: a hit pushes both equally, s stays 0, it never breaks. (c) Hooks. (d) At the cap pushes pass through. (e) heat has no upper limit;
it can be capped by one more clause (GUESS: harmless). Number of particles per site is not limited, so "finitely many states per cell" (case 2) holds per particle, not per cell. (f) Nothing damps.
(g) A loose particle has an inner state: rho-lam costs energy without speed. For case 3 replace rho^2 by any even function k; move works at once, contact then only as a full exchange when both differences agree, W must be recomputed. NOT done.
**Wall 1 (PROVED).** If P = sum of steps and |step| <= V, then |P| <= N*V: a body that is at this limit cannot take a push along its motion. "Every push in every state of motion" + top speed + "centre speed = P/N" exclude each other.
**Wall 2 (PROVED for a class).** Class: numbers travel along bonds; at a particle with d bonds in_e comes in and out_e goes out on bond e; the particle's step is w = in_e + out_e for every e (this keeps stretches bounded; a number stored at a free end counts as one more bond); energy sum u^2 is kept
at the particle without heat. Then sum (w-in)^2 = sum in^2, so w = 0 or w = (2/d) sum in. One unit in: 2/d is whole only for d = 1, 2. So sheets and branches fail exactly at the first particle with 3 bonds; one would need heat there, fractions, or another energy.

## C. Which price is physical?
| Given up | What still works | Known world |
|---|---|---|
| top speed (M1) | all of energy, inertia, common-velocity symmetry, breaking in a middle range of speeds | has a top speed; wrong at high energy, good at low speed |
| push at the limit, common-velocity symmetry (R) | top speed, fixed distance, inertia P^2/2N at low speed, breaking | symmetry is indeed lost in the old form, but momentum grows without limit near the top speed: P = E*V, not N*V. R is right at low speed only |
| inertia of heat and bond energy (M1 and R) | exact P = N*V | wrong in principle: energy has inertia; tiny for ordinary matter |
| step = velocity / Newton's energy (my Theorem 2) | distance-only bonds, no hooks, no clock | energy k(1) for each N: clearly wrong for matter |
| bonds read off from distance (hooks in M1, R) | everything above | not forbidden, but bonds are normally a state of the parts and the field between them; hook = a one-bit field |
| sheets, branches (M1, R) | chains, in R also loops | clearly wrong: solids exist. Heavier gap than top speed |
| every push taken up (stepping over, odd differences) | exact laws | harmless: targets are partly transparent |
| full turning symmetry | square lattice | wrong in detail; needs a coarse-grained recovery, not shown |
**Next question worth asking:** particles with 3 or 4 bonds, with exact whole-number energy, using heat at the branch; and an inertia that counts heat (P = E*V instead of N*V). Both open.
## By hand in R
c, rest length 5, D=3, order of bond classes, hooks, "exactly two / alone on site", legality of bonds at the start, heat to the tail particle. Assumed: whole numbers, flat square lattice. No clock, no sublattice, no chance.
Processor 75 of 220 s in all. SHEET-3 hashed before r.py, m1x.py; the 4-vector and loop version (r5.py) was added afterwards without a new sheet.
