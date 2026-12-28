# Dependency map: from OI to quantum bits
28 December 2026. OI's premise: a whole with a one-to-one law on its states, seen by an observer inside.
**proved**: on paper or in Lean, as noted. **model**: holds in some worlds only. **extra**: needs a further premise. **open**: not known. E1–E3 are in `REPORT.md` (paper, no critic yet). "AC": procedures alike on a free cell are alike in any company.

## A. From OI to each condition
| Condition (code name) | From OI | Extra premise needed | Can another condition replace it? |
|---|---|---|---|
| Like cells, groups, names, brackets (`Sys`,`cell`,`comp`,`mid`,`Labels`,`Coherent.move`) | extra | the law treats cells alike | no |
| Finitely many numbers (`finite`) | model: finite hidden worlds | finiteness. Persistent resolution doesn't give it (1b) | no |
| Mixtures, linear chances (`Ω_convex`,`val`) | proved, if chance is ignorance of the hidden state | that reading of chance | no |
| Limits, no superfluous numbers (`Ω_compact`,`Ω_span`,`Ω_unit`) | convention | – | – |
| Alike alone ⇒ alike beside others, preparations (`prod`) | extra; hidden tags break it | the same idea as AC, for preparations | not derived from AC here |
| Readings (`Read`,`compl`,`one`,`joint`) | convention | – | – |
| After a result, an ordinary state (`condR`,`condL`) | proved, with chance as ignorance | – | – |
| No disturbance at a distance (`condR_compl`,`val_joint'`) | extra; model for local laws | no influence between parts | no |
| Not a segment (`not_segment`) | extra | sharp states can be moved continuously (1e) | proved from R5 |
| Exact questions (`yes`,`yes_only`) | extra; conflicts with finite hidden worlds in which all mixtures can be prepared | idealisation | no |
| One opposite, one centre (`opp_sharp`,`no`,`no_only`) | extra | idealisation | partly, given blank starts (paper) |
| R2 `Unlinked` | extra; hidden links are allowed | – | **proved from AC** (E2); from LT in Lean |
| Chances kept (`keeps`) | extra | idealisation | no |
| Perfect record (`rec_yes`,`rec_no`), for every sharp question | model: a copy onto a ready recorder | ready recorders, all questions | no |
| Undoing, free pair (`g` one-to-one) | extra: the whole can be undone, not the visible part | nothing leaks into hidden or outside parts | from "contacts add no uncertainty" (Lean, see INVENTORY) |
| Undoing, linked (`ext` one-to-one) | extra | – | from free undoing, `natural` and LT, so from AC |
| Acts on a linked pair as on a free one (`natural`) | extra; model for local laws without tags | locality, no tags | no |
| The same with cells unread (`Coherent.part`) | extra | – | from `natural` and LT, so from AC |
| R4 strong link (`StrongLink`) | extra; local hidden parts exclude Bell values above 2 | support by experiment (statistics) | **proved superfluous given R1, R3 and AC** (E2) |
| R5 three balanced questions (`ThreeEven`) | extra | support by experiment | **proved superfluous given R1, R3 and AC** (E2) |
| R6 rules 1 and 2 (`Doing`,`CountAlike`) | extra; hidden differences are allowed | – | **proved from AC** (E1) |
| "Nothing covert" (`NoCovert`) | extra | – | **proved from AC** (E1) |

## B. From the conditions to the result
| Arrow | Status |
|---|---|
| Frame, R1–R6 ⇒ LT, m = 3, n quantum bits | proved (Lean) |
| Frame, R1–R5, "nothing covert" ⇒ the same | proved (Lean) |
| Frame, R1, free undoable records, `natural`, AC ⇒ the same | proved on paper (E2), using steps 1, 2, 6, 7, 11 |
| AC ⇔ LT in the frame | proved on paper (E1) |
| Undoable laws are unitary or antiunitary | paper, quotes Wigner |
| R5 can't be dropped without AC | proved: real quantum bits |
| R4 can't be dropped without AC | proved: world T |
| R6 can be dropped, the rest kept | open |
| Small errors, pairs ⇒ small leak | proved on paper for exactly round cells (E3); nearly round: open |
| Small errors, groups, any number of contacts | proved on paper given AC up to κ; otherwise open |

## C. The earlier separate work
| Arrow | Status |
|---|---|
| OI ⇒ persistent resolution | extra: initial reach, fresh supplies, no early helper; model for a chosen target in the binary wave |
| Countable preparation + exact shifts on the whole line ⇒ persistent resolution | proved on paper there (not rechecked here) |
| Resolution + shifts + coarse visibility ⇒ affine controls, one real inner product | proved on paper there (read, no gap found); for signals, not states |
| Its unbounded range + finitely many numbers | **contradiction** (1a) |
| Resolution ⇒ finitely many numbers / round cell | **false** (1b, 1c) |
| Resolution ⇒ R2, R3, R4, R5, R6 | **false** (1d) |
| Frame ⇒ reversible laws linear, one inner product | proved, standard; needs no resolution |
| Resolution on *sharp* states ⇒ infinitely many sharp states, not classical | proved (1e) |
| Finitely many numbers + all sharp states reachable from each other ⇒ round cell | proved, standard |

## D. In words
**The chain breaks at the first link.** OI with chance as ignorance gives mixtures and ordinary states after a result, but nothing that singles out quantum bits.

**The missing premises form three groups.**
1. *Nothing hidden in company*: preparations and procedures alike alone are alike in company. This covers `prod`, R2, R6, `part`, and with LT removes the need for R4 and R5.
2. *Undoing of the visible part*, together with `natural`.
3. *Exact questions with ready recorders, on infinitely many sharp states.*

Group 1 is LT itself, seen from the side of procedures. So the open question is physical: why can't two cells share a tag that single cells never show? OI allows such tags.

**Two ways, one price.** Either assume group 1, or use the two facts R4 and R5 with the weaker rules R6. The second way rests more on experiment. The first has fewer conditions.
