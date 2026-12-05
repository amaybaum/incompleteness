# Native receiver access in arm N: does a second native readout yield preparation contextuality?

Bounded paper plan under #914, a test case of deliverable 3 of the parent plan [01-C-MENU-PLAN.md](01-C-MENU-PLAN.md). Owner `amaybaum`, coordinating Claude session, received by 2026-12-04 19:49 UTC, recorded at #914 comment 7422433149: "Prepare a separate bounded investigation reassessing the native physical mechanism, including the jointly readable current high digits in arm N. Justify the observable independently of the desired outcome. Let physically available operations determine the appropriate benchmark. Treat classical agreement as a valid result." Goal link: §A.29's research target, through C-MENU; the plan decides whether a natively derived readout restriction makes the receiver's statistics preparation contextual. Physical measurement sourcing remains **NOT PASSED**.

Inputs (branch `research/contextuality-and-observational-quotient-914-20261204`, commit `565fe33f`, on `main` via merge `111e5128`): halted record 01 (a planning failure, not a negative result), plan 03 (reviewed, not frozen), result 02.

## Question

In arm N (rounded rule, $q=4$, ring, $R=\{0,1\}$, writes only at $R$, deadline $t_R=d(R,\Sigma)-1$ from the coupling-graph cone), which readouts does $\mathcal C_{t_R}$ support, and do the receiver's statistics on that menu admit a preparation-noncontextual model? Plan 03's rings ($n=5,6,7$), label placement, receiver and deadline are reused unchanged, as no physical reason to change them was found; its encoding list is replaced.

## Readouts H and S, derived from the update

The read at site $r\in R$ after one tick is $g=\lfloor(c_{\rm out}+w+1)/2\rfloor \bmod 4$, with $c_{\rm out}$ the current value of the adjacent outside site and $w$ the write at the other $R$ site. Per carrier:

- **High-digit readout H** ($w$ odd): $g$ determines exactly $\lfloor c/2\rfloor$: the bits $\mathcal C_{t_R}$ recovers with certainty, both carriers jointly.
- **Split readout S** ($w$ even): $g$ determines the partition $\{0\}\,|\,\{1,2\}\,|\,\{3\}$ of $c$, which H cannot read. $c_{\rm out}(0)$ enters the record only through the tick-1 read at $r$, whose type is fixed by the one tick-0 write at the other $R$ site; H and S are therefore exclusive on that carrier for $t\le2$.

At $t_R=1$ both readouts lie in C-MENU class A. At $t_R=2$ the envelope adds the tick-1 write. Both readouts follow from the rule; neither is chosen by a score.

**Task.** The task is plan 03's two-bit parity-oblivious multiplexing (Spekkens et al., PRL 102, 010401, 2009); the encoding substrate changes from four carrier bits (which require four certainly recoverable bits; the operations supply two) to laws on the cone state $X$. For each query $y$ the receiver uses any procedure in $\mathcal C_{t_R}$, scored at the exact optimum. Noncontextual bound $3/4$; quantum reference $\cos^2(\pi/8)$. Preparations in step 3 are arbitrary laws on $X$, a supplied superset of the posit-(iv) selection preparations of 01-C-MENU-PLAN. A Negative under this superset implies preparation noncontextuality, every preparation-noncontextuality inequality including two-bit POM, for every narrower preparation class; it does not imply simplex embeddability of a narrower fragment. A witness found only under the supplied preparations is Partial, with native realization by selection as its named missing condition.

## Lemmas (proof obligations, reviewed before freeze)

