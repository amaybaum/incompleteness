# Observer-relative limits on joint capabilities

**Start with the [scientific assessment](ASSESSMENT.md).** The foundational inference fails for the specified terminal experiments. The conditional tradeoffs identify extra physical hypotheses and exactly how some of them fail. [Accountability](https://github.com/amaybaum/incompleteness/issues/2158) · [draft PR](https://github.com/amaybaum/incompleteness/pull/2159) · [authority](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-8265838207). WP-2, #1973 M1 and M4. Pending owner decision. No adoption or integration.

## Evidence map

| Question | Evidence | Status |
|---|---|---|
| What was fixed first? | [Protocol](PROTOCOL.md), [three independent returns](exploration/README.md), [selection](exploration/SELECTION.md) | Sealed before comparison. Controls and adverse results preserved. |
| Can a finite test expose a limitation? | [1A](depth/A/DEPTH.md), [records](depth/writer/RECORDS.md) | Paper proofs with formal finite combination, density and coding components. Apply the [review qualifications](opposition/DECISIONS.md) including the k ≥ 2 entropy example. |
| Can physical dynamics force incompatible control? | [1B](depth/B/DEPTH.md) | Formal local propagation, finite counts, unlimited streams and crossing criterion. Supplied physical and audit assumptions. |
| What survives enlargement? | [1C](depth/C/DEPTH.md) | Paper proofs with formal finite tape optimum. Includes the exact arbitrary-size code and counterworld. |
| Can an ordinary measurement have a permanent price? | [Probe law and two threshold tests](depth/writer/PROBES.md) | Conditional analytical theorem, finite formal cores and exact controls. The repeatability converse and detector physics are paper arguments. |
| What survived attack? | [Author submission](CANDIDATE.md), [decisions](opposition/DECISIONS.md), [math](opposition/math/REVIEW.md), [physics](opposition/physics/REVIEW.md), [attacks](opposition/attack/REVIEW.md) | Three fresh internal AI critics. Original reports preserved. Outside review, physical necessity and novelty are unestablished. |

## Reproduction

Use Python 3.12.14 with its standard library and Lean 4.33.0 release d8b18978322de05a8f3dba51ef03cf5461676c17 on Linux. No network, external data, Mathlib checkout or repository build is required once those tools are available. Run in this directory. Supply an absolute path to the pinned Lean binary if it is outside PATH. Choose a writable location outside the snapshot for the fresh JSON.

~~~sh
(cd exploration && sha256sum -c SEALED.sha256)
(cd opposition && sha256sum -c REVIEWS.sha256)
lean --version
out=$(mktemp)
python3 -I -B reproduce.py --lean "$(command -v lean)" > "$out"
cmp CHECKS.json "$out"
~~~

[CHECKS.json](CHECKS.json) lists the source and exact stdout digests for each run, the adjacent expected output files and every audited Lean declaration with its axiom report. Python checks compare bytes. The Lean pass calls the release checker with one worker on each standalone file. It rejects unexpected diagnostics, sorryAx and the native reduction shortcuts checked in [reproduce.py](reproduce.py). The seven modules print 69 inventories. Their union contains propext, Classical.choice and Quot.sound. One inventory uses no axioms. The wrapper also supports --only lean and --only python for partial runs. A redirected full replay must match the supplied JSON exactly. For individual files run from their own folders with python3 -I -B or lean -j1 as applicable. No numerical Monte Carlo result is used as proof.

| Standalone module | Inventories | Scope in Lean |
|---|---:|---|
| [Transfer](depth/A/Transfer.lean) | 5 | Finite transfer, rational omissions and row extension. No product measure or statistical calibration theorem. |
| [MovingFront](depth/B/MovingFront.lean) | 38 | Local cone and factorization, sharp finite counts, mixture and selection, writing and crossing. No origin of private settings or protected hardware. |
| [Tape](depth/C/Tape.lean) | 9 | Finite integer optimum for arbitrary deterministic encoders and predictions. Infinite limit and physical implementation argued separately. |
| [Records](depth/writer/Records.lean) | 4 | Abstract finite-list and diagonal arguments under supplied hypotheses. |
| [Probe](depth/writer/Probe.lean) | 4 | Weighted finite tree inequality and rational equality witness. |
| [Unequal](depth/writer/Unequal.lean) | 5 | Finite potential estimate under unequal hazards. |
| [Exposure](depth/writer/Exposure.lean) | 4 | Adaptive contact cost lower bound for supplied finite tree conditions. |

The 11 independent and author Python programs include exact atom counts, rational inequalities, finite strategies and integer enclosures. The four-bit prediction scan checks 65,535 nonempty sets. Independent attacks check all 4,140 partitions for eight words. The math critic's t=2 grid has 82 equal-hazard and 694 unrestricted two-label actions in sixths, with depths five and four respectively. The sensor and spatial checks use only the cases named in their files. No claim of enumerating all possible physical worlds, controls or apparatus is intended.

## Chain of custody and budget

Branch research/observer-relative-limits only. The author snapshot had 46 files. It was extracted from the exact pushed Git objects, made read-only and reproduced byte for byte before the review verdicts. This final revision adds claims adjudication and separate reproduction of the three critics' checks. All original replay entries remain byte-identical. Initial development diagnostics and adverse controls are described in the corresponding accounts. Two Markdown breaks and an extra blank line in a Lean file were fixed before checkpoint publication.

| Checkpoint | Exact SHA | Ordinary CI |
|---|---|---|
| Protocol | `50f96e34ae1766654422de278839831aaa6bf8d8` | [Passed](https://github.com/amaybaum/incompleteness/actions/runs/53041316148) |
| Independent returns | `b4ba5b9dbf4bafbf9aec25b54e4520bf39460ad2` | [Passed](https://github.com/amaybaum/incompleteness/actions/runs/53042477526) |
| Author claims | `06b8c9b8dd1b62cc6e77c7d1090bf451c43ddff4` | [Passed](https://github.com/amaybaum/incompleteness/actions/runs/53044149252) |

At 2026-12-31 22:01:42 UTC, elapsed time was 2123 s of 5,400 s. The shared CPU counter charged 304 s rounded up of 1,200 s, including any unrelated work on that counter. Hosted CI and model inference are outside that local count. Seven participants including the sole writer, three leads and three fresh critics, at most four active. Three ordinary starts verified. The fourth and last is reserved for this revision. Final read-back, full cost and CI receipts follow on the draft and in the downloadable package to avoid committing a self-reference.

Research records only. The ordinary repository workflow tests a different scope from the explicit local replays. The public draft and accountable issue stay open. #2155–#2157 have no scientific execution in this package.
