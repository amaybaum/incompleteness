# Two records and a message sent before the choice

**Goal link (§A.47).** For #914, #1723 and #1973, which restrictions on information follow from physical delivery, and can the recipients act on what arrives? [Scope](SCOPE.md) · [Source snapshot](https://github.com/amaybaum/incompleteness/commit/b56d24bc8297bca63890fc96e0e479a7d1b08310).

**Result.** A pooled message budget can allow perfect recovery while every encoder committed before the choice must sometimes fail. In the finite-field comparison below, two recipients receive the same line reading and one extra field symbol. With uniform choice among all line directions, the maximum combined information in units of $\log_2 q$ is $2-1/(q+1)$. At least $(q-1)/(q(q+1))$ of attempts fail at least one exact answer. Both limits are sharp. One timely bit about the direction could remove the loss by changing the causal order. In a separate control, screening just one copy changes the attainable score from two units to one with identical pooled target information.

These are analytical results conditional on the specified resources. The extra symbol is a test of what happens outside a restriction on the complete record. Its physical production is open. The proofs below are on paper. The new step is a weighted incidence argument for all encoders. A check of a counting sublemma alone would leave the central causal and entropy hypotheses unchecked.

## The information available at a boundary

Write $L=\log_2 q$, with $q\ge2$. On one law of starts and one policy, let $U=(Z,X)$ be two classical targets with at most $q$ values each. Recipient 1 needs $Z$, recipient 2 needs $X$. Let $R_i$ include the history actually available there by the action deadline. Score every attempt, including losses, failures, silence and observable timing. Use Shannon information in bits,

$$
S=I(Z;R_1)+I(X;R_2).
$$

For discrete transcript $T$ and additional joint message $B$, assume the pair of histories is a channel of $(T,B)$ with no further target dependence. For every positive cell independently certify $H(U\mid T=t)\ge h_t$ and at most $m_t$ possible extra messages given $t$. Then

$$
S\le 2L-\sum_t P(t)\max\{0,h_t-\log_2 m_t\}.
$$

Indeed the sum of the two residual target entropies at the recipients is at least $H(U\mid T,B)$ by data processing and conditional subadditivity. Within each cell the extra message removes at most $\log_2 m_t$ bits. This standard estimate tests a necessary budget. It gives no decoder, path or joint attainability. It applies also with nonlinear or irreversible processing. Count all bypasses and correlated side information. Continuous timing needs another justification or a physical discretization.

### When the additive reference applies