**Lemma J** (plan 03's P4 / Lemma Q′). If one procedure recovers every task bit with certainty and records depend only on those bits and private randomness, E forces the bound $3/4$; H alone falls under it.

**Lemma T.** Let $V\subseteq\mathbb R^X$ be the span of all open-loop record rows at $t$, as functions of the cone state $x\in X$. $X$ is the initial state of the hidden cone sites outside $R$; the tick-0 read of $R$ is independent of $X$ and is factored out (result 01's reduction). Open-loop rows cover adaptive and randomized policies (result 01's choice-probability argument; Tzeng, SIAM J. Comput. 21, 1992). If $V$ is a unital subalgebra, $V$ is the function space of a partition $Y$ of $X$, E forces equal laws of $Y$, and every preparation-noncontextuality inequality on the menu holds. When the preparations include every point mass on $X$, measurement noncontextuality holds too, and the fragment is simplex-embeddable. Only sufficiency is claimed (§A.34): a non-subalgebra $V$ is necessary for a violation, not sufficient.

**Expectation, stated in advance.** At $t_R=1$, records depend only on the two carriers' current values $(c_A,c_B)$ ($n=5,6$; $n=7$ with $\Sigma=3,5$). The H and S indicators span all functions of each $c$, so $V$ is all functions of $(c_A,c_B)$ (dimension 16), and Lemma T predicts classical agreement. The argument does not cover $n=7$, $\Sigma=4$, $t_R=2$; if $V$ is a subalgebra or the fragment is embeddable there too, retirement is expected.

## Planning-stage disclosure (not evidence)

`joint.py` (scratch) extends the reviewer script `armN.py` to joint certain recovery; no E, $V$ or score computed. At every $t_R=1$ layout for $n=5,6$, exactly the two $R$-adjacent current high digits are certainly recoverable, jointly by the 4 odd-odd writes.

## Execution (on separate approval)

1. **Freeze (K7):** layout class, $X$, row rule and step-3 code digested before any test or score.
2. **Subalgebra test.** Per layout, $V$ at $t_R$ in exact rational RREF, tested for closure under pointwise product. At $n=7$, $\Sigma=4$, also report $V$ for parent class A alone (tick-0 write only), beside the envelope.
3. **Parent T3.** Where $V$ is not a subalgebra: the exact simplex-embeddability linear program (Schmid, Selby, Wolfe, Kunjwal and Spekkens, PRX Quantum 2, 010331, 2021; Selby, Wolfe, Schmid, Sainz, Kunjwal and Spekkens, PRL 132, 050202, 2024), on the point masses on $X$ projected onto $V^*$, with the rows as effects. The verdict is an exact rational certificate, an embedding or a Farkas dual checked in $\mathbb Q$; a floating-point solver may only propose. If not embeddable: for each ordered pair of deterministic binary tests realizable in $\mathcal C_{t_R}$, enumerated in a frozen order, an exact LP over preparations under E; at most $10^6$ pairs (frozen), with the count recorded. If the pairs are exhausted without a witness, the result is 'no POM witness'; if the cap is reached first, it is 'POM witness not established', reported as Partial with that named gap. If a POM witness is found, the exact POM optimum is recomputed with preparations restricted to plan 01's selection list (record values of procedures of the same class with horizon $\le2$, and the unconditioned law, failures counted), with E judged on $V$.

## Decision rule

- **Negative:** on every layout, $V$ is a subalgebra or the fragment is embeddable. The mechanism is retired, in the preparation-noncontextuality sense, for this model class (arm N, $q=4$, $n\in\{5,6,7\}$, $|R|=2$, cone deadline).
- **Partial:** the fragment is not embeddable but there is no POM witness, the POM witness is not established, or a witness is found only under the supplied preparations. The most important missing condition is named.
- **Positive:** the fragment is not embeddable, and an exact two-bit POM witness exceeds $3/4$ with E under the native selection preparations, controls green; checked against the quantum limits before development toward a quantum prediction.

A Positive establishes menu-relative preparation contextuality from a natively derived restriction; K6 shows a chosen restriction of a classical system does the same, so a Positive is not by itself evidence beyond restricted access; its content is that the restriction is derived from the update.

No automatic follow-on. The result feeds C-MENU deliverable 3 and the C-SHARP row of result 02.

## Invariants and checkpoints

| Invariant | Checkpoint |
|---|---|
| Native law, no coin | K1: bijectivity per ring (reused) |
| Menu covers $\mathcal C_{t_R}$ | K2: open-loop rows match adaptive search ($n=5$); reduction matches full-ring runs |
| Prediction reproduced | K3: at every $t_R=1$ layout, step 2 gives $V$ equal to all functions of $(c_A,c_B)$ on $X$, dimension exactly 16 |
| Classical positive control | K4: arm L $V$ a subalgebra on every plan 03 layout (predicted by plan 03's Lemma Q); native reference ($x_1$ in $c_A$'s high digit) attains exactly $3/4$ with E at $n=5,6$ |
| Test not vacuous | K6: classical four-point toy, readouts $\{ab|cd\}$, $\{bc|da\}$, through the frozen step-3 code: not embeddable, POM score $1$ with E (fixture only); qubit reference exact in $\mathbb Q(\sqrt2)$ |
| Symmetry and sign (§A.21) | K9: Lemma S reflection reproduced; a perturbed rule changes the digest |
| Exactness | type check (verdict quantities integer or rational); import scan (no floating-point solver on verdict paths) |
| Fixed before scoring | K7 digest |
| POM search bounded | pairs examined per layout recorded; cap applied |
| Verdict generated | verdict text generated from the step-2/3 records |
| Lemmas J, T | K8: written proofs, non-author review |

## Stop rule

A red control voids the verdict. No layout, readout or rule is revised after a red control. On Negative, the work stops.

## Proportionality and scope

Steps 1–2 take seconds to minutes locally (§A.40); a step 3 over ten minutes moves to CI under its own authorization. Parity mixtures assume weight-$1/2$ mixing (C-MIX). A result covers only this menu and rule. It does not exclude a classical substratum, derive the Born rule or source a measurement. Memory advantage is not tested. No premise or manuscript change is introduced.
