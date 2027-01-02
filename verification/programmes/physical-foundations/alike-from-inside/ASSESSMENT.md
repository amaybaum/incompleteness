# Alike from inside: can different hidden states look the same to every observer made of the same matter, and does that explain quantum behaviour?

*Consolidated assessment of round #2187, 2 January 2027. Three lines worked in parallel: A (what "looks the same" needs), B (physical origin), C (does it select quantum theory). Every main result was attacked by someone who hadn't made it. All participants, the opponents included, are instances of one AI system. No human specialist has checked this. Nothing here changes a manuscript, a premise or a scientific status.*

**Words**
- *Body*: a small thing that can be asked yes-or-no questions, for instance X, Y, Z (*letters*) or along a direction in a plane. *Sure*: the answer is known in advance.
- *Contents*: everything real on which later answers depend, waves and links included. *Mark*: the hidden place in a body that fixes its answers. *Spread*: how often each of the contents occurs. *Stock*: the supply of prepared devices.
- *Own contents*: the contents of two bodies are simply a pair, one for each; nothing real belongs only to the couple.
- *Plan*: a series of acts, readings and decisions. *Alike*: two different spreads that give the same counts in every plan of a stated kind. *Genuine likeness*: this isn't just because some single contents can't be told apart.
- *Inhabitant*: an observer made of the world's own matter. *Outside*: what is true of the complete world. *Inside*: what inhabitants can count.
- *Kick*: what a reading does to the contents. *Note*: matter that keeps an answer. *Kept note*: a note that is read for its answer and never asked its other question. *Protected*: nobody inside can be sure of X and Z of a body at once.
- *One-to-one*: different contents never become the same; nothing is lost.
- *Link*: two bodies that belong together more closely than their separate averages show. *Table*: all counts of separate answers, one question per body. *Comparison*: a question about two bodies, such as "do your X answers agree?", written XX. *Gentle*: later averages that were already fixed stay as they are.
- *Sign*: the product of the answers XX, YY and ZZ; always +1 is even, always −1 is odd (quantum theory). *S*: strength of distant agreement; separate contents reach 2, quantum theory 2√2 ≈ 2.83.
- *Switch*: one body decides whether two others meet. *Plain contact*: the meeting that a switch turns on.
- *First test*: one body, three directions; quantum theory changes the answer in ¼, ¼ and ¾ of the runs for 0°→60°, 60°→120° and 0°→120°. Without disturbance the last can't exceed ½.
- *Second test*: three bodies, XXX, XYY, YXY, YYX after gentle comparisons.
- *Uncopied test*: a body meets a device, nobody copies the answer, then both are examined, the device with the help of a second body; quantum theory gives 17/8, own contents at most 2.

Tags: [Lean] checked by machine; [proof] on paper; [finite] all cases of a small world counted; [sample], [numerical] computed; [memory] not looked up; [published].

## A. What we know now

**Verdict: without the quantum wave put in, no such law was found; no general proof excludes one. Looking alike can't by itself explain quantum theory.**

**Your question was:** can an underlying law naturally make really different hidden spreads look the same to every observer made of the same matter, and give the odd quantum sign?

**Short answer.**
- **Different spreads can look alike to everyone inside, and bodies, devices, memories and deciders can all be made of one matter.** We have explicit worlds. In all of them the reason is supplied, and the final look at the results is made from outside.
- **Looking alike doesn't select quantum theory.** *Every* consistent theory of chances has a hidden world with this property [Lean]. What could select is *which* differences look alike.
- **The odd sign doesn't come from it alone.** We know several sets of demands that give it; three are checked in Lean (points 7, 8 and 9 below). Each needs more than likeness.
- **We found no physical law that passes both tests without the quantum wave put in.** We haven't shown that none exists.
- **A whole class of laws fails at a much earlier and more concrete place than we thought.** One body, one device and one helper body are enough, without any distance. *If a reading that nobody copied counts as in quantum theory, then after a single contact body and device hold something in common, or one acts on the other while they are apart.* No law we examined brings this about, except the quantum wave.

### Established
1. **Likeness alone is empty.** Take any theory of chances, let its own states be the hidden contents, and likeness is kept under all its acts, mixtures and helpers [Lean `no_selection`, `complete`]. This holds for ordinary bits, for boxes with S = 4 and for quantum theory. So "the states an inhabitant sees are classes of hidden contents" is a consistent description, not an explanation.
2. **There are two strengths of likeness, and they behave quite differently.**
   - *Weak:* two spreads **of the body** stay alike, whatever is held, if all names differ (locks) or the body wasn't linked beforehand (ages). This is possible with own contents, one-to-one laws and one kind of matter.
   - *Strong:* **nothing** that is unseen on a single body ever shows beside others, used devices included, even beside helpers of every content, and what could be counted before still can be. In finite one-to-one worlds with own contents, bodies on which every reading spoils something can then only change each by itself and *exchange parts*: no reading, no copying, no link [Lean, in three steps].