[Theorem G](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/lean-consolidation-914-20261211/lean/TheoremG.lean#L626-L660) bounds the sum of normalized guessing gains $(qp-1)/(q-1)$ for success probability $p$. For Shannon information use its [posterior cells](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/lean-consolidation-914-20261211/lean/TheoremG.lean#L370-L382) and [line description](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/lean-consolidation-914-20261211/lean/TheoremGBridge.lean#L29-L41).

Use a finite vector space over $\mathbb F_q$, an alternating bracket with nonzero target pairing and a uniform nonempty affine preparation. Its sharp constraints commute with one another and both targets. The [prior is uniform on target pairs](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/lean-consolidation-914-20261211/lean/TheoremGBridge.lean#L172-L182). Require affine leaf maps preserving the bracket and commuting final functionals. Each decision pullback lies in the pulled-back recording span plus the preparation span for every descendant leaf. Include decisions in $T$ ([definitions](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/lean-consolidation-914-20261211/lean/TheoremG.lean#L53-L84)). Retrospective inference of a branch is insufficient ([control](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/lean-consolidation-914-20261211/lean/TheoremGControls.lean#L194-L221)).

Each cell is uniform on a line or plane in target space. Thus $h_t=L$ suffices and $S\le L$ for channels of $T$ alone. Independent protocol selection is covered by including its label in $T$ and checking each component. An analyst may grant this transcript for an upper bound even if neither recipient possesses it.

For disjoint parts, internal records need not commute. There is a separate direct argument for fixed simultaneous affine reads under [COPY-1 C1](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/phenomena/copy1-1210-20261206/RESULT.md#L30-L35) with symmetric additive update, targets on the source and isotropic sharp constraints off it. Each target conditioned on its own raw block is fixed throughout every fibre or uniform throughout every fibre. Indeed all fibres are translates of the same kernel on the preparation subspace, and each target maps this kernel onto zero or the field ([uniform fibres](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/phenomena/dist1-1210-20261206/RESULT.md#L60-L65)). C1 rules out both targets being fixed by their respective blocks, so $S\le L$ also after local processing. This argument needs the common time and affine blocks. [Acquisition need not survive to that time](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/phenomena/two-retained-reads-1210-20261208/RESULT.md#L27-L34).

## Sharp cost of sending before a fresh choice

Use the single-functional cells of the preceding field comparison. Take $U$ uniform on the plane with its usual alternating form, without additional sharp constraints. The $q^2-1$ nonzero linear forms give $q+1$ directions under nonzero scaling. Choose representatives $\ell_d$, with $Z$ and $X$ on the two axes. An independent selector $D$ has weights $p_d$ including any zeros. The ideal readers both obtain $T=(D,\ell_D(U))$. Each component alone is an identity leaf with one commuting observation and no branch decision. Selection is external to that leaf. Its fibres are lines of size $q$, so the exact residual entropy is $L$, independently of the later score.

An encoder commits one symbol $B$ from an alphabet of size at most $q$ **before** $D$ is available. Allow every channel from $U$ with independent private randomness. Require $(U,B)$ independent of $D$. Require the later line reading of the original pair to remain available. After selection, a predetermined set of recipients for that direction can receive the very same $B$ by the deadline. Unserved ports get a fixed pad. Reserve one slot per port. Duplication requires actual delivery to each port. Each history and action can use only its local words, possibly through a noisy channel. No other target-dependent memory, route choice, delay or flag is allowed. The joint capacity cap $m_t=q$ gives only $S\le 2L$ in the pooled estimate.

Let $b_d$ count targets fixed by the line reading. Let $c_d$ count the remaining targets whose assigned reader gets the symbol. An axis reading fixes one target. An oblique reading fixes neither. These counts require only geometry and routes.

**Exact envelope.** With the full delivered words and unrestricted encoding as above,

$$
\boxed{\displaystyle
\max S/L=\sum_d p_d(b_d+c_d)-\min_d p_dc_d.}
$$

For these ideal readers, $S\le L$ for every allowed encoder exactly when this expression is at most one. The same upper bound holds for any restricted implementation satisfying the channel assumptions, including when readers have only a degradation of their ideal words. A larger upper bound alone gives no physical violation.

### Proof

For fixed $d$, each varying target is a bijective coordinate on each line. Given just the line reading it is uniform. Given both the reading and the extra symbol its remaining entropy is that of the pair within the line. Put $H_d=H(U\mid\ell_d(U),B)$. Since the choice itself gives no information about either target, with exactly the scheduled routes the score is

$$
S=L\sum_d p_d(b_d+c_d)-\sum_d p_dc_d H_d .
$$

Fix a deterministic encoder. Let $n_{\lambda j}$ be the number of points on affine line $\lambda$ bearing message $j$, and $n_j$ the total number bearing $j$. On a line and message the residual law is uniform. Each ordered pair of distinct points belongs to exactly one line. Consequently

$$
\sum_d H_d=\frac1{q^2}\sum_{\lambda,j}n_{\lambda j}\log_2 n_{\lambda j},\qquad
\sum_{\lambda,j} n_{\lambda j}(n_{\lambda j}-1)
=\sum_j n_j(n_j-1)\ge q^2(q-1).
$$

Use $0\log 0=0$. Cauchy–Schwarz gives $\sum_j n_j^2\ge q^3$ since $\sum_j n_j=q^2$ across at most $q$ messages. For $1\le n\le q$, concavity gives $\log_2 n\ge (n-1)L/(q-1)$. Thus $\sum_d H_d\ge L$, so the weighted cost is at least $L\min_d p_dc_d$. Randomization cannot help. Reveal an independent seed implementing the channel and apply the deterministic bound for each seed. Removing seed access cannot increase either information.

Choose a minimizing $d_0$ and send $B=\ell_{d_0}(U)$. In every other direction the two forms are independent and determine the pair. In direction $d_0$ they coincide and $H_{d_0}=L$. This one precommitted encoder attains the bound. It needs only the selected fixed functional. Physical access to even that functional while keeping all later line readings requires independent justification.

### An action test

Give both recipients the symbol for every direction and use uniform choice. Here $b_d+c_d=2$ and $\min_d c_d=1$. For any deterministic encoder, on a line with a given message at most one target pair can get both exact answers right with fixed response functions. The number of failed starts summed over directions is at least

$$
\sum_{\lambda,j:n_{\lambda j}>0}(n_{\lambda j}-1)
\ \ge\ q^{-1}\sum_{\lambda,j}n_{\lambda j}(n_{\lambda j}-1)
\ \ge\ q(q-1).
$$

Divide by $q^2(q+1)$. Randomized strategies obey the same bound by fixing independent randomness. Sending $Z$ attains it by guessing $X$ on the single direction reading $Z$ and solving exactly elsewhere. Count unanswered requests as failures. A device needs the actual read, decoding and action channels for equality. On the exceptional direction the first answer remains exact. An incorrect second answer cannot be avoided on all starts by retaining the first answer longer.

One binary flag indicating whether the direction reads $Z$, available **before encoding**, would allow sending $X$ in that case and $Z$ otherwise. Both readings then determine both answers for every start. A matched slot carrying an independent dummy bit gives no such improvement. The flag requires an earlier selection and timely delivery or delayed commitment. No operation on the original late-choice schedule supplies it. The alphabet cap stays fixed. Actual conditional support can shrink when the sender has no flag.

## What screening one path changes

Fix the oblique reading $Y=Z+X$ and send $B=Z$. Both recipients retain $Y$. Deliver $B$ to recipient 1. At the same second port and deadline, compare a fixed pad to a copy of $B$. Keep the same input, upstream message, slot cost and deadline. This comparison prices constant-size transmissions equally. Equal physical cost for copying and padding would require a separate [load and transport account](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/measurement-late-choice-914/Transport.lean#L73-L87). Given $Y$, the joint additional message has exactly $q$ values either way. The pooled record determines the pair in both cases.

With the pad, the second reader knows only $Y$ about the targets and $S=L$. With the copy it can use $Y-B$ and $S=2L$. Replacing just the delivered copy by $B+\delta$ shifts that answer by $-\delta$ while the first answer stays fixed. This is a conditional causal control. It assumes a writable port and isolation through action. If the first reader can relay the missing value in time, the screened case no longer applies. Earlier copies, helpers, recovery, hidden memory and message-dependent timing must be counted. A source supplying the same symbol at the same cost and with the same downstream law yields identical services. These tests cannot attribute the effect to acquisition alone.

With $B=Z$ the extra functional fails joint commutation with $Z+X$. The original one-leaf branch condition stays vacuous. More generally an encoder that is nonlinear need not give an affine record at all. None of the above grants a simultaneous isotropic copy on disjoint physical parts. [Theorem G’s control](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/lean-consolidation-914-20261211/lean/TheoremGControls.lean#L269-L282) already shows the danger of dropping joint commutation. The new loss arises even after granting the extra symbol, from the requirement to send it in time without knowing which line will follow.

## Quantum comparison and limits

In the [quantum memory benchmark](https://doi.org/10.1038/nphys1734), use one prechoice state on a $q$-dimensional system $A$ and separate memories $M,N$. For two rank-one projective measurements in mutually unbiased bases, $H(Z\mid M)+H(X\mid N)\ge L$. To see the tripartite form in finite dimensions, purify into $N$ and write $\Delta_X,\Delta_Z$ for dephasing on $A$. The relative entropy from $\rho_{AM}$ to $\Delta_X\rho_{AM}$ equals $H(\Delta_X\rho_{AM})-H(\rho_{AM})=H(X\mid N)$ by purity of the whole state and of the conditional memory pairs. Applying $\Delta_Z$ gives a lower bound $L-H(Z\mid M)$ by data processing, since the twice-dephased state is $I_A/q\otimes\rho_M$. Dropping purification systems preserves the inequality. With independent choice and only local readout of the respective memories, the two classical information terms total at most $L$. They refer to **alternative** measurements.

Here both labels exist jointly and the later line value itself reaches both readers. The benchmark identification fails. Classical messages and storage explain the effects. Even a quantum apparatus allowed orthogonal encodings of the classical pair and the same communication could represent those operations. No operational departure, stabilizer equivalence, structural properness or rule for Feynman composition or Born sampling follows.

The sharp calculation uses the finite field plane and its incidence structure. It leaves global finiteness, fundamental reversibility and microscopic linearity unrestricted. Nonlinear encoders obey the same bound. No transfer to the native $\mathbb Z/2^{16}\mathbb Z$ ring follows from the alphabet size. Its incidence counts would need separate justification. A physical application needs an independently sourced law, access to the first functional without destroying the later options, and verified limits on every timely route at fixed resolution ([#1974](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/measurement-recoil-914/RESULT.md#L45-L57)). No such implementation is established here. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved.
