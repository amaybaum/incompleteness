# Handover receipt and disposition of #2076

**Taken over:** the completed non-blind workstream on persistent resolution (#2076, issue #2067, branch `research/persistent-resolution-2067`). Takeover recorded on #2076 on 28 December 2026 (comment 8145970112). Branch and commit are unchanged.

| Item | Result |
|---|---|
| Commit | `2afbd48a2abc3b5b814fae28e96696e48fe7817a`, as designated |
| Tree | `7e6a5a0b8d990a7f2aac745532cf5aee114e68fc`, as designated |
| Content | 79 new files in one folder, 11,087 lines; no existing file is touched |
| Fits main | yes, no conflict with `main` or with the proposed release commit |
| Automatic checks at the commit | 26 passed, 2 skipped (run 52256677119). They don't run this workstream's own programs |
| Rerun here | all 22 Lean files compile, no gaps, only the three standard axioms; all 16 programs end without error (about 27 s, not charged to the science budget) |
| Not received | four private files named in the assignment. What is written about them is a reconstruction, not an authentication |

## Reliability by part
- **Record and return (`recording/`).** Bounds on correlations of separable pairs, the exact return from outside, the timing table: proved on paper with Lean for the finite parts, read by two critics and one fresh reader. The present round used two of these results and found no error in them.
- **Renewal and wave rule (`renewal/`).** Return time, growing-window bound, adaptive sampling, countable-encoding obstruction: paper proofs, criticised and read. `CUTOFF.md` was written after the independent reviews, and says so in its first paragraph. On taking over I checked its first section, the necessary bound, line by line: it is right. The construction that reaches the bound (sections 2 to 6) has only been checked by its author and by the exact program `cutoff.py`, which runs without error.
- **Clocks and prefixes (`wp2/`, first files).** Criticised in the non-blind study. The first twelve files ask for an outside reading.
- **Lean** covers finite and algebraic steps. Probability and physical arguments are on paper.

## How it fits the reconstruction
- The results concern signals and access to them, not the state space of a cell. They don't supply any of the six conditions of the reconstruction. On an unbounded range, persistent resolution even contradicts finitely many numbers per cell.
- It supplies the picture of concealment and return under one law, and the bounds used to test links.

## Open obligations
1. An independent reading of sections 2 to 6 of `CUTOFF.md` (the construction that reaches the bound).
2. The criterion for a bounded domain with several draws at once; the best general simulator constant (between 0.5 and 0.536).
3. Loader, reader, intervention and renewal together under one law. The present round answers this for a different rule (`AUTONOMY.md` in the folder of issue #2086); for the additive wave rule it is impossible without outside help.
4. Lean files stand outside the automatic checks. They need a stated way to rerun them (the replay guide has one).

## Recommendation
**Preserve by an ordinary merge, as records, after one step:** bring the branch up to date with `main`, because `main` accepts only up-to-date branches. That gives a new commit with the same 79 files, which needs separate approval. There is no scientific objection to preserving it. The unread part is marked as such in the file itself. A merge would adopt nothing.