3. **Four ways of catching a hidden difference are one argument.** Read along 60°, note the answer, undo the reading, then ask along 120°. Whoever gets both answers with their usual chances can tell whether the body was read along 0° or along 60° before, whatever the law [Lean `both`]. So every world that passes the first test must spoil one of these steps.
4. **Where likeness comes from.** For *starts*, with definite contents, shared ones included: genuine likeness together with quantum chances means that the world is stocked with an order no look can check. If every start were only as ordered as looks can show ("prepared as yes" is the same as "found to be yes in an evenly spread body"), two alike starts would be the same spread, and the first test would fail [Lean `starts_enough`, `no_quantum_starts`, for finitely many contents; for endless ones only with square-summable shares, proof]. For *later* preparations, loss or no return is another source. In worlds with own contents where every act can be run backwards, the rule for starts carries over to everything inhabitants can make [Lean `mirror`, finitely many contents]. The core is known as Spekkens' argument on preparations (2005). *Quantum theory obeys "prepared = found" as a statement about its counts. With definite contents it must break it underneath.*
5. **The nearest physical candidate fails.** Arrows that friction pulls to an axis hide the difference from devices that are held still, for a reason in the law; the quantum numbers are supplied. A device that may recoil shows the difference, and the same law provides such devices [proof, numerical; `B1/REPORT.md`].
6. **Two experiments would exclude own contents, if they come out as quantum theory says. Neither needs distance.**
   - *The uncopied test:* 17/8 against at most 2, for every law with own contents, also with loss and chance [Lean `no_own_contents`, `own_real`]. Premises: nothing done to one partner changes the other while they are apart; choices and helpers are independent; a used device that nobody copied still works as a device. The value 17/8 is calculated; nobody here looked up a measurement.
   - *The switch:* one body decides whether two others meet; afterwards its own X answer shows what it switched; and no record on other bodies ever makes both X and Z of a body sure. With own contents these three can't all hold [Lean `exposed_any`, `one_must_go`]. The contradiction is the published argument of Gachechiladze, Budroni and Gühne (2016); new is that it follows from rules about switching, without quantum states.
7. **The switch gives the odd sign** [Lean `not_even`, `odd`]. Suppose a switch shows its effect, decides for comparisons too, and no record makes X and Z of a body both sure. Then after a plain contact of two bodies that were both sure in X, XX = − and ZZ = − can never occur together, because this record would expose the deciding body. If the product of the comparisons is constant, it is −1. No quarter turn is used.
8. **The rules for linked bodies can be traced to contacts.** Let acts on separate things show no order, and let a comparison be made by a helper that touches one body after the other. Then the sum rule (a comparison averages like the product of the two answers), gentleness and repeatability *are replaced by* three laws about one body and its helper. With X made sure, a quarter turn and a constant product, they give the odd sign [Lean `bench_odd`]. This is another starting point, not a free derivation: the contact laws are asked in every preparation. It corrects last round: "gentle beside others" isn't the decisive demand.
9. **"A couple has no property beyond its table" carries the quantum rules from unlinked to linked bodies**, the constant product included (if each two comparisons show all four combinations), and with a gentle comparison and a quarter turn it gives the odd sign [Lean `odd_from_alike`, `constant`]. Ordinary bits obey it too, so it isn't quantum by itself.
10. **The one-body exclusion reaches much further than last round.** It holds for any contents, with chance, memory, links and errors. If one spread is kept by all three readings, some part of the start must be at least 1 + 2Δ times as dense as it, with Δ the excess over the rule without disturbance: √2 times for 0°, 45°, 90° [Lean `one_body`, `least_order`].

### Falsified
- *"Likeness under composition selects quantum theory"*: no, see 1.
- *"Hidden contents must be shared between body and record already for the first test"*: no; the locks are a counterexample.
- *"Lossless switching, protection and own contents can't coexist"* (reported to you during this round): too strong, withdrawn. A switch can lose nothing, be undoable and protect, if its effect on the deciding body stays hidden. The condition is that this effect can be *read*.
- *"The note alone destroys the old answer: this marks quantum matter"* (proposed by the coordinator during this round): no, several ordinary worlds do the same. Your broader hypothesis about operations that can't coexist is treated in the next section.
- *"A lost copy is needed for lasting records"*: no. A note that is only read does the same work, and the locks need no loss.

### Which operations can coexist?
You asked to keep three kinds of reversal apart. This turned out to be right, and the result is unexpected.

| | Quantum theory | Ordinary bits | Reciprocal two-valued matter | Tape world | Locks | Ages |
|---|---|---|---|---|---|---|
| The complete evolution is reversible | yes, if no collapse is added | yes | yes | yes | yes | yes |
| An inhabitant can undo a reading that nobody copied | yes | yes | yes | yes, at once or in nested order | the latest one only | never |
| They can undo it and keep the answer | never | yes | never | never | never | never |
| The switch's effect can be read | **yes** | – | yes | no | – | – |
| … and X and Z of a body are never both sure | **yes** | – | no | yes | – | – |
| Uncopied test above 2 | **yes** | no | no | no | no | no |

- **The restrictions in our list aren't enough.** Quantum theory's pattern of reversals is shared by ordinary worlds, and in the tape world all restrictions on the list occur together.
- **What sets quantum theory apart from every world with own contents is what remains possible *under* these restrictions:** rows 4 and 5 together, and row 6 [Lean for the exclusions]. Restrictions still matter: "X and Z are never both sure" is one, and the uncopied test speaks of four answers that can't all be noted together. So your hypothesis isn't refuted. It needs both halves, what is excluded and what stays possible.
- *Limits:* these are eleven tests of our choice; the table shows six, the others are in `JT/REPORT.md`. The mixed counts of reading, copying and undoing use two questions only; for these, reciprocal matter and quantum theory have one and the same rule. Quantum theory with real numbers and quantum theory with extra labels pass the same rows, so even the full pattern doesn't select quantum theory alone.
- Worlds can share a prohibition for opposite reasons. With ages, notes are harmless and return is forbidden. In quantum theory return is allowed and a note spoils it. One body and one device show the difference: prepare yes along 0°, make the same contact along 60° twice, ask 0°. Quantum theory gives the old answer always, ages in 5/8 of the runs.

