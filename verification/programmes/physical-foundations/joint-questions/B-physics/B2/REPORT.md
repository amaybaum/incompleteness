# Line B2: one law with two kinds of matter, and the far link

*2 January 2027. One AI participant, reviewed by opponent BY, who rebuilt the three main theorems separately; all corrections are entered. Tags as in the common brief.*

**Words.** *Carrier*: a body that can be asked X or Z. *Partner*: the distant carrier linked with it. *Copy*: anything outside the carrier that shows the answer to one of its questions: another carrier, a memory, the maker's note, caught waste. *Silent*: the choice of question at one place can't be read anywhere else, not even by the other places together. *Sorting*: a far act that only tells which runs are which and changes nothing on average.

## Answer
1. **A copy of the answer to Z takes the surplus from every Bell test in which Z is one of the carrier's two questions.** If anything outside the carrier and the partner, present in the counted runs, shows the answer to Z and misses in a share ε of them (average over the partner's two questions), silence gives **S ≤ 2 + 4ε** [Lean]. With a perfect copy: S ≤ 2. Tests with two *other* questions aren't limited by it: Z can be fixed at +1 while X and Y give S = 4, silently [finite, BY].
2. **The law decides whether matter of the second kind is possible at all.** Where it is, organisation decides which kind a carrier shows, for tests with the copied question and for everybody who doesn't hold the last copy. Coexistence is shown here only in the ledger. Its question pattern was written in by hand, so by decision rule 4 this is an *engineered simulation*. The ordinary side needs no ban. The other side does (nobody reads hidden contents).
3. **The reverse is closed.** Matter whose whole content can be copied has S ≤ 2 if it is silent, by the same theorem. It can imitate the other kind only behind a wall.
4. **Who is linked can be decided by a contact in the world; the reach of the link can't be had that way.** In every law we have, both are supplied. Silence doesn't follow from the way a link is made. It follows if separate contacts have no order that shows in the chances.

Most of the ingredients are known: shared correlations exclude a Bell surplus, and surroundings make records ordinary [memory: Terhal, Doherty, Schwab; Masanes, Acín, Gisin; Zurek]. I don't claim novelty. What the programme gains is one short statement without quantum premises, covering copies, memories and waste alike, and `ordinary` for every plan with decisions, from exchange alone.

## I. One law, two kinds

