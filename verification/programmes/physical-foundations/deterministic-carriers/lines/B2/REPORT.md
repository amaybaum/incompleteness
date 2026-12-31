# B2: one carrier and small groups in one place

*Research record by one AI participant, no second reader. Corrected after opponent review X2. Nothing adopted; no premise or status changes.* Tags: [Lean] [proof] = on paper, by me; [finite] complete check; [numerical]; [memory] known result, not looked up. U universal, C construction, O open.

**Fixed before computing.** *Proposition:* a finite deterministic carrier that meets T, E, R, G of #2148 D7 is a digit; with known equipment its questions never exclude each other. *Smallest example sought:* one two-valued carrier with three exclusive questions, or a pair with the Peres–Mermin square, under one lattice law and every equipment pattern. *Smallest counterexample sought:* a finite carrier that meets all four premises and is no digit. *Stop:* proof, construction, or a reason why one place cannot decide the owner's question.

## 1. Answer
1. **Exclusion.** Finitely many contents and T give finitely many pure states [Lean, `reviews/X2`, U]. With E, R and G as well the carrier is a digit [Lean, U]. The step between the two theorems is on paper. Growing equipment does not help.
2. **Copying.** If contacts lose nothing and equipment is known, one experiment answers all questions [Lean, U]. Exclusive questions then need loss, unknown surroundings, or both.
3. **A construction exists, and it proves too much.** Law W (section 4) gives single cells that behave exactly like one four-level carrier under all Pauli questions, the square included, for every visible pattern [proof, C; tested exactly]. Carriers in different cells never interact, so composition isn't covered. And the quantum table is written into the law by hand. The same recipe carries non-quantum carriers equally well.
4. **One group of fixed size in one place cannot decide the central question.** There *every* carrier with finitely many contents has an exact Hilbert-space description, and every one is a digit with limited access (section 5). Two things discriminate: parted wings, where the known limit S ≤ 2 holds for such laws, and growing groups with a fixed number of cells per carrier, where the memory needed grows like the square of the number (Karanjai, Wallman and Bartlett, arXiv 1802.07744; `lines/B3`).

**So this line has no candidate for the owner's question.** W is an existence statement about access, not naturally occurring quantum matter.

## 2. What a finite carrier can be
*Setting.* A carrier has N contents. A preparation gives shares μ of the contents. A question gives each content a chance ξ of "yes". Chance may come from equipment, if that chance is independent of the content.

**A1. Few pure states** [Lean `few_pure_states`, U]. *If each pure state has a question that is certain there and nowhere else (E), there are at most C(N, N/2) pure states.* Reason: the sets of contents in use form an antichain (Sperner). The step "different sets of contents" is Hardy's [memory]; the number is an addition. The amount of equipment does not enter.

**A2. A digit** [Lean `finite_carrier_is_a_digit`, U]. *Finitely many pure states, T (every test without negative chances exists), E, R (no corner), G (gentle "not both yes" for two alike carriers). Then no other pure state ever answers another one's question with "yes", and the states form a simplex.* Koecher–Vinberg is not used. Reason: D7's flow is tangent at each pure state. With finitely many of them it can only rescale each one; R then leaves only "surely yes" and "surely no". By A1 the number of values is finite, and at most N.

**Shapes** [proof].

| Allowed | State space |
|---|---|
| every content can be prepared, every question asked | simplex |
| bounded equipment, so finitely many preparations | polytope |
| endless kinds of preparation, N = d+1 contents | any convex body of dimension d can occur, a ball too; but then at most C(N, N/2) states own a question |
| T, E, R, G | simplex only |

**Ways out of A2, exactly.**

| Way out | What the law must supply |
|---|---|
| Finite set of states, like the 6 or 60 stabiliser labels: E and R hold, T and G fail [finite] | It must refuse some tests that would have proper chances, and the joint question "not both". So such matter lacks the very feature that forced quantum behaviour in D7 |
| E and R fail together | Some pure state has no question without a corner. With T a certain question always exists (`reviews/X2`) |
| Unlimited contents | A carrier without fixed size |
| Approximation with error e | Few contents, see A3. The real cost lies in access, not in number |