### Conditional
- Two natural-sounding demands each give a large part of quantum theory, but neither has a physical origin. *(P)* "Any mixture could have been made by asking one partner of the same kind": with letters that exclude one another this gives exactly the unit disc or ball, and a link with S = 2√2 [proof from published theorems]. *(No property beyond the table)*: see 9.
- *Why are chances linear?* Linear means: the average answer along a direction is the arrow's component along it. We found no physical cause. Two conditional results. (1) An answer is ± the full amount of a conserved quantity, this amount is a component of an arrow, and the device's stock along the asked axis stays bounded. Then the averages are linear [Lean `fair`, a short bookkeeping fact; the arrow is put in]. (2) Full comparisons also hold in turned letters, for helpers at angles as small as we like; the body is left as a spread of arrows; and the average answer rises smoothly, at a non-zero rate also at right angles to the arrow. Then, too, the averages are linear [proof on paper]. A body made of three equal parts has *non*-linear chances inside ordinary quantum theory. So a reason must use something that composite bodies don't have.

### Left open
- A law in which body and device get joint contents for a physical reason.
- A complete observer made of the world's own matter: devices, memory and decisions are built, the final look isn't.
- Why a switch on protected matter should show what it switched.
- Why a couple has no property beyond its table.
- Whether a theory with finitely many independent counts passes the first test and the uncopied test, with acts that can be run backwards, and is neither quantum theory, nor a part of it, nor quantum theory with something beside it.

### What this means for OI
Your broad hypothesis says: the states available to inhabitants are classes of richer hidden contents, and quantum mechanics describes how these classes evolve and combine. **The first half is consistent and always available. That is exactly why it explains nothing by itself.** The second half needs a reason why these classes and not others. We can now say what kind of reason can't work: no mechanism inside single bodies, whether loss, equilibrium, keys, ages or hidden digits, can pass the uncopied test, as long as nothing done to one partner changes the other, choices are free, and a used device still works as a device. A reason would have to explain why contact creates something that belongs to both.

## B. What depends on what

"Weakest" means the weakest set *we have established*. No row is shown to be weakest in principle, except three that are **exact**: looking alike in every plan, kept under composition (with helpers of every content), and completeness of a description. Four rows are **necessary** conditions only: genuine likeness, hidden disturbance, questions that exclude one another, silence. All others are **sufficient** only.

| Result | Weakest established conditions | Evidence | Unexplained part |
|---|---|---|---|
| **Looking alike in every plan** | two spreads are alike exactly if every allowed count has the same average in both. An act keeps this exactly if every count made after it amounts to a count, or a weighted sum of counts, that was possible before it | [Lean `survives_iff`] | why a law has such acts |
| **Genuine likeness with settled, repeating answers** | some reading whose kick makes a difference unseen that could be seen before; if devices never err, some content is moved in at least half of the runs | [Lean `erasure`, `first_test`] | origin of the kick |
| **Kept under composition** | for unlinked pairs and helpers of every content: exactly if tables of separate answers tell everything about them. One pair contact is enough to check | [Lean `congruence_iff`, `pairs_suffice`; networks proof] | – |
| **Hidden microscopic disturbance** | repeating middle reading, an excess Δ over the undisturbed rule, contents that fix later chances: the spreads after two unused readings differ by at least Δ − error | [Lean `one_body`] | why nobody sees it |
| **Gentleness in all counts**, for linked bodies | acts on separate things show no order; two contact laws per letter on one body and helper, in every preparation; fresh helper | [Lean `Weak.bench_odd`] | the contact laws |
| **Questions that exclude one another** | a reading kicks, and nobody can note, undo and ask again | [Lean `both`, `undo`] | what prevents it |
| **Yes-or-no answers** | not studied afresh; last round: an unstable middle with friction, or a chance digit in the device | [proof, last round] | – |
| **Odd sign, route 1** | contact laws as above, X can be made sure, a quarter turn, constant product | [Lean] | constant product, turn |
| **Odd sign, route 2** | a switch whose effect can be read; protection of the deciding body also against records from comparisons; constant product | [Lean `odd`] | readable effect, constant product, protection, and that the decision also holds for comparisons |
| **Odd sign, route 3** | no property beyond the table; for unlinked bodies a gentle comparison, constant product and quarter turn; X can be made sure | [Lean `odd_from_alike`] | why nothing lies beyond the table |
| **Constant product** | no property beyond the table, or at most four kinds of couple; in both cases each two comparisons must show all four combinations | [Lean `constant`, `constant_of_four`] | both |
| **Ball** | free turning *and* linear chances; or P for mixtures of any number of parts, with letters that exclude one another and fix the state | [proof; published] | both |
| **S ≤ 2** | own contents | [published; Lean] | – |
| **S ≤ 2√2** | fitting comparisons with the sum rule; or the ball with like partners | [Lean, earlier rounds; proof] | the same |
| **Quantum-compatible composition** | linear chances, free turning, tables that tell everything also for linked bodies, acts that can be undone, a linking contact of any strength | [published] | the first and the third |
| **Silence of a far influence** | the far act moves the near spread only within its class. With definite contents and S > 2 it holds only from a balance: at least (S−2)/2 of the contents leak | [Lean `share`, `departure`, `robust`] | the balance |
| **Complete theory** | free turning, gentle comparisons also for linked bodies, no property beyond the table; or the second set with P, odd sign, gentle comparisons, no property beyond the table | [finite list of 16 rivals; proof, last round] | all |
| **Completeness of a description** | every *basic* contact sees only the description, tested beside linked bystanders | [Lean `Closed`, both directions] | why contacts are like this |

