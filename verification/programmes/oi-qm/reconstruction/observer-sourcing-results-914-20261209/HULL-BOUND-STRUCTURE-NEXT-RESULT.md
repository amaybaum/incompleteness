# Exterior loading on the 32-site ring — structural hull bound

**Verdict: POSITIVE (structural, horizon-uniform).** The paper proof gives
the full loading windows for the prescribed launch under the additive
update, over every odd prime field. The independent exact checker returned
exit status 0, matched all frozen holdout predictions and reproduced the
predecessor's results at q = 3. **Physical measurement sourcing remains
NOT PASSED.**

## Authority, frozen inputs and order

This is the native-preparation lane of #866, #914 and #1794, tracked in
[#1872](https://github.com/amaybaum/incompleteness/pull/1872). Owner
`amaybaum` replied “Approved” on 2026-12-10. The coordinating session received
the reply by 09:09:51 UTC and recorded it verbatim with decision D in
[#914](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7580994911).
The [accepted plan](HULL-BOUND-STRUCTURE-NEXT-PLAN.md) is SHA-256
`c8d65a2c5e2e6d286bfdcc914d115188fb934b160880f81dbe9bd5ef57b588c9`.
The [independent plan review](HULL-BOUND-STRUCTURE-NEXT-PLAN-REVIEW.md)
ended ACCEPT for the amended plan.

The exact first parent of Step 6 commit
`2308f12134adee04bff9c6d6c9c56570b6135bfe` is preregistration commit
`c69b553ae4d5a5b7a5deca35ffeb3585ede8308b`. The coordinator confirmed remote
read-back of the [frozen proof and predictions](HULL-BOUND-STRUCTURE-NEXT-PREDICTIONS.md),
SHA-256 `199f895e91dbe413ab156556567fda80f7d4a77c97bb037f03684fcdb85d1675`,
before the solver generated any H1–H3 outcome. Both holdout fields, q = 13
and q = 17, are absent from the plan's §1 list of prior probes. The approved
paper and script caps were met, with under one minute of aggregate CPU use
including the first stopped checker run and the two prescribed mutations.
The optional Lean step was omitted. The new proof is paper mathematics.

The input is the exact predecessor of #1864 at
`7d67ac5d55cd9245ded16881ed4413d15219d3ed`, including its
[result](NATIVE-PREPARATION-TRANSPORT-NEXT-RESULT.md),
[result review](NATIVE-PREPARATION-TRANSPORT-NEXT-RESULT-REVIEW.md)
and [canonical table](checks/native_preparation_transport_table.json).
The input definitions and K1 replay are supporting evidence. The exact
predecessor content, its cited launch definitions and the preregistration and
prediction ancestry must be reachable from main when this work lands
(§A.42 items 2 and 8). Preserve the first-parent relation by retaining the
actual commits in an ordinary merge.

## Mathematical result

Use Z/32, the two-slice update `M(p,c) = (c,(E+E⁻¹)c − p)`,
and the predecessor's launch `u_0(d,k)` with the binary load alphabet
`d ∈ {0,1}⁸` and all stocks `k_± ∈ F_q`. Let `K` be the common kernel
of the twelve scored previous-slice rows, `V_R` the two-slice subspace
supported in region `R`, and `R_>a` the cells at distance greater than a
from 0. A full pass means that `(0,e_i) ∈ M^T V_R + (K⊕0)` for
each `i ∈ (−8,−6,−4,−2,2,4,6,8)`.

For every odd prime q and every horizon, reduce T modulo 32q using
the representatives `1,…,32q`. Put `h = 16q`. The exact full-pass sets
are as follows, with inclusive integer ranges.

| Region | Full-pass horizons |
| --- | --- |
| `R_>5` | `[h−2,h+5]` |
| `R_>6` | `[h−1,h+4]` |
| `R_>7` | `[h,h+3]` |
| `R_>8` | `[h+1,h+2]` |
| `R_>9 = R_out` | Empty |

For `R_>4` the set is `[h−3,h+6]` together with `32m−17,32m−16`
for `1≤m≤q` and `32m−11,32m−10` for `1≤m<q`. For the relaxed
donor-only C5 test and the exact-current row ablation on `R_out`, full
passes in both modes occur at `T mod 32 ∈ {8,9,10,11,12,13,18,19,20,21,22,23}`.

### Why the windows follow

The [frozen derivation](HULL-BOUND-STRUCTURE-NEXT-PREDICTIONS.md#reduction)
gives the elimination in full. At fixed stock, subtracting the blank-load
configuration from a one-hot load proves the necessity of the membership
test, even for a preparation that depends nonlinearly on the load label.
For sufficiency, sum the selected linear preimages with the preimage of the
stock-only blank. This is an arranged mathematical preparation. The cone
formula `u_t = Q_t c−Q_(t−1)p`, with `Q_t = Σ E^(t−2k)` over
`0≤k≤t`, covers all twenty recorded field values. The same integer
reference formulas work for each comparator. The scored rows have rank
12, so `dim K = 20`.

The result uses the existing kernel theorem `ring_half_turn` (R3-2 in
[ObsFoundRecord.lean](../observer-foundations-1794-20261206/lean/ObsFoundRecord.lean#L2688))
in the identical slot convention. It yields `M^h = E^16` on both
slices and hence `M^(32q) = I`. With `S(p,c) = (c,p)`, direct
substitution gives `S M S = M⁻¹`. The antipodal change of variables
`T = h+t` translates `R_>a` to the central interval of radius
`r = 15−a` at horizon t. For `t≥0` the current cone can reach both
outer donors only when `r+t≥8`. For `t<0` the slot swap gives a
current cone of radius at most `−t−1`. The shift and slot swap preserve
the subspace comparison when applied to the corresponding slots.

The exact cut comes from the scored rows and the backward cone equations.
Parity leaves an odd final lag for an even donor current. Two singleton
lag values are zero, four disjoint pairs have zero sum, and six outside
odd sites are free. On a forbidden arc, consecutive backward cone
equations differ by one lag value and one neighboring current value.
They therefore prescribe two reflected step-two lag lists and leave one
anchor equation per arc. A remaining free site or free pair with nonzero
anchor coefficient absorbs that load's residual. This reduction holds at
near-cone, near-antipode and middle horizons.

A full pass for `a≥5` forces the lag list into `7,9,…,21` from the
singletons and the pair `(−9,9)`. Nine entries cannot fit. For
`5≤a≤8` the remaining anchor residual is `2m−1`, where
`T = 32m−a−s+eps`, s is the list start, and eps selects one of the
two adjacent horizons from parity. Thus `2m−1 = 0 mod q`, and
`1≤m≤q` forces `m=(q+1)/2`. This excludes additional near-cone and
middle passes even when reach alone permits them. At `a=4` the free
exterior sites for `s=7` and `s=13` give the additional families in
the theorem. For `s=7` their coefficient is `2m` and the residual is
`2m−1`. For `s=13` the coefficient and residual are both `2m−1`.

An inconsistent prescription or unabsorbed anchor supplies a dual
obstruction even in the middle regime, where the unconstrained cone
can cover the ring. Combining forbidden coordinates of `M^(−T)`
eliminates the free lag variables. The resulting covector is zero on
`M^T V_R`, has lag component in the scored row span and reads the
target donor. In the recording formulation, rotate the combination by
`(y_p,y_c) ↦ (y_c,−y_p)`. Symplecticity propagates the rotated
forbidden-coordinate combination to the rotated covector. The same
elimination predicts every individual load bit, using a two-anchor
span test for the split predecessor region `R^J_1`. This supplies the
preregistered horizon-uniform productivity criterion as a paper result.

## Exact computations and controls

The two standard-library programs use independent representations.
The solver advances basis vectors by the update and performs modular
elimination on active columns. The checker rebuilds cone coefficients,
rows, reference preparations and regions, then verifies every input
witness or separating covector against the full relevant constraints.
It derives the expected per-load strings from the paper's lag and anchor
formula, independently of the solver. For a witness, it computes the
full forward image and checks the scores or ablated target. For a
separator, it checks that it reads the target and annihilates every
propagated generator, with the declared row-span coefficients in main
mode. The retained [structured table](checks/hull_bound_structure_table.json)
uses schema `hull-bound-structure-table/1`.

| q | CP1 load-stock pairs per implementation | Exact order of M | Verified witnesses | Verified separators |
| ---: | ---: | ---: | ---: | ---: |
| 3 | 2,304 | 96 | 4,600 | 7,784 |
| 5 | 6,400 | 160 | 2,792 | 7,448 |
| 7 | 12,544 | 224 | 3,768 | 10,568 |
| 11 | 30,976 | 352 | 5,720 | 16,808 |
| 13 | 43,264 | 416 | 6,696 | 19,928 |
| 17 | 73,984 | 544 | 8,648 | 26,168 |

Both implementations checked the half-turn on all 64 basis vectors for
each q and independently obtained rank 12 and nullity 20. All
120,928 certificates or witnesses were verified. H1 matched all five
full-pass sets in each holdout. H2 matched all `R_out` and `R_>8`
per-load strings. H3 matched all `R_>4` per-load strings and full passes.
The checker found zero discrepancies, including the q = 5, 7, 11
mathematical comparisons. In H2 the repeated `R_out` strings at
the ten horizons around the half-turn were as follows, in donor order.

| Offset `T−h` | `R_out` pass bits |
| --- | --- |
| −4, −3 | `01011010` |
| −2, −1, 0, 1 | `01111110` |
| 2, 3 | `10111101` |
| 4, 5 | `00011000` |

K1 regenerated the predecessor table byte-identically (SHA-256
`d63659d553da41da65ea266bc9dee00bb49ba4a56bb5ce69eb142038fd33b11b`).
The predecessor's own verifier also reported zero defects. The new
checker compared q = 3 regions, ordered load outcomes and full-pass
sets with the legacy data, including the `R_out`, `R^J_1`, `R^J_2`
and C5 comparisons in the decision rule. The first checker invocation
exited 1 at `K1 legacy table mismatch at c2:C2_Rw`. The predecessor
serializes each T = 1 C2 outcome as a string, while the current stream
collects horizon strings in a list. Both contained the ordered
`11111111` result for that case. The checker wrapped only the legacy
C2 and mirrored C2 strings in singleton lists for the comparison and
moved K1 ahead of its holdout reads. The corrected comparison checks all
legacy entries and region cells. The frozen proof, solver and complete
certificate stream kept their original bytes.

K2 was green for all six fields. K3 passed, with nonempty C5 full-pass
sets of size 156 at q = 13 and 204 at q = 17. K4 checked reflection
on all applicable per-load strings, including paired mirror regions.
K5 verified exact primal or dual evidence at every case. For K6,
zeroing the separator at `(q=3, abl/R^J_1, T=1, i=−8)` returned
exit 1 with `separator does not see its target donor`. Flipping the
first coordinate of the prediction for `(q=13, R_out, T=1)` returned
exit 1 with `structured prediction table changed`. K7 reproduced the
analytical ablation split at q = 3: the scored rows remove 36 horizons
with an exact-current pass, and the exact-current constraint excludes
the other 60 horizons.

## Scope

The theorem constrains the footprint and delay of a load-dependent
preparation at a single earlier time under the specified additive update,
layout, loads, stocks and scored interface. The q = 3 instance supplies the
native model's structural hull bound. Other odd primes are mathematical
comparators. The argument leaves physical production, common loading
across selectable arms, accessible joint readout and Born-law sourcing
open. No new premise was adopted.

## Reproduction (§A.42 item 1)

At the main commit retaining this result and its dependencies, use Python
3 and its standard library (execution used Python 3.12.14). From the
repository root run the following. The generated certificate stream is
scratch evidence.

```sh
set -eu
OSR=verification/programmes/oi-qm/reconstruction/observer-sourcing-results-914-20261209
OUT=$(mktemp -d)
FROZEN=2308f12134adee04bff9c6d6c9c56570b6135bfe
PRED="$OSR/HULL-BOUND-STRUCTURE-NEXT-PREDICTIONS.md"
CHECK="$OSR/checks/hull_bound_structure_verify.py"
test "$(git rev-parse "$FROZEN^")" = c69b553ae4d5a5b7a5deca35ffeb3585ede8308b
git show "$FROZEN:$PRED" > "$OUT/frozen.md"
cmp "$PRED" "$OUT/frozen.md"
python3 -I "$OSR/checks/native_preparation_transport.py" \
  --table "$OUT/legacy.json" --certs "$OUT/legacy-certs.json"
cmp "$OUT/legacy.json" "$OSR/checks/native_preparation_transport_table.json"
python3 -I "$CHECK" --predictions "$PRED" --frozen-commit "$FROZEN" \
  --emit-expected "$OUT/expected.json"
python3 -I "$OSR/checks/hull_bound_structure.py" \
  --predictions "$PRED" --frozen-commit "$FROZEN" --certificates "$OUT/certs.jsonl"
python3 -I "$CHECK" --predictions "$PRED" --frozen-commit "$FROZEN" \
  --expected "$OUT/expected.json" --legacy-table "$OUT/legacy.json" \
  --certificates "$OUT/certs.jsonl" --table "$OUT/table.json"
cmp "$OUT/table.json" "$OSR/checks/hull_bound_structure_table.json"
```

The checker exits 0. The regenerated table records `POSITIVE (structural,
horizon-uniform)`, true K1–K7, empty discrepancy lists and the counts above.
The independent result reviewer should re-run the checker and at least one
mutation, compare the legacy C2 representation adapter and review the
paper derivation in each regime.

K6 can be reproduced from the same scratch directory and variables.

```sh
python3 -I - "$OUT" <<'PY'
import json
from pathlib import Path
from shutil import copyfileobj
import sys

path = Path(sys.argv[1])
expected = json.loads((path / "expected.json").read_bytes())
strings = expected["fields"]["13"]["strings"]["main/R_>9"]
strings[0] = ("1" if strings[0][0] == "0" else "0") + strings[0][1:]
(path / "bad-prediction.json").write_text(json.dumps(expected), encoding="utf-8")
with (path / "certs.jsonl").open(encoding="utf-8") as source:
    with (path / "bad-certificate.jsonl").open("w", encoding="utf-8") as target:
        target.write(source.readline())
        row = json.loads(source.readline())
        assert row[:5] == [3, "abl/R^J_1", 1, -8, "d"]
        row[5] = "0" * 64
        target.write(json.dumps(row) + "\n")
        copyfileobj(source, target)
PY
certificate_status=0
python3 -I "$CHECK" --predictions "$PRED" --frozen-commit "$FROZEN" \
  --expected "$OUT/expected.json" --legacy-table "$OUT/legacy.json" \
  --certificates "$OUT/bad-certificate.jsonl" --table "$OUT/bad-cert-table.json" \
  || certificate_status=$?
prediction_status=0
python3 -I "$CHECK" --predictions "$PRED" --frozen-commit "$FROZEN" \
  --expected "$OUT/bad-prediction.json" --legacy-table "$OUT/legacy.json" \
  --certificates "$OUT/certs.jsonl" --table "$OUT/bad-pred-table.json" \
  || prediction_status=$?
test "$certificate_status" = 1
test "$prediction_status" = 1
```
