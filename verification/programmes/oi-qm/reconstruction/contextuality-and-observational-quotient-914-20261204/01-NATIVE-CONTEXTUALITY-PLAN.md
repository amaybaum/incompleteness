# Native parity-oblivious multiplexing tests the observational quotient for preparation contextuality

Bounded paper plan under #914. Goal link: the research target of §A.29. The plan decides whether an embedded observer's statistics on one native menu admit a preparation-noncontextual model, or which physical condition a violation lacks. Physical measurement sourcing remains **NOT PASSED**.

## Benchmark and reused results

In two-bit parity-oblivious multiplexing (Spekkens et al., PRL 102, 010401, 2009) a receiver given a uniform query $y$ guesses bit $a_y$ of a uniform label $a$. Every preparation-noncontextual model that respects the equivalence $\tfrac12(P_{00}+P_{11})\simeq\tfrac12(P_{01}+P_{10})$ scores at most $3/4$. The ideal quantum value is $\cos^2(\pi/8)=0.8536\ldots$. The restricted three-read result reaches $(1+1/\sqrt2)/2$ with an assigned qubit law, but its equivalence rests on the declared menu, and its tap fixture separates the mixtures by $1/2$ [r5]. Here the equivalence must hold over everything the receiver can physically do.

Main proves $S\iff D\iff Q_{\rm fb}$ without claiming Spekkens noncontextuality [eq] [nc], and a classical model of the observer law always exists [ap]. Neither settles the question: observer states are a quotient of substratum states, where preparation contextuality can occur (Spekkens, PRA 71, 052108, 2005).

## Physical menu, fixed here

- **Arm L.** Main's displayed update over $\mathbb F_2$ [upd], an instance of ledger item (xiii) [pl], on a ring of $L=8$ sites with state $(u_i,v_i)$. The state space has $2^{16}$ points. The receiver region is $R=\{4\}$, the label site is $\Sigma=\{0\}$ with $a_0=u_0$ and $a_1=v_0$, and the carrier bits are $b=(u_3,v_3,u_5,v_5)$.
- **Arm N.** The one-dimensional analog of the rounded rule [sm] at $L=5$, $q=4$, with state (previous, current) per site. The state space has $4^{10}\approx1.05\times10^6$ points. Here $R=\{0\}$ and $\Sigma=\{2\}$, with the label bits equal to its two values mod 2. The carrier bits $b$ are the four values mod 2 at sites $1$ and $4$.
- **Preparations.** These are supplied initial data. Each $P_a$ is uniform on one affine hyperplane $\{f_a\cdot b=c_a\}$ of $\mathbb F_2^4$. Every other bit and cell, including the high bits in arm N, is uniform. The **encoding list** is all ordered quadruples of the 30 hyperplanes ($810{,}000$ in each arm). The **reference encoding** maps $00\to Z+$, $11\to Z-$, $01\to X+$, $10\to X-$, with $Z\pm$ fixing the first carrier bit to $0,1$ and $X\pm$ fixing the third.
- **Mixing.** The label bits are native cells, uniform under ledger item (iv); the parity mixtures are the receiver's marginals over them. No coin enters.
- **Reads.** None is chosen: $S_{\max}$ maximizes uniform-query success over $\mathcal C$. On the qubit reference the optimal reads lie along the intermediate axes $(Z\pm X)/\sqrt2$.

## Capability class and locality bound

$\mathcal C_t$ contains every adaptive or randomized receiver procedure up to tick $t$: reads of $R$, record-dependent writes to $R$, and records formed by the same update. The label site stays in the state. By the causal cone [cone], the receiver's record through tick $t$ depends only on the initial state in $B(R,t)$. The deadline $t_R$ is the largest $t$ with $\Sigma\notin B(R,t)$ and both carriers inside $B(R,t)$. So $t_R=3$ in arm L and $t_R=1$ in arm N, a locality bound never adjusted to make E hold. E and $S_{\max}$ are reported for every $t$ from $0$ to $L$, including the ticks at which E fails.

