# Exact checks on the receiver

First checkpoint, coordinator. Tested Python 3 with the standard library and standalone Lean 4.33.0. No compiled prior modules imported.

```sh
set -eu
out=$(mktemp -d)
timeout 30 python3 -IB waves.py > "$out/waves.json"
cmp waves.json "$out/waves.json"
timeout 30 "${LEAN:-lean}" -j1 Capacity.lean > "$out/inventory"
cmp Capacity.axioms "$out/inventory"
```

Each column in the propagation test is a whole basis trajectory. The equations are homogeneous and linear, so equality of expressions covers every joint assignment on the displayed graphs. The clock column represents a fixed one. The train cases are specific finite controls of a paper construction. The occupancy, timing and graph choices are physical assumptions. The success counts in the calibration table use the rank result, uniform binary errors and independence, not a Monte Carlo sample. The auxiliary density check counts four possible equally weighted offsets under five possible biases. It tests the arithmetic of one noisy check.

The original clock assertion failed on the first train. The original script is recovered exactly by the following diagnostic command in this directory. Expect an assertion failure in the clock comparison when running that file. Do not replace the corrected script.

```sh
sed 's/clk = g.path(3\*L+1/clk = g.path(2*L+1/' waves.py > "$out/waves.py"
(cd "$out" && sha256sum waves.py)
cat waves-fail.sha256
```

During drafting, Lean rejected a nested comment, a sign simplification, a zero-cardinality inequality and missing Boolean distribution lemmas. The revised source uses explicit negation multiplication, integer arithmetic and decidable bit identities. Only the final file with a successful exit and checked inventory counts. No placeholder, external axiom or native evaluation. Paper obligations are given in CAPACITY.md.
