# I2: can a working observer arise and keep obtaining new information?
**Answer.** Partly. Not under the released rule. With two changed table entries, yes for the smallest recorder: one stored bit, held at rest, released on request, reused without limit.
It forms from 8.6 % of all random 6-cell clouds, but only in perfectly blank surroundings. It does not repair itself, does not learn, and dies quickly in disorder.
Blank capacity is needed only for records that can still be checked against their source. Such service costs one bit of order each and must end in a finite world.
I had not seen a proposed solution to this question; I read only `lib/` (SM 4.1, 4.2) and the sheets.

| Mechanism | Law | Result | Status | Extras charged |
|---|---|---|---|---|
| any object | released rule, all d, q | effect of event is independent of cue and of the object: no release on request | paper | none |
| any object | rounded rule, d=1, q=4 | 0 of 4096 clouds settle into matter | calc | none |
| generic start everywhere | every reversible law | formation = loss at all times; chance = plain counting | paper | none |
| start with order D | every reversible law | P(form) <= (D+1)/log(1/u) | paper | order D |
| checked records | every reversible law | total services <= initial order D, also with resets; finite world <= half its capacity | paper | no return of the source |
| moved records | law 354 | value goes into the body, old value goes out; any number of times | Lean (one pass) + paper | empty gaps, carriers >= 14 apart |
| formation from cloud | law 354 | 487 of 4096 form, 351 also serve long | calc, exact count | blank surroundings, carriers from the left |
| one entry changed | law 482 | matter rests and waves travel, no such body | calc | one table entry |
| copy kept by source and body in a stream | 4096 laws | not found | calc, words <= 3, 40 bodies | - |

## Strongest construction
- Line of cells, values 0-3, x'=G(left,right)-x_before. Law 354 is the released table except G(0,2)=0 (not 2) and G(1,2)=1 (not 3).
- A lone 2 rests. Values 1 and 3 travel. A pair of 2s stores a bit in its spacing: "22" gives 1, "2.2" gives 3.
- A passing carrier leaves its value in the spacing and takes the old value away. Source gone, the value stays; the next carrier brings it out.
- Clouds: formation was decided at a fixed time, before any event arrived. Unconditional share 351/4096 = 8.6 %. Given formation 72 %. At most 21 of these were bodies from the start.
- Second receiver: two random clouds, both formed and joint service in 20 of 3000 (0.7 %). The second one stores what the first released.
- Controls: empty centre gives delay 0; prebuilt body always works; released rule 0; exact reversal 200 of 200 (laws 362, 366).

## Starts compared (law 354; formed / formed and long service, per 1000)
| centre | blank | 0.3 % of sites filled | 1 % | 10 % | uniform |
|---|---|---|---|---|---|
| random cloud | 119 / 83 | 108 / 7 | 39 / 0 | 0 / 0 | 0 / 0 |
| correlated cloud (equal pairs) | 341 / 290 | - | - | - | - |
| correlated cloud (opposite pairs) | 579 / 333 | - | - | - | - |
| prepared body | 1000 / 1000 | 623 / 60 | 211 / 0 | 0 / 0 | 0 / 0 |

Larger clouds do worse: law 362 serves for 10 % at 6 cells, 1.5 % at 12 cells.

## Where the order comes from
- Out of the start: blank cells around the cloud and empty gaps in the stream. For moved records this order is not used up; the leaving stream is as orderly as the arriving one. It must keep arriving.
- For checked records it is used up, one bit per bit. An infinite orderly inflow can pay for ever; a finite world or a finite prepared region cannot.
- In a finite ring the recorder soon reads old news: with k carriers everything repeats after k+1 readings.
- Lifetime: with random carriers at density rho on one side the loss rate is about 0.2-0.5 rho^2 per slot. Longer bodies (2, 3, 4 cells) do not live longer.

## Damage and repair
- 375 single-cell changes at the body: long service survives in 24 (6 %). Odd-valued defects fill space for good (proved: a parity sum is conserved).
- No repair found. Any repair of k possible defects must export log k bits (paper).
- Renewal here is only reuse: each new event resets the memory. Nothing rebuilds the body.

## Strongest obstruction
- Released rule: superposition. Whatever is there, the event's effect is the same.
- In law 354 the pattern of carriers obeys the released q=2 rule by itself. A record can change the value a carrier has, never whether or where it goes. This action is weak.
- Order: 0.3 % disorder already stops long service in 94 % of prepared cases.

## Strongest counterexample to my own answer
- The behaviour test alone does not find observers. In law 354, 266 clouds without a detected body also give a delayed, cue-released answer. A debris carrier flying away can hold the value (checked directly: one receding carrier, no body, delay one). Law 482 and L4 do this too.
- So "retained difference controls later action" is satisfied by a photon-like memory. What is special about the body is only that it stays in place.
- A sceptic may call the body a one-step shift register, not an observer. I would accept that: "recorder" is proved, "observer" is not.

## Predicted wrongly
- A lone carrier changes rest matter in L4: wrong, it only shifts it. My first read-out score then counted a second vacuum as an object; discarded.
- Formation share in the first test: guessed 1-6 %, found 17 % (law 366). Repeated service there: far worse than the single test (94 against 487).
- Correlated starts: factor 4 better, I had allowed 3. Laws with a copying body: 18 found, I guessed at most 10; one-way versions: guessed some, found none.

## Additional assumptions
1. Law chosen by search: 66 of 4096 laws have a body made by test collisions and serving; 354 is singled out as nearest to the released table. No principle selects it.
2. Law 354 is not symmetric under x -> -x. No sign-symmetric law of the family has a body that both forms in the test collisions and serves.
3. One space dimension, one sublattice class. d >= 2 is open.
4. Events come as isolated carriers from the empty side of the start. Crossing debris only adds delay in laws 354 and 362; in 366 it often ruins the service.
5. "Long service" is a 20-carrier test in clouds. Unlimited service is proved only for a clean body with spacing >= 14.
6. Lean covers the one-pass table in a finite window; the step to the infinite line and to all N is a written proof.

## Next test most likely to change the answer
Find, in the same kind of family with one more value or in d=2, a body that (i) keeps a checkable copy in a one-way stream and (ii) decides whether a carrier leaves. If none exists for a structural reason, "recorder yes, observer no" becomes a theorem for small laws.
