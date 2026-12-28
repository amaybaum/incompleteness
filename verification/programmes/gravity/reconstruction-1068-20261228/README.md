# Gravity programme of #1068: research record

**Status.** Research record on a draft branch. Not merged, and not an established claim (§A.46). No human specialist has examined it. Authors, critics and second readers were AI agents under one coordinator.

**Question (§A.47).** Which parts of gravity follow from OI, and which additional structure is needed?

**Answer.** OI doesn't derive gravity at release 3.2.3, and this programme found no derivation. Nothing here proves that it can't. Start with `REPORT.md`.

## Contents

| Path | Content |
|---|---|
| `REPORT.md` | Consolidated assessment. It governs wherever an earlier file says something else |
| `EVIDENCE.md` | For each claim: source, outside check, Lean file |
| `lean/` | 23 Lean files; in `lean/logs/`, the output of one clean run |
| `evidence/A` to `evidence/E`, `evidence/N` | First reports of the six streams, written independently |
| `evidence/D1` to `evidence/D22` | Follow-up investigations |
| `evidence/C1` to `evidence/C14` | Second checks |
| `evidence/R1` to `evidence/R11` | Reviews of formal statements, and other readings |
| `evidence/K1`, `evidence/K2` | The two critics |
| `evidence/L1`, `evidence/L2` | Reports of the two Lean authors, and their reviews of each other |
| `evidence/FR` | The two readings by the final reader |
| `evidence/sealed/`, `SEALED.txt` in the folders | Checksums taken before results were shared or programs were run |
| `evidence/ledger.txt` | Processor time of each metered run |

The files in `evidence/` are working papers, kept as written, apart from the small changes listed below. Many statements in them were later corrected. Section 6 of the report lists the main corrections.

**One naming error runs through the working papers.** Until the final reading, they call the one-third rule "OI's selected rule". The SM paper selects the basic rule, with factor 1 and counting modulo q. The report uses the correct names.

## Verification

| Layer | State |
|---|---|
| Lean | 23 files compiled without `sorry`, with the axioms `propext`, `Classical.choice` and `Quot.sound` only. Not built by CI. Non-authors compared the statements with the text |
| Paper proofs | Read by at least one AI critic where the report says "checked proof". No human review |
| Computations | Floating-point or exact, as stated in each report. Not rerun outside this programme |

**To compile the Lean files,** use Lean 4.33.0 and the Mathlib version of `verification/lean-mathlib`. Files that import only Mathlib compile singly with `lake env lean <file>`. The others need their imports compiled first with `-o`, in this order: `Theorem1`, `Theorem1Time`, `Theorem1ModCore`, `Theorem1ModWraps`, `Theorem1Mod`, `Theorem1ModTorus`, `Theorem1AnyWindow`, `Theorem1Basic`.

**Verification gaps and what would close them.** Human review of theorems 4.1, 4.3, 4.5, 4.12 and 4.13 with their Lean files. An independent rerun of the computations that the report uses. A Lean proof of the last step of 4.13. Accountable issue: #1068. This list authorizes no work.

## Limits of this copy

- **Left out:** task sheets, copies of published papers and literature, compiled files, and raw simulation data (`.raw`, `.bin`). Programs that read raw data need the data generated first.
- **Changed:** in five files, a local folder path was replaced by a relative one: `evidence/C10/c.py`, `evidence/C10/c2.py`, `evidence/D2/w5test.out`, `evidence/D11/fit1.txt` and `evidence/K2/j.sh`.
- **Spacing only:** in 13 programs, spaces were added around the matrix sign `@`, because an automatic scan reads it as part of an e-mail address. The parsed programs are identical. The originals are in commit `a08c1612a9c26b51dd6f9387f157540316d8f9da`. The checksum lists in `evidence/C1`, `C4`, `D8` and `D10` refer to them. The programs: `C1/c1.py`, `C4/a.py`, `C7/c7.py`, `D8/w6c.py`, `D10/lin.py`, `D11/diag.py`, `D11/prep18.py`, `K1/k2.py`, `K1/k16.py`, `K1/k18.py`, `K2/l1.py`, `K2/m1.py`, `K2/n1.py`.
- References to `lib/` and `RERUN/` in the working papers mean the published papers at release 3.2.3 and the folder `lean/`.

## Authority

- The programme was authorized on [#1068](https://github.com/amaybaum/incompleteness/issues/1068#issuecomment-8155308859) on 28 December 2026. Plan: SHA-256 `1ab5efff280efe72e7668599b316d691776d23d39f191514f3330d4be3ecca56`. The round is complete.
- The owner's publication hold was released on 28 December 2026. The decision is recorded on #2095.
- Not authorized: merging, adopting or changing a premise, and changing the manuscripts.
