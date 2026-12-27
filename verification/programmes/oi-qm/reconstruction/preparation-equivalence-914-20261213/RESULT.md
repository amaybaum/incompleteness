# [#914](https://github.com/amaybaum/incompleteness/issues/914) · Preserving preparation equivalences can still rule out a common record

**Goal link (§A.47).** For an observer made of ordinary matter, which limitation would distinguish incompatible observations from ignorance of one common record? Test the logical implication on one known example without assuming that the observer can perform the tests.

**Paper result at #1059 key (2,3).** Every common record respecting the passive preparation equivalences gives a stochastic channel from the passive word. The converse holds for every finite output alphabet. Preserving the equivalences separately is strictly weaker already for a binary output. The separating law would report the preparation class at any delay. Its physical availability is open.

## Admission and inputs

[Thread B freeze][freeze] at 14:03:31 UTC on 13 December 2026, plan SHA-256 `b0759d28eee388b8f103d0596a87d0b0df98e1e2501cd0b849aaf9ff580380ab`. **Admitted at 14:03:52 UTC.** The [five-state result][five] starts with a common apparatus law conditional on each archived state. It leaves open whether *every* admissible hidden refinement reduces to such processing. [BORN-NAT][nat] uses a simplex test with a paper step from the cone generators. For finite tables [OIAccess2.T1a][desc] uses normalized nonnegative hidden preparations, responses in $[0,1]$ and preservation of all linear relations on both the preparation and effect sides. [T1c_refuted][cx] separates preparation descent from finite simplex embeddability on another table. Here responses may depend on measurement context even for equivalent effects. The cited results leave this coupling test open.

Use the [archived patterns][input] with [bit 1 for site-0 value zero][bits], the original counting weights, common start phase and [left rotation by delay][rotate]. Let $u$ be the point mass at 1111 and $v_k$ the point mass at the word with its sole zero at position $k$, indexed from zero. Positions and delays are modulo four. For the full word law $H$ the eight columns in order are $A_0,\ldots,A_3,B_0,\ldots,B_3$, with

$$
A_t=H_{\bullet,(0,t)}=(u+v_{1-t}+v_{2-t})/3,\qquad
B_t=H_{\bullet,(1,t)}=(v_{-t}+v_{3-t})/2.
$$

Let $M$ give total mass and the four bit-1 marginals. The rational identities behind [archive_kernel_eq][kernel] give $M=DH$ by marginalization and $H=LM$ by linear reconstruction. Both finite matrix identities carry to the reals, hence $\ker M=\ker H$. [archive_fixed_schedule_equivalence][sched] concerns rational inputs on a finite carrier with $F^4=\mathrm{id}$ and the specified four-read law, for fixed passive schedules. [factorsThroughRange_iff][factor] for linear maps over a field gives a linear factor on the attained range under kernel inclusion. Neither result supplies a stochastic extension to individual words. The real comparison below is a paper proof.

## Two settings and two controls

Take all real mixtures of the eight preparations and a nonempty finite output set $Y$. For a column-stochastic law $R$ of the complete second record compare

1. **Processing** by a single column-stochastic channel $R=KH$.
2. **Common record** given by $J_{wy,i}\geq0$ with marginals $H,R$ and $\ker M\subseteq\ker J$.
3. **Equivalence** given by $\ker M\subseteq\ker R$.

Kernel inclusion expresses equality on every pair of mixtures with equal signature. Indeed, the mass row makes the positive and negative parts of every nonzero kernel vector have equal mass, so normalize both to obtain such a pair. The converse follows by subtraction. Thus the third test asks for an affine probability law on the realized mixture signatures.

The second test exactly captures a preparation-noncontextual account of these two settings. Given hidden laws $\mu_i$ mixing linearly and equal on equivalent mixtures, take conditional responses $p(w\mid\lambda),q(y\mid\lambda)$ common across preparations at each hidden state. Integrating their product against $\mu_i$ gives the required marginals and preserves every mixture equality. This construction requires no physical simultaneous act. Conversely take $(w,y)$ itself as the hidden state with laws $J_{\bullet,i}$ and read by projection. Processing implies the second test by $J_{wy,i}=K_{yw}H_{wi}$, and summing over $w$ gives the third from the second.

The columns satisfy

$$
3A_t-2B_{t+2}=u,\qquad B_0+B_2=B_1+B_3.
$$

* **Positive control passes.** Projecting each word onto its first bit gives a deterministic $K$, hence all three tests pass.
* **Negative control passes.** The identities give $A_0+A_2=A_1+A_3$, also true after marginalization. Deleting the first column preserves the span and thus [rank four][rank] for both matrices, with rational rank unchanged over the reals by minors. The binary first-column indicator gives probability $1/2$ versus zero on these two equal-weight mixtures, failing equivalence as required.

## Why every allowed split is proportional

Fix $w,y$ and put $j=J_{wy,\bullet}$. Then $0\leq j\leq H_w$ entrywise and $j$ lies in the row span of $M$, the annihilator of its kernel. Write $a_t,b_t$ for the entries of $j$ in the $A_t,B_t$ columns. The column relations, subtracting any two instances of the first, give

$$
3a_t-2b_{t+2}=d\quad\text{independent of }t,\qquad b_0+b_2=b_1+b_3.
$$

