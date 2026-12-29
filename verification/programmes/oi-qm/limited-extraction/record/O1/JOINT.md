# JOINT (O1, second task): robust facts, steering and protection under one law
## Answers first
- **A.** S1's mixed law holds up, all three claims: a cell chooses the question, the digit read becomes a copyable deciding fact, a transcript has at most n of 2n digits. I re-proved the bound another way
  (Theorem J). It can't renew because its unknown wind brings no clean cell: row 0's entropy never falls (one uniform digit comes in per contact, at most one digit goes out).
- **B.** Built: one uniform, one-to-one law on a half-open flat lattice. The PROTECTED digit read out becomes a fact in two places and chooses what is asked of the next carrier; the machine
  is ready again after each run. PROVED for any number of runs. Limit PROVED for all insiders in the matter row together, before and after. This closes the open point of my first report, at the price below.
- **C.** The conjecture as worded is FALSE (plain copying puts x in two places and p stays). Repaired and PROVED: whatever insiders' whole reach lacks sits completely in the rest. And there are two different kinds of
  protection: without robust facts everything may stay in reach; with robust facts, protection for ever needs something that leaves for good.
- **D. The strongest attack surprised me** (my sheet predicted otherwise): with contacts between two pairs, a chance c>0 of catching waste is not a gentle loss. Failed tries cost nothing, so about 1/c contacts per carrier
  give everything. Protection counts total catches, not the chance per catch. PROVED, and seen in the complete check.
- **E.** Unknown wind is ordinary. Clean fact cells and an empty world above and below the matter row are not. With matter scattered in all rows, protection against those above fails.

## The law (q=2 in the programs; the proofs work for any prime q)
**Places** (i,y). Every place has a wind digit h, which moves one row up per step (y -> y+1). Matter exists only in row y=0:
G program bit and M question digit (stay); T token, Q=(x,p) protected pair, B2 and A facts (move right); B1 fact (moves left).
**One step at every place**: if G=T=1 do, in this order, otherwise nothing; then the streams move.
 1. if M=1 turn Q: (x,p)->(p,-x). 2. **contact**: B1 += x_Q, and p_Q changes places with h. 3. if M=1 turn back.
 4. B2 += B1. 5. A += M*B1 (a product: genuine decision). 6. M and B1 change places.
**The class the limit covers** (so insiders may have any other program): in the matter row, any one-to-one rule on fact cells (clean, copyable, universal); any pairing-preserving linear gate and shift
on pairs, chosen by facts; moves; the contact with a fact as target. No other contact with pairs or wind. The menu is put in by hand, as in S1.
**Start.** Facts: anything. n carriers Q uniform (U = 2n digits). Other pairs: only combinations with zero mutual pairing are known (e.g. x known, p not), the rest uniform. Wind uniform and unknown. All these independent.
No matter in any other row. T=1 wherever a run is wanted: the hold time is free.

**Machine, PROVED for ever.** Let M=m, B1=B2=0 arrive, G=T=1. The rule gives y = (x if m=0, p if m=1); B2=y, A += m*y, M=y, B1=m leaves. While T=0 nothing at the machine changes. So the next run starts with
question y and fresh B1, B2. Nothing used the wind's value or the old state. Induction. The read digit stays on the carrier, its partner is replaced by h (the act on the world, with the door A).
**Checks** (`j1.py`): ALL 512 local states: one-to-one; 32 active states 0 errors in seven properties; idle states unchanged. 6000 steps, 1805 runs, holds up to 31: 0 errors, both questions asked about equally (CALCULATED).
**Control**: ring of 60 where used facts come back as supply: 4004 errors.

**Bill per run**: in: 2 clean fact digits (B1,B2; each further copy 1 more), 1 unknown wind digit, 1 door digit acted on (need not be clean). Out: 1 used fact cell (old question), 1 carrier digit in the wind. Token and program: unchanged, reusable.
Coming back of used facts harms the function only. **What must never come back: wind digits that left at ANY contact, also at apparently useless ones** (see D).

