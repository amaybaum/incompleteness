# Clean memory in, used cells out

**Start with [`REPORT.md`](REPORT.md).** Sources: [`LITERATURE.md`](LITERATURE.md).

WIP / UNVERIFIED. Research draft, not for merging. Investigators are AI participants; no human specialist has reviewed this. Plan: [`PLAN.md`](PLAN.md). Issue: #2104. Builds on #2108.

`record/MAIN/NOTE.md` is the coordinator's sealed note; its checksum `SEALED-NOTE.sha` was published before the first returns. `REPORT.md` in each folder of `record/` is a first, independent return; `REPORT-2` and later were written after seeing other returns. `record/MAIN/STORE.md` is the coordinator's own point 4, written before the first returns. Local paths are replaced by `$ROUND` and `$BASE`.

| Folder | Point |
|---|---|
| `REUSE` | way out for used cells, constructor; masked return; everything joined in a finite world |
| `OPP` | way out, adversary; attack on the coordinator's stores; what can be proved about simple stores |
| `BUILD` | one local law in three dimensions; check of ratio 1; answer to the critic |
| `CRIT` | least ratio of hidden to accessible memory (as investigator); then critic of the others |
| `LEAN` | existence of good stirring (`Whole.lean`); ratio 1 is enough (`Ratio.lean`); explicit store (`Explicit.lean`) |
| `MAIN` | coordinator: sealed note, stores, necessity of ratio 1 (`NEED.md`, with the critic's corrections; `Need.lean`), explicit store (`STORE-2.md`, proved in `LEAN/Explicit.lean`), re-runs of Lean |

`STORE.md` states the gain "*N* hidden against *N*²/25 accessible". `CRIT/REPORT-2.md` shows that this holds only with an endless inflow of unpredictable digits.