**Obligation E at tick $t$:** every procedure in $\mathcal C_t$ gives the two parity mixtures identical laws of the complete record, including failures and timing. E is decided by the linear-algebra equivalence test for probabilistic automata (Tzeng, SIAM J. Comput. 21, 1992), which covers all of $\mathcal C_t$: equal output-word probabilities under every open-loop input word imply equal record laws under every adaptive or randomized policy, a policy's record probability being its choice probabilities times an open-loop one. Encodings differ only in the law $p$ of $b$, every other cell being uniform and independent. So each record-word probability is $\sum_b p(b)\,h_w(b)$, with $h_w(b)$ the probability of word $w$ given $b$. E is then orthogonality of the parity-mixture difference, a vector in $\mathbb R^{16}$, to the span of the $h_w$. That span has dimension at most $16$, or $64$ past $t_R$ once the label bits enter. Each $h_w$ is a sum over the cells within reach, which is cheap at $t\le1$. E depends only on the unordered pair of parity mixtures, so encodings may be grouped by it.

Imposing E by exclusion is forbidden: proving it only for the reads used, omitting a permitted operation, or choosing $t_R$, the layout or the list after any computation.

## Lemmas and first check

**Lemma Q (proof obligation).** Let $\lambda$ be any variable whose laws are equal across parity, from which every procedure's record follows by a post-processing that does not depend on the label. Then $S_{\max}\le3/4$. $\lambda$ need not be a record in $\mathcal C$, which capacity (xv) may restrict. In arm L the update outside $R$ is linear and the receiver acts only on $R$, so with $\lambda$ the undisturbed read of $u_4,v_4$ at every tick, superposition makes each record a function of $\lambda$ and the policy. Where that read is not in $\mathcal C$, parity equality of $\lambda$'s laws is checked directly.

**Lemma Q′ (proof obligation).** For $t\le t_R$, the initial state of $B(R,t)$ is a preparation-noncontextual $\lambda$ in both arms whenever its laws are equal across parity. In the reference encoding both mixtures make the carriers uniform, so the reference scores at most $3/4$ by proof, without computation.

**First check.** Does any listed encoding have parity-different laws on $B(R,t)$ while E holds at some $t\le t_R$? If none does, this is the missing-condition output: the native menu has no parity-different reachable substratum law that is hidden from the receiver.

## Scoring and decision rule

Every assigned trial enters the denominator; missing, invalid or multiple outputs, aborted preparations and missed reads score zero; nothing is postselected. Tolerance is zero: E is decided in exact rational arithmetic, so the secondary-procedure treatment of approximate equivalence (Mazurek et al., Nat. Commun. 7, 11780, 2016) is not used.

- If E holds at $t_R$ and $S_{\max}>3/4$ exactly, the observer statistics on that menu are preparation contextual.
- If E holds and $S_{\max}\le3/4$, the result is classical agreement, with the first unmet condition: a positive first check, then a non-jointly-simulable pair of procedures.
- If E fails, the report gives the distinguishing procedure.

## Controls

- **Classical positive control.** The reference encoding has $S_{\max}=3/4$ exactly in each arm. Lemma Q′ gives the upper bound, and reading both carriers attains it.
- **Quantum reference.** On the qubit menu, reads along $(Z\pm X)/\sqrt2$ give $\cos^2(\pi/8)$, and the reads $Z,X$ give $3/4$, both exactly.
- **Countercontrols.** The checker must find the tap fixture's separation $1/2$ and, in both native arms at some $t$ past the cone arrival from $\Sigma$, a procedure recovering the label parity. A red countercontrol stops the plan without revising the layout.

## Preserved results, prediction, rejected variants

Preserved, as controls: $S\iff D\iff Q_{\rm fb}$, the classical model [ap], the restricted-menu score and tap separation [r5], and the two-state coherence control [cc].