## Theorem J (limit for every adaptive plan; PROVED)
Let N be everything ever held in fact cells in the matter row, all insiders pooled. Then given any N=v, U is uniform on a set of at least q^n values: H(U|N) >= n digits, best chance to name U = q^(-n). The same holds for any subset of carriers.
*Proof.* (1) The leaving p never returns, h is uniform and independent of row 0 and U. So "p replaced by h" has the same joint law with row 0 and U as "p -> p+h". (2) Fix one full history of facts: all gates, dials and moves are then fixed, and "this
history happens" = "these contact answers come out in this fixed arrangement". (3) Answer j is a_j(z) + sum_{i<j} h_i<a_i,a_j> + known, with z the starting pairs, a_j a linear combination, <,> the pairing (the kick of contact i moves the state along a_i).
As the h_i are unknown and uniform, only sums r = sum l_j a_j with sum_{j>i} l_j<a_i,a_j> = 0 for every i say anything about z. For two such, r (l_j) and r' (m_i):
<r',r> = sum_i m_i [sum_{j>i} l_j<a_i,a_j>] - sum_j l_j [sum_{i>j} m_i<a_j,a_i>] = 0. (4) What is learned about U: r = u + k, k known, u on the carriers. Known ones pair to zero, so <u,u'> = <r,r'> - <k,k'> = 0. The learned u's
pair to zero in 2n dimensions: at most n of them. All other things are uniform, so U is uniform on the solutions. For a subset of carriers the learned combinations on it also pair to zero. QED
**With imperfect starts and catches.** Let d = missing digits of uniformity of all (U, unknown halves, wind used), from bias, correlation or friends; let m(v) = number of leaving digits that insiders got to know or got back as wind in history v. Then
 **H(U|N) >= n - E[m] - d.** *Proof.* Each such event is one more linear equation (digit = value, or later wind = digit left earlier), so U is uniform on >= q^(n-m) values in the ideal case. The relative entropy between the real and ideal laws of (U,N) is at most d;
 by the chain rule it is >= sum_v P(v)[n-m(v)-H(U|v)]. QED
**No gates between two pairs:** then a clean, known wind suffices and used pairs become fully known (so records can be rewritten): each field gives one combination of its two digits, afterwards it holds only that digit and wind. Same proof as S1's Theorem A.

## C. The price
**Counterexample.** Law c += x, record untouched, three clean cells: x in two places, p still on the record, nothing outside.
**Theorem P1 (accounting; any one-to-one world, U of finite entropy).** At any moment let I = everything insiders can reach, E = all the rest. The start, hence U, is fixed by (I,E). So
 **H(U|I) = I(U;E|I) <= H(E|I)**: what they lack is, to the last bit and relative to what they hold, in the rest. If x is a fact in I and p is wholly unknown given I, then p is fixed by (I,E): E holds all of it.
- *E caught whole with chance c (independent, seen to be caught)*: remaining H = (1-c) H(U|I) for that one catch. *Part E1 caught*: H falls by exactly I(U;E1|I) <= log|E1|.
- *Late*: only catches before the question enter the early transcript. A catch after it can't help with that question's past, but ends protection for all later questions.
- With robust facts and free computing on I, everything known from I can be kept and copied. Then protected amount = I(U;E|I) exactly: protection is exactly the irretrievability of the rest.
**P2 (two kinds of protection).** *Without robust facts* (my first law): nothing need leave reach. If place B alone fixes x, no region that misses B fixes p; to get p one must reach every place that holds x. Protection is non-copyability.
 *With robust facts* (this law): y is copied without trace, so all cells except that copy, wind included, still fix U. By S1's Theorem B / S2's Lemma 1 (sealed finite reach, repeatable contact, traceless copy, dial resettable) protection then ends after a return time.
 So robust fact + protection for ever needs: something leaves reach for good, or infinitely many states in reach, or the repetition is not possible.
**Not needed:** dirty memory (facts are clean; the unknown sits in wind and spare pairs, and only if gates between pairs exist); linearity of the observer (facts obey any one-to-one rule); a finite number of insiders; for P1 also not locality, energy, lattice.
**Needed:** for a deadline T, a finite world with return time > T is enough; for ever, an outlet without return. In the class above also: linear gates on pairs, and the menu.

