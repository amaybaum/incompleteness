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

## Results so far

None yet. This file is updated as lines finish.
