# The text round on the calibration of ħ

**Goal link:** [#1068](https://github.com/amaybaum/incompleteness/issues/1068), [#1067](https://github.com/amaybaum/incompleteness/issues/1067). Based on main at `eb905de1b1f4b9f4b7da253c313a211e8a36d9c7`.

**Standing.** Prepared with the owner's authorization of 27 December 2026. The merge is a separate decision. Investigators, critics, checker and reviewer belong to one AI family; there is no outside confirmation. No premise is adopted, changed or withdrawn, and no claim changes status.

# 1. What was investigated

[REPORT.md](REPORT.md) is the combined report, word for word. Folders A, B and C hold briefs, returns and the critics' reviews; CO holds the plan, the coordinator's expectations and controls, and the note on the one literature search; X holds the later check of the detector calculation; R holds the review of the wording.

| Question | Result | What remains open |
|---|---|---|
| A. Is the thermal slope exact at zero frequency on a lattice? | Not in general. Exact for one chiral half on an exactly linear flow; shifted at second order in the spacing on a smooth flow; on de Sitter dependent on the state in which modes enter | Three dimensions, interactions, a rule for new sites. All results are for a free field in one space dimension |
| B. Why one ratio of energy to frequency? | It doesn't follow from the listed conditions of *GR*. An exchange process that conserves the counted energy would be enough | Whether such processes link the probe with laboratory matter |
| C. Does a lattice count depend on area alone? | Not for fixed counts of finite range, nor for weighted links with finite total weight times length. Spheres in the lattice frame are the family for which every such count follows the area | Whether the emergent description carries an orientation-independent density |

# 2. The check of the detector calculation

The report gives a first-order effect for a detector at the centre of de Sitter when modes start sharply at the zone edge. One computation by the coordinator supported it (`CO/det.py`). A fresh checker then worked from a brief that named no expected answer.

- **Agreement.** The checker derived the coefficient 1/4 and the varying sign, and found no shift at any power for an adiabatic start, by a contour argument and with 45 digits. The coordinator re-ran the checker's script and got the same numbers.
- **Differences.** The coordinator's numbers in `CO/det.out` are less accurate at larger spacings: −0.0315 at κε = 0.2, where the checker finds −0.0335. The text uses the formula and none of these numbers.
- **Two qualifications from the checker, now in the text:** the detector's sensitivity falls off smoothly below the edge, since an abrupt cut adds another first-order term; and the state is the ground state of the instantaneous Hamiltonian of this field.

# 3. What changes in the text

18 changes: 10 in *GR*, 3 in *SM*, 5 in the book. All before and after: [CHANGES.md](CHANGES.md).

| Place | Point | Kind |
|---|---|---|
| *GR* 56, 176; *SM* 156, 174, 178; book, appendix C 243 | The correction of about 10⁻¹²² is an estimate for modes that enter in an adiabatic state | weaker statement |
| *GR* 90, 672, 674 | 1/9 is an estimate and not a bound. The results of A, with their model and their limits. References [62] and [63] | new result with its limits, weaker statement |
| *GR* 104; book, chapter 7 | The one ratio stays assumed. The exchange condition is stated as sufficient, and as not derived | conditional statement added |
| *GR* 120, 176; book, chapter 7 | The result of C, and what the local gravity argument would need | new result with its limits |
| *GR* 132; book, appendix B | Every bijective φ satisfies (FVB) | explanatory clarification |
| Book, appendix C 245 | Robustness holds under the H-Hawking conditions, and the slope is assumed. The text had said that trans-Planckian insensitivity ensures it | weaker statement |

**(FVB) stays.** It was suggested to drop it as a separate condition. The lemma of *GR* §3.1 is stated for a general update φ. Without (FVB) it would need every update to be bijective, and *GR* doesn't assume that. So the condition stays and the note says when it holds by itself.

# 4. What doesn't change

No formula, numerical prediction or premise. ħ, the cell size and the 1/4 stay conditional. H-slope, H-count and the one ratio stay assumed. No guard, census entry or count of claims changes. One stored check result, `sc42-integration-result.json`, is regenerated with its own tool because it quotes changed book lines; its verdict stays "PASS".

# 5. Review of the wording

A fresh reviewer received the changed passages, the list of changes, the report and the critics' reviews. The verdict was: accept after four required corrections ([REVIEW-WORDING](R/REVIEW-WORDING.md)). All four and six optional ones were made: the class of counts is named wherever the result of C is stated, the deformation of a patch needs its normals to stay in one cone, the field equation is given, and the opening of *GR* 674 names the adiabatic state. The part on the detector was reworded after the check of section 2. The reviewer then read the new wording and required two more conditions: on the smooth flow, and on the word "adiabatic" ([CONFIRM-WORDING](R/CONFIRM-WORDING.md)). Both are made, word for word. The reviewer accepts with them. The numbering in the review is that of the first draft, which had 17 changes; the later one is in *SM* 178.

References [62] and [63] stand in one paragraph with a line break. With separate paragraphs, the added-text scan of the Bell audit attributes five older acronyms of *GR* to this change. The scan is unchanged. In `C/SCRIPTS.md` two spaces were added around one matrix product, because the same scan reads it as an e-mail address; nothing else in the archived files differs from the originals.

# 6. Limits

- Passages closed to AI readers were not read. They were not checked for statements on these points.
- The literature search was one search. That the formulas weren't found there is no evidence of novelty.
- `CO/chkB.py` concerns rotating holes at fixed angular momentum. It illustrates a dependence on shape and isn't used in the text.
