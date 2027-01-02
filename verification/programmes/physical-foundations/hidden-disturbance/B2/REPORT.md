# B2: levels of gentleness, and how much change can't be avoided

*Corrected after the opponent BX, the Lean audit LX and the joint tests JT (their `REPORT.md`).*

**Words.** *Contents*: everything that stays between two readings and on which the chances of answers depend (bodies, and anything else that is carried along). *Fresh device*: brings its own chance digits, independent of contents and earlier devices. *First-asked answer*: what a question would give if asked first. *Full comparison*: XX, ZZ, YY one after another. *Settled*: fixed by the contents. Tags as in the common brief.

## Answer
1. **The levels are really different.** G6a ⇒ G5 ⇒ G4 ⇒ G3 ⇒ G2 ⇒ G1, and no arrow can be turned round [finite, Lean]. They close up only if the admitted preparations are closed under sorting and under the contact itself.
2. **Most theorems of #2184 need no gentleness**, because they assume instead that one run reads all comparisons rightly. The need has moved, not gone. The sign needs three named averages, which may each fail by less than 1/3. Only the quantum tables need much: G4 on a closed class.
3. **A form without hypothetical runs.** Assume (a) one answer per question and run, (b) complete contents, (c) fresh devices, (d) each question is the same act in every run, (e) the start doesn't depend on the run. Then, in any world, deterministic or random, over the six runs: **Σ (chance that the contents change inside the run + chance of a wrong product) ≥ 1** [Lean `six_runs`].
   *Counting right products therefore proves:* either the contents (bodies, devices or surroundings) change within the run, or one of (a)–(e) fails. It doesn't say what changes, or that a body does.
4. **More bodies, more change.** At least 1/5 per run of three instead of 1/6 with single questions [finite + Lean]; for strings on n bodies ½ − 2^(−n/2) [proof]; for independent bodies of the same make **½ per full comparison, if at given contents each comparison averages the product of a value of each body** [Lean `alike_half`]. Without this condition that last bound is 0 (BX).
5. **Local or not.** For comparisons, changes in the two compared bodies are enough (explicit world, fair start) [finite]. For single questions on three linked bodies chances of bodies not yet asked differ from those at the start, or products fail, on average ≥ ¼ per run [Lean `reach`]. This is violated local causality, no more.

No cause is found for changes being invisible.

## 1. Levels
**Sharper definitions.** A level is a list of questions whose chances stay the same, for a named class of preparations.
- *Compatible* must be fixed beforehand ("some run reads both rightly"), not as "undisturbed", or gentleness is empty.
- *G6* as first worded compared a run with itself. It is now two levels (protocol, amendment), independent of each other [finite]. **G6a**: no later plan of acts that fit with the comparison notices it. **G6b**: no later plan at all tells "made twice in a row" from "made once". The quantum parity reading meets both.

| Missing arrow | Smallest world |
|---|---|
| G1 ⇏ G2 | another question changes; or one question with values −1, 0, +1 |
| G2 ⇏ G3 | two equal fair bits, one is turned over. Also on *all* contents: the contact raises a flag, and the next reading acts on it |
| G3 ⇏ G4 | a fair bit is turned over, a record knew it |
| G4 ⇏ G5 | a counter: harmless N times, harmful at N+1, for any N |
| G5 ⇏ G6a | a flag that only another act brings out |
| G0 (first-asked) ⇏ G3 | the flag again. G0 for *all* contents gives everything |
| G6a ⇏ G0 | an unread fair bit is turned over **every** time and left alone once read [Lean `touch_hidden`, all plans; this is a contact, not a reading: it shows nothing] |

**What holds** [Lean, for arbitrary state spaces].
- G6a ⟺ there is a relation "twins" between the state with and without the contact that gives equal chances and is kept by every act and every find [`hidden_gives_twins`, `twins_give_hidden`]. The proof takes "no plan distinguishes" as the relation. So this rewords hiding and gives no reason; it is a test for a proposed reason.
- On a class closed under acts and contact: hidden once at the start ⇒ hidden at every place, any number of times [`anywhere`]. Closed under the contact: one reading ⇒ many. Closed under sorting, where sorting by records or far answers can be exchanged with the contact: near ⇒ beside records and far bodies.
- Several answers read together have equal laws exactly if the averages of *all their products* agree [proof].
- A **certain** answer needs only G1: it stays certain in every sorted part [Lean `certain`].
- *Testing G6a:* with at most N contents, plans of N − 1 contacts decide it (each longer length must add a new independent test) [proof; known for random automata, memory]. Without a limit on N no finite test does, as the counter shows.

