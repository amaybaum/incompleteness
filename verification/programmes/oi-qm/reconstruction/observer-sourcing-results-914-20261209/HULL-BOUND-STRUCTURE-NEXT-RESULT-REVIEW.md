# Independent result review of the exterior loading hull bound (#1872)

**ACCEPT.** The frozen paper argument covers the near-cone, near-antipode and middle
regimes. The exact checker reproduced the retained table and its **POSITIVE (structural,
horizon-uniform)** verdict. No amendments are required. Physical measurement sourcing
remains **NOT PASSED**.

## Reviewed record

I served as the independent nonauthor result reviewer for the native-preparation lane
on 2026-12-10 UTC. I compared the working artifacts to the Git blobs at author commit
`7ca6ab6d9c3b4347d93603c40d11d188c54d5a67`, whose first parent is Step 6 commit
`2308f12134adee04bff9c6d6c9c56570b6135bfe`. Step 6 has preregistration commit
`c69b553ae4d5a5b7a5deca35ffeb3585ede8308b` as its first parent. The hashes below are
SHA-256. [Author checkpoint](https://github.com/amaybaum/incompleteness/pull/1872/commits/7ca6ab6d9c3b4347d93603c40d11d188c54d5a67)

| Record | SHA-256 |
| --- | --- |
| [Accepted plan](HULL-BOUND-STRUCTURE-NEXT-PLAN.md) | `c8d65a2c5e2e6d286bfdcc914d115188fb934b160880f81dbe9bd5ef57b588c9` |
| [Independent plan review](HULL-BOUND-STRUCTURE-NEXT-PLAN-REVIEW.md) | `d65c607441b04527ed68fbf2aa2d4fbfb7d715060b37447887c9d2dd96c3e77c` |
| [Frozen derivation and predictions](HULL-BOUND-STRUCTURE-NEXT-PREDICTIONS.md) | `199f895e91dbe413ab156556567fda80f7d4a77c97bb037f03684fcdb85d1675` |
| [Result and reproduction recipe](HULL-BOUND-STRUCTURE-NEXT-RESULT.md) | `167b89691bd8ad9659c2b9f1819ed4199b78381e4ad9bbd249ed46a95e8bebdb` |
| [Solver](checks/hull_bound_structure.py) | `8f7e988566a08c6aa5728a0c733f1a67ab7406c996db4f7b0f428a6a65991721` |
| [Independent checker](checks/hull_bound_structure_verify.py) | `04d9090b6e96a0844bf288b3c3fd92a173cbeac8566f7bd4d480d352a44b3d68` |
| [Verified table](checks/hull_bound_structure_table.json) | `023a72bfd744e55118a470ff2dc9efb945916b9638935bca0fd08e80b305bb39` |

The independent plan review accepted the revised scope. Preregistration at 09:13:57 UTC,
the freeze commit at 09:23:59 UTC and the author commit at 09:35:24 UTC fit the paper
and script caps. The freeze checkpoint and generation order place the Step 6 read-back
before the holdout certificates.
H1–H3 use q = 13 and 17, both absent from the plan's disclosed planning probes.
The approval record authorizes this exact successor. [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7580994911) · [Prediction checkpoint](https://github.com/amaybaum/incompleteness/pull/1872#issuecomment-7581361996)

## Paper proof

1. **Reduction and half-turn.** The load difference at fixed stock is `Σ_i d_i e_i`.
   Subtracting the blank from each single load puts its difference in `M^T V_R` with
   past component in K. Adding eight individual lifts to the inverse image of the
   stock-only blank gives the converse for every binary load and every stock pair.
   The cone recurrence gives the contact and target references and all twelve lag rows.
   On odd sites `Q_2 − Q_0` gives the two off-centre pairs, `Q_7` with the two contact
   contributions removed gives `(-1,1)`, and `Q_9 − Q_7` gives `(-9,9)`. These sums and
   the two singletons have disjoint support. The even rows reduce via `Q_3 − Q_1`,
   `Q_8 − Q_6` and subtraction of the inner contact pairs from `Q_6`. Eliminating the
   site-0 row, then the rows with sites ±2, leaves independent rows on the outer
   pairs. Thus rank 12 and nullity 20 hold over each odd prime field. The kernel
   half-turn uses the same `(past,current)` leap and the half-ring shift acts on
   both slices. Squaring gives the period used in the paper proof.
   [Predecessor reduction](NATIVE-PREPARATION-TRANSPORT-NEXT-RESULT.md#reduction) · [Half-turn theorem](../observer-foundations-1794-20261206/lean/ObsFoundRecord.lean#L2688)

2. **Global elimination.** The slot swap has `S M S = M^(-1)`. In the active donor
   parity sector, the forbidden coordinate of `M^(-T)(p,c)` takes the `Q_T` or
   `Q_(T−1)` past term according to the site's parity. The adjacent differences
   remove one endpoint of the backward sum or add one at the other end. This gives
   the two pointwise prescriptions in the frozen argument. One anchor per arc
   restores equivalence to all forbidden coordinates. Prescribing a pair member
   fixes the opposite member by its zero-sum row. An unassigned pair contributes
   the difference of its two anchor weights and a free unpaired site outside the
   hull contributes its weight. Thus the free columns and anchor residual
   give a necessary and sufficient scalar or two-anchor test. The split arcs for
   `R^J_1` use both anchors. `R^J_2` and `R_out` have the single arcs stated in the
   freeze. When a residual is outside the span, a functional on the anchor space
   annihilates the free columns. Eliminating the assigned terms then gives a
   combination of forbidden-coordinate rows with past part in the scored row
   span. Its current part evaluates nonzero on the failed donor. The same dual
   construction works for conflicts among the pointwise prescriptions and the
   scored rows. Rotation by `(y_p,y_c) ↦ (y_c,−y_p)` yields the recording form
   because M preserves the standard two-slice symplectic pairing. This argument
   uses backward sums with multiplicities, so it applies even where the propagated
   cone covers the ring. [Frozen anchor derivation](HULL-BOUND-STRUCTURE-NEXT-PREDICTIONS.md#per-load-prediction)

3. **Full-pass windows across the three regimes.** Reflection pairs the two
   length-a lists. The singleton tests exclude ±5, leaving exterior starts for
   `a≥5`. The length-four interior option makes adjacent donor prescriptions
   conflict. If the left list includes site 23, the load at −8 fixes past 23
   to one and past 9 to zero, violating their zero-sum row.
   Reaching site 25 in a surviving length-four-or-longer list would already pass
   through 23. This restricts the left list to `7,9,…,21` and proves the empty
   `a=9` full-pass set. For `5≤a≤8`, `s=7,9,…,23−2a`, the two lists cover all
   six exterior odd sites. The backward anchor starts at `s−32m` and ends at
   `32m−2a−s`. Counting this progression as `2m` full odd cycles with the stated
   tail removed gives equal weights on every wholly free pair. For `s=7` the
   forced pair `(3,7)` contributes one for donor 8, exactly cancelling its extra
   right-side unit. All eight residuals are `2m−1`. With `1≤m≤q` and q odd prime,
   their common zero is `m=(q+1)/2`, which gives the consecutive near-antipode
   window `16q+[a−7,10−a]`. The same count excludes extra full passes in the
   near-cone and middle regimes. At `a=4`, starts 9, 11 and 15 cover the six
   exterior sites and have the same winding condition. Start 7 leaves ±15
   free with coefficient `2m`. Start 13 leaves ±11 free with coefficient and
   residual `2m−1`. These give the two additional periodic families and precisely
   the omitted last occurrence for start 7. [Frozen full-pass proof](HULL-BOUND-STRUCTURE-NEXT-PREDICTIONS.md#full-pass-windows)

4. **Ablation and C5.** With the rows dropped at `a=9`, wrapping the left list
   puts ±1 in its intersection with the reflected list. Even when current is
   specified only on the donors, the two neighbor equalities join −2 to 2
   through 0. Starts 7 and 9 put `9,11,…,23` in the overlap, joining 8 to −8.
   Hence those excluded starts also fail the relaxed C5 test. For the six
   surviving starts, the weighted anchor table follows by removing
   `16−s,18−s,…,s+30` from the full cycles. At starts 1, 13 and 15 the trial
   residual is zero for every donor. At starts 3, 5 and 11 any nonzero
   residual has an equal-weight free site. The exact-current solutions therefore
   also pass C5. The common residue set has twelve horizons per 32, yielding
   the 36 scored-row and 60 exact-current exclusions at q = 3.
   [Frozen C5 calculation](HULL-BOUND-STRUCTURE-NEXT-PREDICTIONS.md#c5-and-exact-current-ablation)

## Exact replay and controls

The checker implements the cone recurrence, the closed-form reference data and the
row, region and reflection checks independently of the solver's trajectory and
elimination representation. The input rows are ordered by field, horizon, region
and donor. It checks witness support and propagated constraints, and checks each
separator against every propagated generator and the appropriate scored-row or
ablation space. Its half-turn and period checks use all 64 columns. The anchor
formula is a separate prediction calculation within the checker. This makes the
holdout comparison independent of the witness search. [Checker](checks/hull_bound_structure_verify.py)

I ran the following in Python 3 with the checked author blobs and retained streams.
`SRC` is the directory holding this paper and its `checks` directory. `INPUT` contains
the generated `expected.json`, `legacy.json`, `certs.jsonl` and `bad-certificate.jsonl`
from the author's reproduction procedure. `OUT` was a fresh temporary directory.

```sh
FROZEN=2308f12134adee04bff9c6d6c9c56570b6135bfe
PRED="$SRC/HULL-BOUND-STRUCTURE-NEXT-PREDICTIONS.md"
CHECK="$SRC/checks/hull_bound_structure_verify.py"
python3 -I "$CHECK" --predictions "$PRED" --frozen-commit "$FROZEN" \
  --expected "$INPUT/expected.json" --legacy-table "$INPUT/legacy.json" \
  --certificates "$INPUT/certs.jsonl" --table "$OUT/table.json"
cmp "$OUT/table.json" "$SRC/checks/hull_bound_structure_table.json"
python3 -I "$CHECK" --predictions "$PRED" --frozen-commit "$FROZEN" \
  --expected "$INPUT/expected.json" --legacy-table "$INPUT/legacy.json" \
  --certificates "$INPUT/bad-certificate.jsonl" --table "$OUT/bad-cert-table.json"
```

The first invocation exited 0 with the retained verdict. `cmp` exited 0. The checker
validated 120,928 rows with no prediction discrepancy at any tested field. K1–K7
were green, including reflection, the nonempty C5 pass sets and the 36/60 ablation
split. The mutation zeroed the separator for `(q=3, abl/R^J_1, T=1, i=−8)`. It exited 1
with `STOP: separator does not see its target donor` and produced no table. The
author record also retains the separate prediction mutation and its stop. This
replay uses the original certificate stream and leaves the older solver and
optional Lean work outside the review. [Structured evidence](checks/hull_bound_structure_table.json) · [Author controls](HULL-BOUND-STRUCTURE-NEXT-RESULT.md#exact-computations-and-controls)

The initial K1 stop at `c2:C2_Rw` is accounted for. The predecessor's C2 and reflected
C2 maps store a scalar bit string at T = 1. The new table stores a one-element horizon
list. The adapter wraps only those legacy strings in lists, preserving all bit positions
and values. The checker still pins the exact legacy digest and compares original
region cells, including the reflected slots. It runs K1 immediately after q = 3 and
before reading a holdout field. I found no relaxation of an equality, a frozen
prediction or a certificate. The stopped invocation supplies no scientific verdict.

## Evidence boundary and dependencies

The structural extension is a paper theorem, with exact finite corroboration in the
six tested fields. Its all-horizon proof over odd prime fields meets the plan's
productivity criterion. The half-turn is an existing kernel-verified input. The
model retains its specified ring, launch, binary load alphabet, stock ranges and
scored record interface. Physical production of the load-dependent initial data,
physically selectable arms, joint readout and probability selection remain open.
The extra fields are mathematical comparators. No new physical premise is adopted.

The exact predecessor is `7d67ac5d55cd9245ded16881ed4413d15219d3ed` on #1864. Its
result, independent review, launch definitions and K1 replay artifacts are off-main
support under §A.42 item 8. Retain that support and the preregistration and freeze
ancestry by the time #1872 lands. [Predecessor PR](https://github.com/amaybaum/incompleteness/pull/1864) · [Predecessor review](NATIVE-PREPARATION-TRANSPORT-NEXT-RESULT-REVIEW.md)
