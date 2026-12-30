# BUILD: constructions of two questions that exclude each other

*x* = value now, *p* = value before of a record cell r, at the start. e1 = neighbour of r in direction 1. A **joint fact**: two regions without common cells each give the pair (x, p). "World 1/2" = the two separated families of digits.

| Candidate | Law | Class of starts outside the record | T5 | T6 | Origin of the exclusion |
|---|---|---|---|---|---|
| 1 half-known cells | additive, every graph, every q | each cell: one digit (or one sum) known, the rest uniform | **yes**, PROVED | **yes** if one cell alone gives x, PROVED | kick-back of the law plus the class, put in by hand |
| 2 the same class | **rounded**, cubic lattice, q = 2 | same | **no**, explicit joint act, ALL CASES | no | an unknown digit is rounded away |
| 3 one world known | every reversible law of this form, two-coloured lattice | one world outside known, the other uniform; which one may be chosen | yes, PROVED | yes, PROVED | ignorance only; x and p never meet |
| 4 everything allowed | both, infinite cubic lattice, now/before of a site | all | **no**, joint after 2 steps, PROVED | no | - |
| 5 tiny closed world | **rounded, papers' formula**, periodic 3x1x1, q = 3 | **all** | **yes**, ALL CASES, for all times | no: p can still be guessed 8/9 | one start can't hold two values in one cell |

**In short.** Additive law: exclusion with reciprocity exists, but only under a class of starts that the law keeps and doesn't create. Rounded law: that class no longer protects. An exclusion without any restriction exists, but only in a three-cell world, and it is weak.

## 1. Additive law, half-known cells (T5, T6)
**Class H.** Outside cells independent; of each, one digit or combination a·now + b·before is known, everything else uniform. Mixtures allowed. **Procedures** (cubic lattice, any q). *x*: world 1 known. After 2 steps e1 (its before) and 2e1 (its now) both show x plus known numbers. *p*: world 2 known. After 2 steps r (its before) and -e1 (its now) both show -p plus known numbers.

**Theorem (PROVED).** If region A gives x at some moment, then no region B without common cells holds any information on p beyond what x says. So x and p are never a joint fact. *Proof.* The bracket {now_n, before_n} = 1, different cells 0, is kept by the law, as links act equally both ways. The known combinations K have bracket 0 among themselves and with the record. The start is uniform on "K = known values" for given (x, p). If A gives x there, then x = X + k with X linear in the digits of A and k in K (duality for remainders modulo q). Move the world along the direction belonging to X. This changes only cells of A. K stays, since {X, k'} = {x - k, k'} = 0; x stays; p moves by any amount. So B's distribution is the same for every p. A mixture is treated part by part, as a sure answer must hold in each part. ∎
**T6.** If one single cell a gives x, no fact tells anything on p: one of its two regions misses a. If x needs several cells, facts on x and on p in crossing regions aren't excluded (rows and columns of a square, known from the earlier round); the *pair* still is.
**Small check** (ring of 5, where the worlds are joined): q=2 all 81 choices, q=3 a sample of 60; ring of 6, q=2, all 243. x fact 77/55/233 choices, p fact 77/60/233, joint 0/0/0. Control, all known: joint.
**Any two linear questions f, g** of a record region: the same proof, if {f, g} has no common factor with q. Inside one world of a two-coloured lattice all brackets are 0: no exclusion this way.

**Without the restriction it is gone.** With all outside digits known, after 2 steps each of the six neighbours holds x (before) and -p (now) up to known numbers. **Conflicting instruments never help here:** the way the record enters a later state doesn't depend on the start values. So any definite start reads whatever some start reads, at the same moments.
**Where does the class come from?** The law keeps "known things have bracket 0", for the world as a whole. It doesn't create it: definite starts of all digits obey the same law. And from OI's default, uniform counting, *no* reversible law ever makes a fact: uniform stays uniform, so separate regions stay independent (PROVED). Some special start is always put in.
**Mutual influence.** On a two-coloured lattice x and p never influence each other. With an odd side length they do, once a signal has gone round; T5 holds there too.

