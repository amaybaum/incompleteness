# Fewer physical conditions for quantum theory: consolidated assessment, round 2

Research of 27 December 2026, issue #2077, draft pull request #2078. It continues round 1 (#2074, #2075). These are research results, not adopted premises and not manuscript text. Results 1 to 22 are those of round 1; new results start at 23.

## 1. The answer in brief

**Most of the round-1 conditions can be replaced by statements about what an observer inside the world can ask and record.** For three or more cells, six principles leave exactly one theory, that of complex quantum bits (result 45; full proof in `THEOREM.md`):

1. **Exact questions.** Every sharp state of a cell has a yes/no question that says "yes" with certainty only there. It says "no" with certainty in exactly one opposite state. An even mixture of two opposites is always the same state. A cell isn't a classical bit.
2. **Records.** Each such question can be recorded in another cell of the same kind by a contact that can be undone, also while the cell is linked to others, and never changes the statistics of the answer. For one sharp starting state of the recording cell the record is perfect. For another one there is no record.
3. **A sharp cell is linked to nothing.** Linked means: not independent of other cells.
4. **Nothing covert.** A sequence of half turns that does nothing to a free cell does nothing to a linked one. (A half turn is a cell law that follows from 1 to 3. Under two extra conditions this principle follows from the others; result 49.)
5. **A pair stays a pair.** At every time, and whatever is read elsewhere, a pair is in an ordinary pair state, and its laws act on it in the ordinary way.
6. **Halving.** The half turn of a cell is some procedure done twice, with nothing kept in between.

**These are now conclusions, no longer assumptions:** cells are round; every sharp state can be turned into every other; there are three numbers per cell; turning a cell changes nothing hidden; joint readings of single cells fix the state of pairs and of n cells ("local tomography"); continuous laws of interaction exist, as limits of finite sequences; all unitary laws; one common imaginary unit. The proof doesn't use result 18 of round 1.

**Principle 6 alone separates complex from real.** Without it, and with principle 4 for all laws, exactly one further theory remains: n real quantum bits (result 42). In a laboratory one can use a different test instead: three sharp questions on one cell whose answers agree pairwise with a probability strictly between 1/4 and 3/4. This needs principle 4 for all laws, and result 18. The questions must be checked to be sharp.

**What this isn't:**

- **It isn't a derivation from observational incompleteness.** None of the six was shown to be forced by the observer being inside. Principle 2 is strong: a contact that records for one starting state, doesn't for another and can be undone is already how a quantum gate behaves.
- **It isn't "the fewest principles".** Six principles stand on a frame of ordinary assumptions (section 3). Five are enough if two entries are added to the frame (result 49). Other reconstructions have about as many. What changed is the kind: no symmetry, no continuous law and no local tomography is assumed. Principle 6 is, for round cells, the same as "the number of parameters is odd". So the dimension is still chosen by one premise.
- That real and complex quantum theory are the only solutions without local tomography is known from other premises (Höhn and Wever; Tull). New at most is the route.
- **What is proved, and how.** The theorem on states and probabilities is proved in Lean as a whole, from the six principles and the frame, with no published theorem as an input (`LEAN.md`). That the laws reach every unitary law is proved on paper only. The proof on paper uses three published theorems: the classification for round cells, Wigner's theorem, and that unitary laws of linked pairs generate all unitary laws. No specialist has read either proof.

## 2. Which parts of quantum theory have been reconstructed?

| Part of quantum theory | Status after this round |
|---|---|
| State space of one quantum bit | Conclusion. Round shape and turning from principles 1 to 3; odd number of parameters from 6; three from the reversible contact |
| Pairs: entangled states, all unitary laws, Bell limit 2√2 | Conclusion, from single discrete contacts |
| n quantum bits: density matrices, all unitary laws up to limits, one common imaginary unit | Conclusion for n ≥ 3. For n = 2 the orientation of one ball stays open, which changes no prediction for a pair alone |
| Local tomography | Conclusion |
| Probability rule | Conclusion for all readings built from one-cell readings and laws, their mixtures and sums. Not shown for every conceivable reading |
| Continuous change in time | Continuous laws **exist** as limits of finite sequences. That actual motion in time is continuous isn't shown |
| Energy as the conserved reading that belongs to a law | Available once quantum theory is there. As a starting point see results 27 to 29 |
| Two pairs with a shared member can't both violate Bell | Conclusion already for round cells, without quantum theory (result 33) |
| **Not reconstructed** | State after a general reading; systems that aren't built from quantum bits; infinitely many levels, position and momentum; identical particles; fields; space-time; the size of ħ |

