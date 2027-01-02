# A2: how far does the exclusion of one undisturbed hidden balance reach? (A4, A5, A6)

**Words.** *Contents*: everything real that later answers depend on. *Spread*: how often each of the contents occurs. *Reading q, m, k*: yes/no questions to one body, here along 0°, 45°, 90° or, for exact counting, 0°, 60°, 120°. P(q→k): chance that q and then k give different answers. *Excess* Δ = P(q→k) − P(q→m) − P(m→k): quantum chances give 0.2071 for 0°, 45°, 90° and ¼ for 0°, 60°, 120°. *Distance* of two spreads: the largest difference in the chance of any set of contents. *Alike*: same counts in all plans of a named class. *Twins*: two single contents that no plan tells apart. *Keeper*: an inhabitant who keeps every device used later, and may use it again. *Onto*: an act reaches all contents (a one-to-one act on finitely many always does).

## Answer
1. **The exclusion needs far less than last round's version.** Only the middle reading must repeat, and only two spreads must agree: after an unused q and after an unused m. It holds on every measurable space, with chance, and with errors: **Δ ≤ (repeat error of m) + (distance of the two spreads)** [Lean `one_body`]. Each term is needed, and each can carry the whole excess alone [finite].
2. **Links, memory, reuse, shared surroundings and made answers don't get round it. They move the hidden change out of the body**, into a relation or a memory. Even a common source that no reading touches can do this: it stays as it was, but its relation to the body changes.
3. **A world wholly in balance can't show quantum chances, and a fixed amount of order must be there.** Take any one spread of body, devices and surroundings that is kept by every reading. Somewhere the whole start must be at least 1 + 2Δ times as dense as this spread: √2 times for 0°, 45°, 90° [Lean `least_order`, `order_stays`]. Its average distance from that spread, over the three readings, is at least 2Δ/3 if repeats are exact [Lean `least_distance_average` in `../LX/MutD.lean` for the three spreads after the readings; that a start is at least as far off: `start_distance` in `../AX/Distance.lean`, one start, and the same step for three starts [proof]].
4. **Your deciding question has two answers.** *For the later service of the body alone: yes.* Six contents are enough, in a closed one-to-one world whose body starts in balance [finite]. *For keepers: no*, if contents are finite up to twins, acts reach all contents and move them definitely, and notes are passive. Then quantum chances contradict the likeness [Lean `keepers` in `../AX/Joint.lean`; `closed_triangle` for finitely many contents and definite answers, `closed_triangle'` in `../LX/MutM.lean` also for endless ones]. With definite answers, alike spreads differ at most by twins [Lean `only_twins`]. Passive means: an answer can be noted without changing anything else. Five ways out remain; they are listed below.

## A4. The one-body exclusion
**Theorem** [Lean `one_body`, `one_body_kept`]. *Assume:* (i) contents fix the chances of fresh later answers m and k; (ii) P(m→m) = ε; (iii) the spreads of contents after q and after m are at distance at most δ. *Then* P(q→k) ≤ P(q→m) + P(m→k) + ε + δ.
*Proof:* if the noted answer differs from k's, it differs from m's, or m's differs from k's on the same contents.
*Not needed:* repeats of q or k, a kept start, equal starts, anything about k's effect, finiteness, one-to-one laws. q needn't be a reading: any yes/no note will do.
*Inside:* whoever counts Δ and ε has shown δ ≥ Δ − ε, given (i). (i) can't be counted.

**Both ends are reached** [finite]. Six arcs: ε = 0 and distance exactly ¼ between any two of the three spreads. Eight answer patterns: one even spread kept exactly, ε = ¼, same chances ¼, ¼, ¾.

| Escape tried | Outcome |
|---|---|
| countable or continuous contents, chance in the law | none [Lean] |
| answers made by the contact | none: with ε = 0 the answer is already fixed by the contents reached after m [proof] |
| device linked to the body through a common source of chance | works for the body only. Example: body and devices share a random shift of the six arcs. Body and source each keep their own spread **exactly**, all chances are right, but their relation changes [finite] |
| the same, with the relation of body and source kept too | none: count the source among the contents [Lean with (i)] |
| device with memory, or used again | the same: the changed spread is that of body and memory [proof] |
| shared surroundings | the same, if a reading changes them; otherwise none |
| repeats only roughly | needs an error of at least 0.207 (¼ in the rational test) |
| spread kept only roughly | needs a distance of at least 0.207 (¼) |

