# Native receiver access in arm N: does a second native readout yield preparation contextuality?

Bounded paper plan under #914, a test case of step (iii) of the parent plan [01-C-MENU-PLAN.md](01-C-MENU-PLAN.md). Owner `amaybaum`, coordinating Claude session, received 2026-12-04, recorded at #914 comment 7422433149: "Prepare a separate bounded investigation reassessing the native physical mechanism, including the jointly readable current high digits in arm N. Justify the observable independently of the desired outcome. Let physically available operations determine the appropriate benchmark. Treat classical agreement as a valid result." Goal link: the research target of §A.29, through C-MENU; the plan decides whether, under one native dynamics, a physically derived access difference makes the receiver's statistics preparation contextual. Physical measurement sourcing remains **NOT PASSED**.

Inputs are on branch `research/contextuality-and-observational-quotient-914-20261204` at commit `565fe33f`, directory `verification/programmes/oi-qm/reconstruction/contextuality-and-observational-quotient-914-20261204/`: the halted record (01, a planning failure, not a negative result), the revised plan 03 (reviewed, not frozen) and the observational-quotient result (02).

## Question

In arm N (rounded rule, $q=4$, ring, $R=\{0,1\}$, writes only at $R$, deadline $t_R=d(R,\Sigma)-1$ from the coupling-graph cone), which readouts does $\mathcal C_{t_R}$ physically support, and does the receiver's statistics on that menu admit a preparation-noncontextual model? Plan 03's rings ($n=5,6,7$), label placement and digits, receiver and deadline are reused unchanged; no physical reason to change them was found.

## Access A and access B, derived from the update

The read at site $r\in R$ after one tick is $g=\lfloor(c_{\rm out}+w+1)/2\rfloor \bmod 4$, with $c_{\rm out}$ the current value of the adjacent site outside $R$ and $w$ the value written at the other $R$ site. By the rule alone, for each carrier:

- **Access A** ($w$ odd): $g$ determines the high digit $\lfloor c/2\rfloor$ and nothing else. This is the set of bits that $\mathcal C_{t_R}$ recovers with certainty, and both carriers' high digits are recovered jointly by one procedure.
- **Access B** ($w$ even): $g$ determines the partition $\{0\}\,|\,\{1,2\}\,|\,\{3\}$ of $c$, which A cannot read. One write per tick per carrier makes A and B mutually exclusive on the same carrier before the deadline.

Neither is chosen by a score. Previous values and isolated low digits are not recoverable (plan 03).

**Task.** Plan 03's four-carrier-bit formulation needs four symmetric, certainly recoverable bits. The operations support two, so the task is two-bit parity-oblivious multiplexing (Spekkens et al., PRL 102, 010401, 2009): preparations conditioned on the native label at $\Sigma$, query $y$ chosen among the menu's readout settings, preparation-noncontextual bound $3/4$. The quantum value $\cos^2(\pi/8)$ is reported as a reference only.

## Lemmas (proof obligations, reviewed before freeze)

