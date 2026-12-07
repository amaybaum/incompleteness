# REV-IV (#1741): recommendation state for posit (iii)

**Standing.** Part of the REV-IV research record (`PLAN.md`, `RESULT.md`, `TRACE.md`). Work in progress, unverified. Every control of plan §8 is green, and `comp/rev4_decide.out` renders the outcome INCOMPLETE. No recommendation to keep, weaken or retire item (iii) is made. This file states the outcome, what it names, and how each named item is resolved. It proposes no edit; retirement, weakening, manuscript changes and merges are separate owner decisions (§A.50 items 2 and 6).

## 1. Outcome

```
OUTCOME: INCOMPLETE (U row MX-sel; U row GR-BD; U row DEP-R24-RIGID; Layer-0 a not passed; Layer-0 b not passed; Layer-0 c not passed)
```

Rows: 264 row-directions; A 0, A_X 0, B 41, C 26, D 192, O 2, U 3; B rows with source (xiii): 14. Under the owner's reading (b) the observational rows M15 and MT-rung6 force G0 (`RESULT.md` §5).

## 2. Items the outcome names and their remediation routes

| Item | Route |
|-|-|
| U row MX-sel (Main §3.3, Remark on the selection of the identification) | a countermodel showing that the non-selection conclusion holds at a condition weaker than G, or a derivation that it needs G, classed by the consumer test of plan §4 with ledger item (viii) as its consumer |
| U row GR-BD (GR boundary-only lemma) | a paper derivation or kernel lemma that W1 suffices, with a model satisfying W1 and not G, or a countermodel showing that G is needed |
| U row DEP-R24-RIGID (`ObservableRigidity`) | a kernel generalization to a measure-preserving map with compact orbit closure (beyond this unit's Lean line cap), or a countermodel showing that G is needed |
| Layer-0 (a) | the reviewer's assessment that every control of plan §9(a) is preserved with at most its row's need added (`RESULT.md` §7(a)), recorded as `layer0-a` in `comp/review_result.tsv` |
| Layer-0 (b) | the completed empirical-content accounting of plan §9(b) under both readings of (iii) (`RESULT.md` §7(b)), complete once the three U rows are classed, recorded as `layer0-b` |
| Layer-0 (c) | the hard-to-vary assessment of plan §9(c) (`RESULT.md` §7(c)), recorded as `layer0-c` |

`comp/rev4_decide.py` re-runs over the reviewer inputs and renders the outcome under plan §8 as stated in `RESULT.md` §6. Its implication lookup for a conjunction on the left uses the sorted conjunction as its key, so it fails safe: it can render INCOMPLETE where WEAKEN may be due, and never the reverse.

Whatever the outcome, the selected second-order lattice dynamics of item (xiii) remains reversible by construction (`ruleDynamics`, `a2_every_substratum`).

## 3. Owner decisions that remain

- Whether to authorize work on the three U rows and the Layer-0 assessment named in §2.
- Integration of the predecessor records REV-FR, REV-MIN, REV-OBS, REV-RED and REV-III, on which this record rests, and of the premise and result review texts on which its classes rest (§A.42 item 8 gaps, `RESULT.md` §10).
- The correction plan for the Introduction and Chapter 2 inconsistencies (`RESULT.md` §8), approved for preparation only.
- Any retirement or weakening of item (iii), and the manuscript propagation unit (§A.50 items 2 and 6; §A.25).
