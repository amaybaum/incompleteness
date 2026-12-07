# REV-IV (#1741): recommendation state for posit (iii), corrected after review

**Standing.** Part of the REV-IV research record (`PLAN.md`, `RESULT.md`, `TRACE.md`). Work in progress, unverified. No recommendation is rendered: under plan §8 verdict text is generated only over green controls. T5 failed at its first sample and waits for the result reviewer's fresh sample and file-wide re-check, and the corrected classes wait for the result review (`comp/rev4_decide.out`). This file lists what blocks the recommendation and how each item is resolved. It proposes no edit; retirement, weakening, manuscript changes and merges are separate owner decisions (§A.50 items 2 and 6).

## 1. What the classified rows show so far

No row classed in this record is A or A_X: no classed, non-circular result needs G, or a weaker menu condition, as a global commitment. Every B row carries G as a local hypothesis or receives it from item (xiii) (14 rows with source (xiii)); every C row names a weaker local condition (W4, W4>s, W2s, W1, W5, NR, IL, E1, FI∞, FI∞ ∧ NR, or an off-menu condition) with its witnesses. Under the owner's reading (b) the observational rows M15 and MT-rung6 force G0 (`RESULT.md` §5). This is a statement about the rows classed so far. It is not a verdict: three rows are unclassified, T5 is pending, and the corrected classes are not yet reviewed.

## 2. Blocking items and remediation routes

| Item | Rows | Route |
|-|-|-|
| T5 | the N assignments of `comp/trace_assign.tsv` | the result reviewer draws a fresh sample (every tenth N assignment from an offset the reviewer chooses) and re-checks every N assignment in the files the first sample sent to re-check (`RESULT.md` §12), recording each check in `comp/review_T5.tsv`; one misassignment sends every N assignment in its file to re-check |
| Result review of the corrected classes and witnesses | every row, the premise-based classes and Groups V and VI included | the result reviewer checks that each witness proves its row, and pressure-tests each D or C on a Main root against the REV-III enumeration population (`|V| = 2`, `|H| ≤ 3`); recorded as `classes` in `comp/review_result.tsv` |
| U rows | MX-sel (Main §3.3, selection of the identification), GR-BD (boundary-only lemma), DEP-R24-RIGID | MX-sel: a countermodel at a weaker condition, or a derivation that the non-selection conclusion needs G; GR-BD: a paper derivation or kernel lemma that W1 suffices, with a model satisfying W1 and not G; DEP-R24-RIGID: a kernel generalization to a measure-preserving map with compact orbit closure (beyond the Lean line cap of this unit), or a countermodel showing G is needed. Otherwise each row stays U |
| W0 candidate | `book/ch02-substratum.md#106@L216` and its FULL mirror | the reviewer confirms or rejects it as a restatement of (A2); a rejected one becomes a row or an N assignment |
| Layer-0 (a)–(c) | — | assessed after the rows are reviewed (`RESULT.md` §7) |

## 3. How the outcome then follows

`comp/rev4_decide.py` re-runs at the reviewed commit with the reviewer inputs and renders the outcome under plan §8 (the branches are stated in `RESULT.md` §6 and tested by `comp/rev4_decide_test.py`):

- if a reviewed row turns out A, or an observational row is shown to force G: RECOMMEND-KEEP, with that row and its dependency path;
- if no row is A, A_X or U, T1–T5 hold, and the observational rows force no menu condition beyond G0: RECOMMEND-RETIRE, if Layer-0 (a)–(c) pass, with the deliverable of plan §11;
- if instead no row is A, no row is U, T1–T5 hold, and some row is A_X or an observational row forces a condition X beyond G0: RECOMMEND-WEAKEN-TO-X, if Layer-0 (a)–(c) pass and X is established to imply every other such condition. Where G ⇒ X follows from the witnessed implications (G ⇒ W2s, REV-MIN `returnsOnSupport_of_bijective`; W2s ⇒ FI∞ and W2s ⇒ W4, `fiInfty_of_returnsOnSupport` and `w4_of_returnsOnSupport`), X is a strict logical weakening of (iii) with the empirical-content accounting of plan §9(b) and no new-prediction requirement; an X not implied by G needs a qualifying P2 candidate;
- otherwise INCOMPLETE, naming each remaining blocking item, each U row and, where conditions are incomparable, each competing condition.

Under the owner's reading (b), M15 forces G0. The reading-(a) result, that exact agreement at every horizon with a uniform-prior reversible description gives FI∞ ∧ W4, is a conditional theorem and is not entered as a forcing.

Whatever the outcome, the selected second-order lattice dynamics of item (xiii) remains reversible by construction (`ruleDynamics`, `a2_every_substratum`). Retiring or weakening (iii) leaves reversibility undecided only at the level of OI's axioms and of models outside (xiii).

## 4. Owner decisions that remain

- Integration of the predecessor records REV-FR, REV-MIN, REV-OBS, REV-RED and REV-III, on which this record rests, and of the premise and result review texts on which its classes rest (§A.42 item 8 gaps, `RESULT.md` §10).
- The correction plan for the Introduction and Chapter 2 inconsistencies (`RESULT.md` §8), approved for preparation only.
- Any retirement or weakening of item (iii), and the manuscript propagation unit (§A.50 items 2 and 6; §A.25).
