# Observer formation, transmission and microscopic law selection

**Draft comparison evidence for #1062 · 28 December 2026 · independent verification pending**

Can a site in a random world become a reusable recorder, and what must the update rule already supply? The examples separate three questions. A rule may support observation without being uniquely selected by it. A pattern may transmit a distinction even when a single altered input is suppressed. A population of recorders may form spontaneously even when the law explicitly implements recording.

## Reading order

**29 December reusable receiver supplement.** [The same cube can act repeatedly](reuse/REPORT.md) when the two sources supply matching bits on a schedule. A changed input pattern restores all 96 protected sites every five ticks. Conflicting copies can cut the channel. Compare [one-use fault rejection](selector/REPORT.md) with [the reuse checks](reuse/README.md). Run `sh reuse/replay.sh` from this directory.

**29 December physical selector supplement.** [One cube can act on the intact input](selector/REPORT.md) after a single check-site flip. The timed experiment isolates the stored fault pattern and needs a scheduled write. Its final state repairs single-site damage but isolates the output. Run `sh selector/replay.sh` for the [checks](selector/README.md).

**29 December independent paths supplement.** [The path and encoding study](paths/REPORT.md) shows how a retreating end writes a permanent bit every nine ticks. Two live paths tolerate one physical flip with a supplied decoder. Two finished records can be ambiguous. Three suffice with a supplied majority vote. Run `sh paths/replay.sh` for the [checks](paths/README.md).

**29 December junction supplement.** [The 5 × 5 study](junction/REPORT.md) gives an explicit decoder for two messages, eight entrance faults that erase the second message and a limit on exact feeding for any finite length. The alternative encoding census assumes a common last slice. Run `sh junction/replay.sh` for the [checks](junction/README.md).

**29 December receiver supplement.** [A finite receiver](receiver/REPORT.md) uses stored information to control a later firing. All single-site faults in the settled record heal, but the entrance closes. Check the difference between failure of exact matching and a permanent cut. Run `sh receiver/replay.sh` here for the [receiver checks](receiver/README.md).

**29 December supplement.** [Finite-width transport](channel/REPORT.md) adds a separate tetrahedral comparison. Its [standalone checks](channel/README.md) require a C++17 compiler. Run `sh channel/replay.sh` and `python3 channel/three.py` here in addition to the original seven controls. A continuing stream does not by itself supply a working physical receiver.

| Study and source | Main comparison | Primary verification target |
| --- | --- | --- |
| [Law selection](law-study/REPORT.md) | Four inequivalent cubic laws, an indistinguishable pair on a line, and the effect of additional access | Check the first-return distributions, the one-site intervention boundary and the exceptional four-symbol alphabet. |
| [Transmission](transmission/REPORT.md) | Nonlinear cubic waves, a reversible random-input recorder and a four-symbol construction | Separate a controlled message from a causal response. Reconstruct the four-control threshold with fixed control locations and no other observation port. |
| [Emergence](emergence/REPORT.md) | A three-bit update, two protected implementations and a lower bound on reach | Check the conditioning at activation and the exact repair assumptions. Try to defeat the second implementation by corrupting a physical site shared by several logical groups. |

The original order is logical, not a chain of premises. Symbols and models are defined separately in each report. Start with [emergence](emergence/REPORT.md) for the direct question of #1062.

## Interpretation

The minimal observer is a finite readout with a physical record that can affect a later event. The formation model builds the register states and feedback into the law. The protected versions also supply a redundant encoding and voting. The locations and times of activation emerge from the initial conditions. The mechanism that makes this possible still requires a physical explanation.

The first capture after a new isolated birth is predictable. The fresh-bit count begins with later captures. A paired change of a complete encoded bit demonstrates a causal effect against matched backgrounds. It does not give a decoder for unknown backgrounds. The minimum reach of two concerns **exact correction of every isolated site error, everywhere, in one update after a fixed finite startup**. It imposes no such minimum on ordinary observation or on slower local repair.

These are constructed alternatives. The record leaves the native emergence question, O-REC, A5 selection and quantum reconstruction open. It changes no framework premise. The baseline is release 3.2.3, commit `f6541a73076f614eb961ff7fe64ded64bddf98e0`, particularly Main sections 1.2-1.3 and SM section 4.1.

## Reproduce the finite checks

From this directory on Linux with Python 3.10 or later, NumPy, a POSIX shell, sha256sum and diff, run

```sh
sh replay.sh
```

The recorded replay used Python 3.12.16 and NumPy 2.3.5. The first two studies use only the Python standard library. The script checks the manifest, runs seven programs in their own study directories with assertions enabled, and compares their deterministic outputs byte for byte. It needs no network, manuscript build or PDF package. A success ends with seven matched outputs. To isolate a discrepancy, run the indicated program with Python from its own directory and compare against the corresponding file.

| Directory | Program | Expected output and control |
| --- | --- | --- |
| law-study | check.py | [results.txt](law-study/results.txt), including the corrected return distances and cyclic sections |
| transmission | checks.py | [results.txt](transmission/results.txt), including the input sensitivity table and repeated-trial probabilities |
| emergence | verify.py | [v.txt](emergence/v.txt), local equations, coverage counts and periodic simulations |
| emergence | physical.py | [p.txt](emergence/p.txt), voting geometry, corruption and overload |
| emergence | scalar.py | [s.txt](emergence/s.txt), 20 explicit starting patches and the two surviving constant tables |
| emergence | controls.py | [c.txt](emergence/c.txt), phase, majority and noise controls |
| emergence | travel.py | [t.txt](emergence/t.txt), causal fronts and [three cross-sections](emergence/slices.txt) |

## What still needs verification

**Goal link.** For #1973 M1 and M4, test which physical capabilities are derived and which are specified in advance. #1062 remains accountable for this comparison. The finite programs and the written arguments have different scopes. A matching replay checks implementation consistency. It cannot establish the infinite-time statements. No proof-assistant certification or independent scientific review is claimed.

For an independent check, first fix a derivation using the definitions in each report before inspecting the corresponding implementation. Record the tested commit, assumptions, failed controls and any counterexample. The priorities are the following.

1. Derive the triangular independence and first-return channel on the line and ring. Treat wraparound, the two-site ring and within-tick access separately.
2. Rebuild the signed-axis argument and distinguish arbitrary completions from independent uniform completions. Test loss of the prepared travelling pattern.
3. Prove freshness conditional on the local past, including the random time of activation. Check that no step conditions on current neighbouring registers when counting fresh field words.
4. Audit both the confinement proof and the attaining construction. Check whole-site damage, initialization and both time subsequences. Search for failures if repair is delayed or only selected records are protected.
5. For a stronger formation test, remove assigned recorder states and voting slots. Compare against a clock, an isolated frozen block and pure transport. This is a suggested verification direction only.

## Provenance and limits

This is a separate preservation of one conversation's studies. Earlier summaries were known. Neither ongoing team supplied new results or reviewed this record. Keep it outside independent first attempts. The original reports were OI-law-selection.pdf, OI-transmission.pdf and OI-emergence.pdf. Their numbered sections, equations, tables, qualifications and correction notes are preserved as Markdown. The illustrated planes are preserved as data and checked by travel.py. The original archives remain with the owner. Generated PDFs, rendering dependencies and redundant containers are omitted.

The scientific Python files and reference outputs come from those archives. The sole Python source adjustment adds spaces around the matrix multiplication operator in verify.py. The parsed syntax trees agree. A common replay script and manifest replace per-archive packaging. This branch provides review material only. No merge, new scientific programme or acceptance is implied.
