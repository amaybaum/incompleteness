# Independent result review of #914 collective readout

**Goal link (§A.47).** For P-C and O-INS, determine whether the additive read permits second-order loss at weak positive gain and whether a confined disturbance change can enforce it on all supported holdings of the unchanged majority read.

**Disposition.** Recommend all three finite results for separate owner acceptance. No correction required. The [frozen plan](PLAN.md) and all five accompanying files match draft #1915 at author commit `3308585d6ca35bf4c28482eaf13da1106d9e1092`. The [source](CollectiveReadout.lean) has SHA-256 `7445e3ab68c4f6dfe56427f14f0eaceb07e0ae6e209c2c87f8489f5c630bc90c`.

## Statements and controls

- **Additive bound.** The decoder sees only the complete row. Its optimum is the mean absolute row bias, with ties going to $+1$. Both calibrations use one centered sign table on independent uniform finite factors. The reread keeps the column and refreshes the row. The centered real variation inequality and sign identities give $r\le d=2P(\mathrm{flip})$. Without centering, a constant sign gives $r=1,d=0$. Using a row sign for acquisition and a column sign for both conjugate readings gives the same failure with distinct balanced labels.
- **Quadratic bound.** The proof derives both conditional cancellations and the row–column cross term, then accounts for all three squared norms. Cauchy–Schwarz and the column formula for reread correlation yield $r^2+t\le1$ independently of the linear inequality. A product of fair signs has zero projections and unit remainder energy.
- **Protected holdings.** Both conditioning formulas use prior inputs. The receiver averages over $v,z,k$ and the joint holding over $v,k$. The joint atom has positive mass $1/(|U|^2|V|)$. The converse in `retention_iff` uses constant replacements and concerns actual retention. A certain reversal also has zero absolute loss. All confined functions may use the entire input and kick.
- **Majority application.** For $1\le m<\ell$ and odd total size, the event uses the least nonzero touched margin in magnitude and an exterior margin strictly larger than $m$ in magnitude. Its product mass is positive independently of the replacement. Complementation, the two parity counts and the central binomial recurrence give $0<g=g_+$ and $(\ell+1)g^2\le4$ throughout the event, with keep probability one and zero joint loss. The counts give $1/2$ at $(1,2)$ and $3/4$ at $(2,3)$.

## Strict reproduction and boundary

I verified the project pins, Lean 4.33.0 version record, preserved manifest and all nine package revisions, including Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. One independent replay of the [strict command](BUILD.md) with warnings as errors exited zero. Output matched [LEAN-CHECK.txt](LEAN-CHECK.txt) byte for byte. Each of the 28 exported theorems reports only `propext`, `Classical.choice` and `Quot.sound`. The 567-line module uses targeted imports with no admitted proofs or native shortcuts.

The 12 author calls took 43.676 seconds including preflight and six unsuccessful development checks. The independent replay took 3.618 seconds. The total was 47.294 of 600 seconds over 13 calls with two Lean threads. Observed peak resident use was 2,752,700 KiB against 12 GiB. Review finished within both the 20-minute review allowance and the 120-minute window.

The [collective paper](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7655309811) and [OI-CA-1 §6](https://github.com/amaybaum/incompleteness/issues/1912#issuecomment-7656200520) supply the calibration bridge, weak-average sequence implication and convention counting rare supported holdings. The limiting classification stays on paper. No average loss bound for arbitrary replacements follows. The stock law, raw read, prior access and confinement remain stipulated. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved.

Electronically signed by the independent non-author Workstream B result reviewer · 12 December 2026 UTC
