# Can a local deterministic law give its observers quantum matter?

**Status: round finished, awaiting the owner's assessment.** Research record. No premise, manuscript or status change. A1 stays retired. Successor of #2148 (`research/physical-selection`) and #2147.

**Goal link (§A.47).** #1973 (origin of quantum mechanics), #1602 (unification). Decision served: is there one kind of matter, made by a local deterministic law with finitely many values, that is quantum-compatible and not classical for the observers inside; or which class of laws is excluded?

**Start here:** `ASSESSMENT.md` gives the result of the round in plain language, all four programmes, the owner's fourteen questions, open items and the backlog accounting. This page lists the work package and the lines.

## Authorization

Owner (`amaybaum`), coordinating Claude session, 31 December 2026, received by 13:00 UTC. Extracts, verbatim:

> I accept #2147 and #2148 as research. Keep both open and unmerged.

> I authorise one further focused research round using BFS–DFS–Lean, with independent adversarial review. The central question is whether a local deterministic law with finitely many values can give embedded observers at least one naturally occurring kind of matter exhibiting genuinely quantum-compatible, nonclassical behaviour.

> Identify explicitly which assumptions behind Bell's theorem each candidate avoids and why that avoidance follows from its dynamics.

> Require the same underlying law to support preparation, propagation, measurement and usable records.

> Test whether all accessible preparations and measurements admit one consistent quantum representation.

> Stop this round when there is a credible positive construction, a meaningful exclusion theorem, or evidence that the remaining constructions require unjustified fine-tuning. A negative result for a particular class must remain scoped to that class. Do not adopt the quantum state space as a new premise without a separate decision from me.

> Keep gravity paused. Defer the computing-capacity calculation and outside specialist review.

> Research only. No manuscript changes, premise changes, merges or releases.

## Work package (WP-2, §A.51)

| Item | Content |
|---|---|
| Writer | the coordinating Claude session |
| Paths | `verification/programmes/physical-foundations/deterministic-carriers/` |
| Resources | one round: seven independent first lines and one review of outside material, each at most 40 minutes of computing; then depth, opponents, report. Only the automatic checks of drafts |
| Stop | the owner's three criteria above; a mismatched head; protected material needed; a step that needs a premise decision |

Not opened or used: #2061 and #2073, #2064, the blind part of #2067, neutrino material, and all other protected comparisons.

## The negative control

Two sides, two questions each, answers ±1, all single answers even, mean products 1, 1, 1 and 1/2. Nobody can signal and the Bell value is 2.5, below the quantum limit 2.83. Yet no quantum system behaves like this: three perfect agreements force the fourth to be perfect. The control was supplied by the owner. `control/Control.lean` proves both facts, and a version with errors. `control/qcompat.py` rejects it with two standard tests; a pass in these tests isn't a proof of quantum compatibility. A positive claim needs one explicit list of quantum states and measurements for the whole family of experiments.

## Assumptions behind Bell's limit that a candidate can avoid

1. Each run has one definite record.
2. The settings are independent of the hidden start.
3. The far setting doesn't influence the near answer.
4. Every run is counted.

## Lines of the first stage

| Line | Mechanism | Assumption touched |
|---|---|---|
| B1 | hidden influences of finite speed; three and four parties | 3 |
| B2 | restricted preparation and reading of one carrier | none; one carrier only |
| B3 | does the dynamics itself give joint answers and nothing more? | none or 3 |
| B4 | several copies of the same observer, each with a record; linear laws over finite fields | 1 |
| B5 | settings from the same closed world; order and conserved totals | 2 |
| B6 | links that depend on the state; secrecy by symmetry | 3 |
| B7 | waves and thresholds; runs without a record | 4 |
| C1 | independent review of three sets of Codex material and the control | |

OI's papers keep assumptions 1 and 2. Lines B4 and B5 investigate the alternatives; they don't adopt them.

## Framework added by the owner during the round

Owner, 31 December 2026, received by 13:22 UTC. Extracts, verbatim:

> Mathematics describes the complete structure of a possible world. Physics describes what inhabitants of that world can discover, establish and experimentally verify from within it.

> What physical laws must an observer discover when it is itself part of the mathematical structure it is attempting to understand?

> Treat it as a research hypothesis. No new manuscript premise is adopted.

> Preserve their independence, work already completed, resource limits and existing stop conditions. … Do not restart completed work or duplicate assignments.

> Find one microscopic world supporting all four properties. 1. A complete classical mathematical description. 2. An embedded classical operational regime. 3. An embedded nonclassical, quantum-compatible operational regime. 4. A physical explanation of the difference between the two regimes.

The running first lines keep their independence and learned of this framework only after their return. It organises the synthesis and the depth stage. Planning records: #1973, #1958, #1602, #1794, #1838.

| Programme | Question | First lines that feed it |
|---|---|---|
| A. Attainability | Which quantities that the full description defines can a device inside the world measure? | B2, B4, C1 |
| B. Coexistence | Can one world hold a classical and a quantum-compatible regime, with agreement on shared experiments? | B2, B3, B4 |
| C. Selection | What makes the inside view quantum, and neither ordinary uncertainty nor something stronger? | B1, B3, B5, B6, B7 |
| D. Transition | Which physical resource changes the description, and can a later act reverse it? | B2, B6, B7 |

## Results so far

*31 December 2026. Seven first lines, the review of the Codex materials, two depth lines (A1, CO) and eight opponents (X1 on B5; X2 on B2, B4, B6; X3 on B7 and the Codex review; X4 on B1; X5 on B3; X6 on A1; X7 and X8 on CO). The proofs were compiled again and the programs run again by the coordinator. The opponents' corrections are taken over.*