## 3. Every remaining independent assumption

**Frame.** Finitely many numbers fix a state. Probabilities and laws respect mixtures. Laws can be composed, and limits of laws are laws. All cells are of one kind, and separately prepared fresh cells are always available. Cells can be read jointly, and what is done to some cells doesn't change the statistics of the others. All interaction is between two cells at a time, and contacts link all cells. All states come from products of sharp cells by laws and mixing. Systems prepared independently are in a product state, which respects mixtures in each part. Given a possible result on some cells, the others are again in one of their ordinary states.

**Principles:**

| Principle | A world without it | Does a weaker form do? | Forced by being inside? |
|---|---|---|---|
| 1 Exact questions | Classical or quantum cells with three levels | Finitely many questions in general position are enough for a round cell, three in the case of three numbers (result 39) | No |
| 2 Records | Cells of a non-round shape with any contacts. Without "can be undone": round cells of every dimension, even without entanglement | "For another state there is no record" doesn't follow from the rest: exact counterexample with real bits. For round cells whose pairs are fixed by joint local readings it isn't needed (checked by one other investigator, with one premise added) | "Observers make records" motivates the record, not undoing it and not the starting state without a record |
| 3 A sharp cell is linked to nothing | Complex pairs of which each cell shows only two of its three numbers, each pair with its own hidden imaginary unit. It also violates 6 | With records that leave the whole linked pair alone: "if both cells are sharp, the pair is their product" (result 44) | No. It can be refuted from inside, not fully confirmed |
| 4 Nothing covert | None if every contact can be undone and states that no reading ever tells apart count as the same: it then follows from the others (result 49). Otherwise open | Needed only for one sequence of d half turns about perpendicular axes, d being the odd number of cell parameters | No |
| 5 A pair stays a pair | Three-cell world with exact pairs and extra hidden numbers | Not found | No. It carries the step from pairs to n cells |
| 6 Halving | n real quantum bits | Continuity of one-cell motion is stronger. "Three questions" does instead, together with principle 4 for all laws | No. It can be confirmed from inside for one question. The tester must make sure that nothing is kept between the steps: with one kept partner a real cell can do it too |

The worlds show what each principle does; some of them break two principles. That each principle is independent of all the others isn't shown.

**What decides between real and complex?** One fact beyond the rest. Each of these is enough, given the rest of the respective theorem: halving; three questions; every one-cell motion has a conserved reading; a random turn of one cell cuts every link; joint local readings fix the pair; an additive energy that joint local readings show. Real quantum theory is a consistent world with inside observers. **So being inside can't make the choice.**

**Why three-number cells hide nothing.** Hidden pair numbers change sign under each half turn of a cell. With an odd number of cell parameters, a sequence of half turns can bring the cell back to where it was and still change that sign. So such numbers must be zero. With two parameters a sign can survive, and it does in real quantum theory.

## 4. Which assumptions were eliminated or weakened?

