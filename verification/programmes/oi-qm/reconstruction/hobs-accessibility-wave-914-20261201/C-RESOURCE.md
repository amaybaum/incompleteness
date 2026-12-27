# OBS-RESOURCE — Joint readout capacity and sequential reuse

The two-class success ceiling is **derived under the stipulated read law**. The reversible control attains it at the fixed joint deadline and separates simultaneous recoverability from two acquisitions at different times. The physical match of the preparation, read boundary and resource envelope remains unresolved. [Authorized scope](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7326208663) · [Reviewed Lane C plan](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7325079124) · [Independent plan verdict](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7325134989)

## Two-class bound at one deadline

Let $X=(B_1,B_2)$ be the intended input pair, with all four pairs equally likely before any attempt. A failed preparation, acquisition, reset or read scores zero. Let $R$ be the complete record for scoring at the fixed deadline. It includes every failure flag and every side record available to the decoder, including earlier readouts it can retrieve.

The capacity hypothesis is a common factorization through a set $\mathcal S$ of at most two reader-input response classes. In each qualified hidden preparation, the conditional law of the complete record in class $s$ is the same kernel $K_s$, independent of the intended pair. The hidden preparation and dynamics can alter which class is reached, with resulting probabilities $p_x(s)$ that may depend on the pair $x$. The averaged record law is then
\[
\Pr(R\in dr\mid X=x)=\sum_{s\in\mathcal S}p_x(s)K_s(dr).
\]
The factorization covers failed attempts as well as valid outputs. Applying the same factorization only after selecting valid runs would change the experiment and could change the input weights.

For a predetermined decoder, let $d_x(r)$ be its probability of giving the pair $x$ on record $r$, multiplied by the validity indicator for that attempt. Thus $d_x(r)=0$ on a failed attempt and $\sum_x d_x(r)\leq 1$. Including randomized decoders makes the bound apply in particular to a fixed deterministic guess. Since $p_x(s)\leq 1$,
\[
\begin{aligned}
P_{\mathrm{succ}}
 &=\frac14\sum_{s\in\mathcal S}\sum_x p_x(s)\int d_x(r)\,K_s(dr)\\
 &\leq\frac14\sum_{s\in\mathcal S}\int\sum_x d_x(r)\,K_s(dr)
 \leq\frac{|\mathcal S|}{4}
 \leq\frac12.
\end{aligned}
\]
This proof allows variation in the hidden state and in the read response, with the common full-record kernel as the restriction. A binary receiver coordinate alone supplies no calibration of that restriction. The accessible clock, supply, emitted signals, joint correlations and retained readouts all enter the boundary. A success probability established above $1/2$ under claimed matched conditions would challenge at least one of the uniform attempt weights, common factorization or complete scoring conditions. A physical test needs independent qualification of those conditions, including the replay control for reachable exported copies. [Prospective capacity test and review](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7325134989)

## Reversible reuse control

Use the reviewed cyclic permutation $(w,x,y,z)\mapsto(x,y,z,w)$. At tick zero, prepare $(0,b_1,0,b_2)$, with the same ready receiver label $w=0$ and binary resolution in all four arms. Both input bits and the two blank values are supplied in that preparation. Only $w$ is ordinarily readable. Reading it at the prescribed times is a stipulated ideal interrogation that leaves the four registers unchanged. Applying the same permutation once between successive table rows gives the entire scheduled comparison. [Exact comparator plan](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7325079124) · [Main swap comparison](https://github.com/amaybaum/incompleteness/blob/2e463c434cabd5eff5a01ceb9587f44c85f4d98c/papers/Main.md#L294)

| Tick | Complete state | Receiver role |
| --- | --- | --- |
| 0 | $(0,b_1,0,b_2)$ | Supplied ready value |
| 1 | $(b_1,0,b_2,0)$ | First scheduled read returns $b_1$ |
| 2 | $(0,b_2,0,b_1)$ | Supplied blank reaches $w$ while $b_1$ is in $z$ |
| 3 | $(b_2,0,b_1,0)$ | Second scheduled read returns $b_2$ |

- **Single acquisition.** Querying only tick one recovers $b_1$ with certainty in the ideal control, under the same prepared envelope and read resolution.
- **Joint decoding from the tick-three read alone.** The entire admitted record is $b_2$ with a fixed schedule and no failure. The two response classes give deterministic records $0$ and $1$. The fixed decoder $(0,w)$ is correct on the two pairs with $b_1=0$, attaining $1/2$. The first bit is still in $y$ at the deadline. Giving the decoder access to that coordinate would change the read boundary.
- **Sequential reuse.** Querying ticks one and three recovers one bit at each event. Joint decoding later succeeds with certainty if the earlier output is retained and available to the decoder. The complete pair of accessible records then distinguishes four pairs. An earlier record retained outside the receiver still counts if reachable. Without access to the earlier record, the tick-three-only calculation applies.

This control explains the difference between accumulation across reads and a joint-read capacity limit. The blank at tick two follows from transporting an initially supplied blank. It establishes a return of the local value of $w$. Restoration of the full readiness envelope of an actual clock, probe and record keeper requires its own qualification. The permutation preserves the old bits elsewhere and repeated cycling returns the same prepared data. The schedule calls for only two distinct preloaded inputs. A bound on the lifetime or total number of fresh observations needs a separate premise on accessible records, renewal, timing, or the usable supply.

## Physical source stop

The first physical gate is the preparation of the four matched input pairs in a common independently qualified ready envelope with the prescribed read times. The reviewed model stipulates the inputs, blanks, reader and schedule. The available studies leave this matched native preparation unqualified. They also leave open the reachable two-class factorization, the resources for repeat readiness and the calibration of the read itself. Physically testing the joint success ceiling requires all these qualifications before scoring. The physical ledger would charge preparation, reset, supplied work and initially prepared carriers to their declared resources. [Latch source limits](https://github.com/amaybaum/incompleteness/pull/1713#issuecomment-7323243868) · [Late-read source limits](https://github.com/amaybaum/incompleteness/pull/1714#issuecomment-7324373064) · [Reset source limits](https://github.com/amaybaum/incompleteness/pull/1715#issuecomment-7324358668)

The derived bound concerns record recoverability under the specified capacity hypothesis. The model makes the roles of supplied blanks, fixed read controls and retained records explicit. Independent physical evidence is still needed for an energetic bound, local dissipation, a lifetime limit or a global H-PH claim. Physical measurement sourcing remains **NOT PASSED** and QX-4a remains blocked.
