# LIFT under #914: exact scalar wave lift of one native readout

**Standing.** Paper-only working plan for [#914, row 12][issue]. The base is `9be526b6458c53bb7801d094227ec27503121269`. Codex is the writer. The report goes to an independent non-author reviewer at an immutable commit. This plan has no F or E designation.

**Question.** Does the binary cubic native rule under its full product Haar law admit an exact real scalar wave lift that retains the present bit at one site? This tests one interpretation of the open LIFT dependency in the complex-carrier construction. [L3 audit][l3] · [Conditional complex carrier][carrier]

## Fixed model and readout

- Use the native rule on $\Lambda=\mathbb Z^3$ at $(q,\alpha,d)=(2,1,3)$, in the current-then-previous convention $(u,v)$. Put $(Pu)_j=\sum_{k=1}^3(u_{j+e_k}+u_{j-e_k})$ over $\mathbb F_2$. One tick is $F(u,v)=(Pu-v,u)$ on $X=(\mathbb F_2^\Lambda)^2$. The lattice and rule are those of the C-ENV screen. [Native tuple and rule][cenv-model]
- Use $\mu$, the Haar probability on $X$, which is the independent fair-bit law on both slices. Use the raw current-slice readout $\pi(u,v)=u_0$ and its spatial translates. This is the singleton window in C-ENV's readout convention, applied to the unencoded state. The law is full product Haar and the task is bit recovery. C-ENV's proposed Lagrangian law and its signal encoding were assessed for a different obligation. [Readout convention][cenv-read] · [Full Haar law][haar]
- The target has two real fields $(x,y)$ indexed by the same lattice, with one tick $G(x,y)=(\tfrac13P_{\mathbb R}x-y,x)$, where $P_{\mathbb R}$ is the same six-neighbour sum over the reals. The real coefficient $\beta=1/3$ is SM's proposed gapless normalization in dimension three. The native coefficient is $\alpha=1$ over $\mathbb F_2$. [SM §4.1][sm]

## Acceptance and stop rule

Look for a deterministic measurable map $\Phi\colon X\to(\mathbb R^\Lambda)^2$ that intertwines $F$ with $G$ at one tick and intertwines all like-indexed spatial translations, $\mu$-almost surely. Its current field at the origin has a finite second moment. A single Borel map $D\colon\mathbb R\to\mathbb F_2$ must decode $u_0$ from that current scalar almost surely. The map $\Phi$ may depend on both native slices and may use arbitrarily distant coordinates. Finite variance is a one-site condition. The target fields have the product measurable structure.

- An existence result supplies the map and verifies the two intertwining equations, the moment and the decoder for this law and readout.
- An obstruction derives a contradiction for the whole specified class. The proof must account for constant solutions and check how the conclusion affects the decoder.
- Stop with the first proof, stated mathematical blocker, or need for an extra physical premise. Test a single tuple, law, target normalization and readout. Approximate lifts, alternative priors, changed time or spatial sampling, stochastic lifts and physical measurement remain separate questions.

The writer read the source passages and considered a proof via character orbits and Fourier analysis while fixing this scope. The tuple and real normalization come from the sources above. All results for this unit are paper arguments. Review will check the exact contract and scope as well as the proof.

**Goal link (§A.47).** Determine whether this exact, readout-preserving interpretation of L3 can connect the native rule to the real wave operator in SM, a prerequisite of the existing conditional complex-carrier result. The finite representative and its source obligations are separate from the infinite-lattice model used here.

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[l3]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/audits/foundations/lift-source-audit.md#L293-L316
[carrier]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/programmes/oi-qm/reconstruction/p2-min-20261127/REPORT-r2.md#L377-L380
[cenv-model]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/programmes/oi-qm/reconstruction/cenv-screen-20261127/PLAN.md#L37-L53
[cenv-read]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/programmes/oi-qm/reconstruction/cenv-screen-20261127/PLAN.md#L115-L124
[haar]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/programmes/oi-qm/reconstruction/p2-min-20261127/REPORT-r2.md#L83-L96
[sm]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/papers/SM.md#L220-L232
