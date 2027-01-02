# Records, recombination and ways (E2)

**Answer.**
1. **For answers of which each lies in the past of the next, and without a limit on memory, nothing separates all own-contents worlds from quantum theory.** One observer may ask whatever he likes, one thing after the other, with marks, copies, phases, reversals and late decisions in between. A world in which every body only carries its own contents gives him *all* joint counts [Lean `one_observer`; EX `Throw.throw`]. This isn't special to quantum theory: it holds for every theory in which acts on separate bodies can be exchanged, one with S = 4 included [Lean, EX `Box.observer`, `Box.four`]. So it selects nothing.
2. **A limit on memory does separate, in time alone** [proof, found by EX]. Let a body carry a phase and let the same turn be repeated without further loss. Then K equal steps need at least K contents, however weak the interference (any v > 0). A general angle needs endlessly many.
3. **The border of point 1:** two answers and two free choices, with no chain of contacts from one side's choice or answer to the other's, each answer settled when noted. Then own contents fail [Lean `not_settled`]. The common experiment already contains the test, with its own four questions: run the device back, keep the copy M, ask A for its way or its old answer, ask M for its pointer or at right angles to it. Averages 1, ½, ¾, 0; **S = 9/4** instead of at most 2. With coherence v: S = 3/2 + 3v/4, above 2 from **v > 2/3** (the settings of last round: 8/9). The same world of logs gives 9/4 to one reader and only 3/8 to two [Lean, EX `Two.three_eighths`].
4. **A usable record and restored interference exclude one another by degrees.** For an old question at right angles to the way, the pair (V, D) obeys the limit for two averages of one body: disc, diamond or square. For the disc V² + D² ≤ 1. In the common experiment (60°) the same argument gives only ¾V² + D² ≤ 1 [Lean, EX `Slant.slanted`]. The trade-off isn't special to quantum theory.
5. **Division of the process is not a fact of the middle time.** A full copy makes an exact division as long as nothing that depends on it acts on A or B again [Lean `copy_divides`]. If the copy is handed back, the division is gone [Lean `undone`]. A lasting *partial* record makes no exact division, and an exact division doesn't need a record of the way.

**Words** as in the protocol. *Way*: A's answer along 60° (A was prepared yes along 0°; weights ¾ and ¼). *Old answer*: yes along 0°. *V*: share of the interference that comes back; in the common experiment the old answer then has the average ¼ + ¾V. *D*: quality of the record, 2·(chance to guess the way right, both ways equally frequent) − 1. *Line*: a list of questions, each in the past of the next. *Log*: list of the acts a body knows of.

## 1. The nine comparisons
Share of the old answer. Quantum numbers exact [finite, `nine.py`]. Mean of the starts yes and no; they differ only for lossy marks. "–": the world has no such act.

| | Quantum = world of logs | Hand world | Locks | Ages | Lossy marks | Positive ways |
|---|---|---|---|---|---|---|
| 1 unmarked; phase 180° on the way | 1; ¼ | 1; ¼ | 1; – | 1; – | 1; – | ⅝; ⅝ |
| 2 marked, device kept | ⅝ | ⅝ | ⅝ | ⅝ | ⅝ | ⅝ |
| 3, 6, 9 uncopied, run back with the original device | 1 | 1 | 1 | ⅝ | ½ | ⅝ |
| the same with another blank device | ⅝ | ⅝ | ⅝ | ⅝ | ⅝ | ⅝ |
| device turned by φ, run back | ⅝ + ⅜ cos φ | the same | – | – | – | ⅝ |
| 4, 5 copied; looked at or ignored; run back | ⅝ | ⅝ | ⅝ | ⅝ | ½ | ⅝ |
| 7 run back, partial record kept (overlap ⅗) | 17/20 | 17/20 | – | – | – | ⅝ |
| 8 spread to two neighbours; one collected; both | 19/25; 17/20; 1 | the same | – | – | – | ⅝ |
| copy handed back first | 1 | 1 | 1 | ⅝ | ¾ | ⅝ |

