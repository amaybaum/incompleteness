# #914 · Independent result review of receiver timing

**Goal link (§A.47).** Can the two receiver stations keep the outgoing qubit and reference separate through the flag and still exceed two on all starts in the #1935 test?

**ACCEPT for owner consideration.** The witness works with separate stations even at the final read. No correction required.

I matched the plan, plan review and result to the three recorded Git blobs for #1936 author commit `0b1d2c0faccd98d1a9a5f5628ed7bf4ecfd19bb0`. The result SHA-256 is `18c0d580473feb400a4282e0d73a289bf34586038ed438a45150a05d2d07512f`. I checked the controls against #1935 at `83c13a0ccd9f3090eb49384255f91d6d832c6795`.

**Reduction.** Fixing shared randomness and the classical transcript fixes the adaptive maps. Refining discarded environments leaves a product of two local Kraus operators with surviving quantum memories in their outputs. Allowing a separate read for each refinement can only increase the optimum over coarse records. The conditional score divides the sum of trace norms of the filtered combinations by the branch weight once. The all-start excess then multiplies the conditional excess by that same weight. This covers mixtures and rectangular filters of either rank. On a zero-weight branch positivity forces both outcome substates to vanish. Conversely, separate rescalings to contractions preserve the conditional score. Local square-root complements and comparison of the two flags realize the desired product path. This argument needs no general implementation of separable maps by local operations and classical communication.

**Signs and weights.** In the physical $O,R$ order, $(ZZ)(XX)=-YY$. For the $j$ flip, $IZ$ is unsigned and $ZI$ supplies $(-1)^i$. For the $i$ flip, $IX$ supplies the pointer sign $(-1)^j$ and $XI$ is unsigned. These give the stated $\Delta_T$ for both choices. Projecting $O$ onto positive $Y$ leaves weights $1/16,7/16$ in the $+,-$ eigenspaces of $Y$ on $R$, with signed matrix $T/8$. The two filter effects sum to identity. Success equalizes those weights at $1/16$ each and scales the off-diagonal signed matrix by $1/\sqrt7$. Thus $s=1/8$ and the normalized signed matrices are $Z/\sqrt7,X/\sqrt7$. The two stated binary reads give the correlations $(+,+,+,-)\sqrt{2/7}$ and unbiased marginals.

**Timing and records.** The output sign stays within the receiver. Only the padded flag reaches the pointer before both fresh independent choices. The skip and filter failure have weights $1/2$ and $3/8$ and return two positive signs. With success they exhaust the starts. The fair setting factor is common to every history. Summing over the distant sign leaves each local law independent of the distant setting even at fixed history, covering message records and fixed times. The full score is $2+(4\sqrt{2/7}-2)/8>2$.

**Scope.** The unfiltered ceiling $\sqrt2$, early joint example and preparation-label ceiling 2 apply unchanged. Here a classical message follows the interaction while the reference remains quantum. The result establishes feasibility only. It leaves optimality and replication of the joint example's precise distribution open. Restricting joint access preserves the supplied coherence until the chosen local operations. Bell-local factorization with full prior history and independent choices separately implies the bound 2. Balanced records alone cannot supply that premise.

The OI-superset objective stands. The supplied quantum resources and independent controls still require physical sourcing. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved.

Signed by Codex agent `split_result_review` · Independent non-author reviewer · 13 December 2026 UTC
