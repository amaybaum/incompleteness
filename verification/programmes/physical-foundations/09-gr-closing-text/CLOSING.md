# The remaining small text corrections in *GR*, its companions and the book

**Goal link:** [#1067](https://github.com/amaybaum/incompleteness/issues/1067), [#1068](https://github.com/amaybaum/incompleteness/issues/1068). Branch `revision/gr-closing-1067-20261227`, based on main at `fd12f9fd654b5f058d2cf5cc433230a27fefd774`.

**Standing.** Prepared with the owner's authorization of 27 December 2026. The merge is a separate decision. Author and reader belong to one AI family; there is no outside confirmation.

# 1. What changes

**30 changes:** 14 in *GR*, one each in *SM*, *Structure* and *Substratum*, 13 in the book. All before and after: [CHANGES.md](CHANGES.md).

| Place | Point | Kind |
|---|---|---|
| *GR* 142 | The example that part (b) can fail isn't injective. A bijective φ always satisfies (FVB), so (FVB) is a separate condition only for other updates. The lemma and the example stay as they are | mathematical correction |
| *GR* 12, 26, 28, 728 and the table of §7.4; *Substratum* 502; book, chapters 7 and 9 | The values a₀ = cH/6 and v⁴ = GM_B cH/6 don't contain the displaced entropy. The de Sitter temperature belongs to the account, not to the values. So a test of the values doesn't test the temperature | explanatory clarification |
| *GR* 674 | "§4.1" is [SM §4.1]. That section adopts the normalized branch and leaves its derivation open. So condition (iv) is met by an adopted branch and isn't "discharged". Condition (iii) is named as assumed | editorial, and a weaker statement |
| *GR* 104 | H-frame is explained where it first appears | editorial |
| *Structure* 450, *SM* 1474, book chapter 14 | H-frame, H-Hawking and local boosts support H-slope. They aren't further requirements, as *GR* 104 already says | explanatory clarification |
| Book, appendices B (220) and C (234) | Two temperatures are matched, T_cl and T_Q = ħ/(k_B τ_K), not a period and a temperature | explanatory clarification |
| Book, appendix B 210 | The equality of the two temperatures needs H-slope on one side, and H-count with the symmetric rate ratio on the other. The text had said that a difference would be a logical contradiction | explanatory clarification, and a weaker statement |
| Book, appendices B 220 and C 232 to 238 | Geometry fixes the Euclidean period. That the emergent state is KMS with this period needs the H-Hawking conditions and H-spectrum | explanatory clarification, and a weaker statement |
| *GR* 56, 488, 536, 556 | One value, Ω_m = 0.315, in the text; see section 3 | numerical consistency |

Records 07 and 08 now say that their changes are on main.

# 2. What doesn't change

No formula, prediction or premise changes. ħ, the cell size and the 1/4 don't depend on Ω_m and stay conditional. Four statements become weaker: condition (iv) isn't called discharged, condition (iii) is named as an assumption, the equality of the temperatures rests on named conditions, and the KMS property isn't called geometric. Nothing is promoted.

# 3. Ω_m = 0.315

The owner chose one rounded value for the text on 27 December 2026. Lines of *GR* that are closed to AI readers were not checked for it. Three numbers change:

| Line of *GR* | Before | After |
|---|---|---|
| 56, 488 | 0.775 (Ω_m = 0.30, not named) | 0.764 |
| 56 | a 22% effect | a 24% effect |
| 556 | 1/560 | 1/570 |

**The rounded 0.315 isn't the input of the registered redshift test.** That test takes 0.3153 exactly. Line 536 now says so. Its results aren't touched and nothing was run again. With 0.3153 the three numbers above round to the same values. The versions that were put to the owner are in [OMEGA-M.md](OMEGA-M.md).

# 4. Assessment and review

The author's assessment was fixed first ([AUTHOR.md](R/AUTHOR.md), SHA-256 `2036f15e7715cfd5c65640684ae0a1a8e788b7c3824273c2ff57d154f9f5b9ce`). A fresh reader (D) got the original passages and a [neutral brief](R/BRIEF.md) that named no fault. D's return ([ASSESSMENT.md](R/ASSESSMENT.md), SHA-256 `fee480cfc81ae629e7e0a6c3c32f375945e4cf196ab4a17d18c8d91ed0b15ddf`) agrees on all seven points of the author. From D come the heat input in chapter 9 and the words on condition (iii).

**Review of the draft.** D required two corrections ([REVIEW.md](R/REVIEW.md)), both made: two neighbouring sentences ("this law" in the abstract of *GR*, "They" in *SM* 1474) had lost what they referred to. D's four optional suggestions are made too. D couldn't check the word "assumed" for the deep-regime law, because Step 3 of §7.3 wasn't among the passages; *GR* itself says "the assumed displacement law" there. D confirmed that no premise is added and no formula or number changes. D did not read the text again after these changes, which use D's own wording.

**Second step.** After D's review the owner chose the value of Ω_m and authorized the correction of two overstatements that D had found (lines 210 and 220 of appendix B, 232 to 238 of appendix C). The author's assessment of them was fixed first ([AUTHOR-2.md](R/AUTHOR-2.md), SHA-256 `6e8a21046e8c4896f74efe9422613de934ee4115be8e89a0d28df9edc27a6865`).

**Final review of the wording.** A second fresh reader (E) got all changes and the final passages with a [neutral brief](R/BRIEF-FINAL.md), before E knew any assessment. E recomputed the numbers and required one correction ([REVIEW-FINAL.md](R/REVIEW-FINAL.md)): the new text of appendix B 210 had credited H-slope with the slope on the classical side, which needs H-count and the symmetric rate ratio. E's exact text is used. Three optional suggestions are made too: the later sentence of appendix B 210, a more exact mention of the deep-regime law, and the words on the primary input 0.3153. E then checked the changed sentences again and accepted the whole set: "Nothing further is required." A fourth suggestion (appendix C 245) is outside the authorization and is listed in section 5.

Author and readers belong to one AI family. This is not outside confirmation.

# 5. Found by the readers and not changed

These go beyond the authorization.

| Place | Point | Kind | Issue |
|---|---|---|---|
| *GR* 132 and every later "H-BD and (FVB)" | (FVB) could be left out where φ is a bijection | optional simplification | #1067 |
| Book, appendix C 245 | "ensures the result is robust" is stronger than *GR* §8.5, which supports robustness under the H-Hawking conditions | explanatory clarification | #1067 |
| *GR* 674 | Deriving condition (iv), and whether (iii) holds | unresolved scientific obligation | #1068 |

# 6. Checks

Passed on the final text: history narration, repeated paragraphs, withdrawn claims, stale builds, placement of files, the audit census, the kernel text guard, and the builds of *GR*, *SM*, *Structure*, *Substratum* and the book. No guard and no census entry is changed. `sc42-integration-result.json` in the Bell audit was regenerated with its own tool, because it quotes the beginning of every changed book line; its verdict stays "PASS". No proof system was run: the one mathematical statement added follows in one line from the definition of (FVB), and the kernel result named in *GR* 142 already includes that the example isn't injective.
