# M2, third task: answer to K3, and rule R'
**Short:** all findings accepted. R' repairs folded bodies, the unbreakable pair and odd speeds; price: no closed loops, one cost-free bit per bond and direction, one more hand-made clause. Two required tests stay partly failed (stepping over a site; a push starts in the struck bond, not always in one particle). "One-to-one, exact" untouched.
## 1. Findings
| | Answer | Final wording |
|---|---|---|
| F1 | accept | "R has cold folded bodies that nothing can push; R fails 'every cold resting body reacts'." Repaired in R' |
| F2 | accept | **Theorem 1.** These exclude each other: injective rule; motion energy k(v) per particle; *bond energy depends on present distances only*; *finitely many cold shapes*; step = velocity; every cold state takes up the weakest push; for N>=3 no equally cheap other splitting. Exchanged particles: "an exchange can't end in rows out of reach, since that state already has its free past." M1 lacks the third clause |
| F3 | accept | **Wall 2.** Class: whole numbers travel along bonds; the SAME bonds serve both directions; at each particle w=in_e+out_e on every bond e; at each particle sum u^2 and sum u (momentum) are kept; every set of numbers may occur. Then w=(2/d) sum in, so d<=2. Reflection (w=0) is out because of momentum, not energy. My "fractions would help" is withdrawn: such a particle weighs d/2. Sheets with one bond set per direction (snakes) are allowed |
| F4 | accept (also for M1 3.6) | "If every pair of successive places is a legal start, Newton's form allows only paths and odd rings (M1: loops of even length grow)." R's loops lived on a kept subset |
| F5 | accept (M1's text; I read the argument, did not rerun it) | "Not protected for a known menu against insiders with cold, exactly known bodies. The traveller comes out late; restoring its exact track was shown for one speed and two places only" |
| F6a | accept | Theorem 3 (3D) needs "every legal state has exactly one predecessor"; with injective only it is false. That belongs in the answer |
| F6b | accept; his proof replaces mine in 2D | **2D:** no injective, up-down symmetric rule without marks lets a mirror pair of targets take the push: the state stays its own mirror image, so A keeps the token in a finite set for ever, impossible. My line "an even number of shapes passes the count" is withdrawn as a way out in the mirror case |
| F7 | accept | R: "a rule with top speed and P^2/2N exists; it fails rest-reacts, strong hit and neighbour-by-neighbour in part" |
| F8 | accept, Wall 1 withdrawn | Left: \|P\| <= N*V. No test is excluded by it: nothing can land from behind on a body moving at V |
| F9 | accept | No single law here does everything; the table below shows it |
| F10 | accept | "every push" = every push that lands; "for ever" = one hit in an otherwise empty world; no attraction between cold parts and no formation in M1, R, R' |
## 2. Rule R'
As R (CROSS B), with these changes:
1. **Rest vectors only (5,0) and (0,5).** Each bond also carries sigma, 0 or 1 per direction, free of cost: **z_j - z_i = a + sigma + lam_i - rho_j**. So a cold bond has length 5 or 6 (and 0 or 1 sideways): 4^(N-1) cold shapes per stair. Stretch <= 2c+1.
2. **Move:** the same; only a loose particle keeps its rho and lam in place (before: exchanged). Loose particle in lowest state: lam-rho = 0 (even speed) or 1 (odd speed).
3. **Contact:** per direction the two sums r+l change places. Even difference: as before. Odd difference: only if each side is "low" (loose: lam-rho is 0 or 1; bond: s = z_j-z_i-a is 0 or 1); then sigma -> 1-sigma, and lam-rho of the loose one 0 <-> 1. Not if a number would exceed c.
4. **Bond flips** (|s|>1): sigma = parity of s-(lam_i+rho_j); W = [(s-sigma)^2 - (0 or 1)]/2 - 3, summed over directions; W >= 0 acts. In the open state sigma is dropped; it is recomputed on closing.
5. **Isolated pair**, s 0 or 1 in both directions, nobody at z_i-d, z_j+d: closed with inner sum u=lam_i+rho_j in one direction, all else 0 <-> open with speeds (u/2-1, u/2+1) or ((u-1)/2, (u+1)/2), heat h <-> h+W, W = released - 3 >= 0, |u| >= 5. Eight classes (kind, s) in fixed order.
**Proofs.** *Bond law:* the move changes s by w_j-w_i and lam_i-rho_j by the same amount (CROSS), sigma stays; loose: nothing to keep. *Contact:* twice = nothing (sums return, sigma returns, "low" is read from s, resp. 0/1 <-> 1/0); (s-sigma)^2 goes 0<->1 exactly against its partner, so the energy sum of (sum^2+diff^2)/2 is exact. *Flips:* s and the sum fix sigma and all closed numbers; open numbers are fixed too; W is the same from both sides, hence self-undoing. *Pair clause:* one partner per class, i-j and j-k can't both be candidates (excluded by the empty-site clause); both states are written out completely, u is read from the total. Steps in a row: one-to-one for any number of particles. QED
*Every cold body reacts (PROVED):* cold steps are all >= 0 and not 0 together, so a cold body lies unfolded on distinct sites and can't close; cold s=sigma is 0 or 1, so every landing loose particle in lowest state, speed 1..2c-1 (or 2c), at any place, any of the four sides, any cold shape, gives all its momentum. *Weak hits (PROVED, one hit, empty world):* whole numbers with total u have sum of squares >= |u|; opening needs (u^2+parity)/2 >= 3+|u|, so **speeds 1, 2, 3 never open anything, any N, for ever**. Speed 4 may (energy exactly allows it), 5 and more do in all runs.
**Checks (rp.py, rpt.py, rpx.py).** Pair on a line, c=3, distance -3..11, heat 0..7 (open), 0..3 (bonded one way): 307,328 states, 307,328 images (ALL CASES of that range). Crowds, 3,000 steps, 6,402 flips: 0 faults in energy, momentum, bond law, cap, both inverses. Control "sigma not flipped": illegal in 7 of 100. Hits: N=2, 3 ALL stairs, all cold shapes, places, sides, speeds 1..9: 576+6,912 landings, all taken up. Opened: speeds 1-3 never; 4: 0 of 64, 32 of 768; 5..9: always. N=4..8, 8 random shapes each: the same. Some bonds close again (pair at speed 9: 20 of 64 open at the end). Pair clause off: never opens. D=0: opens at speed 1. 10,000 steps, N=2,5,8: centre error 0.
| Wanted test | R' |
|---|---|
| one-to-one; exact local energy, momentum | PASS (proved) |
| held by energy | PASS, >= 3 per bond |
| every cold body reacts | PASS for every landing. Fast particles may step over a site; loose particles with an excited inner difference pass through at odd difference |
| push travels bond by bond | PARTLY: it enters the struck BOND, so both its ends may move in the same step (for speed 1 one of them, not always the struck one); then one bond per step |
| motion, inertia | PASS: P/N exactly, E >= P^2/2N - 3 per bond. Loose particle of odd speed: (v^2+1)/2 |
| strong / weak hit | PASS: <=3 never, 4 sometimes, 5..9 always (N>=4: sample); some close again |
| same rule, no membership | PASS, but stored hooks and sigma |
| fixed distance, top speed 2c | PASS (heat and particles per site unlimited) |
| two dimensions | bent chains only; no loops, sheets, branches; no formation, no attraction |
**ONELAW with R'.** Its chain moves 2 per push and rests cold as before: run with 4 particles, c=2, three pushes: 10,15,20,25 -> 16,21,26,31. All its sums are even, so sigma stays 0; the pair clause needs |u|>=5 and is never active at c=2. Its top-speed lemma carries over (a loose particle with +4 has rho=lam=2, keeps it, and can't be hooked under O1's extra restriction). Its contact list must say "even or low" instead of "every difference even". With inner digits I have NOT rerun it: one-to-one there is by the same argument, not checked.
## 3. The matter side in one table
yes = proved or all cases; (yes) = with the named exception; no = fails; - = not worked out. Q, snakes: from W1 and K3, not rerun by me.
| Test | Q | M1 | R' | snake sheets | line rule (M2 Th. 2) |
|---|---|---|---|---|---|
| one-to-one, exact energy and momentum | yes | yes | yes | yes (move only) | yes (only cold groups, one token) |
| held by energy | yes, but closed square stretches without end | yes | yes | (yes) as a count of bonds; no opening rule | yes |
| every cold body reacts | no (closed square; acts only by bonding) | (yes) landings | (yes) landings | - | yes |
| push bond by bond | yes, inside | yes | (yes) starts in a bond | along the snake, not across | (yes) one jump last-first |
| speed P/N, E >= P^2/2N - binding | yes | yes | yes | yes, per direction | speed yes, energy no |
| strong hit breaks, weak not | no (pair never) | (yes) not for v>=13 | yes from 5 (tested to 9) | - | no rule |
| fixed distance, top speed | no | no | yes | with R's numbers yes, with Newton's form no | yes |
| bodies beyond bent chains | closed square, unsound | no | no | **yes** | no |
| bonds seen from distance alone | no | no | no | no | yes |
| cold bodies form by themselves | few (7 of 200 starts, W1) | no | no | - | no |

**PROVED exclusions (each only with its full list):**
1. Injective + every cold state takes the weakest push + step = velocity + k(v) per particle + bond energy from present distances + finitely many shapes (Theorem 1). R' escapes by k(rho)+k(lam), M1 by s.s', the line rule by its steps.
2. Injective + up-down symmetric + sideways targets out of each other's reach take the weakest push + one token + positions move only along it + no marks (2D, K3's proof). In 3D without symmetry: three such targets and "exactly one predecessor" (Theorem 3).
3. Whole numbers on bonds, same bonds for both directions, both sums kept at each particle, all numbers allowed: at most 2 bonds per particle (Wall 2).
4. Newton's form with whole-number springs, equal masses, bounded inner motion, ALL starts legal: only paths and odd rings (W1 B4). Bounded + linear + whole numbers: exactly periodic, no round sound (W1 B1, B3).
5. Whole-number places, step = velocity, fractional springs, exact momentum, energy form k s.s'/2, store bounded below, no inner number: some states have no successor (W1 C1).
**No two of the wanted tests are proved to exclude each other by themselves.** Open: one rule with thick bodies AND contact, breaking, top speed (snakes with R' numbers look possible: GUESS); formation; inertia of heat. By hand in R': all of R, sigma, "low" clause, pair clause with its threshold and which end is faster. SHEET-4 hashed before rp.py; two corrections after it: pair clause first lacked classes (not one-to-one, seen by reading, before any result), and my first image count was wrong (Python gives -1 and -2 the same hash, one row counted twice). Processor 116 of 360 s.
