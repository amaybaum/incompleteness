# Lean evidence for the slit, preparation and service comparisons

**Goal link (§A.47).** Identify exactly which of the [#914 conclusions](RESULT.md) are consequences of the mathematical models. [Approved plan](PLAN.md) · [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7694855823) · [Tests recorded before outputs](TESTS.md).

Use Linux x86-64, Lean 4.33.0 (`d8b18978322de05a8f3dba51ef03cf5461676c17`) and Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. The source comparison uses [7176868b](https://github.com/amaybaum/incompleteness/commit/7176868b9bfdb34338b32bc77af58058f8a0bb45). For a clean reproduction copy `verification/lean-mathlib/lean-toolchain`, `verification/lean-mathlib/lakefile.toml` and [the manifest snapshot](https://github.com/amaybaum/incompleteness/blob/7176868b9bfdb34338b32bc77af58058f8a0bb45/verification/programmes/oi-qm/reconstruction/joint-realization-914-20261212/lake-manifest.snapshot.json#L1) as `lake-manifest.json` to an isolated project. Their respective SHA-256 digests are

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
for module in L1 L2 L3 L4 L5 L6 S4 S6
do
  lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/$module.lean"
done
```

Each final command must exit cleanly. The corresponding axiom reports below list only the allowed axioms or subsets. Development failures have no evidentiary weight. The modules are independent, so a definition with a similar name in another module supplies no unstated bridge.

## Author checks

Six concurrent authors handed off their results for [two selected developments](SELECTION.md). The 90-minute clock started at 10:04:46 UTC on 14 December 2026. The admission interval closed at 10:12:46 UTC. The selection was recorded before follow-up work. The unmodified independent plan review links to the original package. The same approved plan is [here](PLAN.md).

The author commands used 96.898 seconds in 29 calls including setup, exploratory and 7 unsuccessful calls. Call 5 hit its per-attempt limit. No failed or exploratory command is relied upon as a certificate. Maximum recorded memory 3747780 KiB from process group samples and child high water marks. One group at a time, at most two threads, 10 GiB ceiling, 300 seconds total with at least 60 reserved for one independent replay. No verification campaign, new dependencies or manual workflow run.

There are 63 explicit axiom reports. These identify which statements were checked.

| Source | Call | Elapsed s | Peak KiB | Reports | SHA-256 |
|---|---:|---:|---:|---:|---|
| [L1.lean](L1.lean) | 7 | 2.757 | 1657620 | 12 | `54a4c65c3f5b6bd3be9d4cc04b15e2457c249706d31730d671901aae6bf21887` |
| [L2.lean](L2.lean) | 20 | 2.904 | 1823024 | 10 | `fc34698c00e258d5afdb6998e0bfb52d61d6889c62a3275fd31e3520a548b47b` |
| [L3.lean](L3.lean) | 21 | 3.027 | 2592840 | 9 | `2161ea6bbf4c6405fe5ac53004bf318a13ff7d986858fb6b9235bfd5585b826a` |
| [L4.lean](L4.lean) | 17 | 2.516 | 2596924 | 6 | `d8e2865967a7aa24ddec43707c93abb8ff622ca0e7385e826d8106932581cde6` |
| [L5.lean](L5.lean) | 13 | 2.854 | 2572404 | 6 | `357384500185207ca861d250bbfb5ee7882fc22716413c8608cd978438f0c2d1` |
| [L6.lean](L6.lean) | 19 | 3.260 | 2995332 | 5 | `df5c1f8b263786e87c150e4d95ec9ada2a105c54cbe38183e58b083a1c9f81b4` |
| [S4.lean](S4.lean) | 27 | 4.626 | 3654348 | 9 | `f23d4e03af7cadf5befaa62487b8d679e36d74ff67ed53d163ac12afd163446d` |
| [S6.lean](S6.lean) | 29 | 1.487 | 1630736 | 6 | `addf54813128b6bf3850a284769d8f42e87fefd7909a31337a9de4e595bb5024` |

L1 includes an infinite-field leading-contact result. L2 checks scalar arithmetic and finite packed identities. L4 and S4 reuse the packed representation. The absence of digit interference, geometric stencil on the dependency cones and identification with the physical contact are analytical bridges. L3 and L4 also prove real-valued threshold and preparation statements. L5, L6 and S6 check action, contrast and service statements under the named hypotheses. The translations from apparatus to these hypotheses, integrations over proposed input laws, time-order and matching claims made outside the modules remain paper arguments. No reported run certifies an experimental calibration.

### Charge record

Call, role, elapsed seconds and exit.

```text
 1 preflight   0.048 0
 2 L2          1.571 0
 3 L2          1.452 0
 4 L2          1.626 0
 5 L4         28.733 -9
 6 L1          1.807 0
 7 L1          2.757 0
 8 L2          2.208 1
 9 L2          1.742 0
10 L4          1.623 0
11 L2          2.326 0
12 L6          3.112 0
13 L5          2.854 0
14 L2          2.661 0
15 L2          2.664 0
16 L3          3.712 1
17 L4          2.516 0
18 L3          2.837 1
19 L6          3.260 0
20 L2          2.904 0
21 L3          3.027 0
22 S4          2.032 0
23 S4          3.439 0
24 S6          1.606 1
25 S6          1.443 0
26 S4          5.201 1
27 S4          4.626 0
28 S6          1.624 1
29 S6          1.487 0
```

### Axiom reports

For each group the items share exactly the stated axiom set.

**L1.lean**

- [propext, Classical.choice, Quot.sound] · `SlitFront.signed_out`, `SlitFront.range_delta`, `SlitFront.small_shift`, `SlitFront.small_delta`, `SlitFront.cancels`, `SlitFront.two_rounds`, `SlitFront.attenuation`, `SlitFront.exit_iff`, `SlitFront.passage`
- [propext, Quot.sound] · `SlitFront.delta_formula`, `SlitFront.later`, `SlitFront.leading`

**L2.lean**

- [propext, Classical.choice, Quot.sound] · `SlitScreen.scalar`, `SlitScreen.compatible`
- [propext] · `SlitScreen.both`, `SlitScreen.left`, `SlitScreen.right`, `SlitScreen.closed`, `SlitScreen.bare`, `SlitScreen.survivor`, `SlitScreen.first`, `SlitScreen.meet`

**L3.lean**

- [propext, Classical.choice, Quot.sound] · `CommonReturn.clock`, `CommonReturn.attained`, `CommonReturn.edge_iff`, `CommonReturn.interval`, `CommonReturn.weak`, `CommonReturn.whole`, `CommonReturn.possible_gap`, `CommonReturn.fixed_local`, `CommonReturn.costs`

**L4.lean**

- [propext] · `Preparation.bare`, `Preparation.both`
- [propext, Classical.choice, Quot.sound] · `Preparation.gain_required`, `Preparation.joint`, `Preparation.uniform`, `Preparation.budget`

**L5.lean**

- [propext, Classical.choice, Quot.sound] · `PartnerContact.Quiet.sole_iff`, `PartnerContact.Quiet.adverse_iff`, `PartnerContact.Quiet.both_iff`, `PartnerContact.Quiet.fresh`, `PartnerContact.Quiet.signal_read`, `PartnerContact.common_gate_iff`

**L6.lean**

- [propext, Classical.choice, Quot.sound] · `SecondSlot.necessary`, `SecondSlot.sufficient`, `SecondSlot.zero_allowance`, `SecondSlot.gate`, `SecondSlot.joint`

**S4.lean**

- [propext] · `OrderedStarts.closed`, `OrderedStarts.left`, `OrderedStarts.right`, `OrderedStarts.both`, `OrderedStarts.bare`, `OrderedStarts.settled`
- [propext, Classical.choice, Quot.sound] · `OrderedStarts.exclusion`, `OrderedStarts.later`, `OrderedStarts.centre`

**S6.lean**

- [propext, Classical.choice, Quot.sound] · `PooledService.Column.lost`, `PooledService.Column.difference`, `PooledService.failure`, `PooledService.mixed`, `PooledService.audit`
- none · `PooledService.Column.blocked`
