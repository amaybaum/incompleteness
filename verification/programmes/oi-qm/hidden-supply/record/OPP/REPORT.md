# OPP: making the protection end
Class: law KICK's contacts (gates between pairs chosen by facts, turns, free rules on facts, a ready token shows x and exchanges its digit with the pair's p), supplied from ANY one-to-one store. N = ALL hidden digits outside the attacked records (store, partners of probes and helper cells). Lifetime = useful readings (token contacts that show something) until digit n+1 is a fact. The law and the mixing rule are known to all.

## Results first
| observers | lifetime against N | label |
|---|---|---|
| (h) only repairing and asking | **no end from the hidden side**, even with ONE hidden digit used for ever (or none). Function ends when clean digits run out | PROVED for the facts; ALL CASES 729 contents x 3 digits, one history of 30 shifts |
| (f) finite region or speed, supplies pass through it | **linear**: at most N+4 token contacts; in steps (N+4)/(ready tokens passing per step) | PROVED for linear stores; any mixing: see 2 |
| (f') NEVER touch a supply, only exchange cells of a block a machine keeps repairing | **linear too**: about N/2 repair rounds for random linear stores | CALCULATED, N up to 32 |
| (a) everything everywhere | linear in readings, no better than (f). In STEPS it can be shorter: tokens within reach can be read side by side | PROVED / paper |
| all of them, count mod T | at most T further meetings with one spent token, whatever N is | PROVED; ALL plans T=1..6, 8 |
So with KICK a hidden store is a stock against hostile observers. Mixing, returning waste and hiding the store don't change this. Endless protection needs endless fresh digits, or cells that can't be exchanged (block identity).

## 1. Cheapest attack (one probe, two clean fact digits)
Ask the probe, turn it, ask it again, and so on. Each contact shows the digit the token before had, and gives the store a known digit back. As soon as the next token digit can be computed from the facts, the probe is a pair known in BOTH digits. One gentle gate and one reading show x of the record; one more reading shows p.
**Theorem 1 (PROVED, linear stores, any prime q).** Store of N digits, one-to-one linear step, contact exchanges digits. The probe is known in both digits after at most N+2 contacts, both record digits after at most N+4. *Proof:* every digit handed out is a linear form in the N store digits and the probe's first partner. That is N+1 dimensions, so among N+2 forms one depends on the earlier ones, and those are facts.
- ALL stores for N=1 (2), N=2 (48), N=3 (11,232): largest value N+2, reached by all, 36 and 7,776 of them. Samples for N=4..40: N+2 is the largest and most frequent value.
- Run on the contacts, all starts, one store each for N=1..4: both digits right in all (81, 243, 729, 2,187).
- CONTROLS: one contact less: second digit right in 1/3 (chance). Fresh independent digits: 1/3, and never known.
- The linear life is also REACHED: N fresh independent digits, each used once, protect for N readings (N7 theorem). So linear is exact, not only a bound.

## 2. Bound for every mixing rule
**Theorem 2 (PROVED).** Let h_t be what is still unknown of the t-th token digit, given the earlier facts. If observers give back only known digits, or nothing, the h_t add up to at most N+1, for EVERY one-to-one store (each digit is a function of the hidden start and of known things). So among T readings one token has h at most (N+1)/T on average. Used as a refill it gives 1-h of digit n+1 (N7 theorem). After 2N+2 readings at least half of digit n+1 is out.
- CALCULATED: 324 random mixings (exact over all starts), N=1..7: sum never above N; half a digit leaked after at most N+2 readings.
- *Where it stops:* (i) it counts knowledge, not computing. For a nonlinear store the prediction may need up to q^N steps or that much memory. **Observers with a limit on computing aren't excluded from an exponential life** (open). (ii) FULL certainty may come later than 2N+2 in nonlinear stores (seen for N=4, 5); a leak of nearly a whole digit doesn't. (iii) If outsiders keep adding digits nobody knows, N grows with them: this is renewal from outside, not a closed world.

## 3. Attack without touching the supply
Insiders own cells with one known digit (allowed start), one of them with p known instead of x. Each round they exchange one cell of the block at random; the machine repairs and shows its four facts. Both digits of a foreign pair become facts after
| N | 1 | 2 | 4 | 8 | 16 | 24 | 32 |
|---|---|---|---|---|---|---|---|
| rounds (one loose cell) | 3-7 | 4-6 | 5-7 | 3-8 | 11-12 | 15-17 | 20-21 |
CONTROLS: fresh digits: never in 60 rounds. No exchange after the first round: never. Kicks known: 3-8 rounds whatever N.
**So "used again while out of reach" fails if the repaired cells are within reach: the kicks carry the store's digits out.**
**Exception found (PROVED).** If ALL cells start with x known and observers do nothing but exchange cells, the attack never succeeds, for any store, even with known kicks. Every check of this code has coefficients that add up to 0, so adding one amount to the p of every cell changes no fact. One digit stays hidden for ever. Fragile: one cell prepared or read differently ends it.

## 4. Used up, used again, renewed
- **Used up:** life = N readings at best. Reading takes one digit of ignorance each time, whatever the store does.
- **Used again:** without end for honest use, or if hostile observers reach neither supply nor cells. Not against section 1 or 3.
- **Renewed:** a closed one-to-one world has a fixed total, so renewal only moves ignorance about. A stream from an endless outside with fresh independent digits lasts without end at a finite rate: as many digits per step as ready tokens are used per step.

## 5. Least digits per repair
- **Hidden, hostile (PROVED in this class):** each check shown from an unread pair uses one refill digit. The limit is guaranteed only while all uses together stay at or below N; beyond that, observers who make the contacts themselves get digit n+1. A repair must show at least H(e), the uncertainty of the damage: log3(40) = 3.36 digits for one random single shift, so 4 whole checks. **So at most N/3.36 guaranteed repairs.** (Observers of section 3 only need longer: about N/2 rounds, 2N readings.) If four checks are always made: N/4; KICK with double reading: N/8.
- **Watching is cheaper than repairing:** two suitable checks notice all 40 shifts (120 of 3,160 pairs do; no single check does). Added up over 6 blocks they still miss 0 of 240 single shifts (control, one sum: 60 missed). So quiet rounds can cost 2 digits for B blocks together, if at most one shift falls in a round. Not built.
- **Hidden, honest:** 0. The checks show only the damage; the unknown digits protect against people, not against faults.
- **Any law with repair by facts, no block identity:** at least 1 digit in three repairs (N7). Between 1/3 and 3.36 nothing is known outside the token class.
- **Clean, both (PROVED):** the block returns to its old state, so the rest must take up H(e): at least 3.36 clean digits per random single shift, less if shifts are rare and facts are packed. C clean digits allow at most C/H(e) independent repairs. In a closed world the damages' own uncertainty is finite too.
- Running out of clean digits doesn't stop the attack: it needs two.

## 6. Counters without limit
**Theorem 3 (PROVED).** A token whose readiness has K values, changed by every meeting in a one-to-one way that doesn't depend on the pair, is ready again after at most K meetings. Its partner digit then goes into a known pair. ALL turn plans for T=1..6, 8: exactly T meetings, never fewer.
- *Necessary* exactly if all three hold: spent tokens can be met without limit; protection shall never end; the class is as in the theorem.
- *Not necessary:* (i) with a finite store, since life ends after N+4 readings anyway. A count of T = N+5 values, about log_q(N) digits per token, isn't the weakest link. So counters are exponential in THEIR digits, but the supply caps the total at linear. (ii) If spent tokens leave for good, faster than any observer: needs endless space. (iii) With block identity only if the reader itself can't be met again; not examined.
- A rule that lets facts set a count back is worse than none: a spent question token is ready at once and two contacts open the record. A store that takes tokens back needs such a rule, so observers must not be able to use it.

## 7. Limits, faults, what is by hand
- By hand: the class, the code, the store as a line of digits with one step per contact, free choice of contacts. In the moving law of N7 probes can't be turned; an attack using only its seven rows wasn't built.
- Not covered: laws that never show the checks; laws with block identity; bounded computing.
- My faults: first store program didn't take tokens back and the first mod-T test forced turns (both replaced, outputs kept). First region run gave insiders cells known in both digits, a forbidden start. My guess that equal cells suffice was wrong and led to the exception in 3.
- Sheets hashed before the programs (SHEET.sha). Programs: store.py, attack.py, closed.py, region.py, region2-4.py. 17.8 s used.
**Advice:** the plan's stopping rule (only linear, for every mixing and by proof) is met for this class. Exits left: block identity, a stream from outside, limits on computing.