| Assumption of round 1 | Now | Price |
|---|---|---|
| State space is a ball; cells can be turned freely and continuously | **Eliminated** | Exact questions, records, and a sharp cell is linked to nothing |
| Hidden pair numbers belong to the relation only | **Eliminated**: a conclusion | A sharp cell is linked to nothing |
| The interaction can be run continuously | **Eliminated.** One discrete gate plus turning gives a continuous interaction: gate, turn one cell by a suitable small angle, gate back | None beyond turning, if joint local readings fix the pair |
| Pair laws connected to doing nothing | **Eliminated** in the complex case; for the two-theory result **weakened** to "what looks like nothing is nothing" | Principle 4 |
| Conserved reading for every motion | **Weakened** to halving | Principle 6 |
| Local tomography | **Eliminated**: a conclusion in the complex case | Principles 3 to 6 |
| Interaction reversible | **Kept**, as "a record can be undone". With local tomography it is equivalent to "two sharp outcomes can still both be certain after any number of steps" | – |
| The same contact at every step | **Weakened**: any sequence; every contact that recurs without end is reversible | – |
| Two simultaneous Bell violations excluded by an extra premise | **Eliminated** for round cells with all readings | – |
| Quaternionic pairs excluded by an extra premise | **Eliminated** for three numbers per cell: no third cell can stand beside such a pair | Principle 5 for all three |

## 5. New results and their standing

"One critic" means: a critic who hadn't taken part worked on the bare statement before opening the author's proof. All results that use result 18 depend on it.

