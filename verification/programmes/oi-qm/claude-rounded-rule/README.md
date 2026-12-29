# Can OI's rounded rule carry matter? Round of 29 December 2026

Research record for issue #2099, on the branch of draft #2103. A draft, not for merging. The result, the decision and the open objections are in [`ASSESSMENT.md`](ASSESSMENT.md).

**Status.** AI investigators and one AI critic. No human specialist and no fresh final reader. No manuscript, premise or release is changed.

## How the round was run

1. The plan, the tasks, the definitions (including "survives a hit") and the decision rules were frozen before the first run (`plan/`, digests in `plan/FROZEN.sha256`).
2. Four investigators worked separately. Two of them wrote separate programs for the same question (B1). None was told an earlier result beyond the task text, a prediction of the coordinator, or a literature conclusion.
3. Each first return was frozen with digests (`digests/`) before the critic or the coordinator compared it with others. The returns are kept unchanged, including their errors.
4. The critic recomputed the central claims with own code. **Where the critic and a return disagree, the critic's correction applies.**
5. The coordinator checked four movers, two clean collisions and the average motion in a warm background with separate code. That last test was designed after the B1 and B2 returns were seen.
6. B2 made a wider search after its return was frozen (`first-returns/B2/follow/`). It corrects two statements of its first report.

## Contents

| Folder | Content |
|---|---|
| `plan/` | plan with literature assessment, common rules, task B1, decision rules, processor-time ledger |
| `first-returns/B1a`, `B1b` | conservation and scale, two separate programs |
| `first-returns/B2` | compact and moving bodies; `follow/` the later, wider search |
| `first-returns/A` | reversible step for three bound particles |
| `criticism/` | reviews `A.md`, `B1.md`, `B2.md` and the check of the assessment `FINAL.md`, with programs |
| `coordinator/` | own checks. `lin.txt` is a void run (its control failed); `lin2.txt` replaces it |
| `digests/` | digests of the returns; `LEFT-OUT.txt` lists files not stored here, with their digests |

## Reading notes

- `first-returns/B2/REPORT.md` calls the diagonal mover the smallest and 0.2 cells per axis and tick the only speed. Both statements are wrong; see `criticism/B2.md` and `first-returns/B2/follow/FOLLOW.md`.
- `first-returns/B1a/REPORT.md` says that life grows only with the amplitude. It also grows with the number of wavelengths in the box and depends on the direction; see `criticism/B1.md`.
- The step table of A isn't stored. `repair.py` and then `table.py` regenerate it with the digest given in `digests/LEFT-OUT.txt` (checked).
- Compiled programs and binary data aren't stored. The C sources are.
- In `first-returns/B2/sat.sh` and `criticism/FINAL.md` only a local folder path was shortened. The digest of the original is listed in `digests/LEFT-OUT.txt`.
