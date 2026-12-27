# Second independent review of the preserved records (#2057)

File names are relative to `W`. The reviewer belongs to the same AI family as the authors, so this isn't an outside confirmation. No commit, literature search or sub-agent was used.

## Verdict: PUBLISH AFTER REQUIRED

The corrections, the replay and the plans are in order. The proofs S1 to S8 are right. The tracing in `SUPPORT.md` isn't complete, and one missing reference carries a headline result: the numerical cosmic-ray limits on σ in record 01 stand only in earlier notes. No finding is refuted by this review.

## Verdict per point

**1. Corrections of the first review: pass.** R1 to R12 and O1 to O6 are applied and agree with the reports. I rederived `J1-ORDERS.md` by hand: horizon radius, area, β = 8πGσR/(c⁴ε²), σ/ε² = c³/(4ħG), the quadratic coefficient −β(b + a²/E) and both counterexamples are right. `same_iff` covers both directions. One new error is in the README paragraph on why the records are kept: it drops the condition of record 03 (Q9).

**2. Replay: pass.** Unmodified copy: `30 Lean files, 63 programs, 17 stored outputs: ALL PASS`, 34 s. With 15 hash seeds, everything `A3/graph.py` prints is the same except the lists of minimal sets. Their order varies and, because one list is cut at five, also which sets of equal size it shows. No conclusion uses them. A declared but unprinted `axiom` fails the replay, also when indented or `private`. Two gaps remain: `@[simp] axiom` on one line and an unprinted `native_decide` pass. A search shows that no file here has either (O2).

**3. Plans: pass, with a note missing.** All three are byte-identical to the originals and labelled as expectations. The README names one refuted expectation; the reports refute or correct at least three more (Q8). Statements marked *record* in the plans are not traced (Q5).

**4. `SUPPORT.md`**
- **a. Proofs S1 to S8: correct**, each checked by hand, and they give what the named places use. A1/PROOFS P7 needs S2 without the sign condition on e; the proof gives this (O1).
- **b. Completeness: fails.** See Q1, Q5 and the list below.
- **c. Classes: right, with two exceptions.** The cosmic-ray source is missing altogether (Q1). The unsupported reading R-SOF P6 also carries "Two kinds of averaging already differ by a factor of 2.4" (Q4). In the row on A3 T6, the converse has no proof there (Q5).
- **d. Candidate 1 without the window: argument sound, number to correct.** `ring.py` gives a difference of squared speeds (02 D/PROOFS T7), while the limit is on the speed. N is about 3.8·10⁵, not 5·10⁵. The coupling "about 10⁴" and the conclusion stay (Q3).
- **e. Gaps and plans:** all 15 rows have evidence, missing part, closing step and issue; none authorizes work. Three points that the README lists as outstanding and sends to section 5 have no row there (Q7).

**5. Rules: met after Q1 to Q7.** The reason for keeping the records is true to the reports after Q9. That the results aren't stated elsewhere in the repository can't be checked from `W`. The commit named in the README must still be reachable after landing.
Files that may be unnecessary, **named only, for the owner's decision**: `01…/A4/CLASHES.md`, the `LEAN-REQUEST.md` files, `01…/C2/REVIEWED-HASHES.txt`, `04…/X/OWN.sha`, and `review/gr-repair` (it concerns #2058). `CLASHES.md` holds negative statements, most of them unsupported; I'd keep it.

**6. Negative results: pass.** Counterexamples, refuted expectations and "not passed" verdicts are visible in the README and unchanged in the reports. None is softened. One is strengthened: Q9.

**7. Public safety: pass.** A search of the whole folder for addresses, tokens, absolute paths, session or agent identifiers and the closed subjects found nothing. Left, for the owner's information: cost figures in US$ in the plans, mentions of Codex as statements on exposure, and working paths such as `S/PHA`.

## REQUIRED

**Q1.** `record/SUPPORT.md`, section 3: new row after the row that starts `| 01: A2 P7, P8, finding 7 |`.
New:
```
| 01: REPORT sections 1 and 5; A2/REPORT, table of upper limits and composites; A2/PROOFS P9; C2/REVIEW-A2; `calc.py`, `c2a.py` | LIVD, LV-FINAL: cosmic-ray limits, the 46 events, thresholds, scaling with the mass number, composition | **unsupported** | all numerical limits on σ from cosmic rays, so also "no fit" for protons and nitrogen and the ranges for iron and silicon. "Undetermined" for OI, σ = ln q ≥ 0.69 and the factor between the two wave rules don't need them. *Substratum* states only a conflict at σ = 1 under named assumptions |
```

**Q2.** `record/SUPPORT.md`, two places.
Old: `The cosmic-ray figures in record 01 weren't checked against the original data.`
New: `The cosmic-ray figures in record 01 stand only in earlier notes and weren't checked against the original data.`
Old: `computed; the last by one critic only`
New: `computed from cosmic-ray limits that stand only in earlier notes; the iron limit by one critic only`

**Q3.** `record/SUPPORT.md`, "Candidate 1 without the window".
Old: `` `ring.py` gives a remainder of 0.0059·g₄²/N² for a ring of N places, in a one-loop model with a scalar. With g₄² = 4π/50 it stays below 5·10⁻¹⁵ only for N above about 5·10⁵. ``
New: `` `ring.py` gives a remainder of 0.0059·g₄²/N² in the squared speed, so half of that in the speed, for a ring of N places, in a one-loop model with a scalar. With g₄² = 4π/50 the speed difference stays below 5·10⁻¹⁵ only for N above about 4·10⁵. ``

**Q4.** `record/SUPPORT.md`, row R-SOF P6.
Old: `The report already calls the case of OI open |`
New: `The report already calls the case of OI open. Its remark that two kinds of averaging differ by a factor of 2.4 (section 4) rests on this reading |`

