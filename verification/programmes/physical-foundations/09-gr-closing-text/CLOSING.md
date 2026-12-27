# The remaining small text corrections in *GR*, its companions and the book

**Goal link:** [#1067](https://github.com/amaybaum/incompleteness/issues/1067), [#1068](https://github.com/amaybaum/incompleteness/issues/1068). Branch `revision/gr-closing-1067-20261227`, based on main at `fd12f9fd654b5f058d2cf5cc433230a27fefd774`.

**Standing.** Prepared with the owner's authorization of 27 December 2026. The merge is a separate decision. Author and reader belong to one AI family; there is no outside confirmation.

# 1. What changes

**17 changes:** 9 in *GR*, one each in *SM*, *Structure* and *Substratum*, 5 in the book. All before and after: [CHANGES.md](CHANGES.md).

| Place | Point | Kind |
|---|---|---|
| *GR* 142 | The example that part (b) can fail isn't injective. A bijective φ always satisfies (FVB), so (FVB) is a separate condition only for other updates. The lemma and the example stay as they are | mathematical correction |
| *GR* 12, 26, 28, 728 and the table of §7.4; *Substratum* 502; book, chapters 7 and 9 | The values a₀ = cH/6 and v⁴ = GM_B cH/6 don't contain the displaced entropy. The de Sitter temperature belongs to the account, not to the values. So a test of the values doesn't test the temperature | explanatory clarification |
| *GR* 674 | "§4.1" is [SM §4.1]. That section adopts the normalized branch and leaves its derivation open. So condition (iv) is met by an adopted branch and isn't "discharged". Condition (iii) is named as assumed | editorial, and a weaker statement |
| *GR* 104 | H-frame is explained where it first appears | editorial |
| *Structure* 450, *SM* 1474, book chapter 14 | H-frame, H-Hawking and local boosts support H-slope. They aren't further requirements, as *GR* 104 already says | explanatory clarification |
| Book, appendices B (220) and C (234) | Two temperatures are matched, T_cl and T_Q = ħ/(k_B τ_K), not a period and a temperature | explanatory clarification |

Records 07 and 08 now say that their changes are on main.

# 2. What doesn't change

No formula, number, prediction or premise changes. ħ and the 1/4 stay conditional. Two statements become weaker: condition (iv) is no longer called discharged, and condition (iii) is named as an assumption. Nothing is promoted.

# 3. Ω_m: a decision for the owner

*GR* uses 0.30 in lines 56, 488 and 556 and 0.315 elsewhere. The text isn't changed. [OMEGA-M.md](OMEGA-M.md) gives both versions with everything that depends on them.

# 4. Assessment and review

The author's assessment was fixed first ([AUTHOR.md](R/AUTHOR.md), SHA-256 `2036f15e7715cfd5c65640684ae0a1a8e788b7c3824273c2ff57d154f9f5b9ce`). A fresh reader (D) got the original passages and a [neutral brief](R/BRIEF.md) that named no fault. D's return ([ASSESSMENT.md](R/ASSESSMENT.md), SHA-256 `fee480cfc81ae629e7e0a6c3c32f375945e4cf196ab4a17d18c8d91ed0b15ddf`) agrees on all seven points of the author. From D come the heat input in chapter 9 and the words on condition (iii).

**Review of the draft.** D required two corrections ([REVIEW.md](R/REVIEW.md)), both made: two neighbouring sentences ("this law" in the abstract of *GR*, "They" in *SM* 1474) had lost what they referred to. D's four optional suggestions are made too. D couldn't check the word "assumed" for the deep-regime law, because Step 3 of §7.3 wasn't among the passages; *GR* itself says "the assumed displacement law" there. D confirmed that no premise is added and no formula or number changes. D did not read the text again after these changes, which use D's own wording.

# 5. Found by the reader and not changed

These go beyond the authorization.

| Place | Point | Kind | Issue |
|---|---|---|---|
| *GR* 132 and every later "H-BD and (FVB)" | (FVB) could be left out where φ is a bijection | optional simplification | #1067 |
| Book, appendix B 210 | It says that two descriptions "cannot assign different temperatures without logical contradiction". That they describe the same transitions is assumed in H-slope, so this is too strong | explanatory clarification | #1067 |
| Book, appendices B 220 and C 232 to 237 | Geometry fixes the Euclidean period. That the emergent state is KMS with this period needs H-Hawking and H-spectrum. The text calls the KMS periodicity itself geometric | explanatory clarification | #1067 |
| *GR* 674 | Deriving condition (iv), and whether (iii) holds | unresolved scientific obligation | #1068 |

# 6. Checks

Passed on the final text: history narration, repeated paragraphs, withdrawn claims, stale builds, placement of files, the audit census, the kernel text guard, and the builds of *GR*, *SM*, *Structure*, *Substratum* and the book. No guard and no census entry is changed. `sc42-integration-result.json` in the Bell audit was regenerated with its own tool, because it quotes the beginning of every changed book line; its verdict stays "PASS". No proof system was run: the one mathematical statement added follows in one line from the definition of (FVB), and the kernel result named in *GR* 142 already includes that the example isn't injective.
