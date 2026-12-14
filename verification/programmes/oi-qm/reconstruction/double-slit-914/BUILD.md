# Kernel checks for the conditional apparatus

**Goal link (§A.47).** Identify exactly which of the [#914 conclusions](RESULT.md) are consequences of the mathematical models. [Approved plan](PLAN.md) · [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7692267646) · [Tests recorded before outputs](TESTS.md).

Use Linux x86-64, Lean 4.33.0 (`d8b18978322de05a8f3dba51ef03cf5461676c17`) and Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. The source comparison uses [00377ebf](https://github.com/amaybaum/incompleteness/commit/00377ebf083e497eeda6397c4c62b860f67428b2). For a clean reproduction copy `verification/lean-mathlib/lean-toolchain`, `verification/lean-mathlib/lakefile.toml` and [the manifest snapshot](https://github.com/amaybaum/incompleteness/blob/00377ebf083e497eeda6397c4c62b860f67428b2/verification/programmes/oi-qm/reconstruction/joint-realization-914-20261212/lake-manifest.snapshot.json#L1) as `lake-manifest.json` to an isolated project. Their respective SHA-256 digests are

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
for module in L1 L2 L3 L4 L5 L6 S3 S6
do
  lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/$module.lean"
done
```

Each final command must exit cleanly. The corresponding axiom reports below list only the allowed axioms or subsets. Development failures have no evidentiary weight. The modules are independent, so a definition with a similar name in another module supplies no unstated bridge.

## Author checks

Six initial modules, two follow-ups, one coordinating writer. The early handoff to [the selected follow-ups](SELECTION.md) used the remaining active time without extending any phase limit. The total ceiling is 90 elapsed minutes charged from 08:23:55 UTC on 14 December 2026. The admission interval ended at 08:31:55 UTC. Source and review links in the unmodified plan review refer to the package as delivered to the owner. The same reviewed plan is alongside it here.

The author calls used 84.500 seconds in 17 calls, including the version check and 7 unsuccessful development calls. The largest recorded process-group peak was 2583864 KiB (sampled resident set and child high water marks). Calls were serialized with two threads, a 10 GiB cap and a 300-second overall Lean and Lake allowance including at least 60 seconds set aside for one independent replay. No additional dependencies, broad campaign or workflow dispatch.

Each of the files below passed at the listed call. There are 47 explicit axiom reports. Their number is a reproduction check. It counts neither independent discoveries nor experimental validations.

| Source | Author call | Elapsed s | Peak KiB | Reports | SHA-256 |
|---|---:|---:|---:|---:|---|
| [L1.lean](L1.lean) | 5 | 16.086 | 2278024 | 1 | `523f462f3539adc47c2fbf8d99ae6224254b3f0468295ec3e01ffdd9cb56c30e` |
| [L2.lean](L2.lean) | 15 | 13.930 | 2067856 | 8 | `b48952b6ced13e457998573cee708a51008b54a1b06306bf851fa4b6d5dfe36a` |
| [L3.lean](L3.lean) | 13 | 2.711 | 1690904 | 8 | `939f0b0124530464b62d57489e529393bf17b8844849c125475cc11ff29f340d` |
| [L4.lean](L4.lean) | 3 | 1.721 | 1638680 | 6 | `20c3fa2399e7a06ab3c7071df0dfae9161069251b4512494335589f1bc346eab` |
| [L5.lean](L5.lean) | 14 | 1.832 | 1653960 | 9 | `27abcfb02601535237df701980c1b7caf1406efd630de1a5c14f5be33e4d0396` |
| [L6.lean](L6.lean) | 8 | 3.432 | 2583864 | 5 | `9608463a8da4873e6eb1ab81faca732768862a808e6f1bf4c8619df7a47cb9e1` |
| [S3.lean](S3.lean) | 17 | 2.101 | 1631460 | 7 | `042111649b8c13a5e52431d132bd630eb8a23226e9711444f505494fca85179e` |
| [S6.lean](S6.lean) | 16 | 3.716 | 2582760 | 3 | `c809c66c3094b01818a7690cb119c7dd6f4b6d874c10fd7d58cde9bc07090d84` |

The final statements and their hypotheses are in the modules. The corresponding analytical reports connect each statement to the experiment. In particular L2 proves values for the rounded rule. L3 and S3 use the corresponding numerical inputs, with the identification between the separately defined data types made in the reports. L4 and L5 require a translation between delivered pulse lists and ordered timestamp lists retaining multiplicities. L6 and S6 encode threshold comparisons. Their polarization formulas and continuous distributions are analytical.

### Charge record

Each entry gives the call number, module or preflight, elapsed seconds and exit status.

```text
 1 preflight  0.048 0
 2 L4         1.752 1
 3 L4         1.721 0
 4 L2         2.869 0
 5 L1         16.086 0
 6 L5         2.314 1
 7 L6         4.138 1
 8 L6         3.432 0
 9 L2         19.965 1
10 L3         2.805 1
11 L3         3.103 1
12 L5         1.977 1
13 L3         2.711 0
14 L5         1.832 0
15 L2         13.930 0
16 S6         3.716 0
17 S3         2.101 0
```

### Deterministic evidence

The following is the expected axiom set for each named check. A dash means no axioms. No new axioms, native evaluation or unproved steps are used. Exact theorem text is in the sources.

**L1.lean**

- [propext, Classical.choice, Quot.sound] · `DoubleSlit.L1.attainable`

**L2.lean**

- – · `SlitContact.simultaneous`, `SlitContact.contact`, `SlitContact.response_formula`, `SlitContact.collision`, `SlitContact.insufficient`, `SlitContact.extra_bit`, `SlitContact.restored`, `SlitContact.shifted`

**L3.lean**

- [propext, Quot.sound] · `LocalScreen.first_flag`, `LocalScreen.stock_box`, `LocalScreen.free_gaps`, `LocalScreen.two_ticks`
- [propext, Classical.choice, Quot.sound] · `LocalScreen.local_parity`, `LocalScreen.screen_parity`, `LocalScreen.failure_bound`, `LocalScreen.control`

**L4.lean**

- – · `BufferedCoincidence.pooling`
- [propext, Classical.choice, Quot.sound] · `BufferedCoincidence.count_identity`, `BufferedCoincidence.weighted_identity`, `BufferedCoincidence.equality_iff`, `BufferedCoincidence.deadline_iff`
- [propext] · `BufferedCoincidence.committed`

**L5.lean**

- [propext, Quot.sound] · `L5.balance`, `L5.extract`, `L5.sameDisplay`
- [propext, Classical.choice, Quot.sound] · `L5.adjacent`, `L5.shortTests`, `L5.unitDegree`, `L5.singleTest`, `L5.pairTest`, `L5.laterTest`

**L6.lean**

- [propext, Classical.choice, Quot.sound] · `PlateContact.strip_test`, `PlateContact.coeff_test`, `PlateContact.two_contacts`, `PlateContact.product_read`, `PlateContact.shifted_read`

**S3.lean**

- [propext, Quot.sound] · `FlankCover.same_trace`, `FlankCover.false_edge`, `FlankCover.forcing`
- [propext, Classical.choice, Quot.sound] · `FlankCover.bound`, `FlankCover.budget`
- [propext] · `FlankCover.route_table`, `FlankCover.route_cost`

**S6.lean**

- [propext, Classical.choice, Quot.sound] · `AngleStock.forced_lower`, `AngleStock.overlap_bound`, `AngleStock.full_path`
