# Can a deterministic world look quantum from inside? Consolidated assessment

*Round of 31 December 2026, draft #2149. Research record. No premise, manuscript or status change. A1 stays retired. "Lines" and "reviews" are folders beside this file. Results carry these tags where it matters.*

| Tag | Meaning |
|---|---|
| [Lean] | statement and proof checked by machine, no gaps, standard axioms |
| [proof] | proof on paper by an AI participant |
| [finite] | complete computer check of finitely many cases, exact numbers |
| [numerical] | samples or rounded numbers |
| [published] | read in the source |
| [conjecture] | physical reading, not proved |

**Words.**
- *S*: Bell's value. At most 2 for ordinary matter under Bell's assumptions, at most 2.83 in quantum theory; 4 is the largest number possible.
- *Standard tests*: the yes/no questions of the Pauli type.
- *Nine-question square*: nine such tests whose quantum relations no fixed list of answers can satisfy.
- *Context*: which compatible tests were asked last. *Sign rule*: whether the product of two compatible answers is turned over.
- *Simplex*: a state space in which every state is a mixture of definite cases in exactly one way.
- *Phase starts*: preparations that differ only in plus and minus signs.
- *Control table*: your example 1, 1, 1, ½.

## 1. Summary in plain language

**The question.** Suppose the world is a classical mathematical machine: many cells, finitely many values each, one fixed local rule. Its inhabitants are made of the same cells and can only learn what their experiments show. Must they discover quantum physics? Can they?

**The short answer.** They can, for a small and restricted kind of matter in one place. Nothing found so far makes them. For matter in separated places, and for groups of any size, worlds with a limited reach or a fixed memory can't do it.

**What was found.**

1. **Not knowing isn't enough.** An inhabitant that consists of more than its own notes can't hold its complete state in those notes, if all its states can occur. That is a theorem. But this alone gives ordinary uncertainty, like a coin under a cup. Something else must be true of the world: measuring one thing must really use up the chance to learn another, whatever equipment is brought.
2. **One small quantum-like system was built.** In one rule, a group of up to three carriers in one cell gives exactly the quantum results for a standard set of tests, for any number of tests. A reader who also has the list of the hidden digits sees the same runs as ordinary classical matter. The quantum-like part comes from a memory stored in the matter, not from ignorance. The opponent then broke the wider claim: when the same devices also pass a second group, the results contradict quantum theory.
3. **The missing piece was reduced to one step.** In the family studied there are only two consistent rules for three or more carriers: the quantum one and the ordinary one. One property of a single carrier decides. If a certain disturbance can be divided into two equal steps, the rule is the quantum one. No law found here demands this.
4. **Separated matter: a strong exclusion.** Suppose influences in the hidden world have any speed limit, however high. Suppose also that choices are made inside the world from independent sources. Then a certain four-laboratory experiment can't look quantum without also sending visible signals. The two central theorems on this are now joined in one machine-checked proof.
5. **Large groups: a second exclusion.** With a fixed amount of hidden memory for each carrier, large enough groups can't behave quantum mechanically, even with a small share of errors. The mathematics is mostly published; the reading for local laws is ours.

**What this means for OI.** OI's papers take a different road for separated pairs: links between far places that depend on the state. The exclusions don't close that road, but they narrow it. Such links must carry influence without any speed limit and still never show a signal. No law that does this is known to us.

**Why the round stops here.** Your criterion "a meaningful exclusion theorem" is met. The remaining constructions need rules chosen by hand. The positive construction isn't good enough to count as credible quantum matter.

## 2. How far each part got