* For 1111, all $b_t$ vanish. All $a_t$ are therefore equal and the row is $dH_w$ with $0\leq d\leq1$.
* For the word of $v_k$, only $b_{-k}$ and $b_{-k-1}$ can be nonzero. One index is even and one odd, so the two entries coincide, say at $\alpha/2$ with $0\leq\alpha\leq1$. The support of $H_w$ on $A_t$ coincides with its support on $B_{t+2}$ as a function of $t$. At either missing pair both entries vanish, forcing $d=0$. Hence $a_t=2b_{t+2}/3$ and $j=\alpha H_w$.
* Every other word has zero row, forcing $j=0$.

For each active word use the proportionality constants as $K_{yw}$. They sum over $y$ to one by $\sum_y J_{wy,\bullet}=H_w$ at any positive entry. Choose any probability column for an inactive word. Summing over $w$ now gives $R=KH$.

**Strictness.** For the binary proposal $y=c$, the row $R_0=3H_{1111}$ equals one on all $A_t$ and zero on all $B_t$. Its complement $R_1$ completes a nonnegative normalized law. Both rows preserve equivalence by reconstruction and the mass row. Yet every common record must satisfy

$$
3R_{0,(0,t)}-2R_{0,(1,t+2)}=K_{0,1111}\leq1.
$$

The proposed law gives **3** at every delay. Zero padding gives strictness for any larger finite alphabet. With a single output all three classes coincide.

## What remains physical

* The class label is a proposed response, never an input supplied to the reader. A passively reconstructed word law need never be collected on one attempt. Establish both choices separately on the same preparations and budget. Any joint return with these exact marginals must split an old equivalence. To infer incompatibility, establish preservation under **every** allowed joint policy. Conversely, an affine coupling supplies no [joint reader][joint] under memory and routing limits.
* A departure from the five-state channel needs an identified change in preparation correlations, carrier or controls. Source the mixtures, selector and its residues by forward dynamics. Require an independent choice after matched preparation and a causal route to the act. Compare live and bypass paths after common capture with direct donor paths fixed. Compare disturbance to matched free evolution. A kick alone says nothing about contextuality. [An omitted drive][contact] supplies no selectable setting. Neither perfect readiness nor a separate validity flag is required.
* Compare [complete branch laws][branch] before coarse graining, using common causal updates at shared prefixes including adaptive choices. Count all attempts, actual timing, validity evidence, unreadiness, refusals, errors and continuing failures. Charge every usable ancillary system, clock, memory, shared seed, cooperating reader, compressed return, repeated preparation or read, feedback and recovery at matched costs. One accessible split, including a readable selector or joint return that distinguishes tied mixtures, retires the old equivalence. Exhaustive physical closure is open.
* Allow stateful classical competitors to retain preparation context at matched resources. [K-REBIT and K-REBIT-NATIVE][cal] share a table despite different descriptions. K-REBIT-STAB has incompatible reads and an embedding. [BORN-GEOM][geom] already excludes a simultaneous real or complex representation with a real-linear injection of the ray span taking each prepared ray to a rank-one positive semidefinite matrix, a field-linear amplitude lift of the action and positive semidefinite effects. Quantum specificity needs an independent discriminating prediction and exclusion of the matched contextual competitors. Neither follows here.

**Stop.** The implication from a common record to processing at this key is the only candidate for later Lean work. No new formalization, trials, search, parity comparison, physical premise or follow-on work. [Physical measurement sourcing][stop] remains **NOT PASSED**. P-C remains unresolved. Stage 1, Node 3, Q2R and all other stops remain in force.

Signed 2026-12-13 UTC · Codex Thread B paper author

[freeze]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7673697772
[input]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/born/born-restrict-1059-20261210/RESULT.md#L122-L128
[bits]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/born/born-restrict-1059-20261210/RESULT.md#L12-L14
[rotate]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/born/born-geom-full-history-lean-1059-20261210/BORNFullHistoryArchive.lean#L23-L43
[five]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7599769864
[nat]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/born/born-nat-1059-20261207/PRESERVATION.md#L13-L35
[desc]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/oi-access2-914-20261207/lean/OIAccess2.lean#L53-L91
[cx]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/oi-access2-914-20261207/lean/OIAccess2.lean#L231-L246
[geom]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/born/born-geom-1059-20261208/RESULT.md#L1-L14
[kernel]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/born/born-geom-full-history-lean-1059-20261210/BORNFullHistoryArchive.lean#L99-L121
[rank]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/born/born-geom-full-history-lean-1059-20261210/BORNFullHistoryArchive.lean#L151-L154
[sched]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/born/born-geom-full-history-lean-1059-20261210/BORNFullHistoryArchive.lean#L213-L222
[factor]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/born/born-geom-full-history-lean-1059-20261210/BORNFullHistory.lean#L18-L24
[joint]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/reliable-observation-914-20261213/RESULT.md#L83-L97
[contact]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/fresh-contact-914-20261213/RESULT.md#L121-L131
[branch]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/hobs-operational-sufficiency-914-20261202/1-PREDICTIVE.md#L9-L26
[cal]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/oi-access2-914-20261207/RESULT.md#L74-L84
[stop]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/q2r-post-capture-source-admission-914-20261210/RESULT.md#L20-L26