Prediction beyond the benchmark: in arm L the parity equivalence admits no violation for any listed encoding at any $t\le t_R$. The same bound holds for any other operational equivalence when $\lambda$ respects it, which is guaranteed if the full undisturbed read of $R$ is in $\mathcal C$. A score above $3/4$ without a non-jointly-simulable pair contradicts Lemma Q and voids the computation.

Rejected variants: restricted menus, revised deadline, layout or list, coins, qubit instruments in the native arms, capacity cuts.

## Proportionality

The reference follows from Lemma Q′ and arm L from Lemma Q, each checked locally on sampled encodings. With the reduction above, E and $S_{\max}$ for all $810{,}000$ encodings run locally in exact arithmetic. Ticks past $t_R$ in arm N may need more, since the reach covers the ring and the number of open-loop words grows. Those run locally if they stay within §A.40's bounded scale. Otherwise they run in CI under their own run authorization.

## Invariants and checkpoints

| Invariant | Checkpoint |
|---|---|
| Native law, no coin | K1: generator inspected per arm |
| E over all of $\mathcal C_t$ | K2: exact automaton test, valid only with K6 green |
| Failures counted | K3: denominator equals assigned trials |
| Classical control | K4: $S_{\max}=3/4$ exactly for the reference |
| Quantum reference | K5: $\cos^2(\pi/8)$ and $3/4$, exact |
| Exclusion detected | K6: tap $1/2$; native parity recovered past cone arrival |
| Layout, list and $t_R$ fixed | K7: digest before any E or score computation |
| Lemmas Q and Q′ | K8: written proofs with non-author review |

**Stop.** A red control voids the verdict. A negative first check in both arms ends the work with that missing condition; no encodings are added.

## Scope

A positive result establishes only that the observer statistics on that menu have no preparation-noncontextual model. It does not exclude a classical substratum, which would itself be a contextual classical model, derive the Born rule, source measurements, or extend to other rules or sizes. The preparations are supplied, not native, and the reference encoding's parity equality depends on posit (iv)'s uniform measure.

[r5]: https://github.com/amaybaum/incompleteness/blob/02aa9b112f0c5c15baea0b3672aaa2da298c4b03/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/5-CONTEXTUALITY-RESULT.md#L5-L39
[eq]: https://github.com/amaybaum/incompleteness/blob/02aa9b112f0c5c15baea0b3672aaa2da298c4b03/papers/Main.md#L564-L568
[nc]: https://github.com/amaybaum/incompleteness/blob/02aa9b112f0c5c15baea0b3672aaa2da298c4b03/papers/Main.md#L584
[ap]: https://github.com/amaybaum/incompleteness/blob/02aa9b112f0c5c15baea0b3672aaa2da298c4b03/verification/programmes/oi-qm/interface/autonomous-projection-1742-20261203/RESULT.md#L184
[upd]: https://github.com/amaybaum/incompleteness/blob/02aa9b112f0c5c15baea0b3672aaa2da298c4b03/papers/Main.md#L296-L300
[pl]: https://github.com/amaybaum/incompleteness/blob/02aa9b112f0c5c15baea0b3672aaa2da298c4b03/papers/Main.md#L740
[sm]: https://github.com/amaybaum/incompleteness/blob/02aa9b112f0c5c15baea0b3672aaa2da298c4b03/papers/SM.md#L294
[cone]: https://github.com/amaybaum/incompleteness/blob/02aa9b112f0c5c15baea0b3672aaa2da298c4b03/papers/Main.md#L370
[cc]: https://github.com/amaybaum/incompleteness/blob/02aa9b112f0c5c15baea0b3672aaa2da298c4b03/verification/programmes/oi-qm/reconstruction/coherence-access-and-reservoir-preparation-914-20261204/01-COHERENCE-ACCESS-RESULT.md#L44