## 2. Reciprocity (additive, PROVED)
One tick over one link r-s. Put X_r = now_r, P_r = -before_r, X_s = -before_s, P_s = now_s. After the tick, with X_r = before_r, P_r = now_r, X_s = now_s, P_s = before_s: **X_s becomes X_r + X_s, P_r becomes P_r + P_s, X_r and P_s stay** (plus the other neighbours' contributions). One coupling, both directions; an identity for each single state, so it holds for independent *and* linked cells. Afterwards the bracket condition still holds, so T5 stays; answers stay readable by the procedures above if the surroundings are prepared for it. **Catch:** on two-coloured lattices X travels in one world and P in the other. The link is common, but the two transfers never influence each other.

## 3. Rounded law: half-known cells don't protect
**Joint act, q = 2 (every single start lies in H).** Cells with first coordinate >= 1: world-1 digit known; all others: world-2 digit known; the partner digits uniform. All known digits 0, except now(2,0,0) = 1, before(3,0,0) = 1, before(-2,0,0) = 1. After 2 steps e1 and 2e1 each give x, r and -e1 each give p. C = {e1, r} and D = {2e1, -e1} each give the pair. *Why:* the only disturbing digit is now(e1), and floor((0+1)/3) = floor((1+1)/3). All 8 cases of (x, p, now(e1)) computed, every other unknown digit tracked as unknown and never needed. Control: the additive law with this kind of start loses p.
**q = 3 (PROVED, same act):** "x >= a" and "p = b" are joint facts for suitable a, b. **Larger q:** full x and p as joint fact unresolved. But the theorem of section 1 fails: three neighbours give x exactly, yet cell r alone still tells something on p (distance from "nothing" 0.36 for q = 2..64 tested, exact sums; additive law: 0).
**Reciprocity** in one tick, q = 2: exact both ways if the other neighbours of each cell sum to 1 modulo 3; otherwise the link is silent.

## 4. All starts allowed
**Splicing (PROVED, two-coloured lattice, every law F(neighbours) - before).** Take the world-1 part of a start for x and the world-2 part of a start for p: this one start does both, each at its moment. So conflicting instruments can't make a question of world 1 exclude one of world 2. Only a class that ties the worlds together can.
**Rounded, cubic, 2 steps:** for q >= 3 let the known sums at e1, e2, e3 have remainders 0, 1, 2. Then the three roundings add up to x (floor(x/3) + floor((x+1)/3) + floor((x+2)/3) = x). The same for p one step later, and for -e1, -e2, -e3. So {e1,e2,e3} and {-e1,-e2,-e3} each give the pair. For q = 2 one neighbour with remainder 1 is enough.
**A real conflict (ALL CASES).** Periodic 3x1x1, q = 3, rounded formula of the papers (a cell counts itself four times), 81 definite starts, each followed until everything returns (at most 630 steps). x is a fact at some time exactly for now2 = now3 in {0,2} and before2 ≠ before3 (12 starts). p exactly for the mirror image, before2 = before3 in {0,2} and now2 ≠ now3 (12 starts). No start does both; chance starts don't help, as each of their parts would have to work. So T5 holds for **all** starts and **all** times, with now and before of *one* cell, which do influence each other here.
**Its weakness.** After x is a fact, some fact still gives p with chance 8/9 (blind: 3/9). There is no room for a second record, so no reciprocity test. In 2x2x1 and 2x2x2 (one world each site pair; q = 2, 3) there are starts that make both joint facts. A ring of 4 (two neighbours, q = 3, neighbouring sites of one world) shows the same conflict; rings of 6 don't. GUESS: it comes from lack of room. For large records on the infinite lattice: unresolved.
**Trapped digits** (rounded, q = 2): in a zero background a single 1 stays invisible, since one neighbour isn't enough to round up. But a start that shakes the background brings it out. No pair found where driving out x traps p in a large lattice; unresolved.

## 5. Limits
Class H is put in by hand; the kick-back theorem is close to known work on such laws. Programs: 43 s. Not checked by anybody else.
