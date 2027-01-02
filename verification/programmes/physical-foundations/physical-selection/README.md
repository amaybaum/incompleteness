# From observers to physical laws: four parallel research programmes

**Status: work in progress.** Research record. No premise, manuscript or status change. A1 stays retired. This file is the guiding record of the initiative: it holds the plan, the map of dependencies and the results so far.

**Goal link (§A.47).** #1973 (origin of quantum mechanics, M1 to M5), #1602 (unification), #1068 (gravity calibration), #2030 (common limiting speed). Decision served: does the existence of stable, sustainable observers, together with independently justified conditions on the dynamics, select quantum-compatible physics, or is a further premise needed?

## Authorization

Owner (`amaybaum`), coordinating Claude session, 31 December 2026, received by 11:02 UTC. Extracts, verbatim:

> I authorize the preparation and execution of four coordinated parallel research programmes using the BFS–DFS–Lean methodology described below.

> Can independently justified physical conditions on the underlying dynamics and the existence of embedded observers explain why the observable world exhibits quantum mechanics, relativistic spacetime, gravity and stable matter?

> The possibility that they do not must receive equal scientific consideration. … Do not optimize for confirming OI.

> I authorize ordinary research preparation, execution, research-record publication, applicable verification and adversarial review within the permitted scope and existing resource limits.

> This authorization does not authorize changes to manuscripts, the premise ledger, foundational assumptions, frozen research protocols or scientific status. It does not authorize merges into main, releases, branch deletion or the removal of historical evidence.

> Do not resume #2061 or any other suspended execution under this instruction. … Do not interfere with the separate backlog cleanup or preservation programme.

## Work package (WP-2, §A.51)