| # | Result | Standing |
|---|---|---|
| 23 | **One gate is enough.** Balls with all turns, pair fixed by joint local readings, products available: one reversible single-step law not made of turns, reflections and exchange ⇒ three numbers, complex pair, gate unitary or antiunitary | Two critics; one repaired a gap in a stronger version by the coordinator. Short corollary of published theorems, which had left the discrete case open |
| 24 | **Four principles from turning** ⇒ n quantum bits (n ≥ 3): free turning; pair fixed by joint local readings; a contact that never spoils joint sharpness; a pair stays a pair | Two critics, after two earlier versions were corrected. The step "pairs fixed locally ⇒ n cells fixed locally" is in Lean in abstract form |
| 25 | **Real or complex pair without connectedness.** Balls with all turns, products, one reversible law not made of turns, reflections and exchange; a law that changes no joint local reading does nothing; a turn changes no further number ⇒ real pair with exactly one further number, or complex pair with none | Found by one critic, confirmed by the other |
| 26 | **Pages** (copies side by side). With the last clause of 25 only and no connectedness, the numbers that matter split into identical copies which the laws exchange; each copy is local, real or complex | One critic, line by line |
| 27 | **Additive energy.** Connected compact group of pair laws, balls with all turns, products. Every law has a conserved energy; it is linear in the law and found from joint local readings; some law has an energy that isn't a sum of one-cell turning energies ⇒ complex pair, nothing hidden. The same for n cells if all their laws have such an energy | One critic with the same proof found independently. One identity and the one-cell core are in Lean. Fewer premises, not weaker ones |
| 28 | **No action without reaction.** If for every law, at first order on products, "cell 1's turning depends on cell 2" holds exactly when the converse holds, and some law acts, then three numbers | One critic. It doesn't give the complex pair by itself |
| 29 | If every motion can be switched by a cell, and the switch feels a reaction exactly when the switching matters, the reaction is a linear reading conserved by the motion | One critic. "Every motion can be switched" is strong |
| 30 | **Lasting joint sharpness.** Pair fixed by joint local readings, products available: a contact that recurs without end keeps joint sharpness for ever ⇔ it is reversible. For varying contacts the product of all volume factors stays above d^(−D), with D = (d+1)²−1. For three numbers, single-contact errors below 1/2100 on the axes at all times still force exact reversibility | Two critics. The core is known for quantum channels |
| 31 | If turning a cell changes nothing hidden in **three** cells, pairs are fixed by joint local readings | One critic; abstract core in Lean. A containment, not a gain |
| 32 | **Quaternionic pairs have no third cell** (three numbers per cell): a probability of −1/2 appears | One critic, with one premise added |
| 33 | **Bell violations can't be shared, from round cells alone.** Three round cells of any dimension, all sharp readings, no influence, the first cell round given both other results: S² + S′² ≤ 8 | One critic. For finitely many results and rational numbers the averaging step is in Lean. The quantum case is known |
| 34 | **Discrete gates on n ball-shaped bits** with all continuous turns and local tomography for all n: unless there are three numbers, every gate is a permutation of the bits with a turn or reflection of each | One critic. Closes a loophole named in the literature |
| 35 | Strong symmetry (equally long lists of distinguishable pure states can be exchanged by laws, and all states are mixtures of such lists) + balls with all turns + products + a certainty condition for pairs ⇒ four-level theory over real, complex or quaternionic numbers. "A random turn of one cell cuts every link" leaves the complex one | One critic; rests on a deep published theorem |
| 36 | Beside ordinary complex partners, a pair with hidden numbers acts on products like a law that stays possible beside other systems (a completely positive map), as far as the visible numbers go | One critic. It doesn't exclude hidden numbers by itself |
| 37 | **Finite worlds.** Any finite group of rotations of three-space misses some rotation by at least 1/4. So exactly closed linear readings of a finite one-to-one world can't approximate a freely turnable three-number cell | Rechecked by the coordinator only; the general fact is known |
| 38 | **World with one recordable question.** For every odd number of parameters: round cells with all sharp outcomes, states fixed by joint local readings, one reversible (even continuous) contact, principle 5, Bell value 2√2. Turns exist only about one axis. It is a quantum system with more levels, read incompletely | One critic; exact spot checks for 3, 5 and 7 numbers. So interaction alone doesn't give the number three |
| 39 | **Records force roundness and turning.** Exact questions + a contact that records each of them for two opposite partner states and does nothing for a third ⇒ the cell is a ball and every turn is a sequence of such contacts. Reversibility isn't needed. Finitely many questions in general position are enough, then with turns up to limits. (General position: their axes span the space, don't split into two groups at right angles, and two of them enclose an angle that is an irrational part of a full turn.) | Two critics, each with the same proof found independently; algebraic core in Lean. The version with finitely many questions was found by three investigators separately; it uses known facts on reflection groups |
| 40 | 39 + reversible contacts + pair fixed by joint local readings + a pair stays a pair ⇒ n complex quantum bits, n ≥ 3 | Two critics |
| 41 | **Hidden numbers feel only orientation.** Records + "a sharp cell is linked to nothing" + "a pair stays a pair" ⇒ every half turn of a cell reverses all hidden pair numbers, so no turn changes them. With principle 4: for an odd number of cell parameters nothing is hidden | Two critics, same proof found independently; algebraic core in Lean |
| 42 | **Two theories.** Principles 1, 2, 3, 5 and "whatever looks like nothing is nothing" ⇒ for n ≥ 3 exactly n real or exactly n complex quantum bits | Two critics. It rests on result 18 and the published classification |
| 43 | **From pairs to n cells without local tomography.** If every linked pair is an exact real pair with all its laws, and a pair stays a pair, the world is exactly n real quantum bits. Key fact: a pure state of a real pair is fixed by its joint local statistics | Two critics; key fact (known) and induction in Lean (abstract form). Its first, wider version was confirmed by one critic and refuted by the other: contacts that couple only one way reach too few states. Recording contacts always couple both ways |
| 44 | **A second way without principle 3.** Records that leave a whole linked pair alone for the starting state without a record + "if both cells are sharp, the pair is their product" + principle 4 ⇒ for an odd number of parameters nothing is hidden | One critic, same proof found independently; algebraic core in Lean |
| 45 | **Six principles ⇒ n complex quantum bits**, n ≥ 3, as in section 1. The plain form of principle 2 is enough: the opposite starting state, the neutral behaviour and the half turn follow | Lean as a whole for states and probabilities (`LEAN.md`). Proof on paper: both critics checked every part, and then the whole line by line. Their changes are in `THEOREM.md` |
| 46 | **Two questions force three numbers.** Round cells, pair fixed by joint local readings, two reversible recording contacts for different questions of one cell, neutral at the same partner state ⇒ three numbers for that cell, without any turning. There is a contact type for five numbers that shows nothing impossible in a pair; a ring of three cells then has a probability of −50927/273800 | One other investigator as critic, with a shorter proof; exact number recomputed |
| 47 | **Toy bits** meet all six principles, read for their six sharp states; they fail only "every boundary state" in principle 1. So with three axes only, the list has at least two models: toy bits, and quantum bits limited to three axes | One other investigator as critic, with an own exact program over all 60 pure pairs and 1080 pure triples |
| 48 | **Hidden states per cell.** If each half turn acts on the hidden states as a fixed table of chances, two half turns that make a turn by 2πk/N in lowest terms need at least N hidden states. The table must be the same at every use | One other investigator as critic, same proof found independently |
| 49 | **Principle 4 can be dropped**: for an odd number of parameters it follows from the others, if every contact of two cells can be undone and states that no reading ever tells apart count as the same. So five principles are then enough, with a slightly larger frame. The price is a longer proof that uses an unpublished lemma of this round | Found by one investigator. Two critics, on paper: one with a second proof, the other after adding the condition on contacts. The lemma was checked by one critic |

