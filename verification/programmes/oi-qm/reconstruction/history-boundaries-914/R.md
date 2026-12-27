# E2 · Why consistency across different settings forces a prediction error

**Goal link (§A.47).** Under #914 and #1723, which consistency rule for joint histories can exclude a perfect earlier record even after every exterior fragment has been pooled?

**Result.** Under R in [the frozen plan](PLAN.md), the exact 25 laws imply

$$
1-G\ \ge\ \frac{2}{105}.
$$

This is a sufficient floor. The proof uses the additional orthogonality of *joint measurement outcomes* with opposite answers on a shared local setting. It uses neither a tensor factorization nor global commutation. [The H witness](E2.md) attains perfection when that extra requirement is removed. [The N control](E3.md) isolates the role of conditional no-signalling.

## 1. Projections on actual outcome spans

Use [the calibrated table](https://github.com/amaybaum/incompleteness/blob/edeb9824bfb6243752ea4d58294f3a2244b2c0d5/verification/programmes/oi-qm/reconstruction/five-sectors-914-20261213/RESULT.md#L11) and [the private exterior guess](https://github.com/amaybaum/incompleteness/blob/edeb9824bfb6243752ea4d58294f3a2244b2c0d5/verification/programmes/oi-qm/reconstruction/outside-record-914-20261213/RESULT.md#L15). Work with real inner products throughout, taking real parts if necessary. For each guess $g$ the four event vectors for a setting pair sum to a common vector $s_g$. The two guesses occupy orthogonal spaces. Let $s=\bigoplus_g s_g$, so $\|s\|^2=1$. Context cell masses are joint with the guess, with no division by its mass. A null guess contributes zero on all tested events.

In each guess space, fix one Alice setting. Span all joint outcome vectors for its positive answer over every Bob setting and answer. The corresponding negative span is orthogonal to this one **by R**. Thus the orthogonal projection on the positive span takes each measured vector at this Alice setting either to itself or to zero. The complementary projection suffices for the other answer. The construction works separately for every Bob setting as well. No orthogonality of arbitrary subsets of the space of formal assignments is used.

At the new settings write $X_0,Y_0$ for the respective direct sums of the resulting sign operators (twice a positive projection minus identity). On any context with the indicated setting the operator multiplies each cell vector by its local sign. In particular the two operators act by their respective signs on the four new-pair cells. No relation between their actions away from the tested spans is needed.

## 2. The old table fixes a useful subspace

Let $a_t$ be the vector for Alice's old B and $v_j$ the vector for Bob's old zero, summed over guesses. They do not depend on the remote setting because they are sums on common alternatives. Use $J_t=\{-t,3-t\}$ modulo four. At an old pair, the joint B and zero cell has the full mass of Bob's zero if $j\in J_t$, and has zero mass otherwise. The missing cells are zero vectors in **each** guess space, by nonnegativity. Hence $v_j$ lies in the B span at $t$ for membership, and in its opposite span otherwise.

Any two different indices are separated by at least one $J_t$, so the four $v_j$ are mutually orthogonal. Also $\langle a_t,v_j\rangle=\mathbf1_{j\in J_t}/5$, $\|a_t\|^2=2/5$ and $\|v_j\|^2=1/5$. Subtract the two member vectors from $a_t$. The squared norm of the difference is zero, giving

$$
a_t=\sum_{j\in J_t}v_j .
$$

The identity holds componentwise in every guess space even though their masses need not be equal. The unused part of $s$ is retained.

A second consequence is essential. For $j\in J_t$, $s-a_t$ consists only of Bob's opposite answer at setting $j$, whereas $X_0 v_j$ is the signed sum of the Bob-zero joint cells at the mixed pair $(\ast,j)$. These are orthogonal by R on Bob's wing. Likewise $Y_0 a_t$ belongs to the Alice B span at $t$ and is orthogonal to $s-a_t$. Therefore in each guess space, using a superscript for restriction,

$$
\langle s_g-a_t^g,\ X_0 a_t^g\rangle
=\langle s_g-a_t^g,\ Y_0 a_t^g\rangle=0. \tag{1}
$$

This is where comparing cells from different contexts constrains the mixed laws. The orthogonality of four cells inside each individual context cannot replace this step.

## 3. Keep the incorrect guesses

Let $\eta_3=1,\ \eta_1=-1$, and let $K_0=(X_0-Y_0)/2$. Write $K$ for $K_0$ multiplied within each guess block by $\eta_g$. The sign change is bookkeeping in the proof. No guess is sent to the apparatus. Both $K_0$ and $K$ are self-adjoint contractions.

In each block put $T_g=a_g^g$, and set $T=\bigoplus_g T_g$, $V=s-T$. Use $\bar g$ for the other label. The mass of the erroneously guessed events and the mass of the correctly guessed events are respectively

$$
\delta=\sum_g\|a_{\bar g}^g\|^2=\tfrac45(1-G),\qquad
t=\|T\|^2=\tfrac45-\delta.
$$

Here the two old settings enter the score separately. These identities use the two denominators $2/5$ and the factor $1/2$ in the score. The residual sector stays in $V$. We have $T\perp V$, $\|V\|^2=1-t$ and, by (1), $\langle V,KT\rangle=0$.

Set $h=\langle T,Ks\rangle=\langle T,KT\rangle$ and $k=\langle s,Ks\rangle$. The calibrated mixed laws give, for $i=3,1$,

$$
\langle a_i,X_0s\rangle=\sum_{j\in J_i}d_j/5=\eta_i/5,
\qquad
\langle a_i,Y_0s\rangle=-\eta_i/5.
$$

Thus $\sum_i\eta_i\langle a_i,K_0s\rangle=2/5$. Its correctly guessed contributions sum to $h$. By (1) each remaining term has absolute value at most $\|a_i^g\|^2$, since $\langle a_i^g,K_0s_g\rangle=\langle a_i^g,K_0a_i^g\rangle$. Consequently

$$
h\ge\tfrac25-\delta. \tag{2}
$$

Let $P$ denote the **vector** obtained by summing the two agreement cells at the new pair across both guesses. The new sign correlation is $2/5$. Hence $\|P\|^2=\langle s,P\rangle=7/10$. Both signs agree on each of these cells, so $KP=0$. On each disagreement cell $K$ has eigenvalue $1$ or $-1$. In particular

$$
k\le \tfrac3{10},\qquad \langle V,KV\rangle=k-h. \tag{3}
$$

## 4. Two nonnegative forms

For every vector $w$, $Q_\pm(w)=\|w\|^2\pm\langle w,Kw\rangle\ge0$. Use $v=3T+2V$ and $w=T+6V$. The choice $5v+w=16s$ makes the unknown individual overlaps with $P$ cancel. Since $KP=0$,

$$
\begin{aligned}
0 &\le 5Q_-(v-\tfrac83P)+Q_+(w-\tfrac83P) \\
  &=5Q_-(v)+Q_+(w)-\tfrac{128}{3}\cdot\tfrac7{10}.
\end{aligned}
$$

Use the two orthogonalities for $T,V$ in sections 2 and 3, then (2) and (3). This yields

$$
\begin{aligned}
\tfrac{448}{15}
&\le 46t+56(1-t)-60h+16k\\
&\le \tfrac{144}{5}+70\delta.
\end{aligned}
$$

It follows that $\delta\ge 8/525$ and $1-G\ge 2/105$. This direct certificate avoids compactness assumptions on unmeasured atom vectors. [The companion module](E2.lean) checks the scalar inference in HistoryCertificate.error_floor. Its last two hypotheses are the expanded forms multiplied by nine, with $a=\langle T,P\rangle$ and $b=\langle V,P\rangle$. The derivation of the vector identities and of their physical interpretation is analytical.

## 5. Why the bound applies to the earlier quantum test

The comparison is nonempty. Take the accepted finite quantum realization and an independent fair guess. More generally, in [#1937](https://github.com/amaybaum/incompleteness/blob/edeb9824bfb6243752ea4d58294f3a2244b2c0d5/verification/programmes/oi-qm/reconstruction/outside-record-914-20261213/RESULT.md#L32), after the exterior read use each subnormalized positive state in its own orthogonal block. Purify it with its norm squared equal to the block mass. For a binary local effect $E$, the projection

$$
\begin{pmatrix}
E & \sqrt{E(I-E)}\\
\sqrt{E(I-E)} & I-E
\end{pmatrix}
$$

on two copies has the original compression. Use the same first-copy inclusion for every setting on that wing. Products of local outcome projections on the enlarged wings applied to the state give joint vectors. Their norms squared reproduce the actual probabilities. The other wing sums out to the same local vector regardless of its choice. Opposite answers on a common local setting have orthogonal ranges even across different remote choices. The signed vector extension in [E2](E2.md) therefore places these data in R. No claim of simultaneous actual answers is needed.

Thus the bound also applies to those finite quantum realizations and improves the earlier sufficient floor. Neither optimum nor equality of the quantum and R classes follows. For the implication from R to the floor, the above quantum construction plays no role. The proof needs only the stated measured-vector consistencies. In particular the projections of section 1 were built on outcome spans. Their construction does not postulate the physical ability to carry out new measurements.

The distinction is conditional on one calibrated source, all the terms in the guessing score and the absence of extra channels. [Dowker, Henson and Wallden, §5.1](https://arxiv.org/abs/1311.6287v1) identify the additional consistency involved in treating both orders of a measurement controlled by an earlier result. Its application to fixed separated laboratories is a separate physical assumption. An exterior reader changing its own address does not by itself supply this consistency between wing contexts. Nothing in this comparison derives those choices, the probabilities, a quantum action phase or the native coupling from observational incompleteness.
