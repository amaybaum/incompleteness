# C. Which harmonic modes can an observer use?

**Assessment.** A spectrum can rank recoverable variables once the preparation, measured quantities and lag are fixed. A preferred physical observable also requires a reason those choices are available, stable and distinguished.

## Literature and OI baseline

- [Pivato and Yassawi, §2, Proposition 3](https://arxiv.org/pdf/math/0108082) track characters under linear cellular automata. For a linear update M the analogous character with label k pulls back to the character labelled by the transpose of M acting on k. This algebraic step does not transfer their mixing conclusions to new initial laws.
- [Calmon et al., Theorem 1](https://arxiv.org/pdf/1704.00820) identify the nonconstant singular values of conditional expectation with square roots of principal inertia components. In finite data models, mapping centred functions of a source S to their conditional expectation given a detector reading Y ranks recoverable directions under the specified joint distribution. Degeneracy leaves a subspace rather than a unique basis.
- [Etingof, Frenkel and Kazhdan, §3.9, Theorem 3.17](https://arxiv.org/pdf/2106.05243) prove a joint Hecke spectral decomposition with finite-dimensional eigenspaces and a one-dimensional positive leading space for their parabolic PGL(2) problem on the projective line. Geometry supplies the operators. Commuting translations of an OI lattice alone give no such Hecke action.
- SM §§4.1 and 4.1.2 at 3.2.4 supply a stringent control. Under independent uniform starts on both slices of the selected infinite lattice rule, d at least two, every centred two-region correlation vanishes at every displacement once 2T exceeds W + W′ for the widths along two axes specified there. For current values alone every positive lag suffices. A change of basis cannot undo this independence. This leaves other preparations, interventions and higher-time correlations open.

## Prepared signal control from this review

Use the selected nearest-neighbour rule modulo q with q at least two. At time zero put a uniform symbol S at the origin of the current slice. At positive time T read the current value Y at T steps along the first axis on the infinite lattice. Fix all other inputs in the backward cone, including the previous slice, to zero.

The origin is at distance T. Any term reaching the detector from it must move one site towards the detector at every update. The term using the previous slice consumes two ticks without spatial progress, so cannot contribute along that extreme path. The unique path has coefficient one. Thus Y = S. If the opposite extreme current value, at distance 2T from the origin on that axis, is instead an independent uniform N, its coefficient is also one. Now Y = S + N modulo q, independent of S. A fixed change to S still changes Y by the same amount for fixed N.

The two controls have different preparation costs. They illustrate the distinction between causal response and statistical accessibility. For full symbol readout, all q minus one centred singular values are one in the first control and zero in the second. Neither singles out one direction among several.

**Proposed test.** Specify physically available sources and detectors and match the resources used in preparing backgrounds. Look for a separated subspace reproducible across held-out lags and admissible perturbations. If only total transmission survives, report a channel. A Langlands-specific proposal would also need a physically defined family of correspondences and an additional prediction beyond ordinary harmonic analysis.
