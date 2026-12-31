# What is checked

**WP-2 #2088.** Goal link to #1973 M2 and #1996. Reproduce the conditional comparison in [READERS](READERS.md). No full repository build. Python checks use CPython 3.12.14, NumPy 2.3.5, one BLAS thread. Each program checks its controls internally, raises on failure and reports a JSON summary.

## Two readers

Use Lean 4.33.0 Linux, commit `d8b18978322de05a8f3dba51ef03cf5461676c17`. The prior [pin and record](../reconstruction/sequential-measurement-914/VERIFY.md) apply. Starting in this directory with that `lean` on PATH, use a new directory with no objects.

```sh
set -eu
work=$(mktemp -d)
cp ../reconstruction/sequential-measurement-914/Response.lean \
   ../reconstruction/sequential-measurement-914/Support.lean Joint.lean Attain.lean \
   Pullback.lean Circuit.lean Region.lean Born.lean Strength.lean Disturbance.lean Envelope.lean "$work/"
(
  cd "$work"
  export LEAN_PATH=.
  lean --version
  for f in Response Support Joint Attain Pullback Circuit Region Born Strength Disturbance Envelope; do
    lean -DwarningAsError=true -j1 -M3000 -o "$f.olean" "$f.lean" > "$f.log" 2>&1
    cat "$f.log"
    sha256sum "$f.lean" "$f.log"
  done
)
OPENBLAS_NUM_THREADS=1 python3 -I -B readers_check.py
```

Both prior source and output hashes matched their record in an independent clean replay from the pinned main checkout. Joint and Attain use only Std and Joint respectively. All additions below transitively depend only on Std and these scoped files. Expected local hashes, SHA-256, no terminal color.

| Source | File | Console |
|---|---|---|
| Joint.lean | `b9915a34eb05f076cbd60db81b0a4580bdb406b2bd620097014222669705bc60` | `1e285e24344b58ae5fb02fec75d510cfc50e1ff529e659f2c8ed4284add64201` |
| Attain.lean | `aae86dcc2561a066d41fb1320428787d62f0437260b4113aad24bbc7cba0bb7b` | `a9f880f7d3e6fa425b3b31e7de19a715ecb1c1cd2eab820c7ea7d3d0130a8e2c` |

**Kernel scope.** In namespace `Sequential`, `Source` contains four arbitrary three-vectors with squared Euclidean norm at most one. `Eff` contains the scalar mass and three-vector with the positivity inequality. `Four` imposes total mass and `Complete` requires unit total probability on every vector. For physical POVMs the last identity holds by cancellation of the vector parts even off the ball. `Scores` uses raw successes on the eight equally weighted inputs per subset with question pairs 01,10,00,11 in that order, and arbitrary finite binary convex trees. Its three arguments are $W_B$ **on crossed settings**, $W_S,W_X$.

* `outcome`, `plane`, `crossed` and `matched` give the core inequalities. `scoreB` and `scoreX` link them to correct-answer masses. `allPlanes`, `region` and `benchmark` give the upper region and two-sided tradeoff, supplying the nonnegative root equations in the last theorem.
* `Setup` uses a quarter and $1/\sqrt2$ specified by equations, $a=\eta,b=h,c=k$. `crossComplete`, `sameComplete`, `noSignal`, `scale`, `attain` and `saturate` check the effective table construction and its scores. `fullRegion` proves the iff for every success triple over the displayed ordered commutative ring with those constants. Every listed printed axiom set was exactly `propext`, `Classical.choice`, `Quot.sound`.
* The kernel upper model deliberately relaxes joint implementability across settings. It is complete for the three-score region only. That first pair alone leaves the Kraus link, shared setting constraints and physical realization open. The later operator modules below close the **finite matrix score** gap. Rigidity and the external source audit remain separate.

**Computation.** The seeded script calculates all 64 entries per device from matrices. It checks 1,025 cylinder devices on a grid, 59 extra endpoint tables, and 512 random complex devices with three Kraus matrices per answer. Test positivity, normalization, the marginal, region and 101 support angles. Compare explicit probabilities on all structured cases. Seed 1996, tolerance $4\cdot10^{-12}$, exit 0. This is numerical evidence, with no search over all physical devices.

## Update and extension checks

The clean sequence includes `Disturbance.lean` after `Joint`. Run `OPENBLAS_NUM_THREADS=1 python3 -I -B update_check.py` here.

