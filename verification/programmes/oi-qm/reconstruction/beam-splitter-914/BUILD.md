# Lean evidence for the beam splitter and interferometer comparisons

**Goal link (§A.47).** Identify which of the [#914 and #1723 conclusions](RESULT.md) are consequences of the mathematical models. [Approved plan](PLAN.md) · [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7699913104) · [Tests recorded before outputs](TESTS.md).

Use Linux x86-64, Lean 4.33.0 (`d8b18978322de05a8f3dba51ef03cf5461676c17`) and Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. The source comparison uses [a9df5385](https://github.com/amaybaum/incompleteness/commit/a9df5385e152493f03e18c3f27b845c8c860fc2a). For a clean reproduction copy `verification/lean-mathlib/lean-toolchain`, `verification/lean-mathlib/lakefile.toml` and [the manifest snapshot](https://github.com/amaybaum/incompleteness/blob/a9df5385e152493f03e18c3f27b845c8c860fc2a/verification/programmes/oi-qm/reconstruction/joint-realization-914-20261212/lake-manifest.snapshot.json#L1) as `lake-manifest.json` to an isolated project. Their respective SHA-256 digests are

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
for module in L1 L2 L3 L4 L5 L6 S5 S6
do
  lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/$module.lean"
done
```

Each final command must exit cleanly. The corresponding axiom reports below list only the allowed axioms or subsets. Development failures have no evidentiary weight. The modules are independent, so a definition with a similar name in another module supplies no unstated bridge.

## Author checks

The 90-minute clock began on 14 December 2026 at 13:06:19 UTC. The [fixed comparisons](https://github.com/amaybaum/incompleteness/blob/b911b6a6de1b69bfb83bb4d1c2897c91e6386ba9/verification/programmes/oi-qm/reconstruction/beam-splitter-914/TESTS.md#L1) preceded admission at 13:14:21 UTC. Six concurrent authors used isolated files with one coordinator. The [selection](SELECTION.md) was recorded at 13:23:31 UTC after the six results and before either extension. [Core reports and selection](https://github.com/amaybaum/incompleteness/commit/f6b854d75baa888a6bfc1d8b2b9ac30f6db0d8d4). The last extension closed at 13:27:58 UTC. The full 20-minute independent result review allowance remains available inside the overall ceiling.

Author use was **23.838 elapsed seconds** for all 9 commands, including call 1 for toolchain identification at 0.046 s. Each exited 0. No failed or omitted attempts. One serialized compiler process group, two threads, 10 GiB maximum. The highest recorded peak was 2969556 KiB using the higher of sampled process group resident memory and child high water marks. No new dependencies, rebuilds, proof sweeps or manual workflow runs. At least 60 seconds are reserved for a single independent replay of each module under the 300-second aggregate cap.

| Source | Call | Elapsed s | Peak KiB | Reports | SHA-256 |
|---|---:|---:|---:|---:|---|
| [L1.lean](L1.lean) | 4 | 2.929 | 2969556 | 1 | `3fc5dbe4fece90f0ee2e576dc6095236c9bb549d8d679f42b1b6541c0ee93eff` |
| [L2.lean](L2.lean) | 5 | 2.821 | 2578248 | 3 | `cef5f691fce1f7cbd67e0acde5a835eafac48b34b4380d7689c3ef6fd18d01b5` |
| [L3.lean](L3.lean) | 3 | 2.683 | 2566400 | 4 | `bec817758bbca2159ebbcc6d2ae18aa345b166399733c20416caf62dd5171847` |
| [L4.lean](L4.lean) | 6 | 2.402 | 2567272 | 6 | `13beaf71037ab8ff4098aac2305c51df28a0d94f91c895115330ca0d128d3e57` |
| [L5.lean](L5.lean) | 7 | 3.159 | 2585720 | 6 | `face4e898d93409dc43e3fb9bfe32bcb1201db4b0edf3e32c307825338aa1d6b` |
| [L6.lean](L6.lean) | 2 | 3.266 | 2558444 | 2 | `85325e4f9bda076e7306df795b624f6dcb4173e8b4b643c332e23dd16ca3f3d4` |
| [S5.lean](S5.lean) | 8 | 3.780 | 2558712 | 2 | `c41ce96168a68b6952e89a74a206d712ac8f8a4d99bb0a22e0fdaf093298c730` |
| [S6.lean](S6.lean) | 9 | 2.752 | 2561648 | 1 | `0162f21f5478b559848b88b1c1dbb2a5d62b7d3e956619f543dfbdcbdba68d04` |

## Axiom reports

All 25 reports follow in module order. The reports concern only the stated Lean conclusions.

```text
L1
'Recombiner.completion_iff' depends on axioms: [propext, Classical.choice, Quot.sound]

L2
'Partner.splitSum' depends on axioms: [propext, Classical.choice, Quot.sound]
'Partner.allocate' depends on axioms: [propext, Classical.choice, Quot.sound]
'Partner.sharp' depends on axioms: [propext, Classical.choice, Quot.sound]

L3
'CommonScan.ordered' depends on axioms: [propext, Classical.choice, Quot.sound]
'CommonScan.project' depends on axioms: [propext, Classical.choice, Quot.sound]
'CommonScan.splitPort' depends on axioms: [propext, Classical.choice, Quot.sound]
'CommonScan.middle' depends on axioms: [propext, Classical.choice, Quot.sound]

L4
'SignLeads.exchange' depends on axioms: [propext, Classical.choice, Quot.sound]
'_private.L4.0.SignLeads.room' depends on axioms: [propext, Classical.choice, Quot.sound]
'_private.L4.0.SignLeads.step' depends on axioms: [propext, Classical.choice, Quot.sound]
'_private.L4.0.SignLeads.linear' depends on axioms: [propext, Classical.choice, Quot.sound]
'SignLeads.onePhase' depends on axioms: [propext, Classical.choice, Quot.sound]
'SignLeads.identifies' depends on axioms: [propext, Classical.choice, Quot.sound]

L5
'ArmAccess.tighten' depends on axioms: [propext, Classical.choice, Quot.sound]
'ArmAccess.shift' depends on axioms: [propext, Classical.choice, Quot.sound]
'ArmAccess.criterion' depends on axioms: [propext, Classical.choice, Quot.sound]
'ArmAccess.overlap' depends on axioms: [propext, Classical.choice, Quot.sound]
'ArmAccess.direction' depends on axioms: [propext, Classical.choice, Quot.sound]
'ArmAccess.action' depends on axioms: [propext, Classical.choice, Quot.sound]

L6
'TwoSlots.synchronized' depends on axioms: [propext, Classical.choice, Quot.sound]
'TwoSlots.separate' depends on axioms: [propext, Classical.choice, Quot.sound]

S5
'BlockedReceiver.corner' depends on axioms: [propext, Classical.choice, Quot.sound]
'BlockedReceiver.allocate' depends on axioms: [propext, Classical.choice, Quot.sound]

S6
'GapRefinement.restricted' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Mathematical boundaries

* L1 checks the real-coordinate completion with allowed reject coordinates. The optics of the isometry and relabeling the supports are analytical. L2 checks the exact finite union tables. Origin, assignment of noise and positive-singleton refinements require the extra arguments.
* L3 checks the nonnegative sixteen-cell extension with the common dose ordering. L4 checks the direction test, exchange identity and preservation of nonnegative tables. Optical dose identification, rescaling and the hardware realizations use paper arguments.
* L5 checks the bounded additive table criterion and elimination inequalities. The construction of the physical response classes, and the free-weight mixture argument, are analytical. L6 checks the two finite projections of the gap table. Charge dynamics and examples are analytical.
* S5 checks the corner bound and allocation with fixed route masses. S6 checks the joint inequalities after reducing to four masses. Scaling, identifying the physical table entries, constructing the remaining cells and the examples are analytical.
* [The integrated comparison](MODEL.md) applies those results and supplied optical and detector laws. It supplies an explicit mathematical control. No kernel theorem asserts that the detector history is realized in either instrument. Experimental correspondence is limited by the [evidence and dependency ledger](LEDGER.md).