*Origin of S > 2, limit 2√2 and silence are three separate matters; see answers 19 and 20.*

## C. The candidates compared
*Main candidates here; all twelve with 15 tests in `JT/REPORT.md`, sixteen mechanisms in `B1/REPORT.md`, sixteen rival theories in `C2/REPORT.md`.*

| | Reciprocal two-valued matter | Lossy marks | Locks | Ages | Tape world | Two heaps | Waves (pilot wave; finite waves counted for one body only) |
|---|---|---|---|---|---|---|---|
| **The law in words** | reading one of two bits kicks the other | the read body takes over a mark of the device; its old mark is wiped out | contacts leave keys; only the latest contact, with untouched keys, runs back | each body counts its services; a body that has served is never read again | a switch's effect is covered by a fresh digit of a private endless table | each body has a hidden handedness; comparing two shows only whether it is equal | the quantum wave is the law; a place or label is added |
| **Different spreads alike** | no (the same spreads) | yes | yes | yes | not shown | yes, for one body | yes, in balance |
| **First test** | – | passed, table supplied | passed, table supplied | passed, table supplied | – | – | passed, wave supplied |
| **Uncopied test** | fails | fails (value 1) | fails (value 1) | fails (value 1) | fails | fails | passed (17/8) |
| **Second test** | even sign | can't be set up: no comparison is defined | the same | the same | no odd sign | both signs occur | passed, wave supplied [memory] |
| **Body, device, memory one matter** | yes | yes | yes, with names | yes | yes | partly | supplied |
| **What stronger observers do** | a shielded switch exposes a body | two direct looks at one body; through contacts nothing breaks the likeness, sharp devices only the chances | two bodies with equal names, or a glance that touches nothing | one act that runs backwards; a contact steered by a served body | none known | a reference of known handedness | knowing the place better |
| **Supplied, essential** | half-known start, kept note | wiping; stock* | names, keys, "otherwise nothing happens"; stock* | endless counting, a stock* of age 0, marks act only at age 0, nobody has the backward act | tape and switch | coins, contents | wave law, balance |

\* *The stock is essential only for the quantum numbers. Likeness holds with any stock.*
*Also supplied, and essential:* remade answers: the table, in the law's dice, and a reader outside the matter. Square world: link, far flip, fresh digits, a balanced and exclusive start. Hidden partner: the quantum rules, the act J, a wiping rule. Friction: the energy of contact, zero temperature, the quantum numbers, contacts switched from outside, and a last look that tells the two ends of an axis apart.

**Three origins (your mandatory criterion)**, for the restriction in question. + supported, − excluded, ? unresolved.

| Candidate | In the law | Hidden and protected | Made by the contact | Kind of likeness |
|---|---|---|---|---|
| Reciprocal matter | − | + | + | act algebra and supplied start |
| The same, if a question q+p is never asked | + | + | + | supplied ban |
| Lossy marks | + | − for the old mark (it is gone), + for the new one | + | available acts, with exact loss |
| Friction to an axis | + | − | + | available acts, with exact loss |
| Locks | + | + | + for the key, − for the mark | available acts, from a law built for it |
| Ages | + | + | − | available acts: an arrow of time |
| Tape world | + | + | ? | available acts, by hand |
| Remade answers (one body, dice in the law) | + | + | + for later answers | available acts, with exact loss |
| Two heaps (handedness) | + | − (comparison shows it) | − | preparation and acts |
| Square world with far link | + | + | + | preparation |
| Hidden partner (a further act J withheld) | − | − | inapplicable | imposed interface |
| Waves (pilot wave) | + | + | + | preparation (balance) |
| Quantum theory (control) | ? | ? | ? | – |

*Pattern:* mixed explanations are the rule. In every own-contents world that passes the first test, the cause is the one clause that was made for it, or "used matter doesn't return". The second is a familiar kind of clause, not yet a reason.

**Outside and inside, candidate by candidate**

| Candidate | Outside | Inside | What connects them |
|---|---|---|---|
| Reciprocal matter | one of two bits is kicked | only questions that fit what is known | half-known stays half-known |
| Lossy marks | different spreads; the old mark is gone | the three mixtures never differ | the tables are closed under contacts [Lean] |
| Friction to an axis | the arrow moves to an axis | held devices: nothing; a recoiling one: the difference | half spheres can't see what opposite arrows share |
| Locks | every old mark still exists | either the note or the old mark | keys don't depend on marks |
| Ages | every old mark still exists | either the note or the old mark | served bodies are never read again [Lean] |
| Tape world | the switch's effect exists, covered by a digit | X stays open | each digit is used once |
| Remade answers | an unused reading moves the spread by 5/16 | three averages | these three are closed |
| Two heaps | each body's handedness | only whether two are equal | single bodies can't show it |
| Square world with link | a far influence, S = 4 | fair answers | the influence moves the spread within its class |
| Hidden partner | a further part of the couple | quantum tables | the ordinary acts miss it |
| Waves | wave, and place or label | quantum chances | balance |
| Quantum theory | disputed | quantum chances | – |

