# Verdict 6: last check (critic K, 28 December 2026)
**The headline may be used, after one change (M1).** My K/G5.lean compiles against the final files: headline with its conclusion written out, for both versions, and one model meeting all hypotheses. Only the three standard axioms.

1. **Files: clean.** No `sorry`, `axiom`, `native_decide`, `unsafe` or `admit`. `allowUnsafeReducibility` (seven times, always for local unfolding of `Tree.sys`) is harmless: it guides the search, and the kernel still checks every proof.
2. **Statements: unchanged.** Definitions in CellsLinks equal the version sealed after Gate 1; only proved lemmas were added below them. Main theorems and `AreBits` are word for word those of Verdict 4.
3. **Wording.**
   - **M1, must change.** Account summary, "states never told apart in this way are the same" hides the strong assumption. Write: "states that single-cell readings never tell apart, whatever is done first, are the same".
   - LEAN.md, "All new definitions": `AreBits`, the meaning of the conclusion, is in CellsTwo and came later. Say so.
   - Account §3, part 3 with "nothing covert" has no theorem of its own in the six files. It follows in two lines (`notes_covert` in K/G5.lean). Mention it.
   - Section 11 and the rest of LEAN.md: allowed.
4. **"Nothing covert": WHY is right.** It is a claim about linked cells that no free cell can test. Add: "with three numbers it gives the conclusion almost at once".

Not done: I didn't recompile the six files, or re-read their proofs or the earlier rounds.
