# Reproducing the checked implications

**Goal link (§A.47).** Which parts of the [#914 and #1723 findings](RESULT.md) follow from the conditional mathematical inputs? [Scope](PLAN.md) · [Approval and freeze](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7707125685) · [Independent plan review](PLAN-REVIEW.md)

Use Linux x86-64, Lean 4.33.0 (`d8b18978322de05a8f3dba51ef03cf5461676c17`) and Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. The source comparison uses [bbd9c421](https://github.com/amaybaum/incompleteness/commit/bbd9c42125e5b2f6e5d62a297e4ed0bc0dafbfb6). For a clean reproduction copy `verification/lean-mathlib/lean-toolchain`, `verification/lean-mathlib/lakefile.toml` and [the manifest snapshot](https://github.com/amaybaum/incompleteness/blob/bbd9c42125e5b2f6e5d62a297e4ed0bc0dafbfb6/verification/programmes/oi-qm/reconstruction/joint-realization-914-20261212/lake-manifest.snapshot.json#L1) as `lake-manifest.json` to an isolated project. Their respective SHA-256 digests are

```
302cd63c54178885b89e669f33b38f12f4dd7ae7e5cac537b3203e3768d8fb2b
c776554aac324d25f2ccdee0d948d1a08c1835d0014c146c295cb5c9d903a0c1
acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53
```

The run reused matching cached dependencies. With the pinned toolchain on PATH and `SOURCE` set to this record’s absolute source directory, from the matching project run the following. Use the existing matching cache.

```bash
set -eu
export LEAN_NUM_THREADS=2
export MATHLIB_NO_CACHE_ON_UPDATE=1
lean --version
test "$(git -C .lake/packages/mathlib rev-parse HEAD)" = db584cd6d46c92f209a44c0f1c829460d327499d
for module in Joint H1 H2 H3 H4 H5 H6 S3 S4
do
  lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/$module.lean"
done
```

Each final command must exit cleanly. The corresponding axiom reports below list only the allowed axioms or subsets. Development failures have no evidentiary weight. The modules are independent, so a definition with a similar name in another module supplies no unstated bridge.

## Timing and admission

The clock began on 14 December 2026 at 17:03:05 UTC. The [registered tests](https://github.com/amaybaum/incompleteness/blob/d28bd756db389c18f2d45e50a2d8df0eb9eb2cc2/verification/programmes/oi-qm/reconstruction/beam-hypotheses-914/TESTS.md#L1) were on the guiding draft before the coordinator admitted the six distinct questions and released the authors at 17:04:42 UTC. Six authors worked concurrently in separate directories. The coordinator checked the common comparison of earlier and later detector responses. [First comparison checkpoint](https://github.com/amaybaum/incompleteness/commit/8064f67e49209cda65bf598b3983d608bca197d2). The coordinator recorded the [selection](SELECTION.md) at 17:14:38 UTC after receiving all six provisional outcomes and before assigning the two extensions. No separate predecessor investigation ran. A fresh non-author reviews the immutable author checkpoint with a maximum of 20 minutes inside the 90-minute ceiling. See the independent review for replay and completion.

The [six outcomes and selection](https://github.com/amaybaum/incompleteness/commit/b56ebf3f016c4800fefa05d15c0a4c8cac28de19) precede the author synthesis. The first 15 commands charged 39.943 seconds, including tool identification, all Lake overhead and failed development calls 2, 7, 9, 13. These calls failed on earlier sources and supply no evidence. A global file lock serialized all commands. Each compiler group used at most two threads. Maximum observed group RSS was 2,639,580 KiB under a 10 GiB cap. Over 260 seconds of the 300-second common allowance remained for review.

## Final author sources

This table lists the successful call for each retained source, the number of printed axiom reports and the charged elapsed seconds. The local check duplicates the command above with a separate source root per author. The physical interpretations, mappings between apparatus stages, continuous dynamics beyond the stated hypotheses and comparisons to published measurements require the analytical arguments. The H1 script transcribes the pointwise rule and does not certify the independent flight reconstruction.

| Source | Call | Reports | Seconds | Peak KiB | SHA-256 |
|---|---:|---:|---:|---:|---|
| [H1](H1.lean) | 3 | 6 | 3.261 | 2473944 | `425d9479901ce9eab570ffd631366b6d6423f791c959fdadde8085461b18ecc9` |
| [H2](H2.lean) | 10 | 8 | 2.765 | 2473084 | `7439803599377e00193839e046dd4330bbcb596f9a88cc4c56c576689d157ac4` |
| [H3](H3.lean) | 4 | 4 | 3.660 | 2588752 | `215d4bee1d3be04144f292e5ffee49fc34a6c2e8b20b8110d21c8c726aa86cf6` |
| [H4](H4.lean) | 8 | 5 | 2.419 | 2494868 | `4f45ee959ca9a49891b2a5fee462e3e96abb1a71f151b67dcf071748715f37fa` |
| [H5](H5.lean) | 12 | 6 | 2.637 | 2639572 | `039f073c0199ca53423ce9d24a9c853b46fa97bad88fc3b8c4513368f10ed308` |
| [H6](H6.lean) | 11 | 4 | 2.757 | 2569376 | `a6408f29aa8ad585886b196394c320b53dc2fb4f67db4ba0ab2a99cd1886bb4b` |
| [Joint](Joint.lean) | 6 | 2 | 2.524 | 2557044 | `9f937fa5501075b4baa5f684c94974dff363c331671a25d040319ef58e89817b` |
| [S3](S3.lean) | 15 | 4 | 3.398 | 1746772 | `c60a8ce9990e63f944381b6f3a2578542849135a637d250090573942078ca633` |
| [S4](S4.lean) | 14 | 3 | 2.744 | 2571244 | `fbec4e25ab306ac5dd40f87e6de04f74d1a20f4c54a335e353666802c5b1dab6` |

### Axiom reports

```text
'IssuedPorts.project' depends on axioms: [propext, Classical.choice, Quot.sound]
'IssuedPorts.from_pair' depends on axioms: [propext, Classical.choice, Quot.sound]
'IssuedPorts.from_reader' depends on axioms: [propext, Classical.choice, Quot.sound]
'IssuedPorts.calibration' depends on axioms: [propext, Classical.choice, Quot.sound]
'IssuedPorts.shifted' depends on axioms: [propext, Classical.choice, Quot.sound]
'IssuedPorts.protected_tests' depends on axioms: [propext, Classical.choice, Quot.sound]

'RingEncounter.one_value' depends on axioms: [propext, Quot.sound]
'RingEncounter.two_values' depends on axioms: [propext, Classical.choice, Quot.sound]
'RingEncounter.centre' depends on axioms: [propext, Classical.choice, Quot.sound]
'RingEncounter.same_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'RingEncounter.pooled' depends on axioms: [propext, Classical.choice, Quot.sound]
'RingEncounter.right_record' depends on axioms: [propext, Classical.choice, Quot.sound]
'RingEncounter.total' depends on axioms: [propext, Classical.choice, Quot.sound]
'RingEncounter.release_cell' depends on axioms: [propext, Classical.choice, Quot.sound]

'SpentReference.endpoints' depends on axioms: [propext, Classical.choice, Quot.sound]
'SpentReference.low' depends on axioms: [propext, Classical.choice, Quot.sound]
'SpentReference.high' depends on axioms: [propext, Classical.choice, Quot.sound]
'SpentReference.joint_counts' depends on axioms: [propext, Classical.choice, Quot.sound]

'WriteReturn.unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'WriteReturn.only_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'WriteReturn.changed_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'WriteReturn.endpoint' depends on axioms: [propext, Classical.choice, Quot.sound]
'WriteReturn.common' depends on axioms: [propext, Classical.choice, Quot.sound]

'JointUse.timing' depends on axioms: [propext, Classical.choice, Quot.sound]
'JointUse.necessary' depends on axioms: [propext, Classical.choice, Quot.sound]
'JointUse.marginal' depends on axioms: [propext, Classical.choice, Quot.sound]
'JointUse.common' depends on axioms: [propext, Classical.choice, Quot.sound]
'JointUse.diagnostic' depends on axioms: [propext, Classical.choice, Quot.sound]
'JointUse.allocate' depends on axioms: [propext, Classical.choice, Quot.sound]

'VacancyStock.clip' depends on axioms: [propext, Classical.choice, Quot.sound]
'VacancyStock.clipped' depends on axioms: [propext, Classical.choice, Quot.sound]
'VacancyStock.allocate' depends on axioms: [propext, Classical.choice, Quot.sound]
'VacancyStock.sharp' depends on axioms: [propext, Classical.choice, Quot.sound]

'PairedResponse.change' depends on axioms: [propext, Classical.choice, Quot.sound]
'PairedResponse.fits_iff' depends on axioms: [propext, Classical.choice, Quot.sound]

'ReferenceLogs.joint' depends on axioms: [propext, Classical.choice, Quot.sound]
'ReferenceLogs.two' depends on axioms: [propext, Classical.choice, Quot.sound]
'ReferenceLogs.bounds' depends on axioms: [propext, Classical.choice, Quot.sound]
'ReferenceLogs.attain' depends on axioms: [propext, Classical.choice, Quot.sound]

'ReturnTiming.required' depends on axioms: [propext, Classical.choice, Quot.sound]
'ReturnTiming.sufficient' depends on axioms: [propext, Classical.choice, Quot.sound]
'ReturnTiming.sharp' depends on axioms: [propext, Classical.choice, Quot.sound]
```