**A3. Number of contents for one quantum bit with error e**, one question per run [proof]. *Lower bound:* N ≥ log M / log(2 + log₂(N/e)) with M about 1.5/√e, so roughly log(1/e)/log log(1/e). Take M states on a circle and put each share into factor-two classes. Two states with the same classes give one question nearly the same answer. *Upper bound:* about C/e. The content is one of N directions, spread over the sphere; answers are (1+cos)/2. This also works for repeated questions, with an error that adds at each step. The gap between the bounds is O. So finiteness is cheap to hide. What is not explained is why nobody reads the direction.

## 3. When can a restriction protect itself?
**C1. Copying** [Lean `one_experiment_tells_all`, U]. *A room holds contents S. Known, definite equipment is sent in, in any order; what leaves is read. (a) What stays and what leaves together determine what was there. (b) Any two contents can be told apart by some equipment. Then one fixed experiment tells all contents apart.*
- (a) follows from a reversible law if everything that leaves is read. (b) costs nothing if (a) holds for whole experiments. If contact is loss-free only packet by packet, the difference can pass into a silent copy, and exclusion stays for ever [Lean, `depth/A1`]. "Can be sent in, in turn" is extra. A similar statement for reversible automata is known [memory].
- *Without (a) it fails:* three contents and two questions that each merge two of them [Lean `loss_excludes`]. This is Moore's effect [memory]. Two contents are not enough [finite: 23 340 machines with two questions, up to three contents].
- For any law, also an irreversible one: if a corner cell of a carrier influences the outermost site beside it, it is copied there within one tick, as far as it has influence, if all else around that site is known [proof].

**C2. Known equipment runs out of surprises** [Lean `surprises_need_contents`, U]. *With known equipment k open two-way answers need 2^k contents.* With N contents the answers differ from fair ones by at least 1 − N/2^k [proof]. So asking X, Z, X, Z, … without end needs an endless inflow of digits nobody knows.