* `Disturbance.lean` SHA-256 `0ac31984ce29425b699d40273b0d0cbe6f8022caf2c6c7938c5ecdab88e410de`, console `69342e705c8bd27a5ecc4e81fee0fa810d847751a843f0454b9ff57e7e92d3c0`. `ray`, `zeroLeak`, `tangent`, `summed` and `sharp` printed the same three standard axioms. The reduction to finite scalar data and its boundary are given in [UPDATE §4](UPDATE.md). No operator spectral theorem is checked here.
* CPython 3.12.14 and NumPy 2.3.5, seed 2003. The script tests the 2,601 smaller sharp examples on a 51 by 51 error grid and 512 random matrix examples with potentially incorrect first probabilities. It checks both eraser branches on 512 random complex recorders, 65 parity coherence factors, four tetrahedral preparations, transpose and mixed-link controls and 168 Schmidt overlap cases through dimension eight. Tolerance $4\cdot10^{-10}$, exit 0. These samples cannot establish the general bounds.
* Independent replay on `1167abcea0c0a45f0684070d27e38db425769751` passed the four then-current Lean files and Python tests. Review caught an overstatement in a sampling comment. The complex QR isometries were valid. Their phases were not corrected for Haar sampling. The new script drops that descriptor and explicitly rejects six deliberate errors (positivity, trace, Hermiticity, completeness, observable and probability formula). Rerun passed including all six. See [READERS §6](READERS.md) for the two new scope controls.

## History and stability checks

The clean sequence includes `Envelope.lean` after `Joint`. This file's SHA-256 is `e7f0acd24fb3c63e309b8280a2a0e9f352d610371a4382d2e97a5df78b737a75`, its console `b1b4080746d851bafeccb0538e00ce651f17356e8f188ee2c870450de1099d5a`. `Envelope.low`, `middle`, `high` and `branches` reported only the three standard axioms above. The conclusion is $a+y\le H$ from `Feasible` and root equations encoding each piece. The channel reduction, attainment, process proof and sharp asymptotics in [STABILITY](STABILITY.md) remain paper proofs.

```sh
OPENBLAS_NUM_THREADS=1 python3 -I -B history_check.py
OPENBLAS_NUM_THREADS=1 python3 -I -B stability_check.py
```

* History run (seed 1995, tolerance $2\cdot10^{-11}$) checks 561 phase/marking settings, including complex channel matrices for both devices and 4,488 echo words. It checks 4,318 strings through seven port detections at the quadrature phase, the two mask values with rational arithmetic and 256 transfer/feedback examples. The latter start from balanced transfer frames and algebraic pointer coordinates, not arbitrary laboratory preparations.
* Stability run (seed 1216, tolerance $5\cdot10^{-10}$, leading-ratio tolerance $10^{-6}$) checks 1,608 attaining channel instances against analytic probes, 320 random channels with a sampled extended input each, 35 Schmidt-rank examples, 400 memory circuits through five uses with independently calculated common Bell probes and coherent testers, and four small-rotation limiting examples. Neither sampled tester values nor these finite witness evaluations constitute an optimization over all testers.
* Both exited 0 on the software above. They calculate model probabilities. No experimental data were collected.

## Complete finite matrix benchmark

The early effect-only stage has been extended. The final statement in `Sequential.instrumentIff` is exact attainability of the three raw score probabilities by `Experiment` iff the two displayed inequalities in [READERS](READERS.md) hold. `averageIff` gives both directions for a specified average at a feasible first rate, including endpoints. No support optimizer, effective disk constraint or realizability assumption is passed to these theorems.

| Source | File SHA-256 | Console SHA-256 |
|---|---|---|
| Pullback.lean | `9fea09379c752913e42e3dc5b82b01d1751ba2a76973ba35ee8fbc7e7c7eb19e` | `555c6a1a7e52be6a6fa531f17c12a978ff4b92bbfdd27c6c2627238e5d93d9b0` |
| Circuit.lean | `492bef408d77aad1b33e7250110676d62142a25f64eedeb253bbbe4dd207268d` | `8bcf1c87c0ac40dfeac593353f03494b0f7cc629174ede341526a6f712e533e0` |
| Region.lean | `1cd112b9ea6731d8788ebad141e3a7a04ec963c3fe67c7d44ee4f089bef5ee50` | `7fb58b9a2b8fc40ec94a7e2f2436e360cb06640e3d0bf6aab3e075f771f0ac0a` |
| Born.lean | `aa4dc26a2b090a97d7781d827f8e106e4643af3fed8971cb4f2dceabcc5c12d5` | `6d2db2ef30e18bc6985b65fc069f1c7b164986fe7e18ed51ed37b423195138f7` |

### What the theorem quantifies over

