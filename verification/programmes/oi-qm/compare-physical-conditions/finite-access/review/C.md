# Independent nonauthor AI review of C and the common channel

#2177, COMPARE-2177-FINITE-01. Reviewed published commit `4080818f2a3b89811827211e32106822ff31ea22`, against Main §3.2 and the accepted comparison at `46d6c5d3ff651a854656e11e2c66137551ff8cca`. I inspected the reports, controls and Lean statements and proofs. The coordinator handles kernel replay.

**Verdict.** Pass for the specified conditional mathematical claims. Two small clarifications below. Neither line establishes experimental access, reconstruction of quantum operations or a new physical premise.

## Single transmission

In C/REPORT.md lines 24–63, the three nonconstant sign columns and the constant form a Hadamard matrix. Summing four effect determinants cancels all cross terms. Both opposite probes are essential. For private randomness the two spectral constraints imply that the length exceeds or equals the absolute bias plus the visibility reduced by twice the error, when the latter is nonnegative. This yields the squared visibility threshold at zero error and the stated uniform optimum. One cannot discard negative terms for arbitrary unequal positive errors. No such general optimum is claimed. For shared randomness the linear total failure bound survives averaging over a common seed. Six labels then give the sum threshold and uniform error. The affine constructions attain both bounds. In particular, (2/3,2/3,1/3) lies on the private sphere, while (5/6,1/2,2/3) exceeds it and is attained by omitting each axis with probability one minus its visibility.

* At line 55, if identical transmitted laws must receive identical encodings, explicitly zero every input coordinate with zero visibility before **private** encoding. Otherwise two opposite labels on an invisible axis yield distinct Bloch vectors although the decoder hides the difference. Projection is affine, decreases length and preserves all required probabilities. The shared construction already addresses this degeneracy.
* C/check.py lines 76–79 check lengths and cancellation for one tetrahedral measurement. Rename the comment suggesting a private lower bound control. The universal bound depends on the spectral and determinant proof, not that example.

The accepted IV and matched examples agree on the specified events. Selecting deterministic words, recovering a sender's correlated records, or changing the wire changes the comparison. The four-word guessing ceiling and tetrahedral attainment check out.

## Repetition, sharpness and access

Fresh uniform challenges after commitment preserve the conditional 5/6 bound even with classical memory. Joint future encoding or entanglement across uses could invalidate the reduction. Increasing likelihood ratio makes one count tail optimal, including all successes at visibility one. Conversely the common Bernoulli tape map accommodates adaptive choice, early stopping and arbitrary permitted classical kernels. Attainment grants enough fresh private and shared randomness independent of the policy. Reusing one hidden seed alone need not attain it. Observing the same word repeatedly does not supply fresh challenges.

I replayed C/check.py successfully, including all four trajectories, 85 laws, seven vertices and 25 count comparisons. Independent exact rational checks covered both anisotropic examples and all word histories through five uses at visibilities 3/4, 9/10 and 1. I chose the next axis by the previous sign sum modulo three and orientation by its first sign, starting on positive axis zero. TV equalled the binomial formula throughout. The 26-trial numbers agree. The two-tick copier identity gives the claimed stream and four-tick return. No internal clock, nondisturbing archive, independent sampler or scorer follows.

The quadratic transfer controls side-first tests with exposed conditional states. Opposite flagged pure tilts saturate its square-root order. The midpoint, entry margins and postselection bounds are valid within the stated assumptions. Cap area fraction for chord radius r is r²/4, yielding both library scalings with labelled outcomes. Mixture precision is extra. Compact intersection requires common parameters and stable identities. Density alone supplies neither. The cited reconstruction, convexification, orthogonal measurement, programming and gate compilation comparisons in §5 match their stated scopes.

## Common channel

I checked D/CHANNEL.md against successors/II. Product calibration bounds the complex transverse amplitude by the geometric mean of the two mismatch probabilities. The range of the weighted record statistic is nine. The factor six in the transverse error follows by adding two correlation errors and dividing by four before rescaling. At Y, 1161²−1146² is less than 187². The fifth point has squared numerator 243² and affinity forces the scaled upper bound −411. Compactness supplies strict separation for the channel minimum. Channel.lean checks the scalar contradiction given the transferred inequalities.

For the upper channel, the only coupled Choi block has determinant one minus the damping and added mismatch. This stays positive even at the largest damping. Coherence squared fits both diagonal products and opposite quarter turns cancel the unwanted entries. The largest transverse and record costs agree. The four-input alternative has positive Choi determinant even at damping 3/4, with both costs h. Thus the extra all-input product condition matters. No exact channel optimum or microscopic realization follows.
