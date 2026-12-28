# Every assumption of Result V
R, 28 December 2026. Read line by line from `CellsBasic.lean` (`World`, `Exact`, `Contact`, `Unlinked`), `CellsNotes.lean` (`Plain`) and `CellsLinks.lean` (version of 07:30). Labels and reasons are **new, unchecked**, unless a round is named.

**Labels:** EXP supported by experiment, up to errors; IDEAL idealisation; CONV convention; **WHY** needs a physical reason.
**Last column:** what a hidden world with a one-to-one law on its states (the setting of the OI programme) would give. "No" means: not by itself. Nothing here is a derivation.

## A. The frame `World`
| Assumption | In plain words | Label and reason | Support or refutation | Follows from others? | Hidden world |
|---|---|---|---|---|---|
| `Sys`, `cell`, `comp` | like cells and groups of them | CONV: what the theorem speaks of | – | no | no: likeness is extra |
| `finite` | finitely many numbers fix a state | IDEAL | never testable exactly | no | yes, if the hidden states are finitely many; but see note 1 |
| `Ω_convex`, linear `val` | chance may choose the state | CONV: this is how states and chances are defined | – | no | yes: ignorance of the hidden state mixes |
| `Ω_compact`, `Ω_span`, `Ω_unit` | limits count as states; no superfluous numbers | CONV | – | no | – |
| `prod`, linear in both parts | **two preparations that look alike for one cell are alike beside any other cell** | **WHY**; missing in the plan's list | a companion that tells such preparations apart would refute it | no | no: preparations may differ in hidden parts |
| `Read`, `compl`, `one`, `joint` | yes/no readings; any joint readings may exist | CONV | – | no | – |
| `condR`, `condL` give states | after a result the rest is in a possible state | CONV: such states are counted in | – | no | yes |
| `condR_compl`, `val_joint'` | reading one part doesn't disturb the other; order doesn't matter | EXP: no signals are seen | a signal | no | no: needs a law without influence between the parts |
| `mid`, `Labels`, `groups` | order and brackets don't matter; only groups of cells | CONV; that an exchanged state is a state is part of "like cells" | – | no | yes, if the hidden world treats cells alike |

## B. The cell (`Exact`)
| Assumption | In plain words | Label and reason | Support or refutation | Follows from others? | Hidden world |
|---|---|---|---|---|---|
| `not_segment` | not a classical bit | EXP, through fact 2 | – | **yes, from fact 2**: a segment has two sharp states, so three sharp questions never leave each other near 50:50. On paper also from fact 1 (Round 4) | no |
| `yes`, `yes_only` for every boundary state | each has a question that only it answers with a certain "yes" | IDEAL: certainty, and infinitely many states | certainty can only be approached | no | no: hidden certainty isn't visible certainty |
| `opp_sharp`, `no`, `no_only`, one centre | one opposite, one common centre | IDEAL; it fixes what a smallest cell is | a third state told apart from both | from the rest if blank starts are given (Round 3, paper); without them open | no |

## C. Links and contacts
| Assumption | In plain words | Label and reason | Support or refutation | Follows from others? | Hidden world |
|---|---|---|---|---|---|
| `Unlinked` | a sharp cell is linked to nothing | **WHY** | only a special joint reading could refute it (note 2) | from single-cell readings being enough (Lean), that is from the conclusion | **no**: a hidden link may remain; the idle sign shows it |
| `keeps` | the contact keeps the chances of the question, for linked pairs too | IDEAL | repeated reading; errors | no | no |
| `rec_yes`, `rec_no` | perfect record from one start | IDEAL | real gates come close | no | partly: a one-to-one law can copy onto a ready recorder; readiness is extra |
| "for every sharp `a`" | all questions can be recorded | IDEAL: from a sample to all | a question without a record | no | no |
| `g` one-to-one, `g_mem` | a record of a free pair can be undone | **WHY** | a loss that no improvement reduces. "Exactly" can't be shown | from "adds no uncertainty" (Lean, Round 3), which is no plainer | the whole can be undone; **not** the visible part: E, H, R |
| `ext` one-to-one, for every company | the same when linked | **WHY**; stronger than the line above | gates on halves of linked pairs, for tested companies | from undoing, P5 and the conclusion (Round 3, paper) | no: F |
| `natural` | given any result on the other cells, the contact acts as on a pair alone | **WHY**; close to "no influence at a distance", but it also says that the rest is in an ordinary pair state | a contact whose effect depends on a distant result | no | no: Y |
| `Coherent.part` | the same with linked cells left unread | **WHY**; stronger than `natural` | only joint statistics could show it | yes, from `natural`, if single-cell readings are enough | no |
| `Coherent.move` | names of the other cells don't matter | CONV | – | no | as for `Labels` |

## D. Facts and rules
| Assumption | In plain words | Label and reason | Support or refutation | Follows from others? | Hidden world |
|---|---|---|---|---|---|
| `StrongLink` | one contact gives more than any mixture of separate cells | EXP: controlled gates, fresh cells, no selection (Round 4) | confirmed by a gap above the error | no: T | no. If the hidden parts are local and readings are chosen freely, a Bell value above 2 is excluded |
| `ThreeEven` | three balanced questions, error below 1/4 | EXP, if the system is one smallest cell | confirmed by finitely many runs | no: real quantum bits | no |
| Rule 1 (`Doing`) | everything done is made of undoable contacts, changes of single cells, fresh cells | **WHY** | an effect of another kind that shows what contacts miss | no | suggestive only: the visible contact ignores hidden parts |
| Rule 2 (`CountAlike`) | what no single-cell reading ever shows doesn't exist | **WHY**: note 3 | a special joint reading | from the conclusion, trivially; not the reverse (T, real quantum bits) | no: hidden differences exist there; leaving them out is our choice |

## Notes
1. **Tension.** If the hidden states are finitely many and every chance distribution over them can be prepared, the states of a cell form a body with finitely many corners. The theorem's cell is a ball. So such a world can meet the hypotheses only approximately or in a limit.
2. If a cell gives a certain answer, single-cell readings on both sides are independent of each other. `Unlinked` therefore adds only one thing: nothing *hidden* remains. This is the counting rule's subject too, and no known world separates the two.
3. The plan calls rule 2 "partly convention". The convention (alike in every test means the same) is harmless. What is left is a claim about the world: **no joint reading shows what contacts and single cells miss.** So WHY is the main label.
4. In Lean, rule 1 isn't a hypothesis but part of the definition used in rule 2 (critic K, Gate 1). If a world has contacts that can't be undone, rule 2 becomes stronger.
5. A `Contact` is any fitting symmetry of the pair, whether or not somebody can build it.

## Differences from the plan's first sorting
- Added: `prod` (WHY), "for every question", `Coherent.part`.
- Perfect records (IDEAL) and undoing (WHY) are separated.
- Counting: WHY instead of "partly convention".
- **Fact 1 is weaker than a Bell violation:** it excludes mixtures of *cell* states, not every local hidden account. Some linked quantum pairs never exceed 2. A Bell value above 2 is enough, not required; a test without it must trust the description of single cells.

**Core needing a reason:** alike in every company; unlinked; undoing, free and linked; a pair stays a pair; the two rules. The hidden world gives none of them by itself.