* `CommRing` and order instances from Lean.Grind with nonnegative roots and positive reciprocals as explicit hypotheses. The real numbers have these properties. The arithmetic proof is generic and does not import Mathlib or construct the reals. The average statement takes $r^2=2$ and $t^2=2-(4W_B-2)^2$ with both roots nonnegative. The triple statement builds all constants from the scalar existence hypotheses.
* A complex pair is the four real entries $(a,b,c,d)$ standing for $(a+ib,c+id)$. A `Matrix2` contains two such rows. `Device` has two arbitrary finite lists of Kraus matrices with the sum of squared output norms across both lists equal to the input squared norm on **all** complex kets. `Meter` has two arbitrary lists of measurement rows with the analogous condition. Empty lists allow zero outcomes. These are the usual completeness conditions written as quadratic forms. Factoring any binary POVM into such rows by a positive square root and passing from abstract CP maps to finite Kraus form are mathematical representation facts outside these files.
* `Source` is four Bloch-ball vectors. `Sequential.density` in Born.lean uses Pauli order Z, X, Y. Bloch-ball parametrization of all density matrices is the elementary eigenvalue identity $(1\pm\|s\|)/2$. For each joint row $r$, `rowLaw` checks the complex expression $r\rho r^\dagger$ including vanishing imaginary part. `operatorTable` gives all four joint probabilities as sums over those rows after matrix composition. `bornLaw` checks positivity and normalization. These bridge lemmas check the definitions used for scoring, without adding a Born-law hypothesis to the inequalities.
* `pull`, `wiring`, `rankFormula`, `actual`, `tomography`, `jointComplete`, `independent` and `reduce` establish the reduction from the matrix experiment to the effective score model. A single seed fixes one source, two devices indexed only by $y$, two meters indexed only by $z$. All 16 inputs count for B, with eight for each of S and X. `mix` forms finite convex trees of complete strategies. This represents arbitrary finite shared randomness by grouping seed probabilities into binary splits.
* `circuit` gives actual matrices in the model. In the measurement basis their diagonal entries are $l+o,l-o$ and the reversed pair, $2(l^2+o^2)=1$. Cross and first coefficients $2(l^2-o^2),4lo$ run over the circle, with the other sign by exchanging $l,o$. `reverseExperiment` relabels C. `chooseKnob`, `tune` and the two scalar interpolations supply all triples. Mixture is used for the interior. Boundary solutions include a single fixed instrument family.

All printed theorems report exactly the three standard axioms already listed. The physical identification of instruments with the experimental apparatus, existence of ancilla dilations, ideal communication and independence assumptions, all equality **classification** results, error analysis for noisy apparatus, and claims about the original publications remain outside this kernel certificate. It is a complete score theorem for a specified mathematical model. It neither formalizes OI nor verifies a laboratory.

## Sharpness and calibration of histories

Use the same environment. Include `Strength.lean` after `Region.lean` in the clean run above.

* `Strength.lean` SHA-256 `5c7d7672e816bfc9bf80c62929cc0f2e40f71ce5557051368c0b40c949a695f8`, console `e78d59897c4dc6645c466b13e60a8f5e554e612f49ca6d47d134449c7f6cd7c2`. The eleven printed statements use the same three standard axioms. `Measured` tracks the sum of the two squared first-observable Bloch lengths and averages it over one seed tree. `axisUnique` uses pointwise equality of probabilities. `forget` and `includeStrength` connect the earlier `Experiment` model both ways. `sharpness` proves all the upper inequalities including the two earlier ones. `secondCeiling` proves the replacement single-score bound in squared form for an average at either sign. `contrast` and `bothPairs` use the same scalar root and reciprocal hypotheses as `instrumentIff`. The **converse at specified sharpness**, pair projection, orthogonal-axis refinement and criticism of the literature in [STRENGTH](STRENGTH.md) are paper arguments.
* `strength_check.py` tests both counterexamples by computing their 64 probabilities from matrices. It tests the eight strength-region corners at 169 parameter pairs including zero and singular axes, and 256 random complex devices with independently computed lengths and three Kraus terms per outcome. Seed 2089, tolerance $4\cdot10^{-11}$. These are numerical controls on the data region. In the final revision an additional 1,089 pairs of overlap and mean-square settings test the active-plane trace maximization in [STRENGTH §4](STRENGTH.md) by SVD. A further 162 full matrix tables check simultaneous attainment at the extreme first scores under opposite postrotations. These computations check instances of the equality construction. The overlap bound and the distinction between seed-conditioned and unconditioned strengths are paper arguments.
* `records_check.py` builds the memory isometries, completes their columns, checks orthogonality, contracts all successful histories and compares live inputs with the predicted distance. 320 schedules of up to five slots, including 113 with identity tails, ten rare-word tests and 31 nearly dependent or separated two-effect checks. Seed 2090, tolerance $4\cdot10^{-11}$. See [RECORDS](RECORDS.md) for the paper proofs. No numerical optimization of the upper envelope is inferred from the constructive tests.
* Both scripts exited zero. Commands from this directory follow.

```sh
OPENBLAS_NUM_THREADS=1 python3 -I -B strength_check.py
OPENBLAS_NUM_THREADS=1 python3 -I -B records_check.py
```