| Your level | Reached? | Reason |
|---|---|---|
| 0, 1 Ignorance; enforced difference between what is and what can be found out | yes | [Lean] |
| 2 Nonclassical features | yes | one carrier group; the square of nine questions |
| 3 Exact restricted quantum experiments | **yes** | `depth/CO`, `reviews/X7` |
| 4 Consistent quantum-compatible sector | only for one group, with fresh blank devices and independent digits | fails with a second group [Lean] |
| 5 Both regimes in the same world | half | two descriptions of the same runs, not two embedded observers |
| 6 Explained transition | no | only a formula in a parameter of the start |
| 7 Derivation of the conditions | no; reduced to a named demand | the half step |
| 8 Testable prediction | no for quantum matter; two tests for excluded classes | section 9 |

**Authenticity.** The built world is a mechanism for a restricted experiment with devices and records inside. Its records influence nothing, so it doesn't contain observers in the full sense. It isn't natural emergence, and it isn't robust against more equipment. The three levels you asked to prioritise weren't reached: an embedded observer who experiences it, natural emergence, and robustness.

## 3. Framework

**Description of the world.** Ω: all configurations. F: the law, Ω → Ω. A quantity is a function on Ω.
**What inhabitants have.** An observer is a pattern O with resources R. μ is an admissible preparation: a distribution over Ω that O can bring about. E(O,R) is the set of experiments that the law lets O carry out with R, records included.
**Operational equivalence.** μ ~ ν if no experiment in E(O,R) gives different chances. The state space S(O,R) is the set of preparations up to ~.

Three results give this framework content.

- **Hidden for good** [Lean, `depth/A1`]. "No equipment tells s from t" is the largest relation that all equipment preserves without showing a difference. Any two values of a quantity can be told apart by some equipment, perhaps a different one for each pair, exactly if the quantity is constant on the classes. For 16 of the 256 simplest laws nothing in a finite room is hidden [finite].
- **Knowledge moves the point, capability changes the space.** What O has already seen fixes where in S(O,R) a system is. What O can do fixes S(O,R) itself.
- **Three descriptions compared** [Lean]. If any two preparations can be told apart with certainty and the questions fix the state, then simplex, ordinary description and quantum description coincide. Noisy questions, unsharp preparations and questions that don't fix the state escape. Experiments on one quantum bit are of this kind. A state space that isn't a simplex is no evidence of quantum theory: a square-shaped state space is a counterexample.

**The six kinds of quantity** all occur in one small law [finite]: defined only; acting on others; measurable; measurable without loss; recoverable with more equipment; inaccessible in a class. The kind belongs to a quantity *and* a class of equipment, never to the quantity alone.

## 4. Exclusion theorems

**E1. Speed limit and closed world, joined** [Lean `closed_must_signal`, `reviews/X4`; lines B1, B5].
Four laboratories. The law has a finite reach per tick. The start has independent cells. Each laboratory makes its choice inside the world, from cells that give the choice a fixed chance whatever all other cells hold. Every run is counted, and records stay unchanged until compared. The choices of the far laboratories B and C can't have reached the records of the middle ones A and D, nor each other's records. *If the quantum results of one four-carrier experiment appear whenever one of two far laboratories waits, then a distant choice is visible in the records of the other three when nobody waits.*
- The signal is at least 1/40 [Lean], 0.0272 by exact evaluation. It doesn't shrink with distance. For suitable places it is faster than any ordinary matter that is slower than the hidden influence [proof].
- It fails to apply if the law misses this table by about 6 % also without hurry.
- The Lean proof covers finite worlds. Small deviations from the fixed chances are treated for two laboratories only (S ≤ 2 + 16ε, [Lean]). Nobody has shown for a mixing law that ε is small.

**E2. Settings made inside** [Lean, B5 and X1]. Bell's limit follows from independent cells, without a separate assumption that settings are free, if the law has a finite reach and each setting has a source of its own. The other side's setting and answer can't have read that source, and its chances are fixed whatever all other cells hold. A constraint that an independent start meets with chance 1/K helps for about log₂K/0.046 runs at the quantum value. Constraints on every cell aren't covered.

**E3. Missed runs** [Lean, B7 and X3]. If no click lacks its partner, and carriers have no influence on which setting belongs to a run, all Bell inequalities hold. This assumes wings out of each other's reach, a start independent of the settings, and correct pairing of the records.

