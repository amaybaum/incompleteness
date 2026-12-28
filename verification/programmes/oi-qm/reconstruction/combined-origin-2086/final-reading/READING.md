# Fresh final reading

**Verdict.** I followed all eleven steps of the proof and found no error. The README states several things more strongly than the files, and its short wording of conditions 1 and 5 lets in rivals that the package itself describes. Repair rows 1–7 before any decision.

## Corrections, most important first

| # | File | Sentence | What is wrong | Replacement |
|---|---|---|---|---|
| 1 | README | "A fully known cell has no memory: it can be exchanged for a fresh one, and nobody ever notices." | "Fully known" isn't explained; read naturally, three-level quantum systems survive. `INTEGRATION.md` wants this same wording repaired in the Introduction. | "A cell in any state on the boundary of its possible states (*fully known*) has no memory: it can be exchanged for a fresh one in that state, and nobody ever notices." |
| 2 | README | "The recorder can also be set, by some other start, to record nothing." | Without "other than the two answer states", cells with 5, 7, 9… numbers survive (RESULTS 1). | "From some boundary start, other than the two states of condition 2, the recorder records nothing." |
| 3 | NEXT | "a reason counts only if it is stated without condition 1, quantum chances or amplitudes, and if it fails in the hidden-hand world" | No clear pass or fail. The exchange statement, which REASONS calls circular, passes. The second test is empty: whatever implies condition 1 fails there. | "Success: a premise about the start, or about inside and outside, that implies condition 1 for every boundary state, isn't merely equivalent to it, and uses no quantum chances or amplitudes. Failure: a world that meets the premise but breaks condition 1." |
| 4 | README | "The gap that is left is one statement:" | REASONS also needs every boundary state to be knowable, and covers only states that can be *made*; one author only. | "One main gap is left (one author's proof, further assumptions, only for states observers can make):" |
| 5 | README | "Without it, cells with four, five or more numbers survive (Lean)." | `undoing_is_needed` says nothing of gradual contacts or quiet starts. | "Without it, cells with four or more numbers survive (Lean for the older list of conditions; paper for the five)." |
| 6 | README, RESULTS 3, MAP C | "No world made of separate hidden parts can meet the conditions, if choices are free (Lean)." | `gradual_not_local` assumes the older list (`Common`, `CountAlike`), not `Five`, and finitely many hidden states. | "… (Lean for the older lists and finitely many hidden states; for the five it follows with result 1)." |
| 7 | README | "Links and three numbers come from the way a record begins (Lean)." | In `Five`, "at most three" is a hypothesis (`small`). | "… (Lean: links, and not fewer than three; paper: not more)." |
| 8 | README | "Quantum behaviour is then a property of the start and of what is supplied, not of the law alone." | Shown only for worlds of bits, without Bell values above 2. | "In these worlds of bits, whether knowledge is restricted depends on the start and the supplies, not on the law alone." |
| 9 | README | "later answers must depend on at least 0.19·2ⁿ bits" | Drops WHOLE's conditions. | "if all quantum tests are exact and chosen independently of the whole, later answers must depend on at least about 0.19·2ⁿ bits" |
| 10 | NEXT | "They hold in laboratories" | ASSUMPTIONS calls undoing false for most real apparatus. | "Well-shielded laboratory systems meet them approximately" |
| 11 | README | "Lean proves the whole theorem for cells with at most three numbers." | Lean assumes "linked to nothing", stronger than "nobody notices", and quiet along the whole path. | Add: "There condition 1 reads 'linked to nothing', and the start stays quiet throughout." |
| 12 | README | "Amplitudes, chances and the order of events are put in" | Omits the evenness of w, the very quiet to be explained. | "Amplitudes, chances, evenness of the hidden number, order of events and what counts as a record are put in" |
| 13 | README | "read twice by another author" | Only VERIFY says who the authors are. | Add: "Authors are independent runs of an AI system; no outside specialist took part." |
| 14 | RESULTS 1 | "chances behave as in the frame (`MAP.md`)" | MAP never states the frame, and part B omits "laws fit together". | "(`PROOF.md`)"; add the row to MAP |

**Unclear words.** README: "numbers" needs "(how many numbers fix a cell's state)"; "exact questions", "balanced questions" and "OI" are unexplained. RESULTS lists `notes_of_records` under "any number of numbers", though it assumes three; "complete state" is never defined, yet differs from "sharp" in the rival table. "Round 5", "H-Bell" and HANDOVER's "six conditions" are internal labels.

**Seven answers.** All are given. The third omits the perfect recording contact; the fourth needs row 8.

**Next decision.** Candidate 1 is well chosen, but success would leave the frame unexplained (like cells, finitely many numbers, no usable influence, fitting laws); NEXT should say so.

## First hard step of the proof

None stopped me. The first that needed work is step 3: "It is inner, because the points X^k½(r+Xr) stay away from the boundary." Missing: ½(r+Xr) is inner by step 1; powers of X lie in a compact group that keeps K; r̄ is also these points' mean. A non-specialist will stop earlier, at "Compactness".

## What I couldn't judge

- Whether Lean's `World`, `Unlinked`, `Coherent` and `AreBits` mean what the text says; defined in files I wasn't to open.
- Compilation, programs, literature.
- The error theorem, shared-axis worlds, and the proofs behind WHOLE and REASONS: only statements or sketches here.

## Second look

`five_not_local` states what README 5 and RESULTS 3 claim. **Ready after these repairs; 1 and 2 matter most.**

1. **REASONS**, new passage: "one can make exactly the states of quantum bits." Undoable laws applied to fully known cells give only pure states. → "one can make exactly the pure states of quantum bits, and by mixing them all their states."
2. **REASONS**, last paragraph: "The main one is: *known cells share no memory.*" README and NEXT name a different main gap. → "The first, *known cells share no memory*, has the partial reason given above. The main gap is the second: *if nothing is missing about a whole, nor about one of its cells, nothing is missing about the rest.* Whether the first alone suffices with conditions 2 to 5 is open."
3. **NEXT**: "The third is the exact gap that is left." → "The third is the main gap that is left; a further assumption is needed, and the result covers only what observers can make."
4. **NEXT** and **REASONS**: "it is the only condition about the world" clashes with NEXT's new sentence on the frame. → "of the five, it is the only one about the world".
5. **RESULTS 2**: "A recorder that starts fully known" and "The number of fully known cells". For cells of two bits this means both bits known, not the new definition. → "A recorder that starts with both bits known"; "The number of cells with both bits known".
6. **README**: "about other states" isn't true, since condition 1 covers every boundary state. → delete these words. "Complete states" is unexplained → "complete states (those that aren't mixtures of others)".
7. **NEXT**, failure rule → add: "or a proof that the premise is only condition 1 in other words."