**C3. Forgetting needs an irreversible law, or the forgotten acts back** [proof, from Moore's Garden-of-Eden theorem, memory; U]. *Let a law on an infinite lattice be reversible, or only onto. Let the visible part and its supply run without ever noticing a third part, "used-up digits". Then two visible states that differ in finitely many cells never merge.* The visible law is onto, so Moore's theorem applies. Hence no question can make the carrier forget while the waste stays idle for ever. Whether waste that acts back always betrays the forgotten answer when the surroundings are random: O.

**C4. Half-known carriers without loss.** Take two carriers with two digits x, p each, and starts that fix at most a matched half. All contacts that keep the pairing keep the restriction: 60 states, never x and p of one carrier [finite]. *Add one other loss-free contact and both become known.* This assumes that all pairing-keeping contacts are available. All of 200 added contacts did it, 100 of them single exchanges of two contents [numerical]. That it holds for every one rests on the list of permutation groups [memory]. So if all pairing-keeping contacts occur, no other loss-free contact may occur. Then it is Spekkens' toy theory (for odd values the stabiliser theory [memory]): explained by ordinary digits, and unable to compute. The rounded law already broke it (#2123).

## 4. Law W
One line of cells, next value from the cell and its two neighbours, 60 labels, irreversible. Three channels per cell:
- a **carrier** (one of 60 labels) that moves right;
- a **device** at rest: one of 15 Pauli questions, or question with answer, or empty;
- a **tape digit** 0, 1 or empty that moves left.

If all three meet and the device is unanswered: the answer follows from the label if it is certain, otherwise it is the tape digit; the label changes as quantum theory says; the digit is used up. Otherwise they pass. Records may run any further law that touches neither carriers nor tape.
*Start:* anything visible; tape digits fair, independent, unknown.

**W1** [proof, C]. *For every visible start, the joint law of all records and labels equals that of independent four-level quantum carriers in the states |label⟩ under projective Pauli questions.* Reason: each digit serves once and shows nowhere before; the table equals the quantum rule in all 900 cases [finite]. The lattice was run against quantum theory for 60 random patterns with up to 3 carriers and 5 devices: exactly equal.
- *Preparation* by asking, *propagation, measurement, records* use one law. More equipment, repeated and joint questions in one place are covered.
- *Square:* for all 60 starts, orders and tape digits, products +++ and ++−, and repeats agree. Sum 6; answers fixed beforehand reach 4 [finite]. The label's changes explain this.
- *Tight:* one question set tells 4 values apart, and 4 levels suffice.

**Why nobody inside breaks it.** A label acts on nothing except through a question, and a tape digit acts on nothing before its use. That is true of the law, but only because the law was written so.

**Where it breaks.**
- *Balance:* if a tape digit is 1 with chance b, two mixtures with the same quantum state differ by b − ½ [finite]. One known digit is enough. Fairness is an assumption about the start; the law keeps it but does not restore it.
- *Table:* of 396 changes of one entry in the one-bit version, 384 leave two-level quantum theory and 12 stay as noisier carriers. Of 300 random tables none fits [finite; numerical]. That is fine-tuning.
- *No selection:* the same recipe gives a box carrier: x and p both certain in one state, each question destroying the other [finite]. No two-level quantum system has that [proof].
- *Parting:* three joined carriers cannot be moved apart with their labels intact and free questions, by the GHZ argument [memory] and Main 3.3. So W must keep joined carriers in one cell.

## 5. Why one place is not enough
**P1** [proof, U]. *Every carrier or group in one place with finitely many contents, any contacts and any independent supply has an exact quantum description: contents = orthogonal vectors, contacts = the matching operations.* The box carrier has one, too. So "one consistent representation" is empty in one place, unless one adds **tightness**: no more levels than one question can tell values apart. W passes; the box fails. Tightness is my addition and motivated only. The mandatory control table is about parted wings; made from joint contents in one place it would also have such a description.
**P2** [proof, U]. Each such carrier is an ordinary digit with limited access. So "not a restricted digit" can never be met in one place by a group of fixed size. The strongest sign left is the square, and it shows memory.

## 6. Mechanisms
The Bell assumptions compare parted wings. In one place none is avoided and none is tested.

| Mechanism | Does it follow from the dynamics? | Verdict | Killer |
|---|---|---|---|
| Finite carrier, all equipment, T E R G | yes | digit | A1, A2 |
| Known equipment, loss-free contact | yes | no exclusion | C1 |
| Law that merges, known equipment | yes | exclusion possible, at most log₂N open answers | C2 |
| Unknown surroundings for ever | supply assumed fair; use from the law | needed for endless questions | exact fairness |
| Unreadable hidden part that acts back, reversible | restriction holds only for linear contacts | toy theory | C4 |
| Hidden part that takes the waste and stays idle | exact for all patterns: impossible in a reversible law. For up to M meetings of a used digit: possible, at log₂M bits per cell (`reviews/X2`) | limited range only | C3 |
| Patterns whose equipment is of the same matter | C1 if the equipment is known, C4 if half known | nothing new | C1, C4 |
| Loss plus supply (W) | only because the table was written in | exact, not natural | section 4 |

## 7. The no-go in its strongest honest form
*In a lattice law with finitely many values, a bounded carrier whose tests meet T, E, R, G exactly is a digit. A bounded carrier under known equipment and loss-free contacts has no exclusive questions. It can have endless open answers only with an endless supply of unknown digits.*
**Smallest assumption whose failure leaves room:** that whatever touches the carrier has a known state. If it fails for one fresh digit per open answer, *and* the law may lose information, all finite sets of quantum states and questions with suitable fractions become possible in one place, and non-quantum ones as well. Not excluded: a reversible law with random surroundings that shows the square exactly (O).

## 8. Strongest objections to my results
- A2 assumes T and G. W violates both and is therefore untouched. A2 closes the road from D7 to finite carriers, not finite carriers as such.
- A1 needs exact certainty; A3 shows how little finiteness costs otherwise.
- C1 needs equipment in turn and all outflow read. Real readers may be limited; that is where C4 and W live.
- W is a lookup table of quantum theory. It shows only that locality and finiteness do not forbid such matter in one place.

## 9. Recommendation
**No depth for one-place carriers.** Consolidate A2 and C1. Judge every candidate on parted wings, or with a fixed number of levels.
If one question is kept: *in a reversible lattice law with fair, independent hidden digits, can a carrier show exact forgetting (two states merge for all readers) for every visible pattern?* Stop at one example or at a proof that some pair of records betrays the forgotten answer. It would not touch the Bell limit.

**Evidence.** `FiniteCarrier.lean`, `Copying.lean` (Mathlib, no `sorry`, standard axioms). The definitions and `flow` in the first are copied from #2148 D7. `check.py`: about 7 s, ends "all as expected".