**Theorem `one_copy`** [Lean]. Three places: partner P, carrier C, copy K read in one fixed way. *Assume:* P's question can't be read by C and K together; C's question can't be read by P and K together; all counted runs contain the copy. *Then* S ≤ 2 + 2(ε₀ + ε₁), where εₓ is K's chance of missing C's answer to Z when P asks x. The bound is reached for every ε up to ½ (`reached`), and each of the two silences is needed (`needs_P`, `needs_C`: S = 4 beside a perfect copy).
*Reason:* ask X on the carrier and read Z from the copy. Then both answers stand in one run.
*For an observer with a record* [Lean, BY's `record`, `budget`]: his own statistics of record and X answer stay within 2 if the distant choice can't be read from them. To transfer this to runs in which Z itself is asked, C's choice must also leave partner and record untouched.

| S of a carrier | Any copy outside carrier and partner is right in at most |
|---|---|
| 14/5 (law M, world W) | 80 % |
| 2√2 | 79.3 % |
| 4 | 50 % |

These numbers use silence only. Quantum theory is stricter: at most ½(1 + √(2 − S²/4)), so 50 % at 2√2 and 60 % at 14/5 [memory, BY]. There one weak trace is enough to exclude 2√2.

**How large must the surroundings be?** One good trace is enough. From silence alone, weak traces count together if they miss independently (majority vote) [finite]:

| Each trace right in | Traces that exclude 2√2 | Traces that bring S below 2.01 |
|---|---|---|
| 75 % | 3 | 27 |
| 60 % | 17 | 193 |
| 55 % | 67 | 785 |

**Theorem `ordinary`** [Lean]. *Assume:* contacts on separate carriers can be exchanged, with all chances and contents; a copy K of fact Z exists; I don't touch K. *Then*, from the time the copy exists, every finite plan of mine, with any decisions, has exactly the law of a world in which Z has a definite value. So nothing I can do speaks against "it simply has a value". *Who meets the assumptions:* the ledger and law M by last round's complete exchange counts [finite, source], W by its proof [source].
- **My own memory is such a copy.** For whoever remembers Z and leaves the memory alone, Z is an ordinary fact.
- **Ledger test** [finite]. Z of an open carrier is copied. With 3 copies and one out of reach, 0 of 225 plans of two questions show a difference; with 4 copies, 0 of 63 single questions. With all 3 in hand, 4 of 63 questions do. So "ordinary" holds for everybody who misses at least one copy, and ends for whoever gathers them all.
- **Why this fact and not another?** One copy isn't enough for that: in a fresh pair, X, Y and Z of a half all have a sure copy on the partner. With sure copies on *two* separate carriers only Z is left [finite, ledger]. In the ledger a record with a preferred question takes at least three carriers: the fact, a copy to compare, a copy out of reach.
- **Robust storage:** if an opponent spoils k copies at unknown places, more than 2k are needed for a majority [proof].

**What makes it permanent?** Nothing in the law, only that the last copy can't be caught again. In a world with a top speed, a copy flying away at that speed is enough, if nothing ahead turns it back.

**Reverse way.** If the content of a carrier can be copied, the twin is a copy with ε = 0. Then X and Z can both be learnt in one run, and S ≤ 2. This covers the devices under the rounded rule as far as their signals are copied. Exclusive questions inside ordinary matter always rest on a wall around the box.

**Waste.** A silent law with S > 2 can't export a good copy of the answer: caught waste is right in at most (6 − S)/4 of the runs, or reading it gives a message [Lean, as K]. Waste that doesn't show the answer isn't excluded.

## II. The far link

**Least price for a given S.** In a law with one definite answer per asked question, influence (by whatever path), tied settings or dropped runs must be paid [known theorem of Bell]. "One definite answer" also means that something fixes it, local chance included; the row "chance joint by law" gives this up. Shares concern setting pairs chosen evenly.

| Way out | Least amount at 2√2 | What inhabitants see | Does silence follow? | Limit of the rounded rule | Link native? |
|---|---|---|---|---|---|
| immediate influence | runs reached: 41.4 %, (S−2)/2 [Lean per run] | nothing, if silent | no, extra condition | conflict: news has a top speed | who is linked: yes; reach: law |
| extra path (carriers stay neighbours underneath) | the same | the same | no | conflict: fixed lattice | yes, the contact leaves the path [conjecture, no law built] |
| hidden order | not a way of its own: the price of influence | nothing, if silent | it *is* the question of silence | as above | – |
| settings tied to the start | the unlucky setting pair is met in 14.6 %, not 25 % [proof] | choices that are only seemingly free | no: what P can read must also be independent of C's setting [finite, BY] | none; S = 4 was shown [source] | no, prepared |
| dropped runs | 20.7 % of pairs on average, (S − 2)/4, and this is reached [Lean, BY's `lost`; finite]. 29.3 %, 1 − 2/S, if all setting pairs lose equally [Lean per run]. Other limits hold if pairing depends on both sides, e.g. by arrival times | gaps in the record | yes, if local; not for the sorted rest | none | yes |
| several results per question | share of doubled runs at least (S−2)/2 [proof] | each life sees one result | yes | none for a few questions; long unmerged records outgrow the room | pairing at the meeting |
| chance joint by law | no amount: the far *result* matters, the far setting doesn't | nothing | it is assumed | conflict, if the rule fixes each result locally | – (usual reading of quantum theory; the source of the result stays open) |
| common past, or a conserved quantity, alone | not possible: S ≤ 2 | – | yes | inside it | yes |

**Doubled laboratories** [Lean `lives`; idea known, Brassard and Raymond-Robichaud, memory]. No influence. Each laboratory goes on as two, one for each answer. When two lives meet, they go to the one they fit. For all settings each life meets exactly one other, no life is dropped, and each sees S = 4. Every silent table for two places with rational chances can be made like this [proof: the number of lives with a given answer depends only on the own setting]. So later settlement gives silence for nothing, and no limit at 2√2. *Price:* if every life wins every time, a laboratory needs 2ⁿ versions after n open questions [proof, BY; finite for n ≤ 5], while the room reachable in time t grows only as t³ on a fixed lattice. And a routing at the meeting is supplied. Someone outside sees plain ordinary matter.

**Is silence automatic?**
- *"No single contact tells the partner apart" isn't enough* [Lean]. In a small law the far act changes no chance of any single contact, in any state. Two contacts in a row show it with certainty.
- *No order in the chances gives silence* for every plan (last round's `Parted.silent`; `ordinary` uses the same step).
- *No order in the single runs gives S ≤ 2* [Lean `no_order_bound`], influence or not. **So with S > 2 and definite contents, the order of separate contacts must matter in single runs.** In every silent world of the table below it vanishes in the chances of the results. That's what the hidden digits are for. Whether every silent law must be like this wasn't shown.
- *Flat laws* [Lean `flat`]. If near contacts feel only an average content and pass it on additively, every far act that only sorts is silent, for all plans. This doesn't select 2√2.

**Does the kind of contact that makes the link matter?** Not for silence, but for the limit. A contact can decide who is linked. In every law we have, both this contact and the reach of the link are supplied, the birth contact, its secret digit and the far flip included.

| World | Link made by | S | Silent |
|---|---|---|---|
| parted ledger | the comparing contact | 2 (three-laboratory rule beyond ordinary) | yes [source] |
| law M | the comparing contact, from two settled carriers, all runs counted | 14/5 [finite] | yes [source] |
| world W | supplied pairs; also by comparison when crossing | 14/5 [source] | yes [source] |
| world Z | supplied | 4 | yes [source] |
| Z with a *birth* contact (mine) | a contact giving two blanks the same fresh unknown digit | 4 [finite] | yes: 0 of 11,568 near plan, far plan and time combinations [finite]; all plans [proof; BY: 0 of 20,000 long random plans], while the digit stays secret and no carrier is handed over later |

If the comparing contact makes the links, everybody holds it. Then two near halves can be compared, and last round's theorem gives S ≤ 2√2, *provided* the comparison fits the single answers also against the far ones, pairs are equal and independent, and all is silent. A link made by a contact that doesn't compare has no such limit: Z with birth reaches 4. I don't explain why nature would use the first kind.

**Who may know what?** In M and the ledger the maker may publish his result; only the digits drawn at asking must be unknown beforehand. In Z with birth the digit must stay secret from birth on; a maker's note gives a message [finite]. In general: if answers are fixed at birth, a complete maker's note is a perfect copy, so S ≤ 2 or a message.

## Two perspectives
| Result | Outside | Inside | Connection | Supplied |
|---|---|---|---|---|
| one copy | not needed | all premises are readable statistics | – | a copy, silence |
| ordinary | state may hold no value for Z | no plan without the last copy shows this | proved for every finite plan | exchange of separate contacts |
| demon and S > 2 | with definite contents the demon knows every answer | nobody inside, carrier and partner apart, may know it better than (6 − S)/4 | proved: a reader of the demon's list would break silence or have S ≤ 2 | silence |
| no order | hidden digits settle who came first | the chances don't show it | proved: no order in the runs gives S ≤ 2; no order in the chances gives silence | fresh digits |
| birth in Z | S = 4, native who-is-linked | silent, records | count, paper for all plans | the far flip, secret digit |

**Better equipment.** `one_copy` holds for any K, any number of helpers, any law. `ordinary` ends when the last copy is gathered. Silence in Z with birth and in the ledger ends with one contact that reads the hidden contents.

## What failed, and what is open
- I expected silence to follow from native links: no. I found no reason for the reach in any law.
- No law here contains the rounded rule's devices *and* carriers of the other kind. The coexistence result is shown in the ledger, whose question pattern is quantum bookkeeping written in by hand.
- The weak-trace numbers need independent misses. Silence among more than two exchanging places isn't proved for the ledger.
- *Most useful next step:* a law in which the contact that copies Z is the same one that compares (ZZ). In the ledger it is; why X and Z exclude each other there is still supplied.

**Files.** `OneCopy.lean`, `Ordinary.lean`, `Link.lean` (core Lean, standard axioms), `check.py`, `check.sh`, `check.log`; `record`, `budget` and `lost` are in the reviewer's `BY/Budget.lean`. CPU about 25 s.