**E4. Memory** [Lean, B3 and X5]. N carriers with all phase starts, 1 % of the answers wrong: the hidden memory within reach needs at least 1.8^k states, where 2k² ≤ 2^(N−1). The order is published for a communication task. For cheap starts about N²/8 bits are needed, also with constant error [proof]. For exact standard tests about N²/2 bits [published, [arXiv 1802.07744](https://arxiv.org/abs/1802.07744)]. This needs no separated places. Of Bell's assumptions it uses one: the question is chosen independently of the hidden memory.

**E5. Finitely many contents** [Lean, X5]. If a carrier has finitely many contents and four demands hold exactly, it is an ordinary digit. The demands: every test without negative chances exists; each pure state has a question that is certain there and nowhere else; the state space has no corner there; two alike carriers allow gentle joint answers. Equipment that shares a past with the carrier isn't covered. So the exact quantum state space can't come from finitely many values within reach. Only an approximate one can.

**E6. No lasting noise from loss-free contact** [Lean for the central step; proof, X6]. Take a closed finite laboratory with one-to-one contact, records copied without a trace and equipment that can be used again. If some repeatable plan answers two contents with different chances, they can be told apart as surely as wanted.

**Scope.** Each exclusion holds for its class only. None says that no deterministic world can look quantum.

## 5. Constructions and what killed them

| Construction | Bell assumption avoided | Does the avoidance follow from the dynamics? | Best result | What defeats it |
|---|---|---|---|---|
| Group with stored context, unknown digits in devices (`depth/CO`) | none; one place | not needed | exact table of standard tests | second group; no parted places |
| Nine cells with a moving charge (X5) | none; one place | not needed | exact square, in a short rule | written by hand; one place |
| World M: fixed noise for every fresh probe (X6) | none; one place | not needed | score 5/2 in a one-place game (ordinary limit 2, quantum 2.83; not S), with one quantum representation | one used probe meeting a second carrier; 3 is equally possible |
| Fast hidden messages (B1) | no far influence | yes, by a designed contact | S = 4 inside the reach | visible signals; E1 |
| Several copies of an observer (B4) | one definite record | copies are written in | any table | cost, or uncounted runs |
| Carriers that wait for a setting they like (X3) | settings, for the recorded ones | yes | any table, no missed click | click times |
| Clocks and thresholds (B7) | every run counted | yes | exactly your control table 1, 1, 1, ½ | missed clicks |
| Loading rule on one side (X3) | every run counted | yes | exact quantum cosine | neighbouring rules exceed quantum theory |
| Secrecy by symmetry (B6, X2) | no far influence | signs written in | 2, 3 or 4 for two wings | none of 3 or 4 is quantum |
| The same for three wings, one mark per question (X2) | no far influence | signs must be supplied | exactly the quantum three-party (GHZ) table; nothing beyond it fits [finite] | needs three fresh secret signs per triple; excluded by E1's class for a finite speed |
| Random threshold on a sphere (X2) | no far influence | geometry of three dimensions | the full table of a linked pair, S = 2√2, in the smooth limit [proof]; only approximate with finitely many directions (2.94 with 174) | matter with known content signals |

**Your control was used throughout.** For two wings, all but one of these mechanisms can be set to the control table or to 4 by a free choice in them (table, share, loading rule). Two cases are tied to quantum values for a reason:
- *Random threshold.* Three dimensions and equal lengths give the quantum chances. The control is impossible then. With another length S reaches up to 4.
- *Three wings, one mark per question.* Every silent table is ordinary or the quantum one.

Both still need secret signs or directions that nobody can prepare, and any ordinary matter used in their place gives signals or has to be forbidden by hand. For separated wings no test used here accepts the control. In one place, "has a quantum description" excludes nothing, because every finite carrier has one.

## 6. The four programmes

**A. What is attainable.** *Can a sufficiently capable apparatus defeat the restriction?* Yes, unless one of these holds: contact loses information; some equipment digit can never be read; a needed kind of probe can't be sent; used digits escape for ever; every copy of a record leaves a trace; or no contact shows the difference at all.

| Restriction | Survives more equipment? |
|---|---|
| No equipment shows a difference | yes, by definition, for that law |
| One's own complete state | yes, by counting; a second observer may hold it |
| Only one probe, or a deadline | no |
| Unknown digits in all devices, copies that leave traces | yes for that equipment: at most n of 2n digits [proof]. No if known digits, trace-free copies or a fully known second group can be brought in |
| Exact quantum table of the built world | no, a second group is enough |
| Any restriction under cooperation | the holder of the hidden list ends it by speaking before a test |

**B. Coexistence.** The same preparation, contacts and runs have two consistent descriptions: ordinary with the hidden list, quantum-like without it. The classical benchmark that fails is: *each test has one answer that no compatible test changes, where "compatible" is judged from the statistics*. The ordinary model that explains everything keeps the first half and breaks the second. Not reached: two observers inside the world whose records act. No contradiction between observers can arise, because all records are functions of one start. A friend whose record is undone holds nothing afterwards; the built world has no contact that undoes a record.

**C. Why quantum?** The ingredients, in order:

| Step | Comes from | Status |
|---|---|---|
| An inhabitant can't hold its own complete state | embedding, if it is more than its notes | derived [Lean] |
| Learning one thing excludes another, for all its equipment | unknown digits in devices; copies leave traces | **first extra assumption** |
| More than restricted ordinary matter | a memory of the context in the matter | supplied; costs about n²/2 bits |
| The quantum sign and no other | the half step on one carrier | **named demand** [Lean], not derived |
| Tests between the standard ones, chances like cos² | finer steps | a finite list can be written in; the full continuous family is impossible exactly with finitely many contents (E5) |
| Separated carriers | influence without speed limit, or settings tied to the start, or uncounted runs, or several records | open; **owner's premise question** |

*The half step.* Take the two exclusive questions X and Z and a third, Y. Asking Y disturbs X and Z. A half step exchanges X and Z, leaves the answer to Y alone, and done twice equals that disturbance. It also has to respect the product rule of compatible tests. If it exists, the sign rule is the quantum one. If instead X and Z can be exchanged with no answer turned, there is no sign. Both [Lean, X8]. That only two rules exist for three or more carriers follows from published work on the geometry of compatible tests ([Okay 2018](https://arxiv.org/abs/1608.01685)) by a short argument; ours are the elementary proof, the Lean certificate and the count of 32 kinds for two carriers. The half step resembles the continuity demand in known reconstructions of quantum theory. The table of which questions exclude each other is supplied, not derived.

**D. Transition.** One knob was varied: how well the hidden digits of the devices are known. At one end the table is quantum, at the other ordinary; in between it is neither. Fresh unknown digits lead to the quantum side. The way back needs known digits brought in from outside. Late recovery works. But the knob is a property of the start. No process drives it: unknown digits must keep arriving *between* the devices. And matter becomes classical here by knowing *more*, opposite to the usual loss of quantum behaviour in large things. So the ordinary transition isn't explained.

## 7. Lean results and computation

32 Lean files, compiled again by the coordinator. No gaps, no added axioms. They aren't part of the repository's automatic build.

| Topic | Main theorems |
|---|---|
| Your control | `no_quantum_model`, `near_control` |
| Finite reach, closed world | `bound`, `quantum_value`, `must_signal`, `inside_is_outside`, `closed_must_signal`, `silent_needs_influence`, `bound_measure` |
| Settings and budgets | `closed_bell`, `any_age_bell`, `fresh_bell_robust`, `Runs.budget` |
| Missed runs | `recorded`, `all_bell`, `waiting` |
| Attainability | `nothing_hidden_iff`, `full_access`, `three_in_one`, `no_complete_self_record`, `look_and_undo`, `unread_waste` |
| Memory, finite contents | `hidden_states_needed`, `hidden_states_with_errors`, `finite_contents_give_a_digit` |
| Built world and its limits | `Q_even`, `Q_new`, `C_reads_all`, `slot_tells_context`, `slot_must_be_ready`, `record_inert` |
| Sign rules | `two_sign_rules`, `half_kick_pauli`, `gate_reads_sign`, `turned_pairing` |
| Codex materials | `Speed.fresh`, `Speed.forget`, `Speed.sharp`, `Certified.lost_and_certified` |

**Paper only, among others:** the bound of n among 2n digits; the comparison with ordinary matter in E1; the random threshold; two sign rules beyond three carriers; constant error for cheap starts; exclusion of old links that pass on no news; the general statement around E6; the short derivation from Okay's theorem.
**Computation:** exact enumerations for up to three carriers, up to four for the sign rules; all 65,536 reactions; own programs of the opponents for every decisive table. The least memory for the square in any order is 9 or 10 states: 1 to 8 fail, one program and one solver.

## 8. Reviews and what they changed

| Review | Target | Outcome |
|---|---|---|
| X1 | B5 | theorem stands; "uses a fresh source" was too weak (S = 7/2 possible) |
| X2 | B2, B4, B6 | theorems stand; "two or four" becomes two, three or four; copies can be cheap |
| X3 | B7, Codex review | hypothesis added (waiting carriers); memory bound credited to published work |
| X4 | B1 | stands, sharper; joined with B5 |
| X5 | B3 | main theorem stands and gets errors; first theorem limited to starts without memory |
| X6 | A1 | "nothing between classical and non-quantum" limited to certain separation and questions that fix the state |
| X7 | `depth/CO` | exact table confirmed; robustness, embedded observers and explained transition refuted |
| X8 | `depth/CO`, signs | theorem stands; a missing condition added; half step found |

**Codex materials** (`codex-review/`). I found no error in the four arguments and no circular test. Two printed margins are off by one tick. New here are proofs of the speed of forgetting and a better certificate (3/256 instead of 1/256). None of the material shows nonclassical behaviour. Its message about errors made by the observer's own surroundings agrees with #2147. Nothing in the accepted records of #2146 to #2148 is contradicted. Three passages of #2147 could be refined (`codex-review`, section 5); they were left unchanged. The gate adapter was not reviewed.

## 9. Literature and tests

- *Known before us:* Bell's theorem and its loopholes; the idea of E1 ([Bancal et al.](https://arxiv.org/abs/1110.3795), [Barnea et al.](https://arxiv.org/abs/1304.1812)); memory for compatible tests ([Kleinmann et al.](https://arxiv.org/abs/1007.3650), [Karanjai et al.](https://arxiv.org/abs/1802.07744)); classical bookkeeping of the standard tests ([Hindlycke and Larsson](https://arxiv.org/abs/2202.05081)); the communication bound behind E4 ([quant-ph/0607173](https://arxiv.org/abs/quant-ph/0607173)).
- *Closest programme:* embedded observers in linear toy worlds ([2406.17581](https://arxiv.org/abs/2406.17581), [2608.25800](https://arxiv.org/abs/2608.25800)). They reach restricted classical behaviour, without nonclassical tests.
- *New as far as we know:* the joined theorem E1 with choices made inside; its size of signal; the reversible local form of the built world with two readings of the same runs; the half-step criterion. Novelty was searched, not established.

**Tests of the excluded classes** (no prediction for quantum matter):
1. *Speed limit.* A pair of laboratories asked at almost the same moment must fall to S ≤ 2 if hidden influence has a finite speed. Two published experiments give limits near 10⁴ times the speed of light, with extra assumptions ([Salart et al.](https://arxiv.org/abs/0808.3316): no fresh settings; [Yin et al.](https://arxiv.org/abs/1303.0614): fair sampling). In the strict test of [Hensen et al.](https://arxiv.org/abs/1508.05949) the distance is only 1.02 times what light covers in the test time.
2. *Memory.* With 1 bit of hidden memory per carrier, quantum behaviour fails at about 12 carriers; with 100 bits at about 40 carriers and a million contacts. An experiment with 12 ions reports a task that needs at least 62 classical bits ([Kretschmer et al.](https://arxiv.org/abs/2509.07255)). If accepted, memory carried by the ions alone must exceed about 5 bits each [our reading].
3. *Leaking hidden digits*, for the built mechanism only: compatible tests would begin to disturb each other while the square keeps its full value. Ordinary noise does the opposite.

## 10. Your fourteen questions

1. **What is the difference between the complete and the attainable description?** The complete one is a point of Ω and the law. The attainable one is a class of preparations that no available experiment tells apart. It depends on the law, on the equipment and on what can be copied without a trace.
2. **Which quantities are inaccessible, and why?** For good: those that no contact ever shows, and one's own complete state in one's own notes, by counting. For a class of equipment: those hidden behind unknown digits of that equipment, or lost in contact. Not inaccessible in the strict sense: those nobody has looked at yet.
3. **Can a classical mathematical universe produce quantum operational physics?** For restricted tests on one small group, yes, shown by construction. For the exact full theory with finitely many contents within reach, no (E5). For separated matter, not with a speed limit under all the hypotheses of E1. With hidden links of unlimited speed it isn't excluded and not shown.
4. **Can both descriptions coexist in one universe?** As two consistent descriptions of the same runs, yes. As two observers living in that world, not shown.
5. **Can one system have different descriptions under different conditions?** Yes [finite]: one small law gives a point, a segment, a square and a simplex for the same carrier, depending on the equipment.
6. **What distinguishes quantum incompleteness from ordinary ignorance?** Ignorance alone never defeats the benchmark of section 6 B. What does is a disturbance between tests that look compatible, hidden from the observer. In our world the ignorance itself is ordinary. For separated matter the difference is Bell's: no assignment made at the start can explain the results.
7. **Which restrictions concern knowledge, which operations?** "Not yet looked" concerns knowledge and changes nothing in the theory. "One probe only", "copies leave traces" and "no such contact exists" concern operations and shape the theory.
8. **Can state geometry, interference and Born chances have a common origin?** Not shown. The built world gives fair chances, exclusive questions and the quantum sign from one mechanism, only for the standard tests. Intermediate chances and interference appeared separately: chances from a random direction in three dimensions (X2), interference from a small integer wave (B7). Each fails with further equipment or a second carrier. No common origin was found.
9. **Can the theory accommodate Bell correlations?** In restricted form, yes. Several laws exceed S = 2, each by giving up one of Bell's four assumptions, and one gives the full table of a linked pair in a smooth limit. Each is exposed by further equipment, needs secrecy made by hand, or loses runs. None is an acceptable law of matter.
10. **Can observers reconcile their descriptions?** Yes in the built world: one description is the average of the other over the hidden list. Exchanging the list ends the quantum description if it happens before a test.
11. **Can the transition be derived?** No. A formula exists, but nothing drives the change, and its direction is the wrong one for large things.
12. **What survives more equipment, resources and cooperation?** See the table in section 6 A. The limit on digits survives equipment of the same kind. The exact quantum table doesn't survive a second group. The quantum description doesn't survive a partner who tells the hidden list before a test. Differences that no equipment shows survive by definition.
13. **Is there a distinctive prediction?** None for quantum matter. Section 9 lists tests for excluded or built classes.
14. **What is the smallest remaining gap?** For one place: why a disturbance should be divisible into equal steps. For separated places: whether silent links without a speed limit can exist in a law with finitely many values.

## 11. Where the derivation first fails

**First step that needs an extra assumption.** From "embedded observers don't know everything" to "learning one thing excludes learning another, whatever the equipment". Embedding gives the first. In the built world the second comes from unknown digits in all equipment and records that can't be copied without a trace. Loss of information, or a missing kind of probe, would be other sources; each is an extra assumption too. #2144 to #2147 found surroundings that supply such digits, for a time and at a cost; they aren't a general property of deterministic worlds.

**Smallest theorem that could decide more.**
> *Two linked pairs, one law with finitely many values, links whose ends read each other without delay, any layout of three readers. Either some such law gives S > 2 for each pair and shows no signal to any reader, or comparing or crossing the pairs always shows one.*

It concerns exactly the option that OI's paper Main 3.3 takes. Two earlier results narrow it [Lean, #2125 and #2126]. If comparisons of pairs show the hidden digits truly and nothing signals, the mean of S over N pairs is at most 2 + 2/√N. If comparisons may be untrue but act only on the compared digits, at most one of two independent pairs exceeds 2. So a hidden trace of the far question has to reach the comparison. In the one example built, a reader could make that trace visible. Whether every such trace can be made visible is the open question.

**Smallest experiment.** The two-laboratory test with near-simultaneous settings, fresh settings and every run counted, at a ratio above √3. If S stayed above 2, it would close the class in which light is the wave of a fixed nearest-neighbour lattice, except for settings tied to the start.

## 12. Outstanding assumptions and open items

*Used by the exclusions:* independent cells in the start; one definite record; records unchanged until compared; every run counted; all required starts can be prepared; freely chosen questions (E4).
*Supplied in the built world:* its tables; one group per device path; blank slots; independent fair digits; copies of the digits for the classical reader; all inference from records.
*Open:* how far a setting's chances vary with the other cells in a mixing law (the ε of E1); constant error with standard starts; equipment that shares a past with the carrier; links without delay; a law in which records act and the table survives; finer steps than the half step.
*For your decision only:* which of Bell's assumptions OI gives up for separated matter; whether divisible disturbance, or anything equivalent to the quantum state space, may become a premise. This record recommends no premise. If you want it, Main 3.3 could say that independent settings follow from independent starts and fixed-chance sources; nothing was changed there.

## 13. Recommendation

1. **Accept this round as research** and keep #2149 open and unmerged.
2. **Retire as roads to quantum matter**, within their stated scope: hidden influence with a speed limit, missed runs, copies of observers, symmetry secrecy, and tables with memory for one group.
3. **If one more round is wanted, use it on the theorem of section 11.** A negative answer would close OI's option for laws with finitely many values. A positive one would remove the main obstacle, but not yet give quantum matter. A second, smaller question is whether any natural local law has the half step.
4. **Keep E1 and E4 for outside reading** when you lift the deferral.

## 14. Backlog accounting (format of #1958)

1. *Accountable issue:* #1973, with #1602, #1794 and #1838 as related questions. *Authorized unit:* this round on #2149. *Writer:* the coordinating Claude session. *Final evidence revision:* the head of `research/deterministic-carriers` named in the closing comment.
2. *Finished:* lines B1 to B7, the Codex review C1, depth lines A1 and CO, reviews X1 to X8. *Open:* the items of section 12. No obligation was transferred to another issue; none was closed.
3. *On main:* nothing from this round. *On branches:* all of it on this branch; #2139, #2140 and #2142 to #2148 keep their own records. *Surviving restrictions:* research only; #2061, #2073, #2064 and the blind part of #2067 untouched; gravity paused; outside review and the computing-capacity calculation deferred; the six discontinued lines stay discontinued within their scope.
4. *Decision against status:* the issues are open, as recorded. Project status, Programme and readiness fields couldn't be read with the access available here.
5. *Verified changes:* one draft opened (#2149). Open issues 193 before and after; open pull requests 111 before, 112 after. Nothing closed or merged. *Continuing responsibility:* keeping #2149 green and free of conflicts.

---
_Generated by [Claude Code](https://claude.ai/code)_