| Item | Content |
|---|---|
| Writer | the coordinating Claude session. Codex and other writers keep their branches and files |
| Paths | `verification/programmes/physical-foundations/physical-selection/`, and the folders of further research drafts listed below |
| Branches | `research/physical-selection`, `research/unknown-surroundings` (#2147), and new `research/*` branches for distinct investigations, listed below when opened |
| Resources | bounded rounds. First round: five independent investigators, each at most 25 minutes of computing. Later lines: at most 40 minutes each. Only the automatic checks of drafts; no special workflow |
| Review | an independent opponent for every substantial result, and a separate check by the coordinator for every main claim |
| Stop | a mismatched head or an unresolved write; protected material needed; a step that would need a premise decision; a line whose central assumption is refuted |

Not opened or used: #2061 and #2073, #2064, the blind part of #2067, neutrino material, and all other protected comparisons.

## The four programmes

| | Question | Share | Accountable Issues | Records it builds on | Guiding draft |
|---|---|---|---|---|---|
| P1 | Why should embedded observers find quantum mechanics? | 40 % | #1973, #2116, #2131 | #2087, #2089, #2093, #2117, #2118 to #2126, #2129, #2132, #2135, #2144 | this draft |
| P2 | Which microscopic laws can carry a world like ours? | 30 % | #1973, #1062 | #2097, #2098, #2121, #2140, #2143 | this draft |
| P3 | What limits follow from being an observer that goes on working? | 15 % | #1973, #1210 | #2143 to #2146 | #2147 |
| P4 | Speed, gravity and tests | 15 % | #1068, #1602, #1838, #2030 | `physical-foundations/01` to `10`, #2095, #2143 | this draft |

Codex records are read, credited and not changed. A separate draft is opened when a line becomes an investigation of its own.

## First round

Five investigators worked without seeing each other's results (records in `first-round/`, published as returned; in the check scripts only spaces were added around the matrix product sign): P1A (assumptions of the reconstruction), P1B (classical, quantum and beyond-quantum worlds with the same observers), P2A (classes of laws), P2B (what the rounded rule can and cannot do, and why), P4A (speed, gravity, tests).

| Decision expected from this round | What decides it |
|---|---|
| Can the existence of sustainable observers alone select quantum behaviour? | An explicit classical world with the same observer services, or a service that no classical world can supply |
| Which assumptions of the reconstruction remain, and can several be replaced by one? | A table with a counterexample to each further weakening |
| Do viability requirements shrink a precisely defined class of laws? | A complete small classification with rules fixed before the run |
| Why do gates need few values per cell and waves many? | Controlled changes of one feature at a time |
| Is there a mechanism for one common speed or for gravity that is not yet exhausted? | A named mechanism with a decisive test, or a list of closed routes |

After that at most five lines are taken into depth. Each states its proposition, its smallest counterexample search and its stopping rule before the work starts.

## Dependencies

| From | To | What is passed on |
|---|---|---|
| P3 | P1 | any limit on *which* information can be combined, not only on how much |
| P1 | P2 | the physical conditions that a law must be able to realise |
| P2 | P3 | laws in which observers can form, last and renew themselves |
| P2 | P4 | laws with a local energy and with one common speed |
| P1, P2, P3 | synthesis | whether all conditions hold in one law with one preparation |

## Depth stage

Chosen after all five first returns were fixed, then reordered by the owner on 31 December 2026 (received by 11:31 UTC). Extract, verbatim:

> I want the depth investigations to distinguish the selection of a unique microscopic law from the selection of a universal effective physical theory. Multiple underlying laws producing the same quantum-compatible observable physics would be a successful outcome for OI.

| Line | Priority set by the owner | Proposition to prove or refute | Stops when |
|---|---|---|---|
| E1 | 1 Quantum universality | Some physically justified large-scale limit, averaging or repeated composition drives different theories towards the quantum structure, and not towards a classical or beyond-quantum one | each of five flows has a verdict, and the best one an exact theorem or a counterexample |
| D1 | 2 Unavoidable measurement disturbance | Where every contact is an undoable law of one kind of carrier, more information always costs a named capability, whatever apparatus is added | a proof in a stated class, a counterexample, or the smallest extra premise |
| D2 | 3 Physical composition | First a second reading of the review's contact theorem. Then: composition alone gives "a part in a boundary state is linked to nothing", or complex cells | a verdict and one decided variant |
| D3 | 4 Natural vacuum and propagation | A simple reversible law has an ordered background that forms by itself, survives a fixed density of errors and carries signals much farther than any prepared structure | one law with controls, or an obstruction in a class |
| D4 | 5 Common limiting speed | Two interacting species in one candidate law get the same limiting speed by a common mechanism | an exact example, or a counterexample to each mechanism |
| D5 | check of a separate result | The cost of a signal through empty space under the rounded rule grows in proportion to the distance (statement obtained separately by Codex, relayed by the owner; its proof and program were not available here) | a Lean lower bound, one checked construction, and the 128 laws classified |

Postponed, not dropped: a maximal size of quantum computers as a test; where a far force must come from; energy against motion for one field.

P3 goes on in #2147.

**Combined assessment of all four programmes: `INTEGRATED-ASSESSMENT.md`.**

## Results so far

Support: **L** machine-checked in Lean, **P** proof on paper, **F** complete finite check, **N** simulation. Every listed item was recompiled or rerun by the coordinator. Independent opponents: P1A reviewed (`reviews/XR`), P1B reviewed (`reviews/XB`), the others not yet.

**1. Existence of observers alone cannot select quantum mechanics.** Three investigators found this separately.
- A service that an observer can check in its own record holds in every world exactly if it works for every sequence of inputs (L, P1B).
- Any statement "there is a body, a signal, a reader", made about cell contents, holds for a reversible classical law exactly if it holds for its quantised copy (P, P2A).
- To any law with observers a further kind of matter with another speed can be added without changing the old histories (L, P4A). So existence conditions never force a property that *all* kinds must share, such as one speed, gravity or a quantum limit.
- One local law and the same two toy observers show Bell values 2, 14/5 or 4, depending only on a prepared table (F, P1B).
- *Corrections by the review of P1B.* The first statement assumes that the observer's machine works in every world compared; a world made only of box carriers has no such machine. It covers "nothing goes wrong", not "something goes on". A list of abilities can separate quantum matter from purely classical and purely box-like matter; what it cannot exclude is a world that contains quantum matter and something else. The three worlds in the table differ in one visible way as first built, the waiting time; a repaired version has none (F).
- *Consequence:* a list of things that exist cannot select against mixed worlds. What can select is a prohibition, or a condition on *every* carrier the observer can use: a symmetry, a rule of composition, a requirement of stability. A large-scale limit shared by many laws is a further way, and it needs no unique law. Each has to separate quantum behaviour from its rivals.
- *Strongest version still open* (`reviews/XB`): if observers, stores and tools consist of one indivisible kind of carrier, whose separate questions fix joint states, and all changes can be undone, then the ability to copy and to decide implies a Bell value of at most 2√2. This would be compatibility with quantum mechanics, not its selection: classical matter passes too.
- *Open:* whether sectors that observers cannot reach matter for what they observe, or only for the question which law is true (D1).

**2. How little physics is enough for a quantum bit?** Conditional results.
- Two questions x and z on one carrier; z can be certain, and then x is completely open; a contact copies x while the old z returns in a comparison; all possible tests exist. Then the states form exactly a circle and the Bell value is at most 2√2 (L for shape and bound, P for the pair; P1B, in the repaired wording of `reviews/XB`). The first wording, "certain in one way only", has a counterexample (L).
- The exclusion between x and z does the quantitative work. With the exact contact alone, carriers with any largest Bell value from 2√2 to 4 exist (P). With a strength κ of the exclusion and a loss η, the value is at most 2√2 + O(√(ηκ) + η) (P, core L); the square root cannot be improved (sketch, N). The loss alone gives no bound.
- Exchanging two box carriers is an undoable reading. What is excluded is reading *while keeping the answer*.
- The review of P1A corrects its headline. "What is read acts back" does *not* replace three of five conditions: gradual growth, undoing and the quiet start are already in its wording. It must say "every *boundary* state", else three-level cells are a counterexample.
- The review gives a stronger theorem with fewer assumptions: one gradual undoable contact, two sharp states of the cell left alone, one third quiet state of the recorder (P, core L). A second reader is at work (D2).
- Assumptions that nothing has removed: a part in a boundary state is linked to nothing; finitely many numbers per cell; undoing; gradual time; laws act alike in company.
- A clean divide between classical and quantum (P): under gradual contacts, "each part has its own complete state that fixes its answers" and "finitely many accessible numbers" exclude each other.

**3. The space of laws.** 128 three-dimensional laws with two values per cell, rounded rule included (P2A).
- If a lone excited cell always excites its neighbour, there are no bodies. If it never does, nothing travels in uniform surroundings (L). The rounded rule is of the second kind.
- Two values are enough for bodies and messengers if the uniform background ticks (F). This limits an earlier statement (#2097), which holds for resting backgrounds.
- No law tested has bodies, messengers, a conserved quantity and calm surroundings together.

**4. The rounded rule** (P2B). No background has all twelve capabilities.
- Its main defect is the missing conserved energy, not the number of values. With the threshold set {3} instead of {2,3,4} an exact energy exists (L), records survive 15 to 19 % wrong cells and order forms by itself (N).
- "Gates need few values, waves need many" is not a law: at 128 values and more one background carries waves and an AND gate (N). Memory is not shown there.
- A simple classical law with eight bits per cell combines isotropic sound, exact conservation, a record at 10 % errors and repeated reading (N). Writing and gates are not shown (D3).
- Recommendation for later decision: keep the rounded rule as a test bed, not as the favoured candidate.

**5. Speed, gravity, tests** (P4A). No derivation of one common speed or of gravity.
- Counting all states equally gives no attraction, for any reversible law (L). An entropic force needs an energy shell or special starts.
- In one detector setting separated bodies never influence each other (L). Simple detectors need no gravity.
- Rounded rule as the law of light, cell entropy ln q, one dispersion coefficient and the recorded limit from cosmic rays cannot all hold together (depends on an extrapolated simulation law).
- Possible test: a maximal size of quantum computers (D4).

## Depth stage: results

Records in `depth/`, the coordinator's own programs in `own/`. All files were rebuilt or rerun by the coordinator. Statements in `depth/` that a review corrects are not to be used in their older form.

**E1, universality** (reviewed in `reviews/XE1`). Five large-scale limits were tested: many copies read by their sign, noise with wiring, the central limit, few typical numbers of a big carrier, and a deterministic law with ignorance. The review added hidden fast influence and weak contacts with an environment that never returns.
- *No flow examined has quantum mechanics as its only attracting end.* Local coarse-graining never leads out of classical physics (P, known). Hidden influence does lead out, but in its smallest case ends at S = 4 or falls to classical values (F). Weak contacts make the main part of the motion undoable in every theory, quantum or not (P).
- *A ceiling for two sides.* Observers who reach only a few *typical* numbers of a carrier stay at or below 2√2 in two-sided comparisons. This is known ([Kleinmann and others](https://arxiv.org/abs/1205.3358)), who also show that three sides can exceed quantum tables. Heavy-tailed instruments pass the ceiling (P, core L).
- *The value reached depends on the start.* Cube-shaped carriers give at most π/√2 ≈ 2.22 (P, own check). A quantum start can give 2√2 exactly.
- *Pairs.* If λ is the ratio of the best outer to the best inner ellipsoid, then 1+λ of a pair is at least the product of the two values 1+λ (P with a new proof in the review, averaging step L, own check for five pairs). Classical letters and quantum systems both reach the bound. So coarse access does not explain where the pair comes from, and the bound separates neither.
- *Why observers would be coarse for ever* is not derived. OI's finite memory gives few numbers, not typical ones. A prohibition on addressing fine questions would be needed.
- *Present reading:* in the flows examined coarse access gives at most a ceiling for two sides. The line is closed as a selector.

**D1, disturbance** (reviewed in `reviews/XD1`). The proposition is false as stated: reversible digits copy and decide without any reaction.
- *One apparatus, two answers.* Whoever learns both x and z with shares a and b can tell the two even mixtures apart by at least (a+b)c − 1 (L). So if two such mixtures are alike for every possible apparatus, keeping one answer costs the other. This is close to the definition of the property and to the known limit on joint measurements. No observer need for it was found.
- *At most the circle.* One undoable copying contact between two alike carriers with two numbers, sharp answers in one way only, gives x² + z² ≤ 1 and S ≤ 2√2 for linked pairs (L). Digits with a ban on knowing both pass the same premises, so the contact does not select the full circle (L `inside_passes`).
- *Undoing a decision.* Two definite digits per carrier, a quiet copy and a decision that observers can undo completely, its reaction included: then a ban on knowing both digits fails (L `and_breaks`).
- *Without complete undoing the ban survives.* The review built a one-to-one classical world with copying, exact AND and readings in which nobody ever knows both digits, because a hidden store keeps the reaction (L `bath_hides`; the statement for ever on paper; own exact runs agree). Its scores stay at S ≤ 2. **So unavoidable disturbance alone does not separate quantum from classical.** The ban and the store are put in by hand there.
- *Gradual steps in a finite classical world.* With n classes and largest single loss δ, n²·δ ≥ 2 (P). The simpler n·δ ≥ 2 holds only if the same step is repeated (L `step_times_number`, `steps_vary`). For one carrier the approach to quantum behaviour works as long as supply lasts and old carriers stay away. For linked pairs it fails at every step size: S ≤ 2 without influence between the parts.
- *Sectors* (P):

| Extra sector | Effect |
|---|---|
| never acts back, cannot be read | defeats only the uniqueness of the underlying law |
| acts back, is never read (the kind OI has) | can remove quantum behaviour, S from 2.83 to 2, or give a classical world disturbance of single carriers |
| classical and readable | defeats "every carrier has exclusive questions", not the limit 2√2 |
| usable box sector | defeats operational selection |

**D2, composition** (reviewed in `reviews/XD2`). Theorem X of `reviews/XR` stands after a second reading, with a shorter proof, and its finite-dimensional core is now one Lean development (`no_quiet_plane`, `three_numbers`, `ball`).
- In words: if one gradual undoable contact leaves two sharp states of a cell alone, turns a like cell differently beside each, and leaves a third state quiet, then a cell has exactly three numbers and its states form a ball. Assumed and not derived: a cell in a boundary state is linked to nothing; its laws are rigid turns; a contact with a fresh sharp cell acts as a law of one cell, beside every sharp state; one body and one group for both cells; separate readings multiply; gradual change; undoing. For each of these tested, a world exists that lacks only that one and breaks the conclusion, so none of them can simply be dropped (`reviews/XD2`).
- Composition does *not* give the first of these assumptions, nor complex cells. Real three-level cells and cells made of two separate kinds of quantum bit meet every composition demand that was tested (P, N; for the second one the question "are the two parts exchanged?" must not count as a question of one cell). Both lie inside quantum mechanics, so quantum-compatible selection is not refuted.
- One undoable contact between two kinds of quantum bit joins them into one quantum theory, if it leaves two sharp states of one kind alone, turns the other kind differently beside them, and the assumptions above also hold in mixed groups (P). It need not be gradual.
- Alternatives must cancel if a certain "yes" can be led gradually and undoably to a certain "no", with one state per certain answer (L).
- *Classical worlds with few numbers.* The statement in `reviews/XR` that gradual contacts exclude them needs one added clause: asking leaves the cell's own complete state alone. Then it holds (P, `reviews/XD2`). A classical world escapes only if asking disturbs that state, and then the used state must stay in a memory nobody reads. The reason given in `depth/D2`, section 5, does not hold: its example fails at the second question.

**D4, one limiting speed** (reviewed in `reviews/XD4`).
- Waves that turn into each other share one long-wave speed (L for equal inertia). This merges kinds. In a weakly excited ordered classical medium the number of long-wave speeds equals the number of separately conserved charges (P, own check on 400 networks).
- *Correction.* "Species with labels of their own keep different speeds unless tuned" is true for such waves and for some weakly coupled quantum fields, not in general. Particles that exchange a third wave with a lasting coupling do draw their speeds together: the gap falls as (energy) to the power g²/24π² (P, lowest order; the effect itself is known, for instance [Anber and Donoghue](https://arxiv.org/abs/1102.0789)). At weak coupling this is far too slow. A gap of 10⁻²⁰ in 19 decades needs a power of about 1, that is strong coupling throughout.
- A quantum vacuum is not sufficient: two kinds of weakly coupled quantum waves keep two speeds for ever (P, perturbative). It is not shown to be necessary either: classical noise with the same action in every mode has the same effect at lowest order. In the simplest exchange laws classical balance cannot keep such noise and quantum balance fixes it at ħ/2 (L for the algebra). This is a link between programmes 1 and 4, in one direction and to lowest order. It selects nothing.
- For OI one speed for distinct species still needs a symmetry premise, or a strongly coupled vacuum without a scale over many decades. Neither has been shown.

**D5, what a signal costs in empty space** (reviewed in `reviews/XD2`). The owner relayed a result obtained separately by Codex: in empty space a signal over distance D needs between ⌈D/2⌉+1 and 8D+5 occupied sites. Its proof and program were not received; what follows is a separate reconstruction.
- At least ⌊D/2⌋+2 occupied sites are needed, for every start and every time (L). For odd D this is the same number as Codex's lower bound, for even D one more. The core is a known bound of bootstrap percolation: with two neighbours needed, N sites fill at most a box with edge sum 2N−2 ([Morris](https://arxiv.org/abs/math/0702370) calls it folklore). New here is that no history of these laws ever leaves such boxes, and the row that reaches the bound.
- For every even D ≥ 4 exactly D/2+2 sites suffice (L, own check). So the upper bound drops to the lower one. For odd D the same number was enough in every case tried.
- The lower bound holds for every two-valued counting law in which one lone neighbour never acts (L). Of the 256 pairs of law and uniform history, 96 are of this kind, 96 let one site reach every distance but allow no finite body, and 64 are mixed. Of those, 60 were still spreading at the end of all runs, up to tick 150; for most of them no proof exists.
- The way must be there from the start: nothing in such an empty space ever acts outside the boxes of the start, tools and observer included. The statement concerns one artificial background. It is not a limit on energy, information or time, and says nothing about a vacuum that already has structure. It selects no law and nothing quantum.

**D6, joint questions** (reviewed in `reviews/XD6`). *Setting:* a carrier has two averages, the chance p of "yes" to a question and a second average z with |z| ≤ h(p). "Round" means that the outline has no corner where the answer is certain. A reading is *gentle* if states in which its answer is certain stay as they are.
- *Theorem.* If two alike round carriers allow a gentle reading of "are both answers yes?", then the outline is the circle, and S ≤ 2√2 with any partner (L; two technical conditions in the Lean text are dropped on paper). No joint state space, scalar product, undoing or link is assumed. Assumed: every test that is just possible at the outline exists.
- *Short proof* (coordinator's own derivation). Read "not both yes". Starts with a certain "no" stay as they are, and roundness removes any z left beside a certain "yes". Test the second carrier with the tangent at the point (q, h(q)). The first then has no weight on "no", so its z must vanish: (1−q)(h − q h′) = k h for one number k. So h is proportional to q^(1−k)(1−q)^k. Exchanging "yes" and "no" gives k = ½, the circle.
- *The limit is approached.* The same reading links two separate carriers, with values as close to 2√2 as one likes (L). Real quantum bits meet the premises (L).
- *Where rivals fail:* box and stadium already at single questions; the fourth-power carrier at "both yes"; twin bits at "both yes" for a pair of questions of different kinds.
- *What it does not do.* Ordinary digits pass too, so it does not select quantum against classical; roundness does, and it is assumed. For round carriers the premise is half of a quantum gate in words. Observers do not need it: they can read each carrier and combine the notes. For carriers with more levels see D7.
- *Fewer assumptions* (`reviews/XD6`). For S ≤ 2√2 four everyday tests per carrier are enough: yes, no, and the two signs of z. Roundness, slopes and tilted tests are not needed; the outline then lies inside the circle (L `inside`; averaging over the mirror image is on paper). What carries the load is: if e is certain, nothing else about the carrier can be known, yet a second average is open in between. This ban is assumed.
- *Corrections to `depth/D6`.* "Both yes" alone leaves only the exponent ½, not all exponents from ½ upwards (P, N). The argument for small errors left out one kind of limit; the review closes it on paper and gives a crude bound.
- *Linked states.* A pair left after "not both yes" is itself certain for "not both yes", so a second reading must change nothing. With joint states fixed by separate questions, two-number carriers fail this (L `not_separate`). Real quantum bits pass only because their pairs hold a tenth number that separate questions miss.
- *Literature.* For single carriers with finitely many sharp states, gentle readings of all questions force classical physics: [Pfister and Wehner](https://arxiv.org/abs/1210.0194). For all systems, stronger rules on sequences of readings lead to Jordan algebras ([van de Wetering](https://arxiv.org/abs/1803.11139)), and with composite systems to real or complex quantum theory with classical parts ([same author](https://arxiv.org/abs/1801.05798)). The statement on "both yes" was not found in these papers or in [Chiribella and Yuan](https://arxiv.org/abs/1504.02395); only parts of them were read.

**D7, joint questions for carriers of any finite size** (full proof by the coordinator in `own/both_yes_proof.md`; reviewed in `reviews/XD7`; main part in Lean, `depth/D7/lean`).
- *Theorem* (L up to "self-dual and homogeneous", `one_joint_question`; the list of types is a known theorem; the bound on S is P). Assume: every pure state is the whole "yes" level of a sharp question; no test is surely "no" at both ends of such a question without being always "no"; all possible tests exist; and for two alike carriers "is the first yes and the second no?" can be read gently. Then each carrier is a Jordan cell: real, complex or quaternionic quantum theory, a ball, the three-level octonionic cell, or a sum of these. S ≤ 2√2 with any partner.
- *Way.* The joint reading gives each sharp question a two-sided flow of the state space with the factors (1, ½, 0). This makes the space self-dual and homogeneous; the rest is the theorem of Koecher and Vinberg.
- *Corollary (P).* If a pair is again such a carrier and separate questions fix its joint state, only complex quantum theory and classical parts remain (count of dimensions in `own/dims_own.py`). Similar results are known under other premises ([Barnum and Wilce](https://arxiv.org/abs/1202.4513)).
- *Review.* No error in the theorem. Two gaps in the corollary were closed. One joint question suffices instead of two. The converse holds for separate starts and tests, so the premise is equivalent to a known kind of filter premise once the others are granted. A world exists for each premise left out.
- *What it does not do.* Classical digits pass. The premise is a condition on every carrier and close to a defining property of quantum readings; no need of observers for it is known. Round two-level parts alone are not enough: two discs glued at one point give S ≈ 3.05 (N).
- *Novelty is unsettled.* The same class of carriers, and complex quantum theory once separate questions fix the pair, has been reached from other premises: filters and perfectly correlated partners ([Wilce](https://arxiv.org/abs/1206.2897)), regular sequences of readings ([van de Wetering](https://arxiv.org/abs/1803.11139)), and physical reversal of every process by the rule of Bayes, or a common source for every inner state ([Surace](https://arxiv.org/abs/2612.23175)). The joint question "both yes" was not found in the parts of these papers that were read.

**D3, a vacuum that forms by itself** (reviewed in `reviews/XD3`). One hand-made classical law, "M+", with an exactly conserved positive energy: vacuum, matter with two colours, a gas that stores heat, and coloured signals.
- From a disordered but *cold* start, matter gathers and the space between clears, without a prepared pattern, also in a sealed world and in one larger world (N; own check with fresh starts). None forms from a hot start. All conserved quantities are exact and a run can be reversed bit by bit (own check; second program in the review). Box sides must be multiples of four.
- One stored direction for a whole body appears only if the colours of signals are drawn again at the box face, which is noise from outside. Sealed bodies end with two halves.
- It is typical at its energy, not an attractor. The cold start replaces a prepared pattern; it is still a special start.
- *With ordered pulses and fresh balanced surroundings from outside*, bodies formed in this way can be written, read, rewritten and used for AND in one run (N, 24 of 24 for AND in the review). OR, copying, sound and long life were shown in separate runs, on prepared cubes. The wrong cells, up to 15 %, are placed once at the start, not again and again.
- *Weak points.* Records are lost when 58 to 60 % of the outside signals have the other colour. Signals run along six axes only, and signals and sound have different speeds. Bodies have no inertia. No device supplies itself, and no gate fed a second gate. A closed world that does all this alone was not shown.
- *Known before.* Reversible lattice worlds in which bodies grow from a gas and give their heat to it: [D'Souza and Margolus](https://arxiv.org/abs/cond-mat/9810258), later also used for digital logic.
- *Meaning.* These services, supplied from outside, are possible in a classical law. So they do not select quantum behaviour, and they do not give one speed.

| Line | State |
|---|---|
| E1, D1, D2, D4, D5 | finished and reviewed; wording above corrected |
| D6 | finished and reviewed |
| D3 | finished and reviewed; wording above corrected |
| D7 | finished and reviewed; Lean proof complete |

From one log in `depth/D3` a local file path was removed. In `depth/D5/Row.lean` one lemma name was replaced so that the file builds under both Lean versions in use.

## Relation to published work

Looked up on 31 December 2026; not a complete survey.
- That observability of energy leads to complex quantum theory, given other postulates: [Barnum, Müller, Ududec](https://arxiv.org/abs/1403.4147).
- That interaction singles out three dimensions for ball-shaped cells: [Masanes and others](https://arxiv.org/abs/1111.4060). They assume the ball and that local readings fix the pair.
- That undoable changes of box carriers are trivial, for the largest joint state space: [Gross and others](https://arxiv.org/abs/0910.1840), [Al-Safi and Richens](https://arxiv.org/abs/1508.03491).
- That a classical system cannot read a non-classical one reversibly: [Galley, Giacomini, Selby](https://arxiv.org/abs/2301.10261).
- That real quantum theory needs one extra real bit for general changes: [Belenchia, D'Ariano, Perinotti](https://arxiv.org/abs/1212.2648).
- That the threshold rule {3} conserves the Ising energy: known as Q2R, [example](https://arxiv.org/abs/1703.10527).
- That strictly reversible lattice gases separate into phases only for a short time: noted by [Yepez](https://arxiv.org/abs/comp-gas/9403004).
- That uncertainty between two questions limits the Bell value: [Oppenheim and Wehner](https://arxiv.org/abs/1004.2507), with steering as a second factor; [Tomamichel and Hänggi](https://arxiv.org/abs/1108.5349) give explicit formulas inside quantum theory. [Saha and others](https://arxiv.org/abs/1809.03475) (section X.E) express the largest Bell value through the four corner distances of the set of possible answer pairs, for sets with a diagonal symmetry and with no-signalling only; the quantum shape of the set is put in to get 2√2. So the step from the shape of the set to the Bell value is known in that form. Not found there: a derivation of the shape from a contact that copies one answer, or a bound for contacts with small errors. Only parts of these papers were read.
- That quantum dynamics can appear at the boundary of a local classical lattice: [Slagle and Preskill](https://arxiv.org/abs/2207.09465). Their model needs exponentially many layers, fast hidden influences and random permutations; the Born rule is not derived and observers are not modelled. They leave open whether such behaviour is a stable large-scale limit of many classical models.
