# Preservation of the detection–erasure unification result

**Accountable issue.** [#914][issue]. **Guiding pull request.** [#1733][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the accepted plan, the execution result with its exact-arithmetic script, the matched-setting amendment and the review record. The unit asks whether one observation interface can keep a committed exclusive detector record intact while a late marker choice changes which correlations can be read. The owner closed #914 decision 2 on the amendment's obstruction (#914 c.7366688339), so this record is the basis of a recorded owner decision.

**Goal link (§A.47).** As recorded at #914 c.7356622175: whether a common physical observation interface can preserve a committed detector record through a late marker interaction. Native readiness (#1147) and probability selection (#1059) keep higher priority.

## Result and evidence layer

Execution result (`1-DETECTION-ERASURE-UNIFICATION-RESULT.md`), a conditional paper result in the declared combined model:
- The committed exclusive detector record is unchanged at every scheduled step from the tick-4 read to the tick-6 readback, at both settings (φ = π/2, π/3), in both stock arms, on the read and withhold routes, for the declared isolated reader.
- Contact isolation holds under the record-independent choice policy and fails under the record-dependent one, which is reported as a selection effect.
- Outcome class, both arms: "records preserved, law not matched". Neither setting returns the unified positive class. At π/2 the late read has no late-access content; at π/3 the marker reference is already recorded at the stated access levels.

Matched-setting amendment (`02-MATCHED-SETTING-AMENDMENT.md`): within the accepted construction (class M1–M4, only φ varies), no setting meets decision 2's conditions. The final exposure counters identify the marker reference whenever the conditional detector laws can differ, and the drive ledger's switch-on work identifies it at every setting. No added comparison runs.

Not established: the physical production of the preparation, setting, transducer, probability law and marker reader listed as source obligations (RESULT §10). Physical measurement sourcing remains NOT PASSED.

Evidence layers: exhaustive finite computation in exact rational arithmetic by `deu_check.py` over all 16 384 admitted states, with every control passing; paper derivation for the amendment; independent non-author model review, which reproduced the script output. No Lean build. No premise is adopted.

## Exact contents and review history

| File | Commit | SHA-256 |
| --- | --- | --- |
| 01-DETECTION-ERASURE-UNIFICATION.md | `f960032bd99a6de33f4653df4b70e67e10d8b99a` | `51bccdada3c3a71d1b5bcdfd71922813b9df3fd7af771fa6fd10d59edbaca571` |
| 1-DETECTION-ERASURE-UNIFICATION-RESULT.md | `01e26d22fcf95766055969939204dd31f0637f1d` | `023a7fc500d570ef61656a68e15f9d2b65c943a39b83d4e374aa96233be96c4b` |
| deu_check.py | `01e26d22fcf95766055969939204dd31f0637f1d` | `5643151357fdc3474e13dcf671080130a81f85648075d57b171c8a609ed74a93` |
| 02-MATCHED-SETTING-AMENDMENT.md | `adfd5d2ff82c8babddfe9c71d510597d82e419b2` | `245979045922cd8c411cd01796466f9f5be5842ac89a8dddb03aaec25b125d3e` |
| PLAN-REVIEWS.md | `21506fa39ffd648e16a1e6d53307cc488c566f89` | `e6cf1c741c1b287bf73658be075c09c5f83c49bd85ea049e3a3a4ddcbfdc3a86` |

- Plan `6f773313` → `c447625d` → `9401e281`: REVISE three times; `f960032b`: ACCEPT ([#1733 c.7359708646][planacc]).
- Result `ded07e13`: REVISE; `01e26d22`: ACCEPT, script output reproduced by the reviewer ([#1733 c.7360639074][resacc]).
- Amendment `adfd5d2f`: ACCEPT ([#1733 c.7360838576][amdacc]).

Each review was by an agent session that authored neither the plan nor the result; the findings and resolutions are in PLAN-REVIEWS.md. A normal merge commit makes all ten commits reachable from `main`.

**Reproduction (§A.42 item 1).** At the landing commit, from the repository root: `python3 verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/deu_check.py`. Expected: exit status 0, standard library only; complete standard output with SHA-256 `0c824f68ffcd8038cd67fb0d6562946e6073d53c365f8a18fb3fe934b565cadf`, independent of `PYTHONHASHSEED` (RESULT §9).

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Record preservation, isolation, outcome classes | Exhaustive exact computation over green controls, reproduced by the independent reviewer. | [#914][issue] | Reproducible from `main` once landed, by the command above; no further check is identified for the declared model. |
| Matched-setting obstruction (L-β, L-0, L-γ) | Paper derivation with independent model review; independent verification beyond model review is outstanding for established-claim use. | [#914][issue] | A retained independent non-model check, or an extension of `deu_check.py` to the amendment's class. |
| Precharged Q2 and Q5 minimum distances | Bounded, not computed in closed form. | [#914][issue] | A closed-form or exact computation; not required by the outcome. |
| Source obligations (RESULT §10) | Open; NOT PASSED. | [#914][issue] | Separately authorized native-sourcing work. |

## Dependency trace (§A.42 item 8)

The base is `main` at `0907679d`; `main` at `111e5128` merges with the branch without conflict and the merge adds only this directory.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Capture and erasure results (`native-producer-capture-marker-914-20261202/`), `two-path-interference-914-20261202/SHARED-FIXTURE.md`, `access-detection-erasure-914-20261202/`, `native-preparation-quantum-behaviour-914-20261202/4-ERASURE-RESULT.md`, `papers/Main.md`, `book/ch01-observation.md` | R1–R10, K1, Benchmark B | Support on `main` (landed through #1732 and earlier). |
| Plan, result, script, amendment and review record at their commits | All results | Support carried by this normal merge. |
| #1210 (QPHEN, QX-6), #1060 (H-Bell O-K2), #1147, #1059 | Gates and priorities | Provenance. |
| Owner records #914 c.7356622175, c.7359862656, c.7366688339 | Planning scope; execution and amendment; closure of decision 2 | Provenance of authority. |

No claim rests on support off `main` once this merge lands.

## Owner decisions

Owner `amaybaum`, recorded at #914 c.7366688339 (2026-12-03T03:33:13Z); quoted in part:

> Close decision 2 within the current construction.

> No new premises, manuscript changes, scope expansions or merges are authorized.

Preparation, owner `amaybaum`, recorded at #914 c.7428315943 (2026-12-05T00:30:07Z): "Batches B and C: proceed with preservation and correction preparation." and "Retain separate approval requirements for merges, closures and manuscript changes."

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[pr]: https://github.com/amaybaum/incompleteness/pull/1733
[planacc]: https://github.com/amaybaum/incompleteness/pull/1733#issuecomment-7359708646
[resacc]: https://github.com/amaybaum/incompleteness/pull/1733#issuecomment-7360639074
[amdacc]: https://github.com/amaybaum/incompleteness/pull/1733#issuecomment-7360838576