## 6. Decisive counterexamples

| Tempting idea | Counterexample |
|---|---|
| Records alone select quantum theory | Irreversible recording contacts in every dimension, with no entanglement at all |
| A record for one starting state and none for another is enough, even if the contact can't be undone | A contact that first reads the partner and then records or does nothing works for any shape of cell |
| Certainty conditions for pairs imply that turning changes nothing hidden | Quaternionic pair with quantum-bit cells: turning one cell changes hidden numbers. It violates principles 3 and 4 |
| Round cells + continuous interaction + Bell violation single out two or three numbers | Without a condition on hidden numbers, balls of every dimension have such pairs, with Bell value 2√2 |
| Interaction selects three numbers | World with one recordable question (result 38) |
| Real pairs combine into real n-cell theory in only one way | Contacts that couple one way: three cells reach 7 of 28 directions of motion |
| Exact quantum pairs everywhere give exact quantum triples | Three-cell worlds with exact pairs: one gives a probability of −1/6 as soon as two overlapping pair laws are used; one has 63 hidden numbers that only a contact of three shows |
| One continuous interaction is as good as connectedness of all laws | Two stored copies of an interacting quantum pair |
| Three approximate questions prove a third direction | In a disc, blurred questions with visibility 0.9 agree with probability 0.725 |
| A hidden world of finitely many states per cell can meet all six principles | Impossible if half turns act on the hidden states as a fixed table of chances (result 48) |
| Every recording contact has a starting state without a record | Real bits with pair laws that contain no reflection |
| A real cell can't do half of a half turn by any means | With one kept partner it can |

## 7. Comparison with the literature

Original texts were read at the named places, not line by line. "Not found" rests on 28 searches and isn't proof of novelty.

| Our result | Closest published work | What is left |
|---|---|---|
| 42, 43, 45 | Höhn (1412.8323), Höhn and Wever (1511.01130): real or complex quantum bits for all n from rules on information. Tull (1804.02265, Cor. 9.3): real or complex from purification and related rules. Both without local tomography. The key fact of 43: 0908.1583, Def. 33 and Lemma 17. The sign argument behind halving: Aaronson (from memory); contained in Hardy's continuity rule | The route through records |
| 39 | Niestegge (0912.0203, 2208.07135): the map "twice the record minus nothing" is known, and exact questions alone allow every smooth, strictly convex shape. Alfsen and Shultz (from memory): the same geometry. Harremoës (1707.03222) and van de Wetering (1803.11139): balls from other rules on measurement. Dakić, Brukner (0911.0695) and Masanes, Müller (1004.1483): round cell from local tomography, reversibility and rules on subsystems | A physical reason why that map is allowed: the contact can be switched off. Not found |
| 41 | The sign change in real quantum theory is known by calculation (2602.16280, eq. 87). "A sharp cell is linked to nothing" is a lemma for pure pair states in Chiribella, D'Ariano, Perinotti (0908.1583, Lemma 19) | The general rule and "odd number of parameters ⇒ local tomography" weren't found |
| 25, 26 | Nearest: 2503.17307 (local action in real quantum theory); Barnum, Wilce (1202.4513) | The statements themselves weren't found |
| 18 (round 1) | Masanes, Müller, Pérez-García, Augusiak (1111.4060); de la Torre, Masanes, Short, Müller (1110.5482); Krumm, Müller (1804.05736): with local tomography they exclude every number but three. Dakić, Brukner (1307.3984) studied ball cells with hidden pair numbers | The condition on hidden numbers as a premise |
| 19 (round 1) | Barnum, Müller, Ududec (1403.4147), Lemma 34, Theorem 31 | Only a weaker premise. Superseded |
| 21 (round 1), 33 | Cheng, Hall (1610.09302); Toner, Verstraete (quant-ph/0611001); Reid (1310.2729) | The versions for round cells without quantum theory |
| 23, 34 | 1110.5482 conjectures that a discrete reversible interaction is enough; 1804.05736 names dropping continuity as open | A short argument plus their theorems settles it **for quantum bits**; systems with more levels stay open. It should be called a corollary |
| 27 to 29 | 1403.4147; Kapustin (1303.6917: one ħ for all systems); Lee, Selby (1510.04699: symmetry of control and target) | Energy found from joint local readings in place of tomography; the choice of three by first-order reaction |
| 30 | Wolf, Cirac (math-ph/0611057) | The bound after finitely many steps |
| 32, 35 | Barnum, Hilgert (1904.03753); Barnum, Graydon, Wilce (1606.09331); mirror argument in Dakić, Brukner (0911.0695) | The example and its exclusion by a third cell |