**How much order?** [Lean] If three readings leave spreads of at most r times *one* spread μ, then r ≥ 1 + [P(q→k) + P(k→q) − P(q→m) − P(m→q) − P(m→k) − P(k→m)] − the three repeat errors. A start within factor r of a balance kept by every contact stays within r. So:
- Some part of the start is at least √2 times as dense as the kept spread (3/2 times in the rational test). *Only if the start is even on its part* does this mean: it fills at most 71% (two thirds). The closed six-arc world is of this kind and reaches two thirds exactly: 4 of 6 device contents [finite].
- The order must be *there*. Nothing here shows that it is used up. Nor is it all due to quantum chances: an ordinary repeatable answer with a yes/no note already needs 2.
- *Unnamed in the formula:* the reading is chosen from outside. If the choice belongs to the contents and is linked to the rest, each choice may have its own balance, and the theorem is silent.
- Let each reading also leave a yes/no note, and let answers repeat. Then r doubles to 2√2, or 3 in the rational test, *if* in the kept spread the note is even and independent of the body's contents [proof: the note agrees with the body, which halves the room]. If one and the same note serves all three readings, independence of m's answer is enough [proof: in all three tests used, the note must equal m's answer]. Evenness alone isn't: linked notes need only 2 and 1.7071 (`../AX/REPORT.md`). That this number looks like the quantum limit of S comes from the same angle. I claim no link.
- Directions every 30° need 3/2 [numerical]. All directions in a plane can be had with π/2, all in space with 2 (Kochen and Specker's model [memory; proof for the factor]). Whether less suffices is open.

*Number of contents:* six suffice; four don't [proof]. With four, each answer would sit on two contents, and then the chances after a 60° reading add up to 3/2. Five don't either if answers are read off [finite, `../AX/REPORT.md`]; for answers by chance five is open.

## Keepers: the strongest obstruction
**No erasure** [Lean `no_erasure_general`]. Let the numbers that can be shown about everything that remains depend on finitely many independent ones, and let an act reach all contents. If two spreads are alike after the act, they were alike before. Nothing is assumed about looks. Quantum theory with finitely many levels, waves as contents and one-to-one (unitary) acts fits and passes [finite example in `../AX`; not shown for endless levels]. The algebra is one line: a one-to-one linear map of a finite-dimensional space into itself is onto. What it says physically is more than "the law is one-to-one": the undone view of each number is itself showable, without an undoing act.

**Only twins** [Lean `products`, `only_twins`, `only_twins_finite`]. Let answers also be fixed by contents, and be noted passively. Then the product of two showable numbers is showable. So two spreads alike in all plans give equal weight to every class of twins. There is no genuine likeness. The state space is a simplex if, besides, every spread over the classes can be prepared. The premise of finitely many numbers then amounts to *finitely many classes of twins*: a finite automaton, up to twins. It isn't natural for continuous matter or an endless supply of devices. Plans no longer than that number less one suffice [proof; 1,500 random worlds agree, finite sample]. For definite laws this isn't independent of Moore's theorem on automata (1956, Theorem 8): it follows from that theorem plus "one-to-one" [memory; `../AX/REPORT.md`].

**Consequence** [Lean `keepers`, which also allows answers by chance and endless spreads; `closed_triangle`]. Take one body and the devices for m and k. The first device may be lost for good. If the spreads after unused q and after unused m are alike for keepers, the triangle rule holds. **So no such world has quantum chances along three directions and hides its unused readings from keepers.** The difference isn't tiny. With finitely many contents: read m, repeat this contact until everything is back, read k. This one plan shows at least Δ − ε [proof]. Its price is the time of return, which may be enormous. Any other plan that gives both answers with their usual chances does the same, whatever the law [Lean `both` in `../AX/Joint.lean`].

**Five ways out.** Each has an example, so no clause is idle:
| Dropped clause | Example |
|---|---|
| everything later is kept | six arcs, used devices lost [finite] |
| acts reach all contents | two bits, each reading clears the other: 3 accessible numbers for 4 contents, no twins, 00+11 alike 01+10 [Lean] |
| finitely many numbers | an endless row of fresh digits; old contents are pushed away and never met again [proof]. The law is exact; what is missing is an act that undoes |
| contents *move* definitely (answers may come by chance) | six labels moved by a die [proof] |
| passive notes | six arcs, turning, one look per run: 4 numbers for 6 contents [Lean `one_look`]. With quantum chances: the world of locks [finite for three balls, proof for more; `../NR/REPORT.md`] |

*Against the coordinator's hint 3:* sharply prepared devices and contents that are pairwise distinguishable aren't needed. Loss of the first device doesn't help. Passive notes are an extra clause the hint didn't name.

**Same matter on both sides** [finite]. Bodies are a label (six) and a digit (four). A reader is itself a prepared body: the body leaves as a copy of the reader, turned to fit the answer, and the reader goes off with the old body. This is one-to-one with a blank note, needs no other dice, and gives all chances of the rational test. Fresh readers find the fair mixtures along 0° and 60° alike. Two things betray them: reading the leftover again (difference ¼), and **using the unknown body as a reader** (a 0°-yes body is still yes in all runs or in 5 of 8). So likeness of bodies isn't likeness of devices.

*The world of locks and the five ways out:* it is finite, one-to-one and definite, and it keeps everything, so it takes the fifth way alone: every copy or use of a fact changes a key, no note is passive, and a noted reading can't be undone; its locks are written into the law.

**Sharp devices** [proof: three is odd; `trine`]. With sharp contents and a definite law, three contents a third of a turn apart give yes in 0, 1, 2 or 3 of three cases, never in half. A sharp device differs from ½ by at least 1/6. So either the sharpest preparation of a body is itself a spread, or devices can't be sharp.

## A5. Five kinds of balance
| Kind | Verdict |
|---|---|
| 1. One spread of everything kept by all readings | **Excluded** with repeats and quantum chances, on any space, with links and chance counted in [Lean] |
| 2. A spread that is kept, given something that changes | **Possible**: the digit in the same-matter world stays even, given a label that readings change [finite]. Last round's dice theorem applies: if the label has a law of its own, such a balance only throws dice |
| 3. Different spreads, one class | Service of the body: **possible**, distance ¼, countable difference 0 [finite]. Keepers: **excluded** under the clauses above [Lean]; **possible** without passive notes, in a law built for it (locks); **open** whether a law does it for a reason of its own |
| 4. The class changes, one count stays | **Possible and ordinary**: start 60°-yes, unused reading along 0°: yes along 0° stays ¾, along 60° falls from 1 to 5/8 [finite] |
| 5. Only the means are too small | **Possible**: in a ring of n cells, contents look the same for n − 1 looks and differ with certainty at the n-th [finite]. This isn't hiding by law |

So *"the class is kept while the spreads in it really change"* is consistent. In every example something leaves for good, is never asked again, or is supplied as fresh chance. The table of chances is supplied too. These examples show possibility, not origin.

## A6. Sizes
D: largest countable difference in the allowed plans.
| | Bound | Level |
|---|---|---|
| countable ≤ hidden | D ≤ distance; no bound in the other direction: ¼ against 0 | [proof, finite] |
| hidden ≥ excess | distance ≥ Δ − ε. Over three readings with exact repeats, a fair start is moved by at least 2Δ/3 on average; repeat errors subtract a third of their sum. Six arcs reach it: 1/6 | [Lean `one_body`; `least_distance_average` in `../LX`; finite] |
| start not exactly as meant | adds at most its distance, for each of the two starts | [proof] |
| n independent copies | at most n·D, where D is taken **beside the other copies as helpers**; 0 stays 0 | [Lean `copies`] |
| the same, chances near ½ | at most about η·√(2n): about 1/η² copies are needed; 2 ln(1/w)/η² suffice for error w | [proof, standard] |
| copies that share one hidden content | never more than the hidden *distance*. But they can show all of it: in six arcs two bodies with the same arc, read along 60° and 120°, differ in ½ or ¼ of the runs, where one body shows 0. Whoever can make such pairs breaks the likeness | [Lean `common_source`; `common_source_amplifies` in `../LX/MutM.lean`: two forgetful bits, from 0 to certainty; finite] |
| same body, more looks, fresh devices | no gain after the first look in these worlds: later counts depend on the answer only | [proof] |
| same body, keepers | the gain can be from 0 to ¼ | [finite] |

*Example:* η = 0.01 needs at most 92,104 copies for an error of 1 in 100. These must be made alike and independently, each with a fresh blank note, and be counted without drift. Independence can be tested in part, by joint counts of the copies.

## Protocol's points
| Claim | Outside | Inside | Step | Supplied | Better equipment |
|---|---|---|---|---|---|
| one-body rule | spreads after q and m differ by ≥ Δ − ε | Δ, ε | Lean | contents complete, fresh devices or devices counted in | result stays |
| least order | start somewhere 1 + 2Δ times as dense as any one spread kept by every reading | not measurable directly | Lean | such a spread exists; readings chosen from outside | stays |
| keepers | with definite answers, likeness means twins | a plan exists; its length may be out of reach | Lean | acts onto, finite up to twins, definite movement, passive notes | this *is* the better equipment |
| six arcs | contents change | nothing, until a device comes back | finite | table, loss of devices, digits | falls for keepers |

*Origins, for the restriction in the six-arc and same-matter worlds.* In the law: excluded, since the law lets leftovers be read. Hidden: supported only while used devices stay lost. Made by the contact: the new contents are; the answer is read off. *Kind of likeness:* a consequence of the acts available. *Constitution:* body = label and digit; device = the same and a blank note; each reading uses up one prepared device, and sharp labels never increase in number.

## What fell
- My first inequality had three error terms; one is enough.
- My guess that sharp devices are the heart of the obstruction. It is return, or passive notes.
- "A common source that readings leave alone is no escape": my own example refutes it. What must be kept is the *joint* spread of body and source.
- "Copies from a common source show nothing new": two bodies with equal hidden contents show everything.
- "The arcs model is the cheapest for every number of directions": false for five (1.427 against 1.545).

## What an opponent should attack first
1. **Passive notes.** If every look reacts back on what it looks at, as in reciprocal matter or with waves, `only_twins` and `keepers` say nothing; only `no_erasure_general` stays. The world of locks shows that there is room. **Open**: does a law that wasn't built for it do this, and for what reason?
2. "Finitely many accessible numbers" is meant over *all* contents, including those never prepared. Pilot waves don't need this way out: a finite one exists (line B), and it escapes because noting kicks.
3. `least_order` speaks of *one* spread kept by every reading. A balance kept only on average over readings chosen at random isn't excluded. It bounds the largest factor; the distance 2Δ/3 is the average that limits free energy.
4. Hypothesis (i) for linked devices: everything that later answers depend on must be counted in, or the theorem is misapplied.
5. Novelty (`../LIT/NOVELTY.md`, item 3): a heat cost of such models has been discussed and disputed (Cabello and others 2016; Prunkl and Timpson). No earlier bound was found on how far the hidden start must lie from a spread kept by all readings; the search was thin. The one-body rule is close to Spekkens' and to Leggett and Garg's results [memory], the keepers' theorem to Moore's.

*Files:* `Triangle.lean`, `Closed.lean`, `Copies.lean` (Mathlib), `Small.lean` (core); `worlds.py`, `more.py`; `check.sh`, `check.log`. All Lean files: no sorry, standard axioms.

*Criticism:* AX attacked this report. Corrected: copies with shared contents, the scope of the keepers' theorem and its debt to Moore, "finitely many", "simplex", the conditions for doubling and for 71%, the average distance, what quantum theory passes, and why pilot waves escape. LX audited the Lean files; the source for the average distance is corrected.
