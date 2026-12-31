# A full-rate incoming history in the rounded cubic rule

**Question.** Can a bounded region on an initial slice determine every future reading at one fixed site? Even requiring finite changes to a constant background leaves the answer negative for the rounded dynamics in SM §4.2 on the infinite cubic lattice. This tests the actual microscopic rule. No extra edges, relay, applied input after initialization, or added measurement dynamics are used.

## Exact statement

Choose any alphabet size q ≥ 2, constant c in the alphabet, delay D ≥ 1 and m ≥ 1. Start with the two slices at −1 and 0 equal to c throughout the lattice except in a finite set outside the taxicab ball of radius D−1. One can realize **every** word of m symbols at the origin at times D through T = D+m−1, with the reading equal to c at times 0 through D−1. This is the earliest possible arrival by the six-neighbour rule. There are exactly q^m distinct traces on the m output dates, the maximum allowed by one q-valued observation per update.

**Construction.** Let u be the desired word at indices D through T and c elsewhere. On the cube of radius T initialize the two slices by

    X_t(x,y,z) = u(x+y+z+t),    t = −1,0.

Outside that cube set both slices to c. Every edit lies in x+y+z ≥ D. On the unrestricted travelling profile, three neighbours supply u(s+1) and three supply u(s−1), where s=x+y+z+t. Rounding a third of the sum gives their exact sum. Subtracting the older value cancels u(s−1). The remaining symbol already lies in the alphabet. Induction in the shrinking cube gives the same origin trace through T for the finite preparation. The same argument permits arbitrary values outside the cube. No continuum or large-q approximation is involved.

**Formal scope.** In Diagonal.lean, diagonal proves the step on all of ℤ³. finite_cone proves agreement from arbitrary data outside the cube. stream and shield prove the readout and initial protection. The schedule, word count, earliest-time lower bound and probabilistic corollaries are arguments here. The calculation in diagonal.py independently evaluates the spatial update and deletes the final data layer as a control.

## Consequences and limits

1. Fix a proposed cutoff radius R. Set D=R+1. The inner initial pair is identical for every message. The future has arbitrarily many distinguishable traces even over finite perturbations. Hence no common finite deterministic summary of these future origin readings works across those starts. This concerns the **support** of histories. It does not require a device to remember its whole history.
2. For one fixed law with perpetual supply, take a doubly infinite independent uniform sequence u and omit clipping. The distribution of the two slices is stationary under the update, since evolution shifts the sequence. Each new origin symbol contributes log₂ q bits given all earlier origin symbols. This uses infinite, perfectly correlated planes. In contrast, choosing any single distribution on finite edits alone does not establish a positive asymptotic entropy rate by the finite-word construction. In fact that set is countable. For any ε > 0 choose finitely many starts, say K, carrying mass ≥ 1−ε. By conditioning on membership in this set the entropy of m readings is at most 1 + log₂ K + ε m log₂ q. Its rate tends to zero, even if the entropy of the initial draw is infinite. The support and the rate can therefore disagree maximally even for one law giving every finite edit positive probability.
3. No controllable communication through a cosmological event horizon follows. The diagonal uses a fixed lattice and coordinated initial data outside a proposed *spatial* cutoff. A genuine horizon for this experiment has to restrict the microscopic past, the allowed preparations or the observable itself. Its physical implementation is open. The normal speed is one lattice spacing divided by √3 per tick. An arbitrary low-energy observer need not resolve a raw site. A single noninvasive read at the last date suffices to refute a universal cutoff. Repeated physical readout and storage cost are separate.
