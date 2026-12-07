# REV-IV (#1741): recommendation state for posit (iii), before review

**Standing.** Part of the REV-IV research record (`PLAN.md`, `RESULT.md`, `TRACE.md`). Work in progress, unverified. No recommendation is rendered: under plan §8 verdict text is generated only over green controls, and T5 and P are pending (`comp/rev4_decide.out`). This file lists what blocks the recommendation and how each item is resolved. It proposes no edit; retirement, weakening, manuscript changes and merges are separate owner decisions (§A.50 items 2 and 6).

## 1. What the classified rows show so far

No row classed in this record is A or A_X: no classed, non-circular result needs G, or a weaker menu condition, as a global commitment. Every B row carries G as a local hypothesis or receives it from item (xiii) (13 rows with source (xiii)); every C row names a weaker local condition (W4, W4>s, W2s, E1, FI∞, or an off-menu condition) with its witnesses. This is a statement about the rows classed so far. It is not a verdict, since 27 rows are unclassified and the observational row's forcing is undetermined.

## 2. Blocking items and remediation routes

| Item | Rows | Route |
|-|-|-|
| REV-DEP premises not yet reviewed | M3 (R22), M4 no-gap clause (R19a), M6 (H5), M7 (R14), M8 (H12-6m), M9 (R26), M10 (R29), M11 (H9, H10), M12 all-time clause (H13′-at), GR-R25 (R25), and `DEP-H1`, `DEP-H8`, `DEP-H11`, `DEP-H11p`, `DEP-H11pp`, `DEP-H12-4`, `DEP-R20a`, `DEP-R21`, `DEP-R23`, `DEP-R24-RIGID`, `DEP-R24-HIST`, `DEP-R24-GLUE`, `DEP-R30`, `DEP-R31`, `DEP-R32` | the fresh premise reviewer of plan §12 checks each premise against its Main or companion passage, citing REV-DEP `PRESERVATION.md` §2 for what an earlier review covered, and records ACCEPT or REJECT with the class and need in `comp/review_premise.tsv`; a rejected premise leaves its row U until a kernel or exact result classes it |
| A C reading with no sufficiency witness | GR-BD (boundary-only lemma, C at W1 by reading) | a paper derivation or kernel lemma that W1 suffices, with a model satisfying W1 and not G; otherwise the row stays U |
| Scope of the observational support | M15, MT-rung6 | the result reviewer, or the owner where a ruling is needed, fixes the scope (prior, instruments, horizons, precision) of the cited input. Under exact agreement at every horizon with a uniform-prior reversible description the input forces FI∞ ∧ W4 and no stronger condition; in the E1 form or the comb scope it forces G0 (`RESULT.md` §5). The result is recorded as `scope:<row>` in `comp/review_result.tsv` |
| T5 | 72 sampled N assignments listed in `comp/rev4_decide.out` | the result reviewer re-checks each; one misassignment sends every N assignment in its file to re-check |
| P | all rows | the result reviewer confirms that no predecessor verdict and no Main statement is contradicted |
| W0 candidates | four `papers/Structure.md` paragraphs | the reviewer confirms or rejects each as a restatement of (A2); a rejected one becomes a row |
| Result review of classes and witnesses | every row, Groups V and VI included | the result reviewer checks that each witness proves its row, and pressure-tests each D or C on a Main root against the REV-III enumeration population (`|V| = 2`, `|H| ≤ 3`) |
| Layer-0 (a)–(c) | — | assessed after the rows are classed (`RESULT.md` §7) |

## 3. How the outcome then follows

`comp/rev4_decide.py` re-runs at the reviewed commit with the reviewer inputs and renders the outcome under plan §8:

- if a reviewed row turns out A, or the observational row is shown to force G: RECOMMEND-KEEP, with that row and its dependency path;
- if no row is A or A_X, no row is U, and the observational rows force no menu condition beyond G0 in the scope fixed: RECOMMEND-RETIRE, if Layer-0 (a)–(c) pass, with the deliverable of plan §11;
- if instead the scope fixed makes M15 force FI∞ ∧ W4: RECOMMEND-WEAKEN-TO-(FI∞ ∧ W4), a strict logical weakening of (iii) (G ⇒ FI∞ ∧ W4), with the empirical-content accounting of plan §9(b) and no new-prediction requirement;
- otherwise INCOMPLETE, naming each remaining blocking item.

Whatever the outcome, the selected second-order lattice dynamics of item (xiii) remains reversible by construction (`ruleDynamics`, `a2_every_substratum`). Retiring or weakening (iii) leaves reversibility undecided only at the level of OI's axioms and of models outside (xiii).

## 4. Owner decisions that remain

- Whether to rule on the scope of the observational support for (iii) (§2), if the result reviewer finds the text does not fix it.
- Integration of the predecessor records REV-FR, REV-MIN, REV-OBS, REV-RED and REV-III, on which this record rests (§A.42 item 8 gaps).
- Any retirement or weakening of item (iii), and the manuscript propagation unit (§A.50 items 2 and 6; §A.25).