What is supplied, and what better equipment does, stands in the first table of this section and the lines below it; for the others in `JT/REPORT.md`, section 4.

**Outside and inside, result by result**

| Result | Outside | Inside | Proved step | Supplied | With better equipment |
|---|---|---|---|---|---|
| weak likeness with own contents | old marks exist for ever, or were wiped | the three mixtures never differ | keys and ages don't depend on hidden marks [Lean for ages; locks: Lean for shortening plans, rest proof] | see above | locks and ages break; lossy marks don't, as long as a body is looked at directly only once, at the end |
| uncopied test | no pair of own contents gives 17/8 | a count | pointwise bound [Lean] | quantum numbers, independent helpers | only gets stronger |
| switch | what was switched is a fact about two others | three experiments with single questions | [Lean] | switch, blank bodies | a fixed cover of the effect is found out, the tape isn't |
| order of the start | somewhere at least 1 + 2Δ times as dense as the kept spread | not measurable directly | [Lean] | that such a spread exists | stays |
| order in the starts | with definite contents and quantum chances, the starts hold an order that no look shows | inhabitants find "prepared = found" in all counts | [Lean] | nothing beyond the quantum chances | stays |

## D. Evidence

**Lean audit** (`LX/REPORT.md`): the 38 files of the other participants compile unchanged; every theorem rests only on the three standard axioms; no gaps. Four sentences in reports said more than their theorem and were corrected. Files that came later (`FH/First`, `CX/Starts`) were not part of the audit; they compile with the standard axioms in their own checks.

| Theorem, in words | Name and place |
|---|---|
| Different spreads stay alike under an operation ⇔ every count after it, read back, was allowed before | `survives_iff`: A1/Alike |
| If a reading has settled answers and its kick makes no visible difference unseen, alike spreads also agree in "this answer, then the plan as if nothing had been read"; every content left alone in more than half of the runs ⇒ the first test fails | `erasure`, `half`, `first_test`: A1/Alike |
| One-to-one contacts of finitely many own contents, one content per class, that keep likeness ⇒ turns and exchange only | `no_contact`: A1/Contacts; general, with parts: `exchange_of_parts`: KR/Parts, `exchange_full`: AX/Exchange, `parts`: KR/Cut |
| A plan that gives both later answers with their usual chances tells the unused readings apart, whatever the law | `both`, `both_price`: AX/Joint |
| Excess ≤ repeat error + distance of the two spreads; least order 1 + 2Δ | `one_body`, `least_order`, `order_stays`: A2/Triangle; average distance: `least_distance_average`: LX/MutD |
| A memory without kick in a finite one-to-one world reveals the difference, at least ½ against ¼, if 60° repeats | `undo`: B2/First |
| A silent note and a way home ⇒ only lumping is left | `undo_kills`, `short_touch_kills`: B1/Undo |
| In two-valued matter an act that loses nothing and keeps knowledge in sums is no switch | `no_switch_without_loss`: B3 |
| Switch that decides, shows its effect and exposes nobody ⇒ no own contents; with errors | `one_must_go`, `with_errors`: SW/Switch3; `exposed_any`, `core`: SX |
| The odd sign from the switch | `not_even`, `odd`: SX |
| The odd sign from contact laws | `bench_odd`: C1/Chain, weaker form CX/Weak |
| The odd sign from "nothing beyond the table"; constant product | `odd_from_alike`: C1/Alike; `constant`, `constant_of_four`: C1/Product |
| Every theory of chances is the visible side of a hidden law; likeness is kept there | `no_selection`, `counts_are_T`, `complete`: C2/Own |
| A description is complete ⇔ each basic contact sees only it | `complete_of_basic`, `basic_of_complete`: C2/Closed |
| Own contents of body and device allow at most 2 in the uncopied test | `no_own_contents`: NR/Own; real numbers: `own_real`: BX/Bell |
| World of ages: one-to-one on all contents; alike for every plan with free looks | `meet_bijective`, `alike`: NR/Age; without the limit on ages: SX/AgeAll |
| Definite contents, starts no more ordered than looks show ⇒ alike starts are equal; the quantum starts are impossible | `starts_enough`, `no_quantum_starts`: CX/Starts |
| Two lossy worlds of one matter: what agrees in all tables stays so under contacts and decisions | `L4_closed`, `L4_decide`, `M6_closed`: JT/Loss; any number of bodies by repetition [proof] |
| The same as `starts_enough` for everything made, with own contents and reversed acts | `mirror`, `no_first_test`: JT/Mirror |

All of these say "assumptions imply a result". **None** shows that the assumptions describe nature. Most are for finitely many contents; those that aren't are listed in answer 24.

*Counted completely:* the locks with up to four balls (745,885 situations, largest difference 0); the lossy worlds with three bodies; the far link with S = 4 under all later plans; 1,080 half-known spreads of three bodies.
*Only on paper:* that the law of locks meets the hypotheses of its Lean proof for any number of balls; the protection of the tape world in all plans; the ball from P; that the premises of `odd_from_alike` can hold together (quantum theory meets them).
*Counterexamples worth keeping:* the locks (own contents, first test), ages, tape world, two heaps (everything but the constant product), one heap (everything but the quarter turn), couples with a hidden partner (four kinds of couple, and still more than the tables), the square world with S = 4 and silence.