| Result of #2184 | Gentleness needed |
|---|---|
| 2√2; ball (copies); strings on all copies; mark; capacity; copies and ordinary records | **none**, since one run is *assumed* to read all comparisons rightly and uses them up. Read one after another: G1 for the later comparisons, for 2√2 beside the far answers; errors enter as the known ε |
| ball and 2√2 from free turning | none |
| sign, by words in one run (`pair_signs`) | none, but one sign for every line |
| **sign, gentle route** | G1 for XX₁₂ at the first contact; at the second, already linked, G1 for X₁·XX₂₃ and ZZ₁₂. Each may lose g < ⅓ (5 − 6g > 3); averages over all runs are enough, since the limit 3 can be averaged over the four sorted groups with their signs [proof]. Exact: quarter turn, repeatability, sum rule for linked bodies |
| three-laboratory contradiction | the same three averages (two quantities) |
| **quantum tables** | G1 for *every* fitting word, far letters included, for every linked and sorted preparation: that is G4 on a closed class, hence G5. First contact only isn't enough [source: DX]. G6a for contacts, turns and sorting then *follows* for tables of single answers |
| hidden disturbance | **none at all**: only right products |

## 2. Unavoidable change
**What #2184 proved.** Nine comparisons, six runs of three, product of the couple signs −1. K: chance that an answer differs from the first-asked one; W: chance of a wrong product. Σ(K + W) ≥ 1. No gentleness, independence, turning or sum rule is assumed, only settled first-asked answers.
- *Endless contents:* yes, any probability space [Lean `any_contents`].
- *Random laws:* **only as bookkeeping.** K compares hypothetical runs. In a random world it depends on how one pairs them. Quantum theory with the wave as contents has K = 0 in the chances at each content.

**New form** [Lean `one_run`, `unavoidable`]. *Hypotheses:* (a)–(e) above. κ: chance that, when the second or third question is asked, its chances differ from those at the start *of the same run*. Then **Σ(κ + W) ≥ 1**, for every world and every start. In general: if every settled list fails in b of N runs, Σ(κ + W) ≥ b.
*Reason.* With unchanged contents the answers are independent, so the chance of a right product is affine in each answer's average. The worst case is then a settled list. Quantum theory with the wave as contents: W = 0 and Σκ = 5 to 6 in the cases tried [numerical, BX]. If the wave is only knowledge, this change is only new knowledge. Finite contents in Lean; with integrals the proof is the same [proof].
*Weighted by size* [BX; Lean in two files: `unavoidable_size` for any b; that b = 1 holds for the six runs is proved inside `six_runs`]. κ counts any change, however tiny, as a full one. With Δ for the change of an average since the start of the run: **Σ over runs of (½E|Δ_second| + ½E|Δ_third| + W) ≥ 1**, in general ≥ b. So arbitrarily small changes can't do it. Neither form implies the other: by size a full flip counts 1, and two of them in one run count 2. Quantum: 2.5 to 3.7 in the cases tried [numerical, BX].
*Each hypothesis is needed.* Devices that share a note give six right products, fair averages and untouched bodies. The note then belongs to the contents. Sign product +1: κ = W = 0 is possible.

**Is it optimal?** Yes, 1 is reached [finite]: a world where each contact changes only the two bodies it touches. Each body holds x, y, z and remembers its partner and the letters just read. Products are right in all orders. Uniform laws and gentleness hold **for the fair start only**: from X+X+, after YY and ZZ the certain XX is fair (JT, note 6), so there the world isn't gentle. Every table of averages with chances ≥ 0 in the six runs is reached with the least K = 1 [60 directions, numerical]. It may even be *known* beforehand which run will be changed, without any trace in these six runs, again from the fair start [finite].
*This world explains nothing:* its rule names the sign. Its single answers are settled locally, so it fails the three-body test below.

| Family of runs of three | Least average κ + W |
|---|---|
| three couples, six runs | 1/6 |
| two bodies with single questions, 15 runs | 1/5 [finite]; also for strings on three or more bodies, reached for three [proof, search] |
| n bodies, any two compared, **condition P**: at given contents each comparison averages the product of a value of each body | (n − 2)/(2(n − 1)) per full comparison [Lean: `like_bodies` is the inequality between numbers, `like_bodies_joined` (LX) joins it to changes and wrong products]; sharp for even n |
| two *independent* bodies of the same make, condition P | 1/2 per full comparison [Lean]; reached by fair bodies [finite]. Without P: 0, by XX = hh′, YY = kk′, ZZ = −hh′kk′ with fair signs h, k [finite, BX] |
| all fitting triples of strings on n bodies | ½ − 2^(−n/2) [proof]. ½ is the limit: random lists fail half the time |
| m separate groups at once, six runs drawn for each | 1 − (5/6)^m [proof] |

