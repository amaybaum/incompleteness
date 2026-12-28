# What is checked

**WP-2 #2088.** Goal link to #1973 M2 and #1996. Reproduce the conditional comparison in [READERS](READERS.md). No full repository build. Python checks use CPython 3.12.14, NumPy 2.3.5, one BLAS thread. Each program checks its controls internally, raises on failure and reports a JSON summary.

## Two readers

Use Lean 4.33.0 Linux, commit `d8b18978322de05a8f3dba51ef03cf5461676c17`. The prior [pin and record](../reconstruction/sequential-measurement-914/VERIFY.md) apply. Starting in this directory with that `lean` on PATH, use a new directory with no objects.

```sh
set -eu
work=$(mktemp -d)
cp ../reconstruction/sequential-measurement-914/Response.lean \
   ../reconstruction/sequential-measurement-914/Support.lean Joint.lean Attain.lean "$work/"
(
  cd "$work"
  export LEAN_PATH=.
  lean --version
  for f in Response Support Joint Attain; do
    lean -DwarningAsError=true -j1 -M3000 -o "$f.olean" "$f.lean" > "$f.log" 2>&1
    cat "$f.log"
    sha256sum "$f.lean" "$f.log"
  done
)
OPENBLAS_NUM_THREADS=1 python3 -I -B readers_check.py
```

Both prior source and output hashes matched their record in an independent clean replay from the pinned main checkout. The new pair use only Std and Joint. Expected local hashes, SHA-256, no terminal color.

| Source | File | Console |
|---|---|---|
| Joint.lean | `b9915a34eb05f076cbd60db81b0a4580bdb406b2bd620097014222669705bc60` | `1e285e24344b58ae5fb02fec75d510cfc50e1ff529e659f2c8ed4284add64201` |
| Attain.lean | `aae86dcc2561a066d41fb1320428787d62f0437260b4113aad24bbc7cba0bb7b` | `a9f880f7d3e6fa425b3b31e7de19a715ecb1c1cd2eab820c7ea7d3d0130a8e2c` |

**Kernel scope.** In namespace `Sequential`, `Source` contains four arbitrary three-vectors with squared Euclidean norm at most one. `Eff` contains the scalar mass and three-vector with the positivity inequality. `Four` imposes total mass and `Complete` requires unit total probability on every vector. For physical POVMs the last identity holds by cancellation of the vector parts even off the ball. `Scores` uses raw successes on the eight equally weighted inputs per subset with question pairs 01,10,00,11 in that order, and arbitrary finite binary convex trees. Its three arguments are \(W_B\) **on crossed settings**, \(W_S,W_X\).

* `outcome`, `plane`, `crossed` and `matched` give the core inequalities. `scoreB` and `scoreX` link them to correct-answer masses. `allPlanes`, `region` and `benchmark` give the upper region and two-sided tradeoff, supplying the nonnegative root equations in the last theorem.
* `Setup` uses a quarter and \(1/\sqrt2\) specified by equations, \(a=\eta,b=h,c=k\). `crossComplete`, `sameComplete`, `noSignal`, `scale`, `attain` and `saturate` check the effective table construction and its scores. `fullRegion` proves the iff for every success triple over the displayed ordered commutative ring with those constants. Every listed printed axiom set was exactly `propext`, `Classical.choice`, `Quot.sound`.
* The kernel upper model deliberately relaxes joint implementability across settings. It is complete for the three-score region only. The connection of arbitrary physical CP instruments to Bloch effects, equality of crossed and overall B scores, representation of shared random seeds by convex trees, actual circuit realization of the attaining family, uniqueness, full quantum table characterization and source audit remain analytical. There is no Lean verification of arbitrary complex channels in this result.

**Computation.** The seeded script calculates all 64 entries per device from matrices. It checks 1,025 cylinder devices on a grid, 59 extra endpoint tables, and 512 random complex devices with three Kraus matrices per answer. Test positivity, normalization, the marginal, region and 101 support angles. Compare explicit probabilities on all structured cases. Seed 1996, tolerance \(4\cdot10^{-12}\), exit 0. This is numerical evidence, with no search over all physical devices.
