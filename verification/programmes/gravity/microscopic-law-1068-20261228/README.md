# Microscopic laws and light-like waves: research record

**Status.** Research record on a draft branch. Not merged, and not an established claim (§A.46). No human specialist has examined it. Authors, critics and fact checkers were AI agents under one coordinator.

**Question (§A.47).** The gravity programme next door (`../reconstruction-1068-20261228/`) found that OI's basic rule doesn't show observers the waves that light and gravity would need. Can special starts, other observers or another microscopic law supply them?

**Answer.** We found no way to derive light-like waves from OI's present principles. Nothing here proves that there is none. The best candidate is a non-linear law on angles with an exact local energy. It has no exact local momentum in space, so it doesn't supply an exact source for gravity. It would need new assumptions, and its waves are still a kind of sound. **It isn't recommended as a replacement for the basic rule.**

## Contents

| Path | Content |
|---|---|
| `COMPATIBILITY-CHECK.md` | Result of the third step: what the angle law would mean for OI's results and for gravity. Governs where files differ |
| `FOLLOW-UP-ROUND.md` | Result of the second round: other laws, calm states |
| `DECISION-ROUND.md` | Result of the first round: special starts, other observers, other laws |
| `EVIDENCE.md` | For each main claim: source, check, Lean theorem |
| `lean/` | 8 Lean files |
| `evidence/decision/` | Investigators `S1` to `S3`, their critics `K1` to `K3`, Lean author `L`, notes on the literature |
| `evidence/follow-up/` | Investigators `F1` to `F4`, their critics `KF1` to `KF4`, Lean author `L`, the coordinator's test `MAIN` |
| `evidence/compatibility/` | Investigators `A` (gains) and `B` (losses), their critics `KA` and `KB`, the coordinator's tests `MAIN` |
| `SHEET-*.md` in the folders | Questions and predictions written down before a calculation |
| `seals.txt`, `ledger.txt` | Checksums of these sheets, and processor time of each metered run, failed runs included |

The files in `evidence/` are working papers, kept as written. Several statements in them were later corrected. **Where an investigator and the critic differ, the critic and the three reports apply.** Where the first two reports speak of the angle law's exact "momentum", they mean a quantity that prevents friction, not momentum in space. In particular, `F4` counts digits wrongly, and `KF4` corrects this.

## Verification

| Layer | State |
|---|---|
| Lean | 8 files compiled without `sorry` by their author, with the axioms `propext`, `Classical.choice` and `Quot.sound` only. The coordinator compiled 7 of them again. For `LinearLawsSlide`, that second run hit its time limit without a result. Not built by CI |
| Paper proofs | Read by a second AI reader where the reports say "paper". No human review |
| Computations | Simulations and exact calculations as stated in each report. The main ones were repeated by a critic with a separate program |

**To compile the Lean files,** use Lean 4.33.0 and the Mathlib version of `verification/lean-mathlib`. `AngleLaw`, `AngleLawMeasure`, `FiniteFreeze` and `LinearLawsSlide` import only Mathlib. The other four also need `BasicRuleForgets.lean` from `../reconstruction-1068-20261228/lean/`. Compile with `-o`, in this order: `BasicRuleForgets`, `BasicRuleIndependence`, `TwoObservers`, `SpreadsForever`, `RandomStarts`. One log is in `lean/logs/`. For the other files, the ledgers record the successful runs (`rc=0`) of the author (`L`) and the coordinator (`MAIN`).

**Verification gaps and what would close them.** Human review of the Lean statements and of the paper proofs. A build by CI. An independent rerun of the simulations. Accountable issue: #1068. This list authorizes no work.

## Limits of this copy

- **Left out:** task sheets, copies of published papers, compiled files, raw data (`.bin`), and a packet for outside reviewers on the first theorem. Some programs expect data that another program in the same folder writes.
- **Changed:** local paths, in `evidence/follow-up/F1/calc2.py` and in both `seals.txt` files. In five programs, spaces were added around the matrix sign `@`: `decision/K2/b.py`, `follow-up/F3/fit.py`, `follow-up/KF3/eq.py`, `follow-up/KF4/an.py` and `follow-up/KF4/lin.py`. The same holds for some programs in `compatibility/`. The parsed programs are identical.
- **Checksums:** every kept sheet matches its entry. `SHEET-1.md` in `follow-up/L` was sealed twice within one second, and the kept version matches the second entry.

## Authority

- The owner approved the decision round, the follow-up round and this publication in the working session on 28 December 2026. The decision is recorded on #2095. The owner approved the compatibility check and its publication on 28 and 29 December 2026.
- Not authorized: merging, adopting or changing a premise, and changing the manuscripts.
