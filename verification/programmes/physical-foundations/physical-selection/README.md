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

Records in `depth/`, the coordinator's own programs in `own/`. All files were rebuilt or rerun by the coordinator. Opponents of E1, D1 and D4 are at work, so the wording may still change.

**E1, universality.** Five large-scale limits were tested: many copies read by their sign, noise with wiring, the central limit, few typical numbers of a big carrier, and a deterministic law with ignorance.
- None of the five has quantum mechanics as its only attracting end. Local coarse-graining never leads out of classical physics (P, known).
- One half survives. Observers who reach only a few *typical* numbers of a carrier see a nearly round carrier, and then two-sided comparisons stay at or below 2√2. This is known ([Kleinmann and others](https://arxiv.org/abs/1205.3358)), who also show that three sides can exceed quantum tables.
- The value reached depends on the start. A box world gives π/√2 ≈ 2.22, not 2√2 (P, own check). Heavy-tailed instruments give rivals with larger values (P, core L).
- A carrier that stores N distinguishable states has an outer to inner radius of at least N−1 (L; known in a related form, [Matsumoto and Kimura](https://arxiv.org/abs/1802.01162)). For a pair, 1+λ is at least the product of the two values 1+λ (P, last step L, own check for five pairs). So a pair of carriers is never round, and "few typical numbers" cannot explain one carrier and the pair together.
- *Present reading:* in these flows universality can explain why nature is not *more* than quantum, not why it is more than classical.

**D1, disturbance.** The proposition is false as stated: reversible digits copy and decide without any reaction.
- It becomes true with one property of the world: two mixtures with the same averages of x and z are alike for every possible apparatus. Then keeping one answer costs the other, whatever helpers are used (L). This is close to the known limit on joint measurements. No observer need for the property was found.
- Definite digits together with a ban on knowing both do not survive undoable copying and deciding: either the ban fails directly, or both digits of a note are known with chance at least 3/5 (L, class of two digits per carrier).
- The open hypothesis of the review has a counterexample if "indivisible" only means "does not split into labelled kinds": a quantum bit with an idle box part (P). Repair: a certain x leaves exactly one state.
- In a finite classical ring, gradual steps, few numbers and undoing do not appear together. Few numbers and full disturbance appear up to a vanishing error as long as the old carrier never returns (N).
- *Sectors* (P): one that never acts back and cannot be read defeats only the uniqueness of the underlying law. A readable classical sector defeats "every carrier has exclusive questions", but not the limit 2√2. A usable box sector defeats operational selection.

**D2, composition.** Theorem X of `reviews/XR` stands after a second reading, with a shorter proof, and its finite-dimensional core is now one Lean development (`no_quiet_plane`, `three_numbers`, `ball`).
- In words: if one gradual undoable contact leaves two sharp states of a cell alone, turns a like cell differently beside each, and leaves a third state quiet, then a cell has exactly three numbers and its states form a ball. Assumed and not derived: a cell in a boundary state is linked to nothing; its laws are rigid turns; a contact with a fresh sharp cell acts as a law of one cell; gradual change; undoing.
- Composition does *not* give the first of these assumptions, nor complex cells. Real three-level cells and cells made of two separate kinds of quantum bit meet every composition demand that was tested (P, N). Both lie inside quantum mechanics, so quantum-compatible selection is not refuted.
- One gradual undoable contact between two kinds of quantum bit joins them into one quantum theory (P).
- Alternatives must cancel if a certain "yes" can be led gradually and undoably to a certain "no", with one state per certain answer (L).
- *Correction to* `reviews/XR`: its statement on classical worlds with few numbers needs in addition that the complete states can be prepared. So it does not refute OI.

**D4, one limiting speed.** Both a mechanism and its limit were found, in classical models only.
- Waves that turn into each other share one long-wave speed (L for equal inertia). A mixture with only one conserved flow has one sound speed (L).
- The number of long-wave speeds equals the number of separately conserved charges (P, own check on 400 networks). So this merges kinds; it does not give one speed to kinds that stay distinct by a conserved label.
- Outside this test: quantum vacuum fluctuations are known to draw the speeds of distinct species together, slowly ([Anber and Donoghue](https://arxiv.org/abs/1102.0789)). Whether a classical vacuum can do so is under review.

**D5, what a signal costs in empty space.** The owner relayed a result obtained separately by Codex: in empty space a signal over distance D needs between ⌈D/2⌉+1 and 8D+5 occupied sites. Its proof and program were not received; what follows is a separate reconstruction.
- At least ⌊D/2⌋+2 occupied sites are needed, for every start and every time (L). For odd D this is the same number as Codex's lower bound, for even D one more.
- For every even D ≥ 4 exactly D/2+2 sites suffice (L, own check). So the upper bound drops to the lower one. For odd D the same number was enough in every case tried.
- The lower bound holds for every two-valued counting law in which one lone neighbour never acts (L). Of the 256 pairs of law and uniform history, 96 are of this kind, 96 let one site reach every distance but allow no finite body, and 64 are mixed, mostly classified by computation only.
- It is a cost of preparing the way through one artificial background. It is not a limit on energy, information or time, and says nothing about a vacuum that already has structure. It selects no law and nothing quantum.

| Line | State |
|---|---|
| E1, D1, D4 | finished, opponents at work |
| D2 | finished; its main theorem has now had two readers |
| D5 | finished; lower bound and construction in Lean, no separate opponent |
| D3 | running |
| D6 | new, from D1, D2 and the review of P1B together: *if every sharp question of every accessible carrier can be asked by an undoable contact that leaves the states certain for it alone, do all pair tables obey S ≤ 2√2, without elementary carriers?* A neighbour in the literature is [Chiribella and Yuan](https://arxiv.org/abs/1404.3348) |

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