| Line | Bell assumption given up | Result | Folder |
|---|---|---|---|
| B1, influences with a finite but arbitrarily high speed | (3) no far influence | **No silent law of finite reach shows the quantum results of one four-laboratory experiment whenever one of two far laboratories waits.** The signal is at least 0.0272 and doesn't shrink with distance. The core idea is published ([Bancal et al.](https://arxiv.org/abs/1110.3795)) | `lines/B1` |
| B2, restricted access to one carrier | none is tested in one place | A law gives single cells that behave exactly like one quantum carrier with four levels under all sign questions, but its quantum table is written in by hand. A finite carrier with finitely many states and four natural capabilities has a classical state space | `lines/B2` |
| B3, joint answers from the dynamics | none | The gentle joint question exists for separately prepared carriers, which stay classical. For linked carriers it is impossible for restricted ordinary digits; hidden states that remember their preparation escape. N carriers in one place need a hidden memory that no fixed store per carrier can hold, also with 1 % errors | `lines/B3`, `reviews/X5` |
| B4, several copies of an observer | (1) one definite record; changes a posit, only investigated | Any table is possible, the control included. Copies that never end grow exponentially in number and exhaust a finite region. Copies that may end are cheap, but then runs go uncounted | `lines/B4` |
| B5, settings made inside the world | (2) independent settings | **S ≤ 2 follows** from a local law, a start with independent cells, and settings whose chances are fixed whatever the cells outside their own source hold. A global constraint on the start buys only a few runs. Reviewed by X1; its corrected wording replaces the first headline of the report | `lines/B5`, `reviews/X1` |
| B6, silence through a symmetry | (3) no far influence | For two wings every silent value above 2 is beyond quantum theory. A quarter of linked pairs gives exactly the control. For three wings with one mark per question the quantum GHZ table is the only silent table that isn't ordinary | `lines/B6` |
| B7, waves, thresholds, runs without records | (4) every run counted | A natural law gives exactly the control table. Misses can't be both useful and unnoticeable, if carriers have no influence on which setting belongs to a run. Carriers that wait for a setting they like reach any table without a miss | `lines/B7` |
| A1, what an inhabitant can measure (depth) | none, one place | **If preparations can be told apart with certainty and the questions fix the state, an ordinary, a simplex and a quantum description coincide.** Noisy questions, unsharp preparations and questions that don't fix the state escape; one-qubit experiments are of this kind. Loss-free contact, all kinds of known equipment and reading all outflow always restore the ordinary description | `depth/A1`, `reviews/X6` |
| CO, two descriptions in one world (depth) | none, one place | **One group of up to three carriers gives exactly the records of the standard two-valued quantum tests; with the list of hidden digits the same runs are ordinary.** It fails with certainty when the same devices also pass a second group. Records influence nothing there, so it holds no embedded observers in the full sense. For three or more carriers only two sign rules exist, and a half step of one carrier's disturbance decides between them | `depth/CO`, `reviews/X7`, `reviews/X8` |
| Codex review | – | Four programs correct, no circular test. None shows nonclassical behaviour | `codex-review` |

No positive construction for parted wings has been found so far.

**Correction from review X1.** The report of B5 says that a setting needs one fresh source outside the other wing's past. Using such a source isn't enough: a setting that is an own fair cell in half of the runs and a shared bit in the other half gives S = 7/2. The chances of the setting must be the same whatever all other cells hold. Runs that are dropped with regard to the setting also open the way to S = 4. The Lean theorems were right, and `reviews/X1` proves a version for prepared laboratories and usable runs. Main 3.3 keeps measurement independence as a posit, and that stays true: an independent start and such sources can stand in its place, and neither is derived from OI.

**The two main exclusions are joined** [Lean `closed_must_signal`, `reviews/X4`]. In a closed finite world, with choices made inside from sources whose chances are fixed given all other cells, the theorem of B1 holds without anything written from outside.

**What these exclusions don't reach.** OI's paper Main 3.3 takes another option, links between far places that depend on the state. Such links have no fixed neighbourhood, so B1 and B5 don't exclude them in general. Review X4 narrows the opening: a silent law with the four-laboratory table must carry influence without any speed limit [Lean]. Links that pass news on at a bounded speed are excluded. What stays open is link ends that read each other without delay. Drafts #2118 to #2126 treat them.

**Reconciliation with earlier drafts (accepted records are left unchanged).** #2147 says of a certified return that "their files were not received"; they are now received and confirmed. Its sentence "Hidden information can return with certainty, in a prepared device" holds with this addition: on recognised runs only the observer's own box must be known, and on every run the exact ring is needed. #2146 gave speed 1/3 for forgetting at every spacing; the sharp speed (q−1)/(q+1) is Codex's result, now proved in Lean here.

**Closest published work read for the depth stage.** [arXiv 2406.17581](https://arxiv.org/abs/2406.17581) and [arXiv 2608.25800](https://arxiv.org/abs/2608.25800) derive the limits of an embedded observer in a deterministic, linear toy world and reach the noncontextual toy theory of Spekkens. They don't treat Bell's inequality. Two readings of the same runs, one of them nonclassical, weren't found in the parts read. [arXiv 2202.05081](https://arxiv.org/abs/2202.05081) gives a classical model of the qubit stabiliser theory with a number of bits quadratic in the number of carriers; it isn't a local law. [arXiv 1802.07744](https://arxiv.org/abs/1802.07744) proves that about n²/2 bits are necessary for n carriers, for exact possibilities and without separated wings. `lines/B7` adds that tests of two questions already need order n², and that errors up to ¼·8⁻ⁿ don't help.
