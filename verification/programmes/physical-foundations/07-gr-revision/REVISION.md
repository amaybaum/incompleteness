# Revision of the horizon calibration in *GR* and the book: inventory and review

**Goal link:** [#1067](https://github.com/amaybaum/incompleteness/issues/1067), [#1068](https://github.com/amaybaum/incompleteness/issues/1068). Draft [#2065](https://github.com/amaybaum/incompleteness/pull/2065).

**Standing.** A proposal for the text, prepared with the owner's authorization of 27 December 2026. It is adopted only by a separate owner decision to merge. It rests on section 11 of [record 06](../06-gr-dependency-audit/REPORT.md). Author, reader and reviewer belong to one AI family; there is no outside confirmation.

# 1. In short

- The calibration of ħ, the cell size and the 1/4 stay as they were: same formulas, same numbers, still conditional.
- The lists of conditions now name what the argument uses. The physical grounds for H-slope are named as grounds.
- Three statements were too strong and are now limited: the theorem in §8.5, E = ħω + const, and the exactness of the thermal slope on a lattice.
- Agreement of level differences and agreement of the two generators are kept apart (section 9). The calibration needs neither the second nor finite frequencies.
- The open correspondence of the hidden weights is now visible where the rate argument uses it. Nothing suggests a solution.

# 2. The eleven proposals

| P | What the draft does | Kind | Result |
|---|---|---|---|
| 1 | The theorem in §8.5 names its supplied inputs: the first law, an entropy per mode, area and entropy per mode unchanged as the area changes, the two energy scales of (U3). "Unconditional" is gone | mathematical correction | done |
| 2 | E = ħω + const holds to first order. The correction is of relative size ħω/E_dS under the second-order clause; an exact relation would need an exactly linear entropy | mathematical correction | done |
| 3 | The rate argument uses the shell weights to first order. A uniform fixed weight gives the ratio 1. Which hidden weights realize the identification is stated as open | correction of explanatory scope | done |
| 4 | The calibration doesn't use H-energy, and H-slope doesn't imply it. What H-slope, H-balance and the operator form each need is stated separately (section 9) | correction of explanatory scope | done |
| 5 | The definition of ε fixes the average mode density, not the response of the entropy; that response belongs to H-count | correction of explanatory scope | done |
| 6 | Exact only if H-slope is assumed exactly. The support from H-Hawking is approximate; zero frequency on a lattice is open | correction of explanatory scope | done |
| 7 | A measured 1/4 would test the temperature normalization, not the mode count | correction of explanatory scope | done |
| 8 | Setting the horizon action scale equal to the laboratory ħ uses the universal a_* that §2.3 already introduces; it is named as assumed | clarification of an existing assumption | done |
| 10 | none | clarification | **left out:** §2.1 (line 42) already states it: horizons that share c, G and ε²/σ |
| 11 | The lists name H-count, H-slope on identified transitions and the symmetric rate ratio. H-frame, H-Hawking and local boosts are named as grounds for H-slope | simplification of the premise structure | done |
| 12 | The class in §8.5 doesn't ask for C4 any more; parts (a) and (b) don't use it | simplification of the premise structure | done |

**52 changes in all:** 39 in *GR*, 13 in the book. Two of the first 43 go slightly beyond the wording of the proposals, because the authorized changes would otherwise contradict their surroundings: the chain "H-spectrum ⇒ H-balance ⇒ H-slope" is now limited to identified transitions and to a window that reaches zero frequency (line 102), and line 88 speaks of the *free* dispersion relation.

Every change with its text before and after: [CHANGES.md](CHANGES.md).

# 3. Does a result become weaker, stronger or more general?

| Result | Change | Why |
|---|---|---|
| Values of ħ, ε and 1/4 | none | the same formulas under the same status |
| (U1) to (U3) | **weaker** | they were called unconditional; now their inputs are named |
| E = ħω + const | **weaker** | first order instead of a global statement |
| Exactness of the infrared slope on a lattice | **weaker** | open instead of inferred |
| H-energy: agreement of the thermodynamic and the dynamical generator | **weaker** | main says it follows once H-spectrum supplies the KMS property; now it is not derived and its further conditions are named |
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
| 8 H-energy replaced by the identification | 4 | confirmed for the calibration; the first wording went too far, see section 9 |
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

**One objection of R remains:** line 160 of *GR* calls the H-Hawking and state limits "load-bearing". Beside line 104 that should read "for the support of H-slope". It lies outside this revision and is taken up in the separate corrective draft (branch `revision/gr-corrections-1067-20261227`).

# 6. *GR* and the book

- Chapter 7, chapter 9 and appendix A carry the matching changes, in the same words in the chapter and in the full book.
- Not changed here: the conditions listed for the *temperature* of the de Sitter horizon (*GR* line 488, chapter 7 on a₀). The separate corrective draft deals with them.
- TeX and PDF of *GR* and the book were rebuilt with `build.sh`. No glyph was dropped. *GR* has 90 pages (before: 88), the book 502.
- Outside the listed changes, the sources are identical to main. This was checked by applying the list to the base files and comparing.
- Two other papers still name the longer list: *Structure* (line 450) and *SM* (line 1474). They aren't false, since a longer list is also sufficient, but they don't separate requirements from grounds. Outside this authorization.

# 7. Not done, for the owner

**Found by R, outside the authorized proposals.** Six leave a statement wrong or contradictory. The owner authorized a separate corrective draft (branch `revision/gr-corrections-1067-20261227`) for the five in this table and for line 160:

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
- First round: two participants, the author and R; 0 of 180 seconds of research computing; no proof system.
- Clarification of H-energy and the separate draft together: three participants, the author and two fresh readers (A, B); a few seconds of small programs; no proof system. The two-by-two and three-by-three examples can be checked by hand.
- Builds, repository checks and the checks on GitHub are counted separately.

# 9. H-energy: slopes, differences and generators

**Question of the owner** (27 December 2026): does line 102 separate agreement of the slopes, proportional energy and frequency differences, and agreement of the two generators as operators?

**Answer: it didn't, and the concern is right.** The sentence "H-slope with β_E already gives this relation in the infrared" was too strong, because "this relation" was agreement of generators.

| Level | Strongest supported statement | Needs |
|---|---|---|
| Slopes | dE/dω = τ_K/β_E = ħ at zero frequency | H-slope on identified transitions that reach ω → 0, H-count, the symmetric rate ratio, shell weights to first order |
| Differences | energy and frequency differences are proportional, to first order in the exchanged energies, within a connected set of identified levels | H-balance at those frequencies. H-slope alone gives nothing at a fixed nonzero frequency |
| Generators | K = ħΩ + constant, to first order | sufficient together with H-balance: common eigenspaces of equal multiplicity in which the levels correspond, and identified transitions that reach and connect every level. Common eigenspaces are also necessary; the transitions aren't, if the agreement has another ground |

**Why the third level doesn't follow.** K = ½ħω σ_x and Ω = ½ω σ_z have proportional level differences and the right rate ratio, but K is not aΩ + c. With common eigenvectors a level that no identified transition reaches can still differ: Ω = diag(0, ω, 3ω), K = ħ diag(0, ω, 7ω).

**H-spectrum** makes the observer's own state thermal for Ω. That this state is also the thermodynamic state at the counted β_E is a further assumption. The KMS form of the gap equation (line 94) used it silently; it now says so. The rate argument for ħ doesn't use it.

**The calibration is unchanged.** It uses the slope only.

**How it was assessed.** The author wrote an assessment and fixed its checksum before reading anything from a reader ([AUTHOR-H-ENERGY.md](R/AUTHOR-H-ENERGY.md), SHA-256 `dbb350ed2be3d1c64d5fdc1e1058494fd1ad39906e529e7e389987fddc7ad4fb`). A fresh reader (A) worked in a separate session with a [neutral brief](R/BRIEF-H-ENERGY.md) that didn't mention the concern ([ASSESSMENT-H-ENERGY.md](R/ASSESSMENT-H-ENERGY.md), SHA-256 `68eba4206e4385aa3c671a27925a3ac3e9c187ff5b3175dd909994174b50b2fb`). Both reached the same three levels and the same kinds of counterexample. A knew the repository's name and had only a vague idea of its subject from training. A also found the silent premise in line 94, the ambiguity about which state is meant, and that the reference level tends to zero; all are adopted.

**Review of the wording.** Reader A reviewed the draft ([REVIEW-H-ENERGY.md](R/REVIEW-H-ENERGY.md)): the calibration is unchanged, no new premise, no stronger claim. One correction was required and is made: the conditions on the transitions were called necessary, but they are only sufficient on the route from H-balance. The same slip was in A's own proposal and in the author's draft. Of four optional suggestions three are made. A sentence at line 98 was left out, because line 90 already says that only the slope is needed. A then saw the final wording: accept, nothing further required.

**§8.5 and the book.** H-energy and the agreement of generators occur only in *GR* lines 76, 86, 94 and 102. §8.5 and the book speak of slopes and identified transitions. They need no change for this point.

# 10. The KMS period and the nontrivial spectrum

Two small corrections requested by the owner on 27 December 2026.

**Units and symbols.** κ is an acceleration in the manuscript (κ = cH on de Sitter). So τ_K = 2πc/κ is a **time**, on de Sitter 2π/H. *GR* lines 94 and 98 called it an inverse time. β_E is an inverse energy, and τ_K/β_E is energy × time, an action. The formulas and values were right; only the words change.

The same check found one wrong symbol: appendix C wrote the KMS period as β_E, the symbol of the inverse energy. *GR* line 160 and appendix B wrote it as β, a letter that appendix B also uses for a pure number. All three now write τ_K. Chapter 7 was already right.

**Nontrivial spectrum.** Line 94 infers τ_K = β_E a_* from two exponentials that agree up to normalization. If the generator is a multiple of the identity, the normalization absorbs any value of a_*. With two distinct eigenvalues the ratio of their weights fixes it: (τ_K − β_E a_*)(ω_i − ω_j) = 0. The existing assumptions already supply this, because an identified transition of nonzero frequency joins two different eigenvalues. **No premise is added.** The rate argument uses ratios from the start and never had this gap.

**Assessment and review.** The author's assessment was fixed first ([AUTHOR-KMS.md](R/AUTHOR-KMS.md), SHA-256 `89caf60e127c899e1090f3bd816a8cd4e82469aa612c05645d51a87ab36eb27a`). A fresh reader (C) got the original passages and a [neutral brief](R/BRIEF-KMS.md) that named no fault ([ASSESSMENT-KMS.md](R/ASSESSMENT-KMS.md), SHA-256 `ce9fe7d740181a8349c4902c085ddba8cb6b6bae0d4d5b75d52393bef6a1ec38`). Both reached the same result on both points and named the same three wrong symbols. C then reviewed the draft ([REVIEW-KMS.md](R/REVIEW-KMS.md)): every changed sentence is right, no new premise, no changed formula or number, nothing required; accept. C's one optional wording is made ("between levels of Ω_eff"). An earlier optional remark of C is left open: appendix B (line 220) and appendix C (line 234) say that a period is matched to a temperature, while the equations match two temperatures.

**One stored check result was regenerated** with its own tool: `sc42-integration-result.json` in the Bell audit quotes the beginning of every changed book line. Its verdict stays "PASS".

No number, prediction or premise changes.