**Lemma J.** If one procedure in $\mathcal C_t$ recovers every task bit with certainty, E forces equal laws of those bits across the parity mixtures. When every record depends only on those bits and private randomness, that bit vector is a preparation-noncontextual model and the bound $3/4$ holds. (Plan 03's P4 / Lemma Q′; access A alone falls under it.)

**Lemma T.** Let $V\subseteq\mathbb R^X$ be the span of all open-loop record rows at $t$, as functions of the initial cone state $x\in X$ (Tzeng 1992 covers adaptive and randomized policies). If $V$ is a unital subalgebra, closed under pointwise product, then $V$ is the function space of a partition $Y$ of $X$. E then forces equal laws of $Y$, $Y$ is a preparation-noncontextual model, and every noncontextuality inequality on the menu holds. Lemma Q (arm L) is the case $Y=\lambda_t$. Only the sufficiency direction is claimed (§A.34): a $V$ that is not a subalgebra is necessary for a violation but does not imply one.

**Expectation, stated in advance.** At $t_R=1$ ($n=5,6$, and $n=7$ with $\Sigma=3$ or $5$) records depend only on the two carriers' current values $(c_A,c_B)$. Per carrier, the A and B indicators span all functions of $c$, so $V$ is all functions of $(c_A,c_B)$, and Lemma T predicts classical agreement. The only layout not covered by this paper argument is $n=7$, $\Sigma=4$, $t_R=2$, where two ticks mix previous values in. If $V$ is a subalgebra there too, the expected outcome is classical agreement and retirement of this mechanism.

## Planning-stage disclosure (not evidence)

Reviewer script `armN.py`, extended to joint recovery (scratch, not committed); arm N, $R=\{0,1\}$; no E, $V$ or score computed.

| $n$ | $\Sigma$ | $t_R$ | certainly recoverable | joint procedures |
|---|---|---|---|---|
| 5 | 3 | 1 | current high digits of sites 2, 4 | 4 of 16 writes (odd, odd); partition equals exactly those two bits |
| 6 | 3, 4 | 1 | current high digits of sites 2, 5 | likewise |
| 5, 6 | other | 0 | none | – |

## Execution (on separate approval)

1. Freeze (K7): layout class, $X$, the row-construction rule and the encoding search space, digested before any $V$-test or score.
2. For each layout, compute $V$ at $t_R$ in exact rational RREF and test closure under pointwise product.
3. Only on a layout where $V$ is not a subalgebra: search two-bit parity-oblivious multiplexing over preparations that are mixtures of point masses on the cone state, with E judged on $V$ and an exact score. The search runs up to a frozen budget of $10^6$ quadruples.

## Decision rule

- **Negative:** $V$ is a subalgebra on every layout. Classical agreement holds for every preparation-encoding task on the native menu. The native receiver-contextuality mechanism is retired for this model class (arm N, $q=4$, $n\le7$, $|R|=2$, cone deadline).
- **Partial:** some $V$ is not a subalgebra, and no violation is found within the budget. The single most important missing condition is named.
- **Positive:** E holds and the score exceeds $3/4$ exactly, with all controls green. Next: develop toward a quantum prediction, first checking that the violation is quantum-bounded (restricted classical menus can exceed $\cos^2(\pi/8)$).

There is no automatic follow-on. The result feeds C-MENU step (iii) and the C-SHARP row of result 02.

## Invariants and checkpoints

| Invariant | Checkpoint |
|---|---|
| Native law, no coin | K1: bijectivity per ring (reused) |
| Menu covers $\mathcal C_{t_R}$ | K2: open-loop rows match adaptive search at $n=5$; reduction matches full-ring runs |
| Classical positive control | K4: arm L $V$ is a subalgebra on every plan 03 layout; native reference (encode $x_1$ in $c_A$'s high digit) attains exactly $3/4$ with E at $n=5,6$ |
| Test not vacuous | K6: classical four-point toy with readouts $\{ab|cd\}$, $\{bc|da\}$; non-subalgebra detected, score $1$ with E (fixture only, not a re-test); qubit reference $\cos^2(\pi/8)$ exact in $\mathbb Q(\sqrt2)$ |
| Symmetry and sign (§A.21) | K9: Lemma S reflection reproduced; a perturbed rule changes the digest |
| Exactness | integers and rationals throughout; no floating point in any verdict |
| Fixed before scoring | K7 digest |
| Lemmas J, T | K8: written proofs, non-author review |

## Stop rule

A red control voids the verdict. On Negative, the work stops: no ring, receiver, digit or rule is added under this plan.

## Proportionality and scope

Steps 1–2 take seconds at $n\le6$ and minutes at $n=7$, run locally (§A.40). If step 3 exceeds ten minutes locally, it moves to CI under its own authorization. The preparations are supplied (posit (iv)), and the parity mixtures assume weight-$1/2$ mixing (C-MIX). A result covers only this menu. It does not exclude a classical substratum, derive the Born rule or source a measurement. Memory advantage is not tested. No premise or manuscript change is introduced.
