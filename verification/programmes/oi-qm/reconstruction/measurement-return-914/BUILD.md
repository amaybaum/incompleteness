# Reproduction of the two-answer obstruction

**Goal link (§A.47).** [The physical comparison](ANALYSIS.md) asks if two individually achievable answers can be committed in sequence. The new Lean argument establishes the limit on the dump policy class, including arbitrary private memory encoded in the fixed prefix. It uses only Std. The return construction and physical interpretations are paper arguments.

## Environment

Use the repository [pinned dependencies][build]. Lean 4.33.0 for x86_64 Linux, release commit d8b18978322de05a8f3dba51ef03cf5461676c17. Confirmed the toolchain, manifest and lakefile pins, with Mathlib at db584cd6d46c92f209a44c0f1c829460d327499d. No Mathlib compilation or Lake invocation was needed. Set the Lean binary directory first in PATH, S to the directory containing [Return.lean](Return.lean), O to a separate empty output directory and LEAN_PATH to O. Serialize runs. The reviewer uses a separate copy and output directory.

```sh
export LEAN_NUM_THREADS=2
lean --version
lean --root="$S" -DwarningAsError=true -o "$O/Return.olean" "$S/Return.lean"
```

The first command invoking Lean was the version probe. All subsequent invocations used the second command above. Runs two and three were superseded development edits of the one module. Their failures concerned a binder warning and the placement of a documentation comment. Their hashes identify the charged attempts only. The final row is the source to replay.

| Run | Command | Exit | Wall s | Peak KiB | Source SHA-256 |
|---|---|---|---|---|---|
| 1 | preflight | 0 | 0.091 | 86600 | none |
| 2 | check | 1 | 3.587 | 787520 | `1223f2a06b10e7400975d2cb009ce748d349daeef875a3418ffaab3a930ed191` |
| 3 | check | 1 | 4.519 | 796840 | `e631e762962260b8a38fae5be3d5cc96cb0a369d8a3433decb0cb16c46090d98` |
| 4 | check | 0 | 2.339 | 809192 | `0a7ff86be432190165f9ade4c06873198486508210455e9da3238c3ce268c372` |

Total author charge 10.536 seconds of 110. Limit of 180 including 70 reserved for review. Ten GiB ceiling. Purely deductive comparisons here, no numerical search or trials. Each of `sqUp`, `sqLow`, `margins`, `quiet`, `dumped` and `bothOrders` in namespace MeasurementReturn reports exactly `[propext, Classical.choice, Quot.sound]`. No new axiom, placeholder or unsafe proof. See the independent review for the separate replay.

[build]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/history-origin-914/BUILD.md#L5-L15
