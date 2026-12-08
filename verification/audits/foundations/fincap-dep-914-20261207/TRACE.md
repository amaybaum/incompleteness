# FINCAP-DEP trace (#914)

Base: `origin/main` at `3bc7a92607d793196d4be94d2a38f09d34bff0d4`. Script: `comp/trace_hits.py` (plan §6.5). Assignments: `rows.json`, key `assignments`, one entry per hit paragraph identifier.

## Pilot count

`trace_hits.py` at the base reports 292 hit paragraphs in 55 files in scope. Plan §6.1 says the pilot count is fixed in `PLAN.md` before freeze. The frozen `PLAN.md` does not carry it, so it is recorded here. Deviation: the count was fixed at execution, not before freeze.

## Assignment by file

| File | Hits | S | Mi | W0 | N-use |
|---|---|---|---|---|---|
| `book/The-Incompleteness-of-Observation-FULL.md` | 76 | 0 | 46 | 6 | 24 |
| `book/appendix-b-derivations.md` | 16 | 0 | 11 | 0 | 5 |
| `book/appendix-c-objections.md` | 4 | 0 | 4 | 0 | 0 |
| `book/ch00-introduction.md` | 3 | 0 | 3 | 0 | 0 |
| `book/ch01-observation.md` | 14 | 0 | 8 | 3 | 3 |
| `book/ch02-substratum.md` | 3 | 0 | 2 | 0 | 1 |
| `book/ch03-structural-realism.md` | 1 | 0 | 1 | 0 | 0 |
| `book/ch04-methodology.md` | 4 | 0 | 3 | 0 | 1 |
| `book/ch07-gravity.md` | 1 | 0 | 1 | 0 | 0 |
| `book/ch09-universality.md` | 6 | 0 | 2 | 0 | 4 |
| `book/ch12-evolution-intelligence.md` | 1 | 0 | 1 | 0 | 0 |
| `book/ch13-quantum-biology.md` | 1 | 0 | 1 | 0 | 0 |
| `book/ch14-quantum-computing.md` | 1 | 0 | 1 | 0 | 0 |
| `book/ch15-quantum-engineering.md` | 7 | 0 | 0 | 0 | 7 |
| `book/ch18-beyond.md` | 3 | 0 | 2 | 0 | 1 |
| `book/glossary.md` | 10 | 0 | 5 | 3 | 2 |
| `book/preface.md` | 1 | 0 | 1 | 0 | 0 |
| `papers/Computation.md` | 1 | 0 | 1 | 0 | 0 |
| `papers/GR.md` | 21 | 11 | 5 | 2 | 3 |
| `papers/Introduction.md` | 3 | 0 | 1 | 1 | 1 |
| `papers/Main.md` | 71 | 44 | 12 | 7 | 8 |
| `papers/Medicine.md` | 1 | 0 | 0 | 0 | 1 |
| `papers/Methodology.md` | 10 | 0 | 1 | 9 | 0 |
| `papers/SM.md` | 7 | 0 | 3 | 0 | 4 |
| `papers/Structure.md` | 4 | 0 | 1 | 1 | 2 |
| `papers/Substratum.md` | 10 | 1 | 3 | 0 | 6 |
| `papers/oi_lattice_code/gauge/AB_derivation/README.md` | 1 | 0 | 0 | 0 | 1 |
| `verification/lean-mathlib/OIBridge/BoundaryRank.lean` | 2 | 0 | 0 | 0 | 2 |
| `verification/lean-mathlib/OIBridge/Finiteness.lean` | 8 | 0 | 0 | 8 | 0 |
| `verification/lean-mathlib/OIBridge/OIRealization.lean` | 1 | 0 | 0 | 1 | 0 |
| total | 292 | 56 | 119 | 41 | 76 |

The 56 S paragraphs are the proof or statement sites of the rows. The 119 Mi paragraphs restate a row with the same scope; none is found stronger than its row (§6.3). The 41 W0 paragraphs restate the Definition, Lemma 1 or ledger item (xv), and are compared below.

## HOM: listed lines resolved to paragraph identifiers