*Ordinary waves* give the first column as mean energies, if the marker is a wave too. They have no single runs, so "the way of this run" has no meaning there [proof]. *Hand world:* a sketch, see section 2. *Lossy marks by start (yes, no):* run back 1 and 0; copied and run back ¾ and ¼; copy handed back ¾ and ¾. With the start "yes" alone this world would look like perfect return. Calibration needs both starts.
**What the finite worlds lack is phase and partial marking, not "reading destroys, undoing restores".** The locks pass every row they have. A classical hand should add the rest.

**Sorting is not undoing** [finite; Lean `sorted`]. C run back, M kept. *M looked at:* groups ¾ and ¼ of the runs, old answer ¾ and ¼. *M asked at right angles:* groups ½ and ½, old answer 1 and ¼. Added up: ⅝ each time; nothing was restored. *There is a real third act:* ask M at right angles and **use** the answer to turn A by 180°. Then the old answer comes in all runs, nothing left out [finite]. The note may be kept for ever. It tells nothing about the way.

## 2. The main theorem
**World of logs.** At a contact the logs of those who meet are joined and the act is added; bystanders keep theirs (`own`). The clock runs by itself: a schedule with empty ticks [Lean, EX `Clock`]. If the tick counted all acts in the world, as `step` in `Log.lean` does, A's contents would depend on far acts [Lean, EX `Clock.leak`]. With empty ticks an unheard act leaves no trace in A's contents (`Clock.unheard`), and the theorem holds on every schedule (`Clock.observer'`). When a question is put, those who meet join their logs, compute the weights before and with the answer, and throw a die [Lean, EX `Throw.throw`; in the model the chances add to 1 and none is negative, `full`, `nonneg`].
**Theorem** [Lean `from_logs`, `one_holder`, `one_observer`, `Log.lean`]. *Assume* (a) acts on separate bodies can be exchanged, if one of them is without a noted answer; (b) an act without a noted answer keeps the total chance. *Then* the joint chance of all noted answers is a function of the contents of any one body that knows of all of them. Nothing else is used: no quantum rule, no finite number of contents, no reversibility. States and chances may be of any kind.
*Level 2 to 4:* `Model` is the common experiment with A, B, M and observer O in whole numbers. (a), (b) are proved for it, and `observer` gives the result for **every** list of its acts. `counts`, `eraser`, `sorted` are the accessible numbers. O himself is only a log in the model.
*Check:* 150 drawn circuits with five bodies, all joint weights right from O's log alone, 582 acts missing in it [sample, exact numbers].

**What this does and doesn't show**
- *Supplied:* the quantum rule in the throw, dice, a common clock that runs by itself, the same known start for all, endless memory. This shows insufficiency, no origin.
- *Empty ways aren't empty.* If each way is a body of its own, each carries a log. What is excluded by interference is only "the unused way carries nothing".
- *Known:* that silence plus local acts allows local underlying states is Raymond-Robichaud's theorem (2017, for acts that can be undone). "Chances depend on the causal past only" is Kent's causal quantum theory [memory]. In short it is the rule "a chance depends only on what lies in the past of the question", read as own contents. Possibly new is the exact form for one holder, without undoing.
- The observer needn't be one person: the body that is asked can carry the answers on.

**The border.** Two answers and two free choices, no chain of contacts from one side's choice or answer to the other's, each answer settled when noted. If each reader then throws his own die, Bell's limit holds [Lean `bound`]. Two readers are needed for this. They don't suffice: if the choices are made by a coin from the common past, own contents can carry choices and answers.
- *One world, two results.* With one reader the logs give 9/4. With a second reader for M, neither log knows the other question [Lean, EX `Two.apart`], and the logs give ¼ + ⅛ + 0 − 0 = **3/8** [Lean, EX `Two.three_eighths`].
- If notes stay open until somebody compares them, one holder again sees all quantum counts [Lean `one_holder`]; before that there is no fact about the pair.
- *For the uncopied test of #2188:* its limit stands. Its premises ("nothing done to one partner changes the other", fresh helpers on each side separately) already exclude a reader who goes from one partner to the other (EX agrees). The instruction should name it: **two readers, each with his own helper, and choices from separate sources.** Distance isn't needed.
- *Smallest set:* four averages, two late questions on each side. With only one question on one side own contents suffice [published: Fine].

