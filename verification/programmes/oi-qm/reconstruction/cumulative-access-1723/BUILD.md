# Reproducing the Lean exploration

**Goal link (§A.47).** For #1723 and #914, isolate the implications that have kernel evidence from the hypotheses of the model and the interpretation of the physical operations.

Use the [reviewed scope](PLAN.md) and [owner decision](https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7690145607). This record accompanies the modules in this directory. No manuscript or physical principle depends on accepting a conjecture here.

## Environment

Use Linux x86-64, Lean 4.33.0 (`d8b18978322de05a8f3dba51ef03cf5461676c17`) and Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. The source comparison uses [08bbaf52](https://github.com/amaybaum/incompleteness/commit/08bbaf524039651189aa6ffeab15db3f3172fbf3). For a clean reproduction copy `verification/lean-mathlib/lean-toolchain`, `verification/lean-mathlib/lakefile.toml` and [the manifest snapshot](https://github.com/amaybaum/incompleteness/blob/08bbaf524039651189aa6ffeab15db3f3172fbf3/verification/programmes/oi-qm/reconstruction/joint-realization-914-20261212/lake-manifest.snapshot.json#L1) as `lake-manifest.json` to an isolated project. Their respective SHA-256 digests are

```
302cd63c54178885b89e669f33b38f12f4dd7ae7e5cac537b3203e3768d8fb2b
c776554aac324d25f2ccdee0d948d1a08c1835d0014c146c295cb5c9d903a0c1
acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53
```

The run reused matching cached dependencies. With the pinned toolchain on PATH and `SOURCE` set to this record’s absolute source directory, from the matching project run the following. In an uncached reproduction fetch only the modules named in the source imports and their dependencies. Skip that step for an existing matching cache.

```bash
set -eu
export LEAN_NUM_THREADS=2
export MATHLIB_NO_CACHE_ON_UPDATE=1
lean --version
test "$(git -C .lake/packages/mathlib rev-parse HEAD)" = db584cd6d46c92f209a44c0f1c829460d327499d
for module in L1 L2 L3 L4 L5 L6
do
  lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/$module.lean"
done
```

Each final command must exit cleanly. The corresponding axiom reports below list only the allowed axioms or subsets. Development failures have no evidentiary weight. The modules are independent, so a definition with a similar name in another module supplies no unstated bridge.

## Author checks

The six authors worked concurrently. All Lean and Lake calls ran serially in one process group at a time, with two threads. The 34 calls, including version preflight and 13 unsuccessful development calls, used **95.509 seconds** of the 240-second author allowance. At least 60 seconds of the 300-second total were reserved for one independent replay. The largest recorded peak was 2828904 KiB. This measure uses sampled process-group RSS and child high water marks. The per-group limit was 10 GiB.

The [original six probes](https://github.com/amaybaum/incompleteness/commit/479690ec6594117f9d4577068325c3d8c0168df5) ended at call 28. Calls 29–33 pursued L2 and L5 on the same L2 definitions. Call 34 checked both additions in one file, with the original 418 lines unchanged. Earlier calls cited by branch notes refer to the corresponding milestones. The six final runs below all exited 0 and produced 113 explicit axiom reports in total. These are inspections of selected statements and their dependencies, including controls. The count is not a count of discoveries.

| Source | Call | Seconds | Peak KiB | Reports | SHA-256 |
|---|---:|---:|---:|---:|---|
| [L1.lean](L1.lean) | 24 | 1.880 | 1654332 | 17 | `86701e5c6c854ad7981dfb80f8234a6de7123a6abe3f9debcd571ad321d284b9` |
| [L2.lean](L2.lean) | 34 | 4.705 | 2614700 | 34 | `a1986a2209728c3d835cb3910317671632d9a822c36bba864f54904d4abcf176` |
| [L3.lean](L3.lean) | 16 | 3.279 | 2770024 | 8 | `654d3d0936c4b0723397c58796d9fd67c90f6e403b4527c9a2b546fc7a30935a` |
| [L4.lean](L4.lean) | 23 | 4.565 | 1870152 | 28 | `8b32746ac909f7b4bb9336b2fd28212b0722e3d6012edf22eeb3eba654b2e21e` |
| [L5.lean](L5.lean) | 25 | 1.832 | 1655020 | 11 | `c72bb59da7e7b9287db14a411db03dd6635baf18bc364239f3db01dba92d73b8` |
| [L6.lean](L6.lean) | 27 | 3.128 | 2828904 | 15 | `51c17bd3d285a31e2f0861012e46ebeed30c8629cc120456f3be88f1b85c9f3b` |

Calls in order, with an asterisk for a nonzero exit. Each number below is the charged wall time in seconds. The first call is the version check. S2 and S5 used their respective scratch module names, and joined used the final L2.

```text
 1 preflight  0.050
 2 L3         2.467 *
 3 L3         2.113
 4 L4         1.528 *
 5 L1         1.519 *
 6 L3         2.851 *
 7 L4         1.799
 8 L1         1.473
 9 L2         2.543 *
10 L6         2.442
11 L3         2.788 *
12 L2         2.781
13 L5         1.482
14 L4         2.419
15 L1         1.737 *
16 L3         3.279
17 L5         1.757
18 L6         3.236 *
19 L2         2.999 *
20 L1         2.276 *
21 L4         5.572
22 L1         2.144 *
23 L4         4.565
24 L1         1.880
25 L5         1.832
26 L6         2.964 *
27 L6         3.128
28 L2         3.304
29 S5         5.262
30 S2         3.689
31 S5         4.500
32 S2         3.980 *
33 S2         4.445
34 joined     4.705
```

## Axiom reports from the final runs

### L1.lean

```text
'L1.affine' does not depend on any axioms
'L1.acquire' does not depend on any axioms
'L1.distinct' depends on axioms: [propext, Quot.sound]
'L1.all_high' depends on axioms: [propext, Quot.sound]
'L1.pickup_twice' depends on axioms: [propext, Quot.sound]
'L1.pickup_zero' depends on axioms: [propext, Quot.sound]
'L1.tick_twice' does not depend on any axioms
'L1.executable' depends on axioms: [propext, Classical.choice, Quot.sound]
'L1.no_common' depends on axioms: [propext, Quot.sound]
'L1.every_deletion' depends on axioms: [propext, Quot.sound]
'L1.compile_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'L1.flat_even' depends on axioms: [propext, Quot.sound]
'L1.meet_high' depends on axioms: [propext, Quot.sound]
'L1.broken_odd' depends on axioms: [propext, Quot.sound]
'L1.once_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'L1.controlled_twice' depends on axioms: [propext, Quot.sound]
'L1.concrete_repair' depends on axioms: [propext, Quot.sound]
```

### L2.lean

```text
'L2.local_balance' depends on axioms: [propext, Quot.sound]
'L2.cancel_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
'L2.covers_full' depends on axioms: [propext, Classical.choice, Quot.sound]
'L2.propagate' depends on axioms: [propext, Classical.choice, Quot.sound]
'L2.width_one' depends on axioms: [propext]
'L2.width_two' depends on axioms: [propext]
'L2.fibre' depends on axioms: [propext, Classical.choice, Quot.sound]
'L2.sharp_five' depends on axioms: [propext]
'L2.cross' depends on axioms: [propext, Classical.choice, Quot.sound]
'L2.selector' depends on axioms: [propext, Classical.choice, Quot.sound]
'L2.fixed_sum' depends on axioms: [propext, Quot.sound]
'L2.separated_origin' depends on axioms: [propext, Classical.choice, Quot.sound]
'L2.mixed_three' depends on axioms: [propext]
'L2.parity_control' depends on axioms: [propext]
'L2First.Changes.both' depends on axioms: [propext, Classical.choice, Quot.sound]
'L2First.First.fixed' depends on axioms: [propext, Classical.choice, Quot.sound]
'L2First.BiasChanges.varies' depends on axioms: [propext, Classical.choice, Quot.sound]
'L2First.opposite' depends on axioms: [propext, Classical.choice, Quot.sound]
'L2First.corner' depends on axioms: [propext, Classical.choice, Quot.sound]
'L2First.Exact.coordinate' depends on axioms: [propext, Classical.choice, Quot.sound]
'L2First.first_events' depends on axioms: [propext, Classical.choice, Quot.sound]
'L2First.Varies.earlier' depends on axioms: [propext, Classical.choice, Quot.sound]
'L2First.prior_required' depends on axioms: [propext, Classical.choice, Quot.sound]
'L2First.distributed' depends on axioms: [propext, Classical.choice, Quot.sound]
'L5Cubic.disjoint' depends on axioms: [propext]
'L5Cubic.small' depends on axioms: [propext, Classical.choice, Quot.sound]
'L5Cubic.shift' depends on axioms: [propext, Quot.sound]
'L5Cubic.common_shift' depends on axioms: [propext, Quot.sound]
'L5Cubic.stencil' depends on axioms: [propext, Classical.choice, Quot.sound]
'L5Cubic.arithmetic' depends on axioms: [propext]
'L5Cubic.selection' depends on axioms: [propext, Classical.choice, Quot.sound]
'L5Cubic.current_collision' depends on axioms: [propext, Classical.choice, Quot.sound]
'L5Cubic.no_current_reader' depends on axioms: [propext, Classical.choice, Quot.sound]
'L5Cubic.predecessor' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### L3.lean

```text
'L3.gap_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'L3.all_values' depends on axioms: [propext, Classical.choice, Quot.sound]
'L3.all_starts' depends on axioms: [propext, Classical.choice, Quot.sound]
'L3.Reader.range_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'L3.Reader.criterion' depends on axioms: [propext, Classical.choice, Quot.sound]
'L3.fixed_lag_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'L3.pair_free' depends on axioms: [propext, Classical.choice, Quot.sound]
'L3.remote_cycle' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### L4.lean

```text
'RoundedRectangle.restore' depends on axioms: [propext, Quot.sound]
'RoundedRectangle.rem3_bounds' depends on axioms: [propext, Classical.choice, Quot.sound]
'RoundedRectangle.error4_bounds' depends on axioms: [propext, Classical.choice, Quot.sound]
'RoundedRectangle.centered_eq' depends on axioms: [propext, Quot.sound]
'RoundedRectangle.three_inverse' depends on axioms: [propext, Quot.sound]
'RoundedRectangle.local_contrast' depends on axioms: [propext, Quot.sound]
'RoundedRectangle.nine_distinct' depends on axioms: [propext, Quot.sound]
'RoundedRectangle.no_sum_wrap' depends on axioms: [propext, Classical.choice, Quot.sound]
'RoundedRectangle.gather_eq' depends on axioms: [propext, Quot.sound]
'RoundedRectangle.sum_wrap' depends on axioms: [propext, Quot.sound]
'RoundedRectangle.first_law' depends on axioms: [propext, Quot.sound]
'RoundedRectangle.flag_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'RoundedRectangle.continuous_path' depends on axioms: [propext, Classical.choice, Quot.sound]
'RoundedRectangle.three_history_cone' depends on axioms: [propext, Classical.choice, Quot.sound]
'RoundedRectangle.whole_window' depends on axioms: [propext, Classical.choice, Quot.sound]
'RoundedRectangle.run_evolve' does not depend on any axioms
'RoundedRectangle.separate_slices' depends on axioms: [propext, Quot.sound]
'RoundedRectangle.first_two' depends on axioms: [propext, Quot.sound]
'RoundedRectangle.only_parent' depends on axioms: [propext]
'RoundedRectangle.prepared_flag' depends on axioms: [propext, Quot.sound]
'RoundedRectangle.sharp' depends on axioms: [propext, Quot.sound]
'RoundedRectangle.equality_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'RoundedRectangle.equality_no_wrap' depends on axioms: [propext, Classical.choice, Quot.sound]
'RoundedRectangle.antipodal_bypass' depends on axioms: [propext, Quot.sound]
'RoundedRectangle.additive_summary' does not depend on any axioms
'RoundedRectangle.silence_and_bypass' does not depend on any axioms
'RoundedRectangle.relay_and_loss' does not depend on any axioms
'RoundedRectangle.lag_cancellation' does not depend on any axioms
```

### L5.lean

```text
'DelayedUse.contact_iff' does not depend on any axioms
'DelayedUse.free_summaries' depends on axioms: [propext]
'DelayedUse.obstruction' does not depend on any axioms
'DelayedUse.reversible' depends on axioms: [propext, Quot.sound]
'DelayedUse.retention' does not depend on any axioms
'DelayedUse.isolation' depends on axioms: [propext, Quot.sound]
'DelayedUse.bounds' depends on axioms: [propext, Quot.sound]
'DelayedUse.no_fixed_code' depends on axioms: [Quot.sound]
'DelayedUse.no_earlier_data' depends on axioms: [propext, Quot.sound]
'DelayedUse.sharp' does not depend on any axioms
'DelayedUse.alternatives' does not depend on any axioms
```

### L6.lean

```text
'ComparisonAccess.reverse_overlap' does not depend on any axioms
'ComparisonAccess.overlap_forces_square' depends on axioms: [Quot.sound]
'ComparisonAccess.downstream_gate' depends on axioms: [propext, Classical.choice, Quot.sound]
'ComparisonAccess.flip_twice' does not depend on any axioms
'ComparisonAccess.clean_iff' depends on axioms: [propext, Quot.sound]
'ComparisonAccess.unscored_carrier' depends on axioms: [propext, Classical.choice, Quot.sound]
'ComparisonAccess.effect_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'ComparisonAccess.return_of_reversor' depends on axioms: [propext, Quot.sound]
'ComparisonAccess.return_finite' depends on axioms: [propext, Classical.choice, Quot.sound]
'ComparisonAccess.return_endpoints' depends on axioms: [propext, Classical.choice, Quot.sound]
'ComparisonAccess.mix_back' depends on axioms: [propext, Quot.sound]
'ComparisonAccess.sharp_tag' depends on axioms: [propext, Quot.sound]
'ComparisonAccess.discard' depends on axioms: [propext, Quot.sound]
'ComparisonAccess.recode' depends on axioms: [propext, Classical.choice, Quot.sound]
'ComparisonAccess.rotation_moves' depends on axioms: [propext, Classical.choice, Quot.sound]
```
