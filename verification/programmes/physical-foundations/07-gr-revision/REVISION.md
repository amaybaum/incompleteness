# Revision of the horizon calibration in *GR* and the book: inventory and review

**Goal link:** [#1067](https://github.com/amaybaum/incompleteness/issues/1067), [#1068](https://github.com/amaybaum/incompleteness/issues/1068). Draft [#2065](https://github.com/amaybaum/incompleteness/pull/2065).

**Standing.** A proposal for the text, prepared with the owner's authorization of 27 December 2026. It is adopted only by a separate owner decision to merge. It rests on section 11 of [record 06](../06-gr-dependency-audit/REPORT.md). Author, reader and reviewer belong to one AI family; there is no outside confirmation.

# 1. In short

- The calibration of ħ, the cell size and the 1/4 stay as they were: same formulas, same numbers, still conditional.
- The lists of conditions now name what the argument uses. The physical grounds for H-slope are named as grounds.
- Three statements were too strong and are now limited: the theorem in §8.5, E = ħω + const, and the exactness of the thermal slope on a lattice.
- The open correspondence of the hidden weights is now visible where the rate argument uses it. Nothing suggests a solution.

# 2. The eleven proposals

| P | What the draft does | Kind | Result |
|---|---|---|---|
| 1 | The theorem in §8.5 names its supplied inputs: the first law, an entropy per mode, area and entropy per mode unchanged as the area changes, the two energy scales of (U3). "Unconditional" is gone | mathematical correction | done |
| 2 | E = ħω + const holds to first order. The correction is of relative size ħω/E_dS under the second-order clause; an exact relation would need an exactly linear entropy | mathematical correction | done |
| 3 | The rate argument uses the shell weights to first order. A uniform fixed weight gives the ratio 1. Which hidden weights realize the identification is stated as open | correction of explanatory scope | done |
| 4 | H-energy needs no separate condition beside H-slope; its content lies in the identification of the transitions, which is open | correction of explanatory scope | done |
| 5 | The definition of ε fixes the average mode density, not the response of the entropy; that response belongs to H-count | correction of explanatory scope | done |
| 6 | Exact only if H-slope is assumed exactly. The support from H-Hawking is approximate; zero frequency on a lattice is open | correction of explanatory scope | done |
| 7 | A measured 1/4 would test the temperature normalization, not the mode count | correction of explanatory scope | done |
| 8 | Setting the horizon action scale equal to the laboratory ħ uses the universal a_* that §2.3 already introduces; it is named as assumed | clarification of an existing assumption | done |
| 10 | none | clarification | **left out:** §2.1 (line 42) already states it: horizons that share c, G and ε²/σ |
| 11 | The lists name H-count, H-slope on identified transitions and the symmetric rate ratio. H-frame, H-Hawking and local boosts are named as grounds for H-slope | simplification of the premise structure | done |
| 12 | The class in §8.5 doesn't ask for C4 any more; parts (a) and (b) don't use it | simplification of the premise structure | done |

**43 changes in all:** 32 in *GR*, 11 in the book. Two of them go slightly beyond the wording of the proposals, because the authorized changes would otherwise contradict their surroundings: the chain "H-spectrum ⇒ H-balance ⇒ H-slope" is now limited to identified transitions and to a window that reaches zero frequency (line 102), and line 88 speaks of the *free* dispersion relation.

Every change with its text before and after: [CHANGES.md](CHANGES.md).

# 3. Does a result become weaker, stronger or more general?

| Result | Change | Why |
|---|---|---|
| Values of ħ, ε and 1/4 | none | the same formulas under the same status |
| (U1) to (U3) | **weaker** | they were called unconditional; now their inputs are named |
| E = ħω + const | **weaker** | first order instead of a global statement |
| Exactness of the infrared slope on a lattice | **weaker** | open instead of inferred |
| Rate argument for ħ | **weaker** | the shell weights to first order are named as a requirement |
| What a measured 1/4 tests | **narrower** | temperature normalization, not the mode count |
| Part (b) of §8.5 | **more general in form** | C4, H-frame, H-Hawking and local boosts are no longer required beside H-slope; the argument never used them. Physically nothing is gained, because H-slope still needs a ground |
| Any claim | none stronger | |

**Premises.** No new premise was added. The shell weights to first order (H-shell) are an existing named condition of §2.3. The old text called it "not load-bearing", although its own rate argument used it. The theorem now lists it. The owner may want to look at this point in particular.

# 4. The independent assessment of the original text

A fresh reader (R) worked in a separate session. **Isolation was tested before any work was given:** asked what the session already knew about the project, R named only the repository, the account and the fact that another session had started it. R then received the original passages and a neutral brief ([BRIEF-A.md](R/BRIEF-A.md)), and nothing on proposals, reports or expected errors. The assessment was frozen with its checksum before the proposals were disclosed: [ASSESSMENT.md](R/ASSESSMENT.md), SHA-256 `cb22fd389d54971ba17ce1174cf29f3b9dd810885ca49737d02b98403da723fe`.

The first draft was written before the author had seen the assessment.

| Finding of R | Proposal | Result |
|---|---|---|
| 1 premises of the §8.5 theorem | 1 | confirmed; R added the constancy of σ and the two energy scales of (U3), adopted |
| 2 shell weights in the rate argument | 3 | confirmed; R's first-order form adopted |
| 3 E = ħω + const only to first order | 2 | confirmed, with the same correction term |
| 4, 12 lists mix requirements and grounds | 11 | confirmed |
| 5 what a measured 1/4 tests | 7 | confirmed |
| 8 H-energy replaced by the identification | 4 | confirmed |
| 9 C4 isn't used by the theorem | 12 | confirmed; the rest of finding 9 is outside the authorization |
| none | 5, 6, 8, 10 | not raised by R; judged separately in the review |
| 6, 7, 10, 11, 13 to 16 | none | outside the authorization, see section 7 |

# 5. Review of the draft and corrections

R reviewed the first draft: [REVIEW-B.md](R/REVIEW-B.md). Six corrections were required.

| Required | Result |
|---|---|
| R1 the theorem and part (b) must name the shell weights to first order | made |
| R2 the same in the overview of the ħ derivation | made |
| R3 area and entropy per mode must stay unchanged as the area changes, *GR* and book | made |
| R4 divide by β_E before comparing with ħω; "of order at most" | made |
| R5 a radiation measurement doesn't test the first law, *GR* and book | made |
| R6 limit the chain of implications to identified transitions | made |

**Optional suggestions:** two made (line 88, a clearer reference in line 102), four not made; the reasons are in [STAGE-C.md](R/STAGE-C.md).

**Final check:** R read the corrected draft: all six corrections are right, no new premise, no stronger claim, no changed number; nothing further is required; verdict "accept" ([REVIEW-C.md](R/REVIEW-C.md)). R asked for one sentence in the book about the shell weights and checked its wording in a last exchange. The sentence is in chapter 7 (change marked P3).

**One objection of R remains:** line 160 of *GR* calls the H-Hawking and state limits "load-bearing". Beside line 104 that should read "for the support of H-slope". It lies outside the authorized places and is left for the owner.

# 6. *GR* and the book

- Chapter 7, chapter 9 and appendix A carry the matching changes, in the same words in the chapter and in the full book.
- Not changed on purpose: the conditions listed for the *temperature* of the de Sitter horizon (*GR* line 488, chapter 7 on a₀). A physical temperature needs the state conditions themselves, not only the slope.
- TeX and PDF of *GR* and the book were rebuilt with `build.sh`. No glyph was dropped. *GR* has 89 pages (before: 88), the book 502.
- Outside the listed changes, the sources are identical to main. This was checked by applying the list to the base files and comparing.
- Two other papers still name the longer list: *Structure* (line 450) and *SM* (line 1474). They aren't false, since a longer list is also sufficient, but they don't separate requirements from grounds. Outside this authorization.

# 7. Not done, for the owner

**Found by R, outside the authorized proposals.** Six leave a statement wrong or contradictory:

| Place in *GR* | Point |
|---|---|
| 50 | the horizon area is about 2 × 10⁵³ m², not 10⁵² |
| 326 | "one free geometric parameter (ε)": the free combination is ε/√σ (proposal 17) |
| 488 | the temperature T_dS doesn't need H-count |
| 638, 694 | the class is called finite and deterministic, but stochastic dynamics is admitted later |
| 704 | a shrinking area would not count against the classical dynamics where evaporation matters |

The sixth, the chain of implications, is dealt with above. Three are incomplete or misleading, not false: a test of a₀ doesn't test the de Sitter temperature (10, 26, 728); condition (iii) of H-Hawking has no stated status, and its reference to "§4.1" can't be traced (674); the counterexample in 142 isn't a bijection.

**Deferred by the owner:** proposals 9 and 18 (which hidden weights are physical), 13 and 14 (a replacement of the present route, the weaker J1). **Optional:** 15 (H-frame is defined only in §7.3, line 488; the wrong reference in line 336 disappeared with proposal 11), 16 and 17.

**Open scientific gaps:** V17, V19 and V21 to V23 in [SUPPORT.md](../SUPPORT.md). This revision closes none of them.

# 8. Checks and resources

- Checks run on the final text, all passed: history narration, repeated paragraphs, withdrawn claims, stale builds, placement of files, both builds.
- **One entry of the audit census was updated** (`verification/audit-census.json`). The census counts phrases in the papers. The revision removes the only use of "follows automatically" (H-energy), so the expected count is now zero. The census asks for this step itself: look again, then update the count together with the text. Its finding stays "clean".
- **No guard was changed.** One guard requires the words "carried by H-slope together with the horizon and frame conditions" in *GR* line 52. The new sentence keeps them and adds what they left open: the horizon and frame conditions support H-slope.
- Two participants: the author and R. No specialist was used.
- Research computing: 0 of 180 seconds. No proof system was used; the corrections need only simple algebra. Two builds and the checks took a few seconds each and are counted separately, as are the checks on GitHub.
