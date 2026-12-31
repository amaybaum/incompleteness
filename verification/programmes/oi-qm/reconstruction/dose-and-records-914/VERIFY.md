# Verifying the charge and record argument

**Goal link (§A.47).** #914 · #1958 · #1973 M1–M3. [Scope](SCOPE.md), [pre-comparison law](LAW.md), [derivation and limits](RESULT.md), [kernel source](Records.lean). This checks the mathematical link from exposure and powers to the recorded distinction. The result combines a kernel-checked algebraic part and an analytical physical argument. No measurement data or numerical search.

## Clean check

Use the repository toolchain Lean 4.33.0. Copy Records.lean alone into an empty writable directory. Run there with the pinned binary on the path and standard library present.

```sh
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Records.olean Records.lean
```

Expect exit zero and the 19 dependency reports in file order. Each reports only `propext`, `Classical.choice` and `Quot.sound`. The author obtained this result with an empty local dependency set. The only import is Std. No external verdict, compiler-evaluated certificate or scientific assumption is added to the kernel. Variables range over an ordered commutative ring with explicit power and comparison hypotheses. The use over the physical reals and the continuous bridges below are analytical. The printer reports logical dependencies, without validating the interpretation of a variable.

## Correspondence

| Dose declarations | Checked mathematical content | Required bridge |
|---|---|---|
| charge, reflect | Division-free threshold equivalence and reflection | Positive matched scale at each station, current law and constant fractional delivery |
| endpoints, partition, widths | Ordered cuts, flag classification and lengths in the safe domain | Non-atomic uniform rail, common strobe, negligible ties and absence of hidden outputs |
| highPartition, overlap | Full high classification, including the tie, and a clipped interval of width $1-d$ for absolute imbalance $d$ | Two stored widths in an actual live, possibly faulty attempt |
| branch, signs | Pre-delay intensity identities and both normal joint masses from the branch equations | Guide rotations, square-and-sum transduction, calibrated sign and phase conventions |
| histories, mixtures | All five weighted C rows at either B sign and time, and the affine mixing step | Conditional product law, optical power $p g=j$, deterministic wiring, finite policy induction |
| comparePairs, separated, liveTest, lateOverlap | High flags distinguish the mixtures at B, stability against two adverse probability errors, high width at C from subnormalized powers | Same $d$ on both poles and zero transverse imbalance at B, the reverse role of those inputs with imbalances 1 and $D$ at direct C, actual delivery |
| replay, barrier, budgetGap | Scheduling implication in slots, work contradiction and scalar slow-service example | The accessible release edge, integrated motion lower bound and force waveform. The budget lemma uses $u=ML^2$, $v=\gamma L^2$, $3W\tau=v$ |
| reuse | Sum of agreement lengths for the four equally likely pole-label pairs | The same folded rail, independent new labels and the interval between two cuts |

Reproduce the analytic checks by following the sampler at the two instants, intersecting the four indicated half-intervals, weighting C by its actual B branch, and paying every failure. For the direct C comparison the local imbalances are $1,D$ respectively, giving double masses $0,1-D$. For the first-station comparison use $D,0$ giving $1-D,1$. In the slow example compare the stated drive estimate to the budget and the two-slot drag lower bound. In the fast example translate the pre-existing pattern. The two-attempt countertest must translate phases before folding.

The stationarity and timing of sampling, power and envelope assumptions, division of current, classical mechanics, reachable-controller reduction, matched costs, optical propagation, integration, probability measures, empirical adequacy, general induction and qubit interpretation are outside this local certificate. In particular there is no kernel theorem asserting physical availability of a controller or an exact stock of independent references. Ordinary repository CI is a separate integration check.

## Earlier results and support

Use the neighboring directories on the same revision. The tree induction in [Closure](../exchange-equivalence-914/Closure.lean#L1) applies mathematically **after** the branch step in RESULT §1 and the common renewal condition in §4. Its [exchange model](../exchange-equivalence-914/Exchange.lean#L1) does not supply the step. [Support](../sequential-measurement-914/Support.lean#L1) covers normalized agreement under its product-mean hypothesis. A re-used rail instead requires intersection lengths. [Response](../sequential-measurement-914/Response.lean#L1) and [PortLaw](../paths-and-readings-914/PortLaw.lean#L1) provide scalar techniques and a prior projection problem. Neither fixes the thresholds or the motion. There is no dependency on importing their objects or on an unpreserved computation. Review requires a clean independent replay of this file and a separate assessment of all physical bridges.
