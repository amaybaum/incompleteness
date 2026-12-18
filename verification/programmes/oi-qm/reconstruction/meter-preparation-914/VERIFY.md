# Independent reproduction of the scalar claims

**Goal link (§A.47).** For #914 and #1973 M1–M2, identify the exact proof boundary between a physical contact model and its optimized two-score obstruction. [RESULT](RESULT.md) supplies the scientific interpretation. These are author verification records. Separate clean replay and scientific review are required.

## Kernel input

Use the official Linux x86-64 Lean distribution matching leanprover/lean4:v4.33.0. Release archive SHA-256 `4b3fb03c29a1e0a253fb1d11f9bae3725f19a0dc6fc09b3ea16d2c9df3349e2c`. The lean executable hashes to `e8baaa71855a616dc351028f3ad2200051b0671f423a1696a100e809302d5550` and Std.olean to `bd7dd991679db475b373dde6a810bec0c216fa058b4401bf206ca3fdfefad077`. No additional packages. Extract only the following sources from one exact evidence revision into an empty directory. [Response](../sequential-measurement-914/Response.lean#L1) is the unchanged dependency from #1987. The other files are adjacent to this note. Start without project objects. The source hashes and expected individual axiom report hashes below use SHA-256 over complete bytes.

| In order | Source | Standard output with diagnostics |
|---|---|---|
| Response.lean | `0e872cabe69f71809ea5947ba32e106ea8763b8b7109f2ae304891c484aae8ab` | `886c597c876a5f4ceca87b9e38a136c520d4b3cd81887cc774ae1f4c1115813f` |
| Readiness.lean | `b260eea3f1009e094756457fa4b9c072f1d83d40cc4ff9d9de043a1675ad9133` | `5021ea5afe3fabf2c21f1e3daffb60b82c1ea1a029699980e103b2e71ccc9d01` |
| Meter.lean | `82d307d416cfbbc9452ebec8f5e80b53a64d708157485eb84f76e1d7c440fd2d` | `92e3347d5a516b16e7a7f59192e4af6108293fa52e57b123af144a6a4f13e831` |
| Frontier.lean | `a72545a14224ad1d3709e1f83981286bb7c5434a4fbb2613302e8836a00d9ef7` | `31b9be3b488ee387114d5c3e92ba1767e02238b9bee020ec6098204749982a20` |

With LEAN the pinned executable, a clean environment and the working directory the only project search path, run once per source in that order.

```sh
export LEAN_PATH=.
for name in Response Readiness Meter Frontier
do
  "$LEAN" -DwarningAsError=true -j1 -M3000 -o "$name.olean" "$name.lean" > "$name.out" 2>&1 || exit 1
done
```

Every final call returned 0. Every listed theorem individually prints exactly the standard dependencies propext, Classical.choice and Quot.sound. Response checks sqMono, sqReflect, square, diskDot, branches and support. The new modules report every theorem listed below. No scientific axioms, foreign decision or admitted terms. The author used 11.113168 elapsed seconds including the pinned import. In order the times in seconds were 1.338963, 1.277685, 1.277956, 2.843459, 3.048076 and 1.327029. Attempts two and four exited 1 during proof development in Readiness and Meter respectively. Both needed explicit algebraic rewrites. Neither failed attempt provides evidence. Peak recorded child usage was 810116 KiB. Ordinary CI provides separate repository checks.

## Correspondence and unproved bridges

* [Readiness](Readiness.lean#L1). twoGains consumes variance, double angle and a projection inequality after mathematical alignment. obstruction separates the lower target from a vanishing upper target. The chord construction in the other direction is analytical. squareTest is the necessary scalar stock test from paid direct scores. tilted proves the transmit and receive inequalities for arbitrary allowed projections. aligned identifies the equality case using a nonzero exposed sensitivity.
* [Meter](Meter.lean#L1). zeroOfSq is elementary. supportCap invokes TwoReads.support at normalized weights for the sufficient upper argument. coreCap retains the equality residuals. rigidRows proves equal source lengths, no own loss and both row saturations when the second weight is positive.
* [Frontier](Frontier.lean#L1). exposed links both tilted rows at one function m (the length h of RESULT) to a support bound and equality implications. missingSupport establishes strict failure at the normalized half-gain tangent from the row hypotheses, whole-gain budget and shifted moment identities. endRows checks saturation of the two absolute first responses at the vertical edge.
* The ordered-ring statements apply over the reals. Their inputs do not construct a random meter or certify probability theory. The map from the physical law to sign tables, moment inequalities, geometric row formulas, controller coverage, attainment, compactness, chord converse, parity examples, interventions, bank and energy accounting is analytical. No kernel certification of an arbitrary measure, the whole physical implication or the external quantum operator theorem is claimed. The older special-stock axial optimization does not transfer. The parity argument uses the original scalar reductions with fresh repeats as described in RESULT, without importing Support into the new chain.
