# Reproduce the full-history Lean checks

The standalone files use Lean v4.33.0 at `d8b18978322de05a8f3dba51ef03cf5461676c17`, Lake `5.0.0-src+d8b1897`, Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d` and the pinned OI Lake configuration at `12100831c4bdeb795d814102b5955f9b63154ecb`. The preregistered `lake-manifest.snapshot.json` has SHA-256 `acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53`. Use the preserved v4.33.0 scratch setup to install the exact binary and initialize the pinned Lake project. [Pinned setup and mirror procedure](https://github.com/amaybaum/incompleteness/blob/d5e767e3650f4093b9cd0363269b7d7e74ac1c4a/verification/programmes/oi-qm/reconstruction/comp1-lean-bridge-868-20261209/BUILD.md#L1-L67)

Set the three paths below to the standalone source directory, the configured scratch Lake project and a Git repository with the source blobs. Make the pinned compiler and Lake available on `PATH`.

```bash
set -eu
source_dir=/absolute/path/to/full-history-Lean-source
project_dir=/absolute/path/to/pinned-Lake-project
source_repo=/absolute/path/to/archived-OI-repository
build_dir=$(mktemp -d)

cd "$project_dir"
cmp "$source_dir/lake-manifest.snapshot.json" lake-manifest.json
export MATHLIB_CACHE_GET_URL=https://cache.mathlib.org/mathlib4
export MATHLIB_CACHE_DIR="$build_dir/cache"
lake exe cache get Mathlib.LinearAlgebra.Isomorphisms \
  Mathlib.LinearAlgebra.Matrix.ToLin Mathlib.Logic.Function.Iterate \
  Mathlib.Tactic.FinCases Mathlib.Tactic.NormNum Mathlib.Data.Fin.VecNotation \
  Mathlib.LinearAlgebra.Matrix.Rank

git -C "$source_repo" cat-file blob 4eb5adef8f4b5b6f5e57eddaf10d6ccc54f7fef3 \
  > "$build_dir/certificates.json"
git -C "$source_repo" cat-file blob 17e61a03ea87ebcbad334f09de2568419936f049 \
  > "$build_dir/BORN-RESTRICT-RESULT.md"
python3 "$source_dir/extract_archive_inputs.py" "$build_dir/certificates.json" \
  "$build_dir/BORN-RESTRICT-RESULT.md" > "$build_dir/BORNFullHistoryArchiveData.lean"
cmp "$source_dir/BORNFullHistoryArchiveData.lean" "$build_dir/BORNFullHistoryArchiveData.lean"

lake env lean --root="$source_dir" -DwarningAsError=true \
  -o "$build_dir/BORNFullHistory.olean" "$source_dir/BORNFullHistory.lean"
lake env lean --root="$source_dir" -DwarningAsError=true \
  -o "$build_dir/BORNFullHistoryArchiveData.olean" "$source_dir/BORNFullHistoryArchiveData.lean"
LEAN_PATH="$build_dir" lake env lean --root="$source_dir" -DwarningAsError=true \
  "$source_dir/BORNFullHistoryArchive.lean"
```

The extractor checks both Git blob identities, preserves all word occurrences and raw effect coordinates, and provides rational right-inverse witnesses for the leading singleton rows. The kernel checks those witnesses, the singleton alignment and the full-word factorization. The existing paper archive supplies the exact input data. Read `LEAN-CHECK.txt` for the compiler output and axiom reports from the focused checks.