Reconstructions of quantum theory exist since Hardy (2001), Dakić and Brukner (2009) and Masanes and Müller (2011). A specialist should check results 39, 41 and 45 before any claim of novelty.

## 8. What the computer checked

| Proved in Lean, no gaps, standard axioms only | Not covered |
|---|---|
| **Core of 18, four or more numbers:** generators of the given form, closed under sums, multiples and half turns, whose excluded outcomes never get a negative rate, are only turns, and no further number couples | From a connected compact group to these properties; the invariant scalar product |
| **Core of 18, three numbers:** turn-times-turn terms vanish, action and reaction have equal size, the sign between them is the same for all laws component by component, no further number couples | One sign for all nine components; existence of a contact; the final identification with quantum theory |
| **First-order form** of a generator from excluded outcomes, and that it is the map used in the two parts above, without further numbers | The same link with further numbers present; two numbers per cell |
| **Core of 39:** partner state four gives "twice the record minus nothing"; it undoes itself; a half turn carries one direction into any other of equal length; so all radii are equal | Compactness, the invariant scalar product, generation of all turns |
| **Core of 41, 44 and 45:** neutral behaviour and the half turn from the plain record principle; each half turn reverses hidden numbers; for odd dimension they vanish | That records leave products (the premise, applied by hand) |
| **Core of 43:** a pure real pair state is fixed by its joint local statistics; the induction over sequences of laws | Principle 5 and purity of the model's conditional states are inputs |
| Pairs fixed locally + a pair stays a pair ⇒ n cells fixed locally | It's an abstract statement |
| One pure cell forces a product, in any dimension; a linear law on cell states that keeps both balls sends products to products; averaging step of 33; abstract core of 31; core identities of 27 | The theorems as a whole |

**Result 45 is in Lean as a whole for states and probabilities** (`LEAN.md`): for every number of cells the states are exactly the density matrices, with the trace rule for one-cell readings. A model of quantum bits in Lean shows that the hypotheses don't contradict each other. This proof uses real and complex numbers and Mathlib, and quotes no published theorem.

**No other result is in Lean as a whole.** The table lists their cores and those of the proof on paper. These files use rational numbers, integers or finite tables. For the other results, every step that quotes a published theorem is on paper only.

## 9. Shortest remaining path from observational incompleteness

Rounds 1 and 2 show what incompleteness can't do alone: classical worlds, real quantum worlds and worlds with five numbers per cell all have inside observers with limited access. The path that is left:

1. **Why records can be undone and can fail to be made.** An inside observer has records by definition, since an observer without records learns nothing. Two things are missing: why the contact can be undone by the observer and not only in the hidden world, and why there is a sharp starting state for which no record is made. If both can be had, principles 1 to 3 do most of the work. This is now the decisive question.
2. **Why nothing hidden can act covertly.** Principles 3 and 4 say that hidden numbers can't act without ever showing.
3. **Halving**, or any other of the facts that separate complex from real. It can't come from being inside. It is one yes/no fact about nature.

**How close a classical hidden world comes.** Spekkens' toy bits (cited from memory) have four hidden states per cell and one-to-one laws, and an observer who may know only half of the hidden information. Read for their six sharp states, they meet principles 2 to 6 and principle 1 as well (result 47). They fail only the words "every boundary state" in principle 1: points of the boundary between the sharp states have no exact question of their own. So those words can't be weakened to the six sharp states. Three perpendicular questions aren't enough. Three recordable questions in general position are enough, for a cell with three numbers: roundness and sharp questions without limit then follow. No finite number of tests can fully confirm the full statement.

Two limits are now proved for any explanation from a hidden world:

- **No finite number of hidden states per cell is enough, if a half turn acts on them as a fixed table of chances.** If two half turns combine to a turn by 2πk/N in lowest terms, a cell needs at least N hidden states (result 48).
- **Hidden states that belong to single cells aren't enough.** Suppose contacts and readings act only on the hidden states of the cells they touch, and the choice of readings doesn't depend on hidden states. Then the six principles can't all hold, however many hidden states there are, because they give Bell values up to 2√2 and such a world can't exceed 2 (Bell's theorem). Hidden states of pairs or of the whole world aren't excluded.

So the shortest list of what observational incompleteness would still have to supply is: more sharp questions than a finite hidden world allows; a reason why every record disturbs just enough that a sharp cell stays linked to nothing; nothing hidden that contacts feel but readings never show; a reason for an odd number of parameters; and a hidden world that isn't local cell by cell.

## 10. Errors found

`CORRECTIONS.md` lists 58 entries. The main ones: a gap in the coordinator's proof of result 23; a first version of result 24 that a critic refuted with an explicit three-cell world; a missing step and two gaps in the proof of result 45, found and closed by the critics; result 43, which a critic refuted in its wider form after the other critic had confirmed it; and the word "derived" for reversibility, which is only reformulated. The original reports stay unchanged.

The final reader, who took no part in the research, found no wrong step in the main proof and no false main claim. They found one mistake from joining two versions of step 6, and several entries that were incomplete or too wide. All their points were applied. In a second pass they confirmed the changes and asked for narrower wording on principle 4, which was applied too.

## 11. Evidence and resources

Tasks and expectations were fixed by checksum before the work. Eight of the many files with a checksum were changed by their authors shortly after it was taken, and the earlier wording wasn't kept (`plan/SEAL.txt`, last lines). One of them is the first report on result 27. Reports, critics' own proofs and verdicts, corrections and programs are in this directory; `replay/run_all.sh` reruns every Lean file and program.

| Resource | Limit | Used |
|---|---|---|
| Time | 90 minutes, from 21:17 to 22:47 UTC | about 52 minutes: research and criticism until 22:07 UTC, then publication |
| Processor time | 600 seconds | about 293 seconds: Lean 237, other programs 56, including two full reruns |
| Participants | 9, at most 5 at once | 9: coordinator, five investigators, two critics, one final reader |

The coordinator isn't blind: they had read public topic lists and earlier exchanged results. Nothing from #2061, #2064 or #2067 was used.

## 12. Recommended next step

The full machine check of the main theorem is done (`LEAN.md`). No specialist was available for an outside check, so whether results 39, 41 and 45 are new stays open. The comparison to make is with Alfsen and Shultz's books and with the work on controlled laws.

**One research question** is left, if research continues: does an observer inside a one-to-one world have records that can be undone, and a sharp starting state for which no record is made? The toy bits show that knowledge limits kept by the laws can give this in a small world. Whether being inside enforces such limits is open.

The Lean proof doesn't bear on this question. It shows what follows from the principles, not why they should hold. No premise is adopted.