Plan §8 says the HOM list is fixed in `PLAN.md` by paragraph identifier before freeze. The frozen `PLAN.md` gives line numbers. Each line is resolved here to the paragraph that contains it at the base, by `dep_decide.py`; paragraphs in `papers/SM.md` and `papers/Substratum.md` containing "Lemma 1c" are added as the plan lists them. Deviation: the identifiers were fixed at execution, not before freeze.

| Listed line | Paragraph identifier | Assignment |
|---|---|---|
| `papers/Main.md` l.312 | `papers/Main.md#f483bbbc56bff0dc` | N-use (homonym) |
| `papers/Main.md` l.334 | `papers/Main.md#0c63d8861e7a75b7` | N-use (homonym) |
| `papers/Main.md` l.338 | `papers/Main.md#c130d807ea9613ce` | N-use (homonym) |
| `book/appendix-b-derivations.md` l.64 | `book/appendix-b-derivations.md#f483bbbc56bff0dc` | N-use (homonym) |
| `book/appendix-b-derivations.md` l.86 | `book/appendix-b-derivations.md#0c63d8861e7a75b7` | N-use (homonym) |
| `book/appendix-b-derivations.md` l.90 | `book/appendix-b-derivations.md#15b8c825d7e8753d` | N-use (homonym) |
| `book/The-Incompleteness-of-Observation-FULL.md` l.5754 | `book/The-Incompleteness-of-Observation-FULL.md#f483bbbc56bff0dc` | N-use (homonym) |
| `book/The-Incompleteness-of-Observation-FULL.md` l.5776 | `book/The-Incompleteness-of-Observation-FULL.md#0c63d8861e7a75b7` | N-use (homonym) |
| `book/The-Incompleteness-of-Observation-FULL.md` l.5780 | `book/The-Incompleteness-of-Observation-FULL.md#15b8c825d7e8753d` | N-use (homonym) |
| `verification/lean-mathlib/OIBridge/BoundaryRank.lean` l.2 | `verification/lean-mathlib/OIBridge/BoundaryRank.lean#5f68df2b5f678123` | N-use (homonym) |
| `verification/lean-mathlib/OIBridge/BoundaryRank.lean` l.359 | `verification/lean-mathlib/OIBridge/BoundaryRank.lean#b624e4efcff13995` | N-use (homonym) |
| `papers/SM.md` l.252 (contains Lemma 1c) | `papers/SM.md#710232f3cf3eb471` | N-use (homonym) |
| `papers/SM.md` l.264 (contains Lemma 1c) | `papers/SM.md#f5e0bdcf0e49e0d3` | N-use (homonym) |
| `papers/SM.md` l.1430 (contains Lemma 1c) | `papers/SM.md#675a3929a29295e0` | N-use (homonym) |
| `papers/Substratum.md` l.216 (contains Lemma 1c) | `papers/Substratum.md#0d127cb4f4069234` | N-use (homonym) |

## Parallel sources (§A.14, plan §6.4)

Every one of the 76 hit paragraphs of `book/The-Incompleteness-of-Observation-FULL.md` has the same paragraph digest as a hit paragraph of a chapter, appendix, glossary or preface file. Each FULL paragraph takes the assignment of that source paragraph, and `rows.json` records it as `mirror_of`. No claim difference between a chapter paragraph and its FULL mirror is found.

## W0 and kernel-docstring comparison (plan §6.6)

Each W0 passage was compared with Main's Definition (l.42), Lemma 1 (l.48) and ledger item (xv) (l.750). Findings, recorded and not edited:

1. `verification/lean-mathlib/OIBridge/Finiteness.lean` l.1-20, l.116-119 and l.146-148. These present a finite boundary-mode premise and a positive minimal cell volume as Lemma 1's content and source ("A finite minimal cell volume is the second half of Lemma 1"). Main derives Lemma 1 from the finite-capacity clause, and Main l.726 states that a boundary-entropy bound does not supply it. This is a different source of the finiteness and an added premise. It is known at drafting, and its correction is being made separately.
2. `verification/lean-mathlib/OIBridge/OIRealization.lean` l.282 cites Lemma 1 for "a finite total system". Lemma 1 gives a finite visible configuration space only; total finiteness is the finite representative (Main l.62). This is a stronger conclusion. It is known at drafting, and its correction is being made separately.
3. `book/glossary.md` l.77 (and its FULL mirror), entry *Finite representative*: "Lemma 1 delivers finiteness of the observer's distinguishable states". In Main, finiteness of the distinguishable states is the premise (item (xv)), and Lemma 1 delivers finiteness of `C_V`. Source and conclusion are reversed.
4. Main l.62 (§1.2 Remark) says the stochastic-inverse lemma, the readback lemma and the §3.4 equivalence with its dilations "use only" the finiteness of Lemma 1. The rows show weaker sufficient conditions for each: FCR (R-I1a), FSS or WF (R-I2a), WF (R-I5f, R-I5pa) and WF-comb (R-I9). "Uses" is not "requires", so this is not a contradiction. It is an input to any restatement.

