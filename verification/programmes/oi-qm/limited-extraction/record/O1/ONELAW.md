# ONELAW (O1, third task): matter and protected information under one law
## Answers first
- **A. Built.** One kind of particle (places, velocities, bonds as in M2's rule R, plus a small inner part) and one rule for what happens when two particles meet. One-to-one, exact energy and momentum (PROVED).
  Coupling goes both ways: a protected digit, once read, decides whether a body is pushed; the place of the body decides what is asked of another carrier; and motion (top speed) decides when an inner digit can be split off.
- **The machine** records, holds, asks the next question with the protected digit just read, pushes a bonded chain by exactly 2 places or not, and is ready again. PROVED for any number of runs, run for ALL 256 contents of 4 runs and for 25 runs in a row.
- **The limit**: insiders who are behind the leaving particle at the moment of the split keep at most n of 2n digits, whatever they do, however many, warm or cold (PROVED). "Nobody behind catches it" now follows from the law. "Nobody ahead" stays a condition on the start.
- **C. The honest point: the inner digit is protected because the contact list says so.** If every one-to-one contact that keeps energy and momentum is allowed, the gentle contact is among them and nothing is protected (PROVED).
- **D. Speed and place of matter are not protected by unknown inner motion.** One warm body blurs a speed by at most sqrt(2K), K its inner energy; independent repeated hits remove the blur. What fails is protection, not intactness: the traveller itself is changed.

## A. The law RI
**Particle:** place z, two whole-number vectors rho, lam (components -2..2), heat, one front and one back hook: all as in rule R with c=2, bond cost 3, top speed 4. **Inner part:** digit x (0/1) and a slot that is empty or holds a digit p.
Slot empty: "bare", x is a plain fact. Slot full: a pair (x,p).
**Step = contact, bonds, move**, bonds and move as in R, with one restriction: no bond opens or closes if the open state would have a component +-2 in the numbers involved (lam_i, rho_j).
**Contact**, on a site with exactly two particles not bonded to each other; u = sum of the slot-pair numbers R assigns to each; "fast" = u has a component +-4. "Push" = R's exchange of the two u, but all or nothing (every difference even, no number beyond 2).

| who meets | what happens |
|---|---|
| one full, one empty, exactly one fast, the fast one unbonded | the slots change places, no push (**split**, or its reverse) |
| the same, but the fast one is bonded | nothing |
| one full, one empty, both or neither fast | if the bare one has x=1 the full one is turned, (x,p)->(p,x); then push |
| both empty | push if and only if both x=1 |
| both full | push |
**One-to-one (PROVED).** Contact undoes itself: the row that applies depends on slot flags, hooks, the bare x's and the two u's. A push only swaps the u's (all or nothing), so "exactly one fast" and "both or neither" are kept; in row 2 nothing moves; in row 1 the slot flags swap, the row stays.
A turn done twice is nothing, and the deciding x is not changed. Slot-pair numbers of different sites are different (M2). Bond flips stay self-undoing: the new restriction uses only lam_i+rho_j and the open difference, the same from both sides. Move: M2.
**Energy, momentum (PROVED):** the inner part carries none, a push swaps two sums of equal kind (R's proof), flips and moves as in R.
**Check** (`ri.py`, `k1.py`): crowds of 6-20 particles, warm, hooked, 1500 steps, 143 bond flips, 0 faults in energy, momentum, bond law, step-then-back (CALCULATED).

**Top-speed lemma (PROVED).** An unbonded particle with velocity component +4 in a direction keeps it until it shares a site with someone. Whoever is strictly behind it in that direction never does.
*Proof.* It can't be hooked: the open state would hold a 2. Contacts need the same site. No particle's step exceeds 4 per direction, so the gap never shrinks. QED In M1's rule (no top speed) this is false.

**Limit (PROVED).** n carriers are full pairs, U = 2n digits, uniform and independent of everything else at the start. N = the complete history of all places, velocities, hooks, heat, flags and bare digits, in all insiders' hands together. Let m = number of carriers whose fast partner, after the split,
ever shares a site with anyone again. Then **H(U|N) >= n - E[m]**. If at every split all others are strictly behind the fast partner (earlier waste flying ahead with the same speed is harmless), m=0.
*Proof.* As long as a carrier is full, no rule looks at its x or p: flags, bare digits and u's decide everything. So its state is U_i, turned or not, known from the visible history. At its first split one digit becomes a bare fact or stays as an "x" flying off, the other digit is on the other particle.
One of the two is on the fast partner, which meets nobody and so influences nothing. So all visible history is a function of the start and one digit per carrier, chosen by the history (as in S1's Theorem A). For a carrier with m_i=1 give both digits. A leaf of this question tree with k digits asked fixes k digits; the rest is uniform. QED
No unknown supply is needed here, since no contact mixes two pairs. A start correlated with U is covered as in S1: chance to name U <= 2^(n) x chance from the start alone (m=0). For how many carriers digits leak through catchers: at most one more digit each.

## The machine
O=(0,0): a resting bare particle (the question, x=m). Row 0, places 10,15,20,25: a cold bonded chain, x=1. Resting bare particles x=1 ("catchers") at 27,29,31,...
**Run j:** a carrier (full, velocity (2,0)) reaches O at t_j = 2+16j. It is turned if m=1 and takes the resting place; the old question particle leaves with (2,0). At t_j+h (1<=h<=11 free) an empty particle with velocity (0,4) crosses O, takes the slot and flies up for good.
At O now rests a bare particle with y = x or p of the carrier. y is the next question. When the next carrier pushes it out, it flies along row 0: y=0 passes through all; y=1 pushes the chain, which moves by exactly 2 and comes to rest cold.
**For any number of runs (PROVED).** *Question part:* start of a run = one bare particle resting at O, any m; end = the same with m=y. *Chain part:* a push gives the units rho_2=1, lam_1=1; they run through the chain two places apart, every particle moves 1 twice; after N=4 steps they are the head's slot pair, the head stands on the next catcher, the push goes over, the chain
is cold, moved by 2. Stretches are at most 1, heat 0, so no bond acts. The pusher stays at 10 and hands the next push on; pushes run through resting particles at 2 places per step and are 16 steps apart, never slower than the ones behind. Induction. So **chain place = 10 + 2 x (number of ones)**: a count of protected digits held by bonds.
**Bill per run:** 1 carrier in (energy 2), 1 fast empty particle (energy 8, only its empty slot must be sure), 1 catcher if y=1. Out: the fast one with the unread digit, one particle with speed 2. No clean fact cell is needed: the carrier itself becomes the memory. Energy in = energy out.
**The place of a body decides:** a second full pair flies up column 17; if the first fact was 1 the chain's second particle stands there: the pair is turned, stopped and its p is read; if 0 the pair flies on and x is read. ALL 8 cases right (`k3.py`).

## B. Runs and controls (`k2.py`, `k3.py`, `k4.py`)
| run | result |
|---|---|
| 4 runs in a row, holds 3,7,1,10, ALL 256 carrier contents | 0 wrong (facts, chain place, chain cold); energy, momentum exact |
| all visible histories of these 256 | 16 classes of 16: exactly 4 of 8 digits |
| 25 runs in a row, holds 1..11 | right; 13 ones pushed, chain moved 26 |
| CONTROL no fast particle | no fact ever forms, 60 of 64 wrong |
| CONTROL decision removed | always x, never p, in all 64 |
| CONTROL one resting particle ahead at (0,8), a turner and a second light | BREAKS: both digits are facts, ALL 4 contents |
| CONTROL gentle contact added (bare x += full x) | BREAKS: both digits, carrier still full, ALL 4 |
| CONTROL slow partner may take the slot | x a fact, p on a slow, known particle still in reach |
| 500 random arrangements, one carrier, 14 steps, all 4 contents | never more than 2 histories. 7 of them had a meeting of the fast partner; none used it fully. A weak test: one plan each |

## C. What is explained, written, prepared
| ingredient | law of motion explains it | written into the contact list | put into the start |
|---|---|---|---|
| waste never overtaken | yes (top speed, inertia) | | |
| waste not met ahead | no | | nobody ahead of the fast particle |
| memory held together | yes (bond energy, count = place) | | chain cold at rest |
| carrier replaces old memory, no reset needed | yes (push exchange) | | arrival times |
| no rule looks at x or p of a full pair | **no** | **yes** | |
| split only with a fast, free partner | no; needed (control) | **yes** | |
| fact decides push or passing | no | yes (keeps energy, momentum) | |
| fast empty particles, catchers, carriers in step | no | | yes, endless ordered supply |
| carriers independent of insiders | no | | yes |
**If all physically possible contacts are allowed (PROVED).** "Bare x' = x' + x of the full one, nothing else changes" is local, one-to-one, keeps places, momentum and energy. With the turn it reads x and p into two facts and leaves the pair as it was. So conservation laws, locality, top speed and one-to-one together protect nothing;
 the limit theorem is a theorem about this list. What motion contributes is real but is the second half: it makes the loss final *once* a split must send something off.
**What would shorten the list:** S2's rule "contacts keep the pairing while the partner is present, freedom after it has left" gives rows 1 and 3 and forbids the gentle contact. It is still an assumption, and here nothing in the motion of matter suggests it. The inner energy is zero in every state, so energy can't enforce it either.

## D. Can place and speed of matter be the protected thing?
**Setting.** A loose traveller (z,v). Insiders own bodies; numbers inside unknown, inner energy K, total momentum known (say 0), gross place of a body readable to within r (granted; without it they can read nothing at all).
**D1, one hit (PROVED).** If a push happens, traveller and struck end swap: traveller leaves with e, the end's old sum; body has P' = v - e. The centre moves exactly by P'/N per step, so a wait longer than 2rN gives P' exactly, however warm the body. e = r'+l' obeys e^2 <= 2(r'^2+l'^2) <= 2K. So
 **the speed is known to within sqrt(2K)**. A body blurs v substantially only if its inner energy is at least about the traveller's own v^2/2. What is missing (exactly e, given P') flies off on the traveller: the price theorem again (JOINT, P1).
**D2, repeated hits (PROVED under the stated condition).** Let the traveller be brought to push k bodies one after the other, ends e_1..e_k independent of each other and of v, with extreme values lo, hi of chance >= q each. Momentum adds up: P'_1+..+P'_j = v - e_j =: S_j. So insiders own k independent blurred copies of the SAME v,
 and v lies between max S_j + lo and min S_j + hi. Once both extremes occurred v is known exactly; chance of failure <= 2(1-q)^k. So no lasting bound for speed. The traveller ends with e_k, i.e. its speed is destroyed; a transcript of v exists nevertheless.
**Place:** the moving body also tells the moment of the hit, hence z, to within about 2rN steps after one hit. With independent hits the error should average out: GUESS, no proof (hit times depend on e).
**Smallest case, ALL CASES** (warm pair, all 19 inner states with numbers -1..1 and P=0, v=2 or 4, first landing at the tail, 60 steps): no bond opened; body momentum = v - (leaving speed) in all 38; e odd (16 cases): first landing passes through without a push. Traveller restored and body at rest again in 25 of 38; the other 13 took a push.
 Taking e even and one push, e=-2,0,2 have weights 1:9:1, so v=2 against v=4 is told apart with chance 10/11 by a single hit.
**What is not excluded:** a world where gross places of insiders' bodies are never facts, or where e of successive bodies is not independent. The step "wait and let the displacement grow" is what defeats any fixed blur: free motion turns speed into place. A protected mechanical pair needs a blur that a contact
 can't get around by adding up momentum, i.e. a law for the contact itself. I found none in this class (not a proof for all laws).

## Open / by hand
- Open: a mechanical reason for the pairing rule; matter ahead of the waste (chance per flight about 1-exp(-density x length); here each caught split costs only one digit, since no contact mixes pairs); an energy difference between full and empty that would force the split; D without readable gross places.
- By hand: all of R (hooks, c, bond cost, class order), inner digits, the five contact rows, the extra bond restriction, all starting places, times and velocities. Whole-number places, flat square lattice, one common step. No chance, no quantum input. Local and classical, so all Bell limits hold.
- Not claimed: self-formation, sheets, inertia of heat, repair after disturbance by stray particles. SHEET-3 hashed before the programs; the bond restriction and "fast one bonded: nothing" came after it (I saw that otherwise a hot chaser could hook the waste, or a body carry it back; both would spoil the lemma), as did k3.py. Processor in all three tasks: 194 of 260 s; two first runs were cut off by the time limit
  and repeated after a speed-up of the bond search that skips particles unable to act.