### The coordinator's sealed expectations
Written before the start; SHA-256 `ea866b24a19137c96c468c5b95d2a2d892f1fd5bd86fd803f4d4fbc4331bd182`, text in `coordinator/ACCOUNT0.md`. *Held:* the algebra of likeness is easy and mostly known; a state space that isn't a simplex is cheap; 2√2 doesn't come from likeness alone; silence does, where the far act stays in the class; no complete law. *Half:* the three-way exclusion (it lacked the clause that notes don't kick, and the locks go a fourth way); the sign from "likeness under composition" with turns (right, but only in the strong form, and then the constant product follows too). *Fell:* devices that can't be sharp as the source of the obstruction; waves with energy detectors as the best physical candidate (a second look finds the difference); "sharp devices of the same matter defeat every engineered law".

## E. Strongest attacks

| Target | Strongest attack | Outcome |
|---|---|---|
| Keepers' theorem (A2) | passive notes as a hidden premise; bodies with *equal* hidden contents | premise named; such twins expose everything |
| Sixteen mechanisms (B1) | are they killed only by supplied equipment? | yes for several; they stay open where notes kick |
| Undo theorem (B2) | does the memory belong to the same matter? | no; stated. It led to the locks |
| Lost copy (B3) | a shield; a cleverer measure | the old number T ≤ 3 is necessary, not sufficient; exact condition found |
| Locks | fresh ball with filled stores; equal names; a clean glance | law repaired; names are a supplied premise |
| Ages | forget the marks of served bodies | inside nothing changes: it is the lossy world with its waste out of reach |
| Switch (SW) | a switch that hides its effect | first version refuted and replaced |
| Contact laws (C1) | are the eight rules really derived? | "derived" withdrawn: contained or replaced; the contact law is the quantum gate in words |
| Likeness selects nothing (C2) | is there a demand that does select? | yes, P; then shown to be steering by a like partner, a known idea |
| Strong likeness (KR) | Lean proved only the corners; the quantum contact "forced" | gap closed in Lean; the last step is a known result that doesn't use likeness |
| Mirror theorem, joint claims (JT) | which premise does the work? what do the pattern tests really show? | "prepared = found" alone excludes the quantum starts; the first proposal for the next round was thereby already answered; the claim about your hypothesis was softened |
| Linear chances (FH) | hidden conditions; do the counterexamples really pass? | theorem holds, two conditions added; the counterexamples pass the named test but differ from a single quantum spin in the same experiment without tilt |
| Joint conclusions (draft of this text) | wording, premises, order of the gaps, the next question (critic IC) | no theorem fell; four sentences were false as worded, seven too strong; the next question was made precise. All entered |
| This assessment | final reader FR, who took no part | central conclusion supported; eleven changes, all entered. Among them: the nearest physical candidate was missing, part C was incomplete, "own contents are excluded" had lost its condition |

*Attacks on the candidates:* row "What stronger observers do" in section C.

**Joint tests**

| | Question | Outcome |
|---|---|---|
| A with B | Do justified abilities give the conditions? | A law can give them, each time through the feature that does the hiding |
| A with C | Which likeness survives composition? | One-body likeness breaks at two bodies or at a comparison in the square world, two heaps and hidden partner. Where it survives with own contents, no comparison is defined |
| B with C | Can protected disturbance give the odd sign? | Not with all its rules in any world with own contents |
| all three | One law for everything? | Only with the quantum wave as the law |

## F. Literature
*Searches by one participant; "not found" is weak evidence. Links in `LIT/LITERATURE.md` and `LIT/NOVELTY.md`.*

| | |
|---|---|
| **Known before** | every theory of chances as the visible side of hidden contents (Holevo 1982; Beltrametti and Bugajski); undisturbed means classical (D'Ariano, Perinotti, Tosini 2020); note, undo, ask again (Svozil; Zurek 2018; Galley, Giacomini, Selby 2023); Moore's theorem on automata (1956); the switch contradiction (Gachechiladze, Budroni, Gühne 2016); the odd sign in reconstructions (Dakić and Brukner 2009; Höhn 2017); alike preparations can't be the same spread, with the same three directions (Spekkens 2005), and time symmetry of contents (Leifer and Pusey 2017, disputed by Maudlin); S ≤ 2√2 for histories in which only pairs interfere, if a positivity condition holds (Craig, Dowker, Henson, Major, Rideout, Sorkin 2007; without it S = 4 is allowed). There one joint measure over the answers to *all* settings is assumed, so the origin of the link isn't explained, and what comes out is close to quantum theory but a little wider (Dowker, Henson, Wallden 2014); steering gives homogeneous state spaces and S = 2√2 (Barnum, Gaebler, Wilce; Stevens and Busch 2014); classification of such spaces (Kaneyuki and Tsuji 1974); three dimensions and the quantum contact from linear chances, free turning, joint tables and a linking contact (de la Torre and others 2012; Masanes and others 2014; Krumm and Müller 2019) |
| **Close** | our question itself: unexplained likeness is fine tuning and needs a mechanism; none is given (Catani and Leifer 2020; Adlam 2021); measured body and device linked beyond shared instructions (Żukowski and Markiewicz 2021); readings don't keep the most even hidden spread (Montina and Wolf 2023); only exchanges in worlds with maximal links (Gross and others 2010; Al-Safi and Short 2014) |
| **Possibly new, modest** | the threshold ½; the least order 1 + 2Δ; exchange of parts for *own* contents; the switch premises without quantum states, and the sign from them; contact laws as a starting point for the sum rule; the worlds of locks, ages, two heaps. Searches were few |
| **Progress in explanation** | small and mostly negative: it is now clear which reasons can't suffice |

## G. R1 to R6
Nothing is promoted, and none of the six is eliminated.

| | This round |
|---|---|
| R1 exact questions | related: a protected question with sharp devices costs a kick of at least ½ |
| R2 sharp cells | untouched |
| R3 reversible records | **restated more exactly**: what matters is that a note kicks and an uncopied reading can be undone. Lasting records don't need a lost copy. Not derived |
| R4 strong links | **better located**: the link is already needed between one body and its device. Not explained |
| R5 three balanced questions | related: P gives disc or ball without turning, but P is as strong a premise |
| R6 no undetected differences | **restated**: each basic contact sees only the table. Shown to carry the sign, the constant product and the rules for linked bodies. It is the clause that does the most work and has the least explanation |

## H. What to do next

**The earliest remaining obstruction** has two parts.
- *Earliest gaps, already for one body:* why the chances are those (linear in the direction), and, with definite contents, why the world is stocked with an order that no look shows. Laws with own contents can have both, if they are supplied.
- *Earliest exclusion, one contact later:* if uncopied readings count as in quantum theory, own contents fail.

Both come before the sign and the limit of S. A complete observer made of the world's matter is a gap of another kind: nothing excludes it, nobody has built it.

| Rank | Question | Importance | Can it be settled? | What it would explain |
|---|---|---|---|---|
| 1 | **Which tables for a body and its device are left?** Fix a short list of acts (turn by 60°, one contact, its reverse, a copy), the same for every body at every time. Ask for finitely many independent counts, "prepared = found" in the counts, and the quantum numbers in the first and the uncopied test. Then: which tables survive a third body? | highest | good: exact counting, Lean | whether these simple demands already lead to quantum theory, or leave a real rival |
| 2 | **Bell violations and Feynman histories together** (your proposal): what is added up belongs to the whole process, not to one body. Is there a physical reason for the joint measure that this approach assumes, and which demand on *counts* stands behind the condition that gives 2√2? | highest | fair, but partly done: S ≤ 2√2 for histories is published (section F). There the joint thing is assumed, not explained | perhaps the limit 2√2; so far not why contact creates something joint |
| 3 | Why are chances linear in the direction, for bodies with nothing but an arrow? | high: the earliest gap for one body | fair: conservation is the best lead. Smallest step: does likeness in *every plan* exclude chances that aren't linear? | the table of chances |
| 4 | Why does a couple have no property beyond its table? | high: this clause carries the sign and R6 | fair | sign, constant product, completeness |
| 5 | Is there a physical reason for P, for instance that every mixture comes from a lost partner? | medium | fair | ball, 2√2 |
| 6 | A human specialist's reading of the theorems | high for trust | needs your decision | – |

**Recommendation: one round with rank 1 first and rank 2 after it.** They fit together, but one after the other: rank 1 is a count, rank 2 is a question about reasons. If uncopied readings count as in quantum theory, and parted bodies don't influence each other, own contents are excluded. The next candidates must then have something that belongs to several bodies. Rank 1 shows what such a joint thing must be like. Rank 2 takes the best-known example and asks what physical demand stands behind it.
- *First step:* rank 1 for a body and a device. If tables remain that aren't quantum, they are the first serious rivals. If none remain, only couples are settled.
- *The decision* comes with the third body.
- *Not counted as rivals:* quantum theory with real or other numbers, its parts, and quantum theory with labels or counters beside it. They pass trivially.
- *Known already:* with linear chances, free turning, joint tables and contacts of any strength, the answer is quantum theory (published, section F). Open are contacts in whole steps, chances that aren't linear, and couples that tables don't exhaust. Couples alone can't decide: a world with all quantum couples and wrong triples is known from last round.
- *Warning for rank 2:* amplitudes that add up already are the quantum wave in other words. Success would need a reason for them that doesn't mention them.
- *Keep:* first test and uncopied test together as the entry test for every new law. The uncopied test costs one body, one device and one helper, and removes at once every world with own contents.
- *Stop* if each candidate passes only by using quantum rules in other words, and then prove that.
- *Honest prospects:* a physical law with joint contents that isn't the quantum wave: unlikely. A clear theorem on what joint contents must be like: fair.

**Asked of you**
- (a) Rank 1, then rank 2: yes or no.
- (b) A limit. This round used about half of its computing allowance; what is left, about 2,400 seconds and 4 check starts, should be enough for both. This is an estimate from this round's counting tasks.
- (c) Whether a human specialist may be asked to read the theorems.

Rank 1 can end in three ways: only quantum theory is left; a rival is left and shows which demand is missing; or neither is settled within the limit. Nothing of this has been started.

## The twenty-eight questions

1. **Can different hidden spreads give the same statistics for every inhabitant?** Yes, in explicit worlds, some with body, device, memory and decider of one matter. The observer's last look at the results isn't part of these worlds; that a complete observer can be built of their matter isn't shown.
2. **From independently motivated dynamics?** Not shown. Friction comes nearest and falls to a device that may recoil. In the worlds that pass, a clause made for the purpose does the work, or "used matter doesn't return", which is supplied too.
3. **Weakest sufficient condition for keeping likeness?** Every count made after an act amounts to a count, or a weighted sum of counts, that was possible before it. Also necessary [Lean, finitely many contents].
4. **Can the spread change while its class stays?** Yes, for instance by 5/16 of the spread in the world of remade answers.
5. **Does the one-body exclusion reach beyond finite worlds?** Yes: all contents, chance, links, memory, errors [Lean].
6. **Persistent, correlated or reused devices?** They don't help. The hidden change then sits in the relation between body and device, and whoever keeps the device may find it. If devices can be had with *equal* hidden contents, an inhabitant can keep a record and still hand back the body untouched [Lean, finite one-to-one worlds].
7. **Can an inhabitant build the revealing device?** In many candidates yes, with one of three things: a device that may recoil, several devices with equal hidden contents, or a note that doesn't kick. Not in the locks (if all names differ), in ages, or with lossy marks as long as bodies are read only by contacts.
8. **First test without quantum rules?** Only in part. The quantum rules aren't needed, but the numbers are supplied, as stock or dice. Any other numbers would work as well.
9. **Does it survive repetition, sorting, decisions?** Yes for all plans made of the allowed contacts: in ages; in the locks, if all names differ and every note and decider is made of the same bodies; with lossy marks, with one direct look at the end.
10. **Can alike preparations differ beside other systems?** Yes: two heaps, reciprocal matter beside sharp helpers, the square world under comparisons.
11. **Must likeness be kept under every allowed composition?** By definition yes, if it was defined beside helpers. If defined on one body, no; that it carries over is a real demand on the law.
12. **Lasting records without losing a copy for good?** Yes: a note that is only read; or locks. Both are supplied clauses.
13. **Ordinary and quantum matter under one law?** Ordinary records and protected bodies yes. Quantum-compatible bodies only with the wave supplied.
14. **Odd sign from likeness?** No. From "no property beyond the table" together with a gentle comparison and a quarter turn, yes, if these rules hold for unlinked bodies.
15. **One mechanism for both tests?** Only with quantum rules supplied, as a wave or otherwise.
16. **First separating condition between ordinary and quantum-compatible protected matter?** The uncopied test: joint contents of body and device. Against S = 4 worlds: comparisons that fit together. Against the remaining rivals: no property beyond the table.
17. **Sum rule for linked bodies derived?** Replaced by laws for one contact with a helper, asked in every preparation. Not derived from a physical cause.
18. **Can a stronger observer defeat any protection?** Most, not all. With exact loss no better device helped, as long as bodies are read only by contacts. In most others one named ability is enough (section C).
19. **Can a hidden far influence stay useless for messages for ever?** Yes for single questions, in exact balance and with an exclusive link (S = 4, all later plans). One further question, a third body with the same contents, or one comparison with a sure helper turns it into a message. If a share of contents that all leak in the same way is added, a message of that strength results.
20. **Why 2, 2√2 and 4?** 2: each body its own contents. 2√2: contents of the couple, and comparisons that fit in one run with the sum rule. 4: contents of the couple, and single questions only.
21. **Does the state space become the quantum one naturally?** No. Classes can have any shape. The ball needs free turning with linear chances, or P.
22. **Chances and change of state from one mechanism?** Yes in small worlds, where the new mark carries both; the numbers are supplied.
23. **Quantum inside, richer outside?** Yes, consistently. But by point 1 of section A this is always possible and therefore no evidence.
24. **What survives without finite contents, reversibility, linearity?** The one-body exclusion, `both`, the uncopied test, the switch theorems, the sign arguments, "likeness selects nothing", the world of ages. The uncopied test is in Lean for finite lists. *Not:* `survives_iff`, `congruence_iff`, `no_contact`, `exchange_of_parts`, `undo`, the mirror theorem and the order in the starts (in Lean for finitely many contents), and the results for two-valued matter.
25. **Fewer assumptions for R1 to R6?** No. R3, R4 and R6 are stated more exactly.
26. **What supports OI beyond known interpretations?** Little. New are limits on explanations of this type; they hold for OI and its competitors alike.
27. **Earliest remaining obstruction?** As gaps: the supplied table of chances, and the hidden order in the starts, already for one body. As an exclusion: after one contact own contents fail, if uncopied readings count as in quantum theory.
28. **Most promising next investigation?** Rank 1 of section H, followed by Bell violations and Feynman histories.

## Resources and limits
- *Computing:* About 2,490 of 4,925 seconds, by participant in `cpu-summary.txt`. *Automatic checks:* 4 of 8 starts, the final commits included. At most nine participants at a time, apart from about one minute with ten, which was noticed and corrected.
- *What "first test passed" means:* directions 0°, 60°, 120° with six places. No world with own contents was shown to pass with free turning or weak readings. The value 17/8 is computed from the quantum rules; nobody here looked up an experiment. In all worlds someone outside chooses which bodies meet.
- *Interruption:* a usage limit stopped seven participants at once; no files were lost.
- *Stopped early:* further mechanisms of protection inside single bodies, after the uncopied test excluded the whole class; further search for a law with sharpness limits.
- *Scope:* "no example found" refers to the worlds named in the reports and to what is published as far as we looked.
- *Administration:* the acceptance of #2185, #2186 and the supplement to #2184 are recorded there. The project board couldn't be reached. Still to be set by hand: #2187 and #2188 *waiting for owner*; #2183 to #2186 *accepted*.