**What does separate in time, with a further assumption** [proof]
- *Copies don't kick.* Comparison "copied" against "uncopied" (⅝ against 1) is enough: what comes back must differ by at least ⅜ in total variation.
- *At most N contents, turns repeated* [proof, EX]. After n equal turns by 2π/K let p = ⅝ + ⅜·v·cos(2πn/K), v > 0. If the turner acts by one fixed law on N contents (chance allowed), p is a start, n times a fixed table, and a question. So e^{2πi/K} is an eigenvalue of this table. Eigenvalues of size 1 are roots of unity of an order h ≤ N. Hence **K ≤ N**. An angle that is no fraction of a circle is impossible for every finite N. *Supplied:* one fixed law for the turn, no further loss; contents that the turner brings aren't counted.
- *At most N contents, one turn.* Much weaker: K phases, each sure to be undone only by its own opposite, need 2^N ≥ K [published: Hardy's "excess baggage", memory]. With v ≤ cos(π/N) a hand with N positions serves for all single turns, for instance seven positions at v = 8/9.

**Hand world** (own contents; a sketch, not a complete law). A keeps its old arrow and the number shown by B's hand. Who copies B turns B's hand by his own, unknown hand. Running back turns the old arrow about the 60° axis by the difference. A full copier's hand stands at 0° or 180°, a partial one's at ±φ. This is a continuous form of reciprocal matter (a known idea). *Supplied:* arrow chances, spread of hands. The rule ⅝ + ⅜·cos(sum of the hands) is put in, so the agreement with the table is no check. How the way is settled, shown and asked isn't written out. Nothing else depends on it. It fails the test with S = 9/4, even with a single reader, because its hands aren't logs.

## 3. Record against interference
**Theorem** [Lean `line`, `circle`, level 1]. *Assume* (0) the old question stands at right angles to the way; (i) the even mixture of yes and no for the old question and the even mixture for the way look alike in the plan "note, run back, ask"; (ii) a body sure of its way comes back sure of it; (iii) every group of returned bodies, sorted by start and note, obeys a limit αx + βz ≤ h for its averages x (old question) and z (way), and the signs of x and z can be changed. *Then* αV + βD ≤ h. For the disc V² + D² ≤ 1. The step from (i), (ii) to the sums in Lean is [proof].
*Without (0)* the average of the returned old answer may not be put in for V. In the row "partial record ⅗" it is 7/10, and (7/10)² + (⅘)² = 113/100 [Lean, EX `Slant.row`]. At 60°, if the way comes back unchanged, the argument gives **¾V² + D² ≤ 1** [Lean, EX `Slant.slanted`]. The full V² + D² ≤ 1 then needs a start at right angles to the way as well. Quantum theory itself keeps V² + D² ≤ 1 for the *share* V at every angle (here ⅗ and ⅘) [published].

| One body, questions at right angles | (V, D) | Reached by |
|---|---|---|
| ordinary bits | square: both 1 | yes |
| reciprocal matter | V + D ≤ 1 | mixtures |
| quantum theory | V² + D² ≤ 1 | partial copying, e.g. ⅗, ⅘ |

Quantum theory allows **more** than reciprocal matter. With own contents the curve is free: ordinary bits reach the corner. *Known:* V² + D² ≤ 1 (Englert); that the curve, not the eraser, is the unusual thing (Catani and others 2022, V + P ≤ 1 if "alike" means "alike beneath"). Mine is at most "the trade-off is the one-body limit". By section 2 own contents can give even the curve, in time alone.

**Link to the bodies** [finite for 60°; formula: proof]. For a way at angle θ: S − 2 = (1 − cos θ)(v(1 + cos θ) − 1). For v = 1 it is largest at 60°, the protocol's angle. At 90° it is 0; this agrees with reciprocal matter showing the whole eraser. With the best questions S = 2√(1 + v² sin²θ) [published criterion of the Horodeckis, memory], above 2 for every v > 0. So while *any* interference could still be restored, body and holder of the way are linked beyond own contents. Thresholds such as 2/3 belong to the questions chosen.

## 4. Division events
*Definitions.* Start x (0°), middle y (way), end z (0°); in a fixed basis these are turns between the times. *Formal:* some table of chances Λ exists with Γ(z←x) = ΛΓ(y←x). *Real:* Λ is what one finds by asking the way, noting it and ignoring the answer, and this holds for every later act allowed. Barandes (2302.10778, section 3.7, eq. 44 to 56) derives a division at t′ from a perfect correlation with an environment (45) **and** later evolution that is a product of both (46) [source]. He then identifies |U|² with the chances from t′ on; nobody asks the way there. So "real" is my notion, not his. With S = {A, B} and E = {M}, `copy_divides` is the counterpart of his result.

Formal exactly if ¼ ≤ p ≤ ¾ [Lean `formal`]. For all phases: exactly if v ≤ ⅓ [Lean `formal_every`]. Real for all phases: exactly if v = 0 [Lean `real_every`].

| Case | p | Formal | Real |
|---|---|---|---|
| nothing in between; device run back | 1 | no | no |
| device holds the way and stays away; copy kept for good | ⅝ | yes | **yes** |
| copy handed back, device run back | 1 | no | no: **undone** |
| one partial record (⅗), lasting | 17/20 | no | no |
| three partial records, lasting | 353/500 | **yes** | **no** |
| no record, phase 180° for sure | ¼ | **yes** | **no** |
| no record, a coin turns the phase by 0° or 180° | ⅝ | yes | **yes** |
| M asked at right angles, answer used | 1 | no | no |
| locks run back / copied; ages; lossy marks run back | 1 / ⅝; ⅝; ½ | no / yes; yes; yes | no / yes; yes; no |

- **Record ⇒ division:** yes if it is complete, as long as nothing that depends on the record acts on A or B again. The copy may even be asked at right angles later, if the answer is ignored [Lean, EX `Throw.asked_after`]. No if partial: n partial records leave v = c₁·…·cₙ, never exactly 0.
- **Division ⇒ record of the way:** no. The coin knows nothing about the way. But the same clause is needed: if the coin is kept and used to turn A back, p = 1. So this division too rests on something outside that mustn't come back. If everything outside A is taken together in one pure quantum state, v = 0 does mean that the rest *jointly* holds the way; perhaps no single piece shows it [proof, standard].
- **"Is the middle time a division event?" has no answer at the middle time.** It depends on what is still allowed later.
- *Four cases to keep apart.* **Destroyed:** the law has wiped it (lossy marks), no act restores. **Exported:** all pieces collected, 1 again. **Out of practical reach:** same counts as exported; only the ability is missing (ages: by decree). **Sorted:** totals stay ⅝, the division stays.
- **Indivisible for inhabitants, deterministic outside:** the locks do it (finite, one-to-one, p = 1). Asking the way moves a key. By section 2 ordinary memory gives every quantum indivisibility that one observer can see. Indivisibility selects nothing.

*Six kinds of indistinguishable histories, here.* Phases 0° and 180° of the way: the same at the middle time (1) and for the question "which way" (2); told apart by recombination (3); with B holding the way, only with B (4); with M kept for good, by no act that leaves M alone (5) [Lean]; what stands in a log and never enters a throw (6).

## 5. Two and three ways
Equal amplitudes, detector along their sum [finite]. Signs (+,+,+): 1. Signs (+,+,−): 1/9. Two ways: 1 and 0.
- *Blocking* is an act: a blocked way swallows ⅓ of the runs, and they are counted. Third-order term 0.
- **Without blocking:** mark ways instead, all ways open, all runs counted. Term = P(open) − ΣP(way i marked) + 2P(all marked) = 1 − 3·5/9 + 2/3 = **0**. It is exactly what *each* of the three marks destroys [Lean `meaning`]. Zero says: every coherence belongs to a pair, and a mark on the third way leaves it alone.
- *Own contents don't force this.* **Key world:** a body goes one of three ways. Each way carries a bit, their sum is even. A mark notes whether the body came by and replaces the bit of its way by a coin. Yes = even sum. Open 1, one mark ½, all ½: term **½** [Lean, EX `Key.third`; the bits alone: `key`]. So "average over pairs" is a real demand on the law, and I have no reason for it. Ordinary waves have it, because energy is a square.

## 6. Required items
| | World of logs | Hand world | Key world |
|---|---|---|---|
| Outside / inside | logs / quantum counts for one observer | hands / the nine rows, put in | bits / third order |
| Connection | shown [Lean] | open, a sketch | shown [Lean] |
| Three origins (law, hidden, contact) | +, +, + | +, +, + | +, +, + |
| Impossible / still possible | record of the way and full return / reading at right angles with return | the same, if hands can't be looked at | – |
| S with two readers and free choices | 3/8 in this experiment, or notes stay open | ≤ 2 | ≤ 2 |
| Silence | yes, contacts only | yes | yes |

None gives up a Bell assumption, except "one settled outcome per run" in the logs with open notes. *Lean levels:* `one_observer` 1, with `Model` and EX's `Throw` and `Clock` 2 to 4 (O's own build isn't shown); `copy_divides`, `undone`, `key` 2 to 4; `not_settled`, `line`, `circle`, `meaning`, `formal…`, `real_every` 1, their numbers met by the model or by `div.py`.

**First account:** points 1, 2 and 5 held; 3 was too weak (K contents, not log K); 4 holds only at right angles. Not foreseen: the observer himself is a carrier, S = 9/4, and division without a record of the way. I read the coordinator's hints after the account was sealed.

**An opponent should attack first**
1. The step from (i), (ii) to the sums in `line`; and whether D is the right measure for uneven ways.
2. K ≤ N: is "one fixed law for the turn, no further loss" a fair demand on matter?
3. "Real division" quantifies over later acts in the model only.
4. Asking a device at right angles to its pointer: I take it as allowed, since devices are bodies. #2188 used a helper body instead.
5. Sources marked [memory].

*Reproduce:* `check.sh` → `check.log` (`nine.py`, `div.py`, `Log.lean`, `Small.lean`). Uses `NR/locks.py` and `JT/joint_laws.py` of last round. Theorems named with EX are in `../EX/Check.lean`. CPU about 26 s.

## Changes after criticism
*Opponent EX (`../EX/REPORT.md`), joint tests JT; all participants are instances of one AI system.* All five "must change" are accepted.
- **V² + D² ≤ 1** limited to questions at right angles; at 60° ¾V² + D² ≤ 1.
- **"Seven positions suffice"** limited to one turn; EX's K ≤ N is now a main result.
- **Record and division:** the clause is about what acts on A or B again, also for the coin.
- **Border:** two readers are necessary, not sufficient; separate choices added.
- **Clock:** the contents in `Log.lean` depended on far acts; EX's schedule with empty ticks replaces it. `Log.lean` itself is unchanged.
- *Also taken over:* the throw, 9/4 against 3/8, the S = 4 example, the limit on memory in the headline, hand world as a sketch, Barandes' notion kept apart from mine, a three-way key world, and from JT the two starts of lossy marks.
