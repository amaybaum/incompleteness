# COMP-1 pinned Lean build

The successful Cloud run used Lean v4.33.0 on x86-64 Linux, the OI source at `825b9ccd7e92eabe661eb695d17f444b2a12687e`, and Mathlib v4.33.0 at `db584cd6d46c92f209a44c0f1c829460d327499d`. The compiler reported commit `d8b18978322de05a8f3dba51ef03cf5461676c17`. Lake reported `5.0.0-src+d8b1897`. The resolved dependency manifest is preserved byte-for-byte in `lake-manifest.snapshot.json`.

| Pinned input | SHA-256 |
| --- | --- |
| Official `lean-4.33.0-linux.tar.zst` distribution | `4b3fb03c29a1e0a253fb1d11f9bae3725f19a0dc6fc09b3ea16d2c9df3349e2c` |
| OI `verification/lean-mathlib/lean-toolchain` | `302cd63c54178885b89e669f33b38f12f4dd7ae7e5cac537b3203e3768d8fb2b` |
| OI `verification/lean-mathlib/lakefile.toml` | `c776554aac324d25f2ccdee0d948d1a08c1835d0014c146c295cb5c9d903a0c1` |
| Resolved `lake-manifest.json` | `acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53` |

[Official compiler release](https://github.com/leanprover/lean4/releases/tag/v4.33.0) · [OI Lake configuration](https://github.com/amaybaum/incompleteness/blob/825b9ccd7e92eabe661eb695d17f444b2a12687e/verification/lean-mathlib/lakefile.toml#L1)

## Set up the pinned project in scratch space

Use a scratch OI checkout at the commit above, with `verification/lean-mathlib` present. The archived simplex module in this package is byte-identical to the source on that commit. Set the first two paths to the package and checkout. The compiler download below can be skipped when the exact release is already on `PATH`.

```bash
set -eu
comp1_package=/absolute/path/to/comp1-package
comp1_checkout=/absolute/path/to/pinned-scratch-checkout
comp1_build=$(mktemp -d)

curl --fail --location --output "$comp1_build/lean-4.33.0-linux.tar.zst" \
  https://github.com/leanprover/lean4/releases/download/v4.33.0/lean-4.33.0-linux.tar.zst
printf '%s  %s\n' \
  4b3fb03c29a1e0a253fb1d11f9bae3725f19a0dc6fc09b3ea16d2c9df3349e2c \
  "$comp1_build/lean-4.33.0-linux.tar.zst" | sha256sum -c -
tar --zstd -xf "$comp1_build/lean-4.33.0-linux.tar.zst" -C "$comp1_build"
rm -- "$comp1_build/lean-4.33.0-linux.tar.zst"
export PATH="$comp1_build/lean-4.33.0-linux/bin:$PATH"
lean --version
lake --version

test "$(git -C "$comp1_checkout" rev-parse HEAD)" = 825b9ccd7e92eabe661eb695d17f444b2a12687e
cd "$comp1_checkout/verification/lean-mathlib"
export MATHLIB_NO_CACHE_ON_UPDATE=1
export MATHLIB_CACHE_GET_URL=https://cache.mathlib.org/mathlib4
export MATHLIB_CACHE_DIR="$comp1_build/mathlib-cache"

lake update
cmp "$comp1_package/lake-manifest.snapshot.json" lake-manifest.json
lake exe cache get OIBridge.CompositeInterface \
  Mathlib.Geometry.Convex.Cone.TensorProduct \
  Mathlib.LinearAlgebra.TensorProduct.Pi \
  Mathlib.LinearAlgebra.TensorProduct.Basis \
  Mathlib.Analysis.Convex.Cone.Basic
lake exe cache get Mathlib.Geometry.Convex.Cone.Simplicial
lake build OIBridge.CompositeInterface
```

The Cloud proxy denied the default Azure cache endpoint during the original preflight. The pinned cache client read `MATHLIB_CACHE_GET_URL` and served the requested artifacts through the official Lean Action mirror. The first automatic full-cache download exhausted scratch space. `MATHLIB_NO_CACHE_ON_UPDATE=1` disables that initial fetch, and passing module names to `lake exe cache get` retrieves their transitive imports. Subsequent investigations can select the roots for their own standalone modules. [Initial preflight](https://github.com/amaybaum/incompleteness/issues/868#issuecomment-7544199582) · [Official Lean Action](https://github.com/leanprover/lean-action/blob/main/action.yml#L289) · [Pinned cache client](https://github.com/leanprover-community/mathlib4/blob/db584cd6d46c92f209a44c0f1c829460d327499d/Cache/Requests.lean#L288) · [Pinned Lake hook](https://github.com/leanprover-community/mathlib4/blob/db584cd6d46c92f209a44c0f1c829460d327499d/lakefile.lean#L163)

## Run the standalone check

From the same pinned Lake directory and compiler environment, build the archived simplex import into the scratch directory and check the bridge.

```bash
lake env lean --root="$comp1_package" -o "$comp1_build/ClassicalComposition.olean" \
  "$comp1_package/ClassicalComposition.lean"
LEAN_PATH="$comp1_build" lake env lean -DwarningAsError=true \
  "$comp1_package/Comp1LeanBridge.lean"
```

The expected exit status is zero. The declared `#print axioms` checks report `propext`, `Classical.choice` and `Quot.sound`. `LEAN-CHECK.txt` preserves the exact successful output. The external cone theorem is an explicit hypothesis in the checked statement. The normal repository CI continues to build the declared Lake package. This procedure checks the standalone research file directly.