The other W0 passages agree with Main: `book/ch01-observation.md` l.26, 28, 32; `book/glossary.md` l.73, 131; `papers/Introduction.md` l.32; `papers/Methodology.md` l.31, 99, 101, 152, 154, 156, 166, 253, 261; `papers/Structure.md` l.568; `papers/GR.md` l.572, 672; Main l.36, 42, 44, 48, 726, 738, 750.

## T3 mapping

| Item | Row |
|---|---|
| I1 | R-I1a, R-I1b |
| I2 | R-I2a |
| I3 | R-I3a, R-I3b, R-I1b |
| I4 | R-FD (finite `H_V` of the correspondence) |
| I5 | R-I5f, R-I5r, R-I5pa, R-I5pb |
| I6 | R-I6a, R-I6b, R-I6c |
| I7 | R-I7a, R-I7b, R-I7c |
| I8 | R-I8 |
| I9 | R-I9 |
| I10, I17 | R-I10a, R-I10b |
| I11 | R-I11 |
| I12 | R-I12 |
| I13 | R-I13 |
| I14 | R-I14 |
| I15 | R-I3a, R-I3c, R-I15a, R-I15b |
| I16 | R-I16 |
| I18 | R-I18st, R-I18pu, R-I18bvn, R-I18ip, R-I18dp, R-I18mc, R-I18op-nec, R-I18op-suf |
| I19 | R-FD |
| I20 | R-I20 |
| Main l.62: stochastic-inverse lemma; readback lemma; §3.4 equivalence with process and intervention dilations | R-I1a; R-I2a; R-I5f, R-I5r, R-I5pa, R-I9 |
| Ledger item (xv): "consumed throughout §2–§3" | every row above with a Main §2–§3 locator |
| A1-FCLASS 01 | W0 (Lemma 1) |
| A1-FCLASS 02; 03; 04; 07; 08; 09; 10 | R-I5f/R-I5r/R-I5pa; R-I7a/b/c; R-DF; R-I3a; R-I3c; R-I2a; R-I15a |
| A1-FCLASS 19; 22; 23, 24; 25; 26 | C-GR-count; C-SUB-T23; R-I14; R-BELL; R-I18op-nec, R-I18op-suf |
| A1-FCLASS 06, 11-18 | record-only: NR-1.md, REC-1.md, P6-RECIPROCITY.md and P7-BOUNDARY-COUNT.md of the A1 audit records (locators in `dep_decide.py`, `RECORD_ONLY`) |

A1-FCLASS rows 05, 20, 21 and 27 have F3 other than R and are outside T3.

## N-use assignments

There are 76 N-use paragraphs: 37 homonyms, 35 mentions without consequence, and 4 comparisons, each with its reason in `rows.json`. T5 (plan §6) is the reviewer's check of every tenth N-use paragraph in file order. `dep_decide.py` reads the reviewer's verdicts from `T5-review.json`. The first sample found one misassignment: Main l.736 restates R-I18st, R-I13 and R-I5f and is Mi, not N-use. Under the plan's corrective rule, all nine N-use assignments in `papers/Main.md` were re-checked. l.736 was the only misassignment, and l.805's reason was changed to "homonym". The reassignment shifts the sample by one paragraph, and the reviewer confirmed the two new sampled paragraphs (Main l.805, Substratum l.56). Reason labels of five §15.7 and glossary paragraphs, and their FULL mirrors, were corrected from "homonym" to "mention without consequence", with no change of kind.
