# Physical constructibility · #2164 · guiding draft #2165

**Start with the [reviewed decision](DECISION.md) and [corrections](review/CORRECTIONS.md).** The [opposition record](review/README.md) gives all three independent AI verdicts and focused rechecks.

Read the [author assessment](AUTHOR.md), [operational bridge](synthesis/BRIDGE.md) and [preparation theorem](synthesis/SUPPLY.md) together. Research only, pending owner decision. [Protocol](PROTOCOL.md) · [pin table](SOURCES.tsv) · [first reports](independent/README.md) · [return test](synthesis/RETURN.md) · [region explorer](regions.html).

## Reproduction after opposition

Extract the **physical-constructibility subtree** at the reviewed revision into a fresh directory. The packet includes all executable proof dependencies apart from stock Lean 4.33.0 and Python 3.12. Reproduction uses assertions. No installation, network, external evidence, Mathlib build or repository-wide job is needed. Set LEAN to the absolute path of that Lean executable or put lean on PATH.

~~~sh
sha256sum -c --quiet PACKET.sha256
python3 -IB replay.py
python3 -IB review/verify.py
~~~

Require successful exits and comparison true on both final JSON lines. The original replay checks 18 outputs. The [review replay](review/README.md) checks 15 more, including rebuilding two dependencies. The script creates a fresh output directory per run. It checks exact stdout bytes against the retained JSON and axiom inventories, including the unmodified Reachable.lean dependency, and compares the direct and return costs at 716 menu/horizon combinations. It also compares its structured receipt with [verdict.json](verdict.json). Runtime, compiler path and transient directory names are never used as scientific verdicts. Checks run one at a time, with 45-second per-check timeouts. Do not regenerate the verdict in place.

**Proof inventory.** [INVENTORY.tsv](INVENTORY.tsv) lists 106 printed declarations and their dependencies, 94 in the author packet and 12 in the additional review files. The separate files are the exact compiler inventories. Only standard propext, Classical.choice and Quot.sound or fewer. Std starts each independent module apart from the following local imports. Partner imports C's Graph. Paid imports Capacity. Delivered imports the exact #2163 Reachable module. No placeholder or native evaluator was used. The inventories cover named proof claims, not all auxiliary definitions. Kernel proofs of local equations and inequalities do not by themselves construct a launch, identify an empirical preparation or establish a general reconstruction premise.

- A's Reset, Pulse and Calibration separate the reciprocal obstruction from conditional transport and finite rank lemmas. B's Access verifies local collection, transfer and trial weights. C's Graph proves the general fixed-graph induction, coincidence and action bounds, and conditional stencils.
- Capacity proves preservation and the rectangle count with explicit character and enumeration premises. Paid proves the finite good-list bound and projects an integer cap onto the margins. The return-rank and Shannon proofs are analytical. Graph instantiation, exact physical inputs and scope are checked separately.
- Delivered applies the imported replacement theorem and checks path telescoping for the new consumer. Partner uses C's graph evolution for the direct recorder obstruction. No other reconstruction theorem is imported. The review includes Pairs and Boundary importing Graph and Correlation importing Capacity. The paired score count, local stencil and equality of pairing matrices are formal. Rank, entropy and physical interpretation are separate.
- Check [receiver test notes](receiver/CHECKS.md) and the dated accounts for failures, corrections and controls. During synthesis the first Paid draft had a reserved binder and an invalid bounded quantifier. The first Delivered draft used incorrect rational lemma syntax and a sum rewrite in the wrong order. Both were fixed before successful verification. The first 17-check replay preceded the extra Partner test. The 18-check replay includes it. The two mathematical derivations for the 77-site cost use independent code paths. No claim of independent human review.

**Authority.** [Grant](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-8281240570) and [resolution](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-8283201715). The local preflight incident occurred before an edit request. Description and head verified unchanged, incident preserved, correction verified after owner resumption. The owner excluded governance waiting. The operative review deadline is 14:54:46 UTC or 900 shared CPU seconds, final deadline 15:19:46 UTC or 1,200 shared CPU seconds. Three lead returns and three fresh nonauthor AI critics under a sole coordinating writer. Ordinary CI is separate from this replay. Nothing here is integrated into main.
