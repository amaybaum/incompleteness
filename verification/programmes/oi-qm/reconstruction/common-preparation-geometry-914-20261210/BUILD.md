# Reproduce the focused Lean check

Use the existing pinned Lake project with the three imports listed in [the runner record](RUNNER-PREFLIGHT.md). The project uses Lean v4.33.0 at `d8b18978322de05a8f3dba51ef03cf5461676c17` and Mathlib at `db584cd6d46c92f209a44c0f1c829460d327499d`. The prior pinned setup supplies the Lake configuration and manifest. [Original runner setup](https://github.com/amaybaum/incompleteness/blob/de98d7b60ba524affe7728696becbaa49a9aa816/verification/programmes/oi-qm/born/born-geom-full-history-lean-1059-20261210/BUILD.md#L1)

Set the three paths to the result source, configured pinned Lake project and pinned compiler binaries.

```bash
set -eu
source_dir=/absolute/path/to/preparation-geometry-result
project_dir=/absolute/path/to/pinned-Lake-project
lean_bin_dir=/absolute/path/to/lean-4.33.0-linux/bin

cd "$project_dir"
sha256sum lake-manifest.json "$source_dir/PreparationGeometry.lean"
PATH="$lean_bin_dir:$PATH" lake env lean --root="$source_dir" -DwarningAsError=true \
  "$source_dir/PreparationGeometry.lean"
```

The checked manifest and source hashes and the two `#print axioms` results appear in [the kernel record](KERNEL-CHECK.txt). The proof covers the simultaneous affine-image and dual sharp-space equivalence on a feasible common fibre, and the cardinalities of nonempty affine preimages. The KL accounting, budget theorem, fixture and physical application are paper results in [the result](RESULT.md).
