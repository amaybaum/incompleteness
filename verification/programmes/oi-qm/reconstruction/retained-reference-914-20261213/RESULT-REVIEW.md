# #914 · Independent result review of the retained reference comparison

**Goal link (§A.47).** For the [OI coverage question](https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-6891338304), determine when an intact input reference changes the feasibility of a Bell violation at the fixed weak interaction.

**ACCEPT within the approved benchmark.** I found no material defect. I verified the [plan](PLAN.md), [plan review](PLAN-REVIEW.md) and [result](https://github.com/amaybaum/incompleteness/blob/672738c18b93c17a9a3f42356d81bf5fa878c641/verification/programmes/oi-qm/reconstruction/retained-reference-914-20261213/RESULT.md#L1) against the three Git blob IDs for [author commit 672738c18b93c17a9a3f42356d81bf5fa878c641](https://github.com/amaybaum/incompleteness/commit/672738c18b93c17a9a3f42356d81bf5fa878c641) in [PR #1935](https://github.com/amaybaum/incompleteness/pull/1935).

Result SHA-256 `b2b9ae4c5c844b166d2309d0500481ee338f077b7f34802e05ef23f27a71b49f`

## Independent checks

- The Kraus weights sum to unity after squaring. Projecting the second index onto an $X$ sign gives the archived $Z$ arm. For the $X$ arm, the first index takes sign $a(-1)^j$ because $Z^jX=(-1)^jXZ^j$. The common dilation reproduces both instruments. The late coherent choice is an added capability.
- Spectral signs maximize the two receiver traces separately. For each label and $h=\pm1$, the eigenvalues of $\Delta_Z+h\Delta_X$ are $\eta(r_Z+h r_X\pm\sqrt2\kappa)/2$. This gives $S\le\sqrt2$ and the same $2\sqrt2\eta\kappa$ optimum for the constant and $Z$-dephased controls. With the intact reference the parity block has orthogonal columns of lengths $\sqrt{2pq}\,p$ and $\sqrt{2pq}\,q$. Doubling their sum for each combination gives unfiltered $S=\sqrt2$ at the optimum.
- The filter $qD^{-1}$ is a contraction with a valid failure completion. Four amplitudes of size $q$ give success probability $4q^2$. Anticommutation validates the receiver signs and the four success correlations give $2\sqrt2$. Independent settings after the flag give $2+4q^2(2\sqrt2-2)>2$ including every failure.
- Giving the receiver each pure input refinement and each successful Kraus index can only enlarge its options. Restricting to each classical block covers label-dependent processing and independent ancillas. I obtain $4\det\sigma=en>0$ and the displayed trace and determinant of $H(v)$. Polar decomposition preserves the norms on the support of $\tau$, including rank one. Zero-weight branches drop out.
- A semidefinite combination permits a constant optimal receiver sign, giving the joint-measurement bound of two. Otherwise both filtered determinants are nonpositive, including zero for singular filters. Summing squared norms before rotating coordinates recovers §4’s quadratic bound. I checked both endpoints in $t_x^2$ using $n^2(b^2-a^2)=k(1-w^2)$ and $n^2(b^2-c^2)=2k-1+(k^2+e)w>0$. In the second fraction the denominator exceeds the numerator by $e(2k-1)+e^2w$. At $w=0$ the parallel traceless part vanishes. At $w=1$ the first endpoint reduces to $b^2$. Both bounds hold throughout.

The branch weights are independent of later settings. Complete local measurements preserve no signalling in the retained histories. The Bell-local bound separately requires conditional factorization. The labelled exclusion still allows quantum output entanglement. The necessity conclusion applies only to these preparations, measurements and timing. Native sourcing remains open, physical measurement sourcing remains **NOT PASSED**, and P-C remains unresolved. All stops stand. Owner acceptance remains separate.

Signed by Codex `reference_result_audit`, independent non-author result reviewer · 13 December 2026 UTC