*Proof for strings:* for signs f and F = Σ f(a)·T_a the sum of right minus wrong is tr F³/2ⁿ, and |F| ≤ 2^(3n/2).

**Approximate.** If a full comparison errs by ε and same-letter triples by δ, the average change in the six runs is at least 1/6 − (ε + δ)/2. Independent like bodies with settled first-asked answers: at least ½ − ε − 3δ per full comparison, where δ now bounds the failure of "comparison = product of the two held values" [proof].

**Where must the change be?**
- *Comparisons:* the two compared bodies suffice for the six runs from the fair start.
- *Single questions on three linked bodies* (XXX = +, XYY = YXY = YYX = −): chances of bodies *not yet asked* change, or products fail, ≥ 1 over four runs [Lean `reach`]. With settled answers this is an influence of distant *acts*. With random laws it may be dependence on distant *answers* only, as in quantum theory. Far bodies: as before, if parting keeps the link.

**Gentleness caps change** [Lean `balance`]. With settled answers, G1 for a question of average m allows flips in at most 1 − |m| of the runs, equally many each way. So a certain answer is never touched. B1's `change_needs_ignorance` says the same.
*Restriction on preparations* (BX, B1; better than my first version): if products are right, at least one of the six runs has Σ(1 − |m|) ≥ 2, without settled answers. Reason: the list of the more likely answers fails in some run, and there a chance ≥ 0 means Σ|m| ≤ 1 [proof].

## 3. What can an inhabitant find out?
Let χ be the sum of the six average products, each times its expected sign. Then, under (a)–(e), **Σκ ≥ (χ − 4)/2**, likewise by size. χ is countable; quantum: χ = 6.
- *Limit on equipment:* no fresh device, however refined, reads these comparisons with right products and leaves the contents alone.
- *Not a sign of protected matter.* χ ≤ 4 is **necessary** for matter that is only read off. χ > 4 doesn't show that a body changed: notes between devices do it too. Exchanging devices can't exclude this.
- *Not shown:* which run, which body, which way. K isn't observable; a change of all first-asked answers in every run is compatible with G6a.
- *Known relatives* [memory]: Leggett–Garg tests; Peres–Mermin square; sequential tests with error terms (Gühne and others 2010; ion experiment of Kirchmair and others 2009); memory cost (Kleinmann and others 2011); "contextuality by default" (Dzhafarov, Kujala). Not searched for this round; I claim no novelty.

## 4. Outside, inside, supplied; origins
| Result | Outside | Inside | Proved step | Supplied | Better equipment, composition, repetition |
|---|---|---|---|---|---|
| Σ(κ+W) ≥ b | the change is real, if contents are things in the world | χ countable, κ bounded | products ⇒ change or a failed assumption | sign, (a)–(e) | holds for all fresh devices; the share grows with the number of bodies |

| Origin of the sign | Local six-run world | Any world with right products |
|---|---|---|
| in the law, before contact | excluded: bodies with equal signs are allowed | excluded for settled answers that are only read off and stay as they are [Lean]; otherwise unresolved |
| hidden from inhabitants | supported for the six runs from the fair start only | unresolved: needs twins |
| made by the contact | supported: the third contact does it, by a rule that names the sign (supplied) | something changes during the run, or (a)–(e) fail [Lean]. Whether a contact makes the sign is unresolved |

**Beside B1.** Two different changes, not to be added up. B1's kicks touch only questions that don't fit with the one read; for fitting questions nothing changes there, κ = 0. The change here concerns the *fitting* questions still to come, and is forced by the odd sign. So hiding is explained, given supplied clauses, only for kicks that the odd sign doesn't need.

**Against my first account.** The five expectations held. Not foreseen: the sign tolerates losses below ⅓.

## 5. What an opponent should attack first
1. Completeness of contents. For random worlds the theorem says "something remembers", with an amount; for six runs it is the known 4 against 6. The weight lies in the amounts and in `reach`.
2. The table of needed levels, above all the line on quantum tables.
3. ½ − 2^(−n/2) is paper only (rebuilt by BX; identity checked for n = 1, 2). So is 1/5 as a limit for three or more bodies.
4. "Every table is reached" rests on sampled directions. The optimal world wasn't rebuilt by BX.

*Files:* `Levels.lean`, `Change.lean`, `Size.lean`, `levels.py`, `change.py`, `check.sh`, `check.log`. CPU 41 s of 80. One AI participant.
