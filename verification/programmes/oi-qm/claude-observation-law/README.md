# Is there one microscopic law for lasting objects, waves and observers? Independent round of 29 December 2026

Research record for issue #2099. A draft, not for merging. The answer, the comparison table and the open decisions are in [`DECISION-PACKAGE.md`](DECISION-PACKAGE.md).

**Status.** AI investigators, AI critics and Lean. No human specialist has reviewed anything here. OI's papers don't contain any of the new laws below, and no premise of OI is changed.

## How the round was run

1. Five investigators worked separately on five questions. None saw another's work, a proposed solution, or the coordinator's register of open questions. Each wrote down predictions before computing.
2. Their first returns were frozen with digests (`first-returns/RETURNS.txt`) before anyone compared them. They are kept unchanged, including their errors.
3. Critics who had seen only the statements wrote their own proofs or counterexamples first, and only then opened the returns.
4. Then two connectors compared the results with the larger goals, three investigators got further tasks, and the coordinator added the theorem on slow bodies and the supply theorems.

**Where a critic and a return disagree, the critic's correction applies.** The decision package uses the corrected statements.

## Contents

| Folder or file | Content |
|---|---|
| `first-returns/` | I1 binding and motion, I2 formation of recorders, I3 waves and energy, I4 recoverable past, I5 what is necessary; with digests |
| `criticism/` | K1 on I4, I5, I2, the supply theorems, the quantum connector and the two short-range laws; K2 on I3, I1, the gravity connector and the turn-back law; C1 on the separate manuscript draft; `final-reading/`, a fresh reader's 36 findings on the decision package and the release notes, all applied |
| `connection/` | the results compared with quantum theory and measurement, and with gravity and matter |
| `depth/moving-object/` | search that led to the turn-back law |
| `depth/short-range/` | the swap law and the drop law (work directed by the coordinator, not blind) |
| `depth/recorder-in-gas/` | limits of a reusable recorder in a warm medium |
| `depth/standing-supply/` | which starts keep a half-known supply |
| `depth/lean/` | Lean files, see below |
| `OPEN-ITEMS.csv` | all 265 open issues and draft pull requests with a disposition |

## Lean files

| File | Statement |
|---|---|
| `depth/lean/TurnBack.lean` | the turn-back law is reversible, keeps the sum of squares, and has a body that moves one cell every three ticks for ever, for every d ≥ 2 |
| `depth/lean/NoSlowBody.lean` | cells that act only on their own content allow no slow body of bounded size, if they keep mass, current and square energy exactly, or energy and momentum exactly |
| `depth/lean/Supply.lean` | the half-known supply under the released rule: a finite test, existence for every prime q, the example for q = 2, and the loss of supply for one start (`LEAN.md` lists what is stated) |
| `first-returns/I1/`, `I2/`, `I4/` | files of the first returns |

They need Lean 4.33.0 and Mathlib v4.33.0. Continuous integration doesn't build them. Each prints its axioms: only `propext`, `Classical.choice` and `Quot.sound`. `Supply.lean` imports `OIBridge.BasicRuleFronts`, which is in the manuscript draft #2102.

## Digests of the first returns

| Return | Frozen (UTC) | Files | Digest |
|---|---|---|---|
| I1 | 2026-12-29T06:31:47Z | 44 | `0b6d3758bb5d56378535d60d6cb56166224b3e5bb1ea80f7b531ef44767f5cda` |
| I2 | 2026-12-29T06:31:03Z | 48 | `988b8ae32cc293b48a4b8b5db75cbfdf3d52c2c2a76664bda3707f7b941e222c` |
| I3 | 2026-12-29T06:24:43Z | 30 | `495aa9a18441087ba738874cbf6b74239f92379f30de177ed23f16649cf80691` |
| I4 | 2026-12-29T06:17:36Z | 17 | `58877c8cfb6db76ea3eed14df87021efdf7c9177a922105736aa6390ef782c44` |
| I5 | 2026-12-29T06:19:30Z | 17 | `02c178094528aa77f78207d7d6491c8c32968d02c6c062d3e4b87d4ce4a713dd` |

Each digest is the SHA-256 of the list `first-returns/I?.sha256`, which holds one SHA-256 per file. To check: `cd first-returns/I1 && sha256sum -c ../I1.sha256`.