**Q5.** `record/SUPPORT.md`, missing references.
(a) Row A3 T6. Old: `own proof there; c4 belongs`
New: `own proof there, except for the last remark (without exchange, a symmetric conserved tensor exists for each species alone), which is only asserted; c4 belongs`
(b) Section 3, new rows after the row that starts `| 01: A3 T6;`:
```
| 01: A1/PROOFS, "Records used" | G1 T1, R-G1, R-W4 §6 | comparison | A1/PROOFS and S1 to S4 prove what is used |
| 01: A2/REPORT finding 7; A2/PROOFS P7 | LIVT/FINAL §2, gaps of 11 to 21 powers of ten; LIVT §4, equal couplings don't relate gauge and matter fields | **unsupported** | the upper end of the gap uses the limit of about 10⁻²¹ below. The finding that the cell size doesn't repair the speeds doesn't need either |
| 01: A4 T1 and the table of conditions | SPEED/FINAL §4, FLD4 (`protected_iff`) | comparison | `protected_iff` is proved in this record's Lean files. The form of the breaking term is an explanation |
| 01: A4/REPORT, open points; C1/REVIEW-A4 | values on record for the self-interaction at ratio 2; "the record's −0.0037" | **unsupported** | no finding uses them; the critic computed its own value |
```
(c) Section 3, new rows after the row that starts `| 02: B T1, converse |`:
```
| 02: B T1 | "charge of links alone"; covariance of a discrete rule alone doesn't give a kept constraint | **unsupported** | remarks on scope |
| 02: B T6 | violations can radiate away on an infinite net (law 1) | in this folder | 01: C1/REVIEW-A1, point 2, and C1/`a1.py` |
| 02: A P6, P8 | remarks from `links.md` §3 and COMMON §1 | **unsupported** | side remarks |
| 02: D T3 | LAW P6, P8: two independent strengths | hypothesis | they are inputs of the calculation |
| 02: REPORT section 3, correction to the plan | records of 23 and 24 December on late symmetry breaking | **unsupported** | a statement on earlier work; no finding uses it |
```
(d) Section 4, new row after the row that starts `| "Codex" in the reports |`:
```
| Statements marked *record* in `plans/`; working paths such as `S/PHA` in the reader's notes | provenance: background of the plans and of the readings, not supported here. No finding rests on a plan; where a report treats the same point, the report counts |
```

**Q6.** `record/SUPPORT.md`, section 1 (the path written there occurs nowhere in the records).
Old: `` `S/PR/merged/…` ``
New: `` `S/PR/merged-safe/…`, `PR/merged-safe/…` ``

**Q7.** `record/SUPPORT.md`, section 5: new row after V15.
New:
```
| V16 | Return step at the horizon and the embedded observer; how the cut is read; what carries the horizon's energy in the lattice (record 04, sections 2 to 4) | argued, or shown in small models only | a calculation, and a statement by OI on the cut and the carrier | a paper calculation with review, or the condition stated wherever the calibration is used | #1068 |
```

**Q8.** `record/README.md`, table "Plans and later reviews".
Old: `Record 03 refutes one of them: the supposed general limit on the entropy gained per step of energy |`
New: `Where a plan and a report differ, the report counts. Refuted or corrected, among others: the supposed general limit on the entropy gained per step of energy, and that charge is zero at every place without a condition (record 03); that a violation acting like a background charge needs no special start, and that late symmetry breaking was untested (record 02) |`

**Q9.** `record/README.md`, "Why these records are kept".
Old: `the slope of the horizon calibration is the first law in another form;`
New: `once the area count is given, the slope of the horizon calibration is the first law in another form;`

## OPTIONAL

- **O1.** `SUPPORT.md`, end of the proof of S2, before ∎: `The bound on Σφe needs no sign and also holds for the difference of two such energies; 01: A1/PROOFS P7 uses it.`
- **O2.** `replay.py`: also catch attributes and modifiers before `axiom` on the same line, and `native_decide`.
- **O3.** README, seed sentence. Old: `otherwise varies in order between runs` New: `otherwise varies between runs, in order and in which of several equally large sets it shows`.
- **O4.** README, "Why these records are kept". Old: `are circular on their natural reading` New: `contain a circular step on their natural reading`, as in the table below it.

## Missing references

LIVD and LV-FINAL (headline); *record* statements in the plans; LIVT/FINAL §2 and LIVT §4; SPEED/FINAL §4 and FLD4; values at ratio 2 and −0.0037; G1 T1, R-G1, R-W4 §6; the converse in A3 T6 (R-W4 §3); "charge of links alone" and the remark on discrete covariance; law 1 in B T6; `links.md` §3 and COMMON §1; LAW P6 and P8; the December records.

## Not checked

- The cosmic-ray data and every published theorem or number: no literature was allowed.
- Whether the results stand elsewhere in the repository, whether the named commits exist, and the state of the issues and of #2058.
- Every file line by line. I read the README, `SUPPORT.md`, `J1-ORDERS.md`, the plans, the four reports and the addendum in full, and most proofs and reviews. Many smaller files in records 03 and 04, `02…/A/REPORT.md` and `02…/B/REPORT.md` were only searched for references. Of `earlier/`, the two files on mutual influence weren't read, and others only in part, so the class of MUTUAL F5 rests on the use made of it.
- `review/gr-repair/chk.py` wasn't run, and its review wasn't judged against *GR*.

## Slips

No access rule was broken by choice. The program environment stored a few long outputs outside `P`; I didn't open them. The repository's `AGENTS.md` appeared in my working context automatically. Computing took about 2 minutes.
