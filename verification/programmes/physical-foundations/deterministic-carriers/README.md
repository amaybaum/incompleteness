# Can a local deterministic law give its observers quantum matter?

**Status: work in progress.** Research record. No premise, manuscript or status change. A1 stays retired. Successor of #2148 (`research/physical-selection`) and #2147.

**Goal link (§A.47).** #1973 (origin of quantum mechanics), #1602 (unification). Decision served: is there one kind of matter, made by a local deterministic law with finitely many values, that is quantum-compatible and not classical for the observers inside; or which class of laws is excluded?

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

*Checkpoint, 31 December 2026. First returns of five of the seven lines, and the review of the Codex materials. The proofs were compiled again and the programs run again by the coordinator. Opponents are at work on B2, B4, B5 and B6, and B7 has had none yet. Wording may still change.*

| Line | Bell assumption given up | Result | Folder |
|---|---|---|---|
| B2, restricted access to one carrier | none is tested in one place | A law gives pairs that behave exactly like two quantum bits under all sign questions, but its quantum table is written in by hand. A finite carrier with finitely many states and four natural capabilities has a classical state space | `lines/B2` |
| B4, several copies of an observer | (1) one definite record; changes a posit, only investigated | Any table is possible, the control included. The number of copies grows exponentially and exhausts a finite region | `lines/B4` |
| B5, settings made inside the world | (2) independent settings | **S ≤ 2 follows** from a local law, an independent start and one fresh source per setting. A global constraint on the start buys only a few runs | `lines/B5` |
| B6, silence through a symmetry | (3) no far influence | S ≤ 2 or S = 4, nothing between. A quarter of linked pairs gives exactly the control | `lines/B6` |
| B7, waves, thresholds, runs without records | (4) every run counted | A natural law gives exactly the control table. Misses can't be both useful and unnoticeable | `lines/B7` |
| Codex review | – | Four programs correct, no circular test. None shows nonclassical behaviour | `codex-review` |

No positive construction for parted wings has been found so far.

**Reconciliation with earlier drafts (accepted records are left unchanged).** #2147 says of a certified return that "their files were not received"; they are now received and confirmed. Its sentence "Hidden information can return with certainty, in a prepared device" holds with this addition: on recognised runs only the observer's own box must be known, and on every run the exact ring is needed. #2146 gave speed 1/3 for forgetting at every spacing; the sharp speed (q−1)/(q+1) is Codex's result, now proved in Lean here.

**Not yet returned:** B1 (finite reach of influences), B3 (joint answers from dynamics), the opponents X1 and X2, and two depth lines: A1 (what an inhabitant can measure) and CO (a classical and a quantum-compatible regime in one world).

**Closest published work read for the depth stage.** [arXiv 2406.17581](https://arxiv.org/abs/2406.17581) and [arXiv 2608.25800](https://arxiv.org/abs/2608.25800) derive the limits of an embedded observer in a deterministic, linear toy world and reach the noncontextual toy theory of Spekkens. They don't treat Bell's inequality. Different regimes for different observers in one world weren't found in the parts read. [arXiv 2202.05081](https://arxiv.org/abs/2202.05081) gives a classical model of the qubit stabiliser theory with a number of bits quadratic in the number of carriers; it isn't a local law.
