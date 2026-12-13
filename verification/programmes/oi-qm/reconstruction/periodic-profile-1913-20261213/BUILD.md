# #1913 · Reproduction of the periodic-profile proof

[Approved scope](PLAN.md) · [Freeze](https://github.com/amaybaum/incompleteness/issues/1913#issuecomment-7666887019) · [Proof](PeriodicProfile.lean) · [Kernel output and axiom reports](LEAN-CHECK.txt)

**Goal link (§A.47).** Isolate the reusable recurrence and rigidity statements and show exactly how the reduced W2 law supplies the hypotheses. The connection to the original physical update remains [a paper argument](https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/oi-qm/reconstruction/particle-internal-motion-1913-20261213/RESULT.md#L9-L24).

## Pinned inputs

Use base `f67ec41287fa365790a94d6fb3ae8427a74720fd`, Linux x86-64, Lean 4.33.0 (`d8b18978322de05a8f3dba51ef03cf5461676c17`) and Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. The source of [CombRealization](https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/lean-mathlib/OIBridge/CombRealization.lean#L41-L91) matched this revision. The existing isolated project already had the matching dependencies.

| File | SHA-256 |
|---|---|
| PLAN.md | `aa68b0cd3c2509847dd2705307df17569cf9e26487c8177d42b76d4924da7480` |
| lean-toolchain | `302cd63c54178885b89e669f33b38f12f4dd7ae7e5cac537b3203e3768d8fb2b` |
| lakefile.toml | `c776554aac324d25f2ccdee0d948d1a08c1835d0014c146c295cb5c9d903a0c1` |
| lake-manifest.json | `acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53` |
| CombRealization.lean | `bf448fb45ad43eb5b46592082eb6debd5dbcf6ed6c1511090c6f3b669e6b7a9e` |
| PeriodicProfile.lean | `61877625df69ed7d31bf0e83aee5b351489470d7c3be09ce5b529c08e7baca5e` |
| LEAN-CHECK.txt | `80d56f65491c978a33d2dd068bdf3bab3cb369c01bc449d5394e1dffd5e848bd` |

## Reproduction

Set `BASE` to the absolute base checkout and `SOURCE` to this record's absolute directory. Use the pinned toolchain on PATH. Start in an isolated directory. For an existing matching project skip the three input copies and cache fetch. In either case check the manifest and dependency revision, then compile the existing dependency and the one proof file. The dependency prints its own reports. Only the new module's output is compared with `LEAN-CHECK.txt`.

```bash
set -eu
export LEAN_NUM_THREADS=2 MATHLIB_NO_CACHE_ON_UPDATE=1
export MATHLIB_CACHE_GET_URL=https://cache.mathlib.org/mathlib4
export MATHLIB_CACHE_DIR="$PWD/cache"
BRIDGE="$BASE/verification/lean-mathlib"
LOCK="$BASE/verification/programmes/oi-qm/reconstruction/joint-realization-914-20261212/lake-manifest.snapshot.json"
cp "$BRIDGE/lean-toolchain" .
cp "$BRIDGE/lakefile.toml" .
cp "$LOCK" lake-manifest.json
lean --version
lake exe cache get Mathlib.Data.Fintype.Pigeonhole Mathlib.Data.Finset.Card Mathlib.Algebra.Ring.Periodic Mathlib.Data.Finite.Prod Mathlib.Data.Int.Interval Mathlib.Data.Int.LeastGreatest Mathlib.Order.Monotone.Basic
cmp lake-manifest.json "$LOCK"
test "$(git -C .lake/packages/mathlib rev-parse HEAD)" = db584cd6d46c92f209a44c0f1c829460d327499d
mkdir -p .lake/build/lib/lean/OIBridge
lake env lean --root="$BRIDGE" -o .lake/build/lib/lean/OIBridge/CombRealization.olean "$BRIDGE/OIBridge/CombRealization.lean"
lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/PeriodicProfile.lean" > check.txt 2>&1
cmp check.txt "$SOURCE/LEAN-CHECK.txt"
```

## Author check

The window began on 13 December 2026 at 05:41:55 UTC. The toolchain, manifest, Mathlib revision, dependency source, disk and memory were checked before compilation. Author work used the existing cache and two Lean threads. Process-group sampling and child high-water marks recorded peak resident use. All times below include process overhead.

| Call | Exit | Seconds | Peak KiB |
|---|---:|---:|---:|
| Lean version | 0 | 0.107 | 86728 |
| CombRealization | 0 | 2.255 | 2467168 |
| Development, style warning | 1 | 2.257 | 2689368 |
| Recurrence and rigidity | 0 | 2.159 | 2704572 |
| Development, type inference | 1 | 2.355 | 2735516 |
| All three targets | 0 | 2.149 | 2732808 |

The two development failures were corrected in the source. The final 195-line module passed with warnings treated as errors and gave the three axiom reports unchanged in [LEAN-CHECK.txt](LEAN-CHECK.txt). The six calls used 11.282 seconds of the 300 seconds available including independent replay. Peak observed author use was 2735516 KiB against the 12 GiB process-group ceiling. The independent review records its own use. No new dependency, toolchain change or broad build was needed.