## D. Attacks
Complete search over ALL adaptive plans, all readable combinations (`j2.py`, exact fractions; q=2). Best chance to name U:
| case | contacts | result | expected |
|---|---|---|---|
| law, n=1, no spare / one half-known spare | 4 / 3 | 1/2, 1/2 | 1/2 |
| law, n=2, no spare / one half-known spare (there one leaving partner per reading; it doesn't matter by step 1) | 3 / 2 | 1/4, 1/4 | 1/4 |
| CONTROL clean wind + spare; fully known spare; equal preparations (n=1) | 3 | 1, 1, 1 | above 1/2 |
| CONTROL clean wind, n=2; gate without kick, n=1 | 3; 2 | 1/2; 1 | above 1/4; 1/2 |
| returned token, n=1 | 2+turn | both digits, ALL 8 cases | break |
| caught with c=1/10, n=1, no spare, 3 contacts | 3 | 11/20 = (1+c)/2 | (1+c)/2 |
| same with one half-known spare, 1 / 2 / 3 contacts | | 0.55 / 0.595 / 0.6355 | **my expectation (1+c)/2 REFUTED** |
| caught c=1/2, n=2, no spare | 2 | 9/16 | ((1+c)/2)^2 |
The refuting numbers equal 1 - (1-c)^L/2, exactly the ceiling of Theorem J for n=1 (chance <= E[min(1, q^(m-n))]).
**Free retries (PROVED).** Let k be a known combination on a spare, k* its partner. Read a = k*+x with b = k*+x-p leaving (suitable gates bring a and b into position). a says nothing (k* unknown). Caught: a-b = p, and x is still intact (it pairs to zero with a): both digits.
 Not caught: k is spoiled, but a is now known and takes its place; x and p+(multiple of the old known k) are unharmed. So try again. After L tries failure is (1-c)^L; expected 1/c contacts per carrier.
 **So with gates between pairs, protection needs c * (number of contacts) << n; for ever, it needs c=0.** Without such gates a field can be tried once: I(U;N) <= n(1+c), a mild loss.
- *Coordinated observers in the matter row*: the theorem pools them. *Repeated runs on one carrier*: included; the same question gives the same digit, the other gives only old wind.
- *Observer in the waste stream*: BREAKS. Someone above catches p; the matter row can send x up in a later wind digit. He then has both. The limit is only for the matter row; there it stands even so, since nothing comes down.
- *Someone below*: sends prepared wind, i.e. d>0: up to one extra digit per prepared wind digit. *Equal preparations*: two copies give both digits. Both BREAK.

## E. What an ordinary start supplies
- **Yes:** uniform unknown wind, half-unknown or wholly unknown spare pairs, independence of digits that come from far apart. Uniform randomness is unchanged by the law, so no preparation is needed.
- **Partly:** carriers unknown to insiders (yes) but each prepared once, with no copy left near the machine (must be so arranged).
- **No:** clean fact cells (2 per run, for ever: an endless ordered supply); program, tokens; all matter in one row with nothing above or below. In a uniformly random start with matter everywhere waste is met by someone sooner or later,
  and no machine works. So the same one-sidedness serves both needs: clean cells coming in (observer) and waste not coming back (protection). They are two separate conditions; neither gives the other.

## Open, and put in by hand
- Open: why the menu has no gentler contact; whether a wind that spreads or dilutes (instead of a ruled lane) can give c*(contacts) bounded; the same with matter in all rows; a finite closed law with provably long return time against all plans.
- By hand: two kinds of cell; the contact and its exchange; turn and gates; order inside a step; wind direction; row condition; program, tokens, clean facts; one speed; flat lattice; finite states per place, infinitely many places. No quantum input. For comparison only: "copyable
  answer, at most n of 2n, partner carried off" resembles textbook decoherence; nothing here bears on Bell-type correlations: all is local and classical, so all Bell limits hold in it.
- Used: 88 of 260 s in total. SHEET-2 hashed first; its J3 expectation was refuted. The "gate without kick" control first did not break: my program merged plans that differ; corrected (all words of up to two gates), it breaks.
