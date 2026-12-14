# Lean evidence for the resonance and detector comparisons

**Goal link (§A.47).** Identify which of the [#914 and #1723 conclusions](RESULT.md) are consequences of the mathematical models. [Approved plan](PLAN.md) · [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7696971209) · [Tests recorded before outputs](TESTS.md).

Use Linux x86-64, Lean 4.33.0 (`d8b18978322de05a8f3dba51ef03cf5461676c17`) and Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. The source comparison uses [dd62b61b](https://github.com/amaybaum/incompleteness/commit/dd62b61b28c3d1dbabd0e788b42f831d1e60e5f9). For a clean reproduction copy `verification/lean-mathlib/lean-toolchain`, `verification/lean-mathlib/lakefile.toml` and [the manifest snapshot](https://github.com/amaybaum/incompleteness/blob/dd62b61b28c3d1dbabd0e788b42f831d1e60e5f9/verification/programmes/oi-qm/reconstruction/joint-realization-914-20261212/lake-manifest.snapshot.json#L1) as `lake-manifest.json` to an isolated project. Their respective SHA-256 digests are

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
for module in L1 L2 L3 L4 L5 L6 S2 S6
do
  lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/$module.lean"
done
```

Each final command must exit cleanly. The corresponding axiom reports below list only the allowed axioms or subsets. Development failures have no evidentiary weight. The modules are independent, so a definition with a similar name in another module supplies no unstated bridge.

## Author checks

A single coordinating writer and six concurrent branches worked to [the same registered tests](https://github.com/amaybaum/incompleteness/blob/2e679d21b8c61108d77be95142df6c353a18c3dc/verification/programmes/oi-qm/reconstruction/detector-literature-914/TESTS.md#L1). The clock started at 11:17:10 UTC on 14 December 2026. The eight-minute admission check closed at 11:25:10 UTC. The [six initial notes and two selections](https://github.com/amaybaum/incompleteness/commit/6933b1c6d16f82224d3be22ca881985d9b635aac) precede the S2 and S6 developments. The overall limit is 90 minutes, with at most 20 minutes of independent result review. The 300-second compiler limit includes that replay. Author use left more than the 60-second reserve.

The recorded author charge is **36.010 elapsed seconds** over 16 calls, including toolchain identification, exploration and unsuccessful calls 2, 5, 6, 7, 11, 13, 15. One serialized process group, two threads, 10 GiB cap. The largest recorded peak was 2587556 KiB, taking the higher of sampled process group resident memory and child high water marks. No additional compiler calls, builds or manual workflow dispatches were required for the author results.

| Source | Call | Elapsed s | Peak KiB | Reports | SHA-256 |
|---|---:|---:|---:|---:|---|
| [L1.lean](L1.lean) | 10 | 2.364 | 2568576 | 4 | `f3e5ba59c2746793946f9e482525a018004813791d64db3167277e9f8aece420` |
| [L2.lean](L2.lean) | 9 | 1.901 | 2442452 | 2 | `d6f0b5d8d8ff0136d98333a18072f5da4d77aa9bca3f898dff21c81242532f9d` |
| [L3.lean](L3.lean) | 8 | 2.005 | 2572144 | 4 | `6ef5cc212f5f9a60e6c5eb5aa5e8b5313951a34dd7338d851454a019425361bd` |
| [L4.lean](L4.lean) | 4 | 2.298 | 2570100 | 5 | `4a0f1a9c8acb42d8ee0f3b038767f8494c92326e7bdc2662699e4f785e9e5229` |
| [L5.lean](L5.lean) | 12 | 2.738 | 2587556 | 5 | `4c8ef6b6856d1f456182af6f478bf4ccd5faaaa52f3c334b0fece6d069f2cc5f` |
| [L6.lean](L6.lean) | 3 | 2.197 | 2507824 | 2 | `a270d473227375677c47eada875e64062d102e6cb9507d949f00dbd12f0a4b6e` |
| [S2.lean](S2.lean) | 14 | 2.955 | 2505896 | 3 | `e0abbeb5db72087e7de20d7a39a77e227a61111ea355455c61367e879ca51523` |
| [S6.lean](S6.lean) | 16 | 2.534 | 2568024 | 2 | `3b4dbc2e666e3e3c17c9d5b12bcb9a6bff13534e9a9a00b45240d06b14e6c1e6` |

**27 reported declarations.** These are the final explicit axiom reports. Each used only allowed axioms.

**L1** · `Aperture.miss`, `Aperture.one`, `Aperture.two`, `Aperture.overlap_or_miss`

**L2** · `ResonanceScreen.interval`, `ResonanceScreen.possible`

**L3** · `Triggered.Gates.balance`, `Triggered.Gates.cover`, `Triggered.Gates.step`, `Triggered.Gates.registered`

**L4** · `PairedStarts.determined`, `PairedStarts.attainable`, `PairedStarts.full_support`, `PairedStarts.equal_readout`, `PairedStarts.identifies`

**L5** · `QuietArrival.expansion`, `QuietArrival.Stock.intervals`, `QuietArrival.Stock.possible`, `QuietArrival.Stock.scalar`, `QuietArrival.Stock.everyPositive`

**L6** · `GateExchange.exchange`, `GateExchange.weighted`

**S2** · `BandCheckpoints.envelope`, `BandCheckpoints.required_uncontrolled_mass`, `BandCheckpoints.power_gap`

**S6** · `StageOverlap.interval`, `StageOverlap.compatible`

## Limits of formal evidence

* L1 and L2 check affine constraints and the finite ordered eligibility test. Passage to local fields, possible level configurations, spectral isolation and the physical identification are analytical.
* L3 checks finite service accounting. L4 treats joint calibration with a fixed outside contribution. L5 checks the two message comparisons. L6 checks four exchanges with nonnegative weights. Trigger assignment, stages, the S4 source table identification, preparation witnesses, receipt by powered devices and grouping over ordered pairs are analytical.
* S2 checks the bounds and converse for prefix masses and the finite exclusion condition. The diffusion, density normalization, timescale, asymptotics and alternative continuous process are paper arguments.
* S6 checks the overlap criterion on nonnegative binary tables. Identification with apparatus histories, service composition, counterexamples and the empirical comparisons require the accompanying analytical arguments.

No declaration certifies a particle capture, a measured probability law or an actual no-inhibition timing regime. No prior scientific module was rerun. The [record of the investigation](RESULT.md) and [open dependencies](LEDGER.md) describe where each calculation stops.
