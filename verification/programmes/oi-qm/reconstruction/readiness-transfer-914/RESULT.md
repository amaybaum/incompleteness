# Reading the reservoir gain raises the required movement

[Scope](SCOPE.md) · [Admission and general proof](CRITERION.md) · [Circuit, access and use](ACCESS.md) · Supporting F3 for [#914](https://github.com/amaybaum/incompleteness/issues/914) row 20

**Goal link (§A.47).** For [#1723](https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7688625361), what must a single active store change before an observer can request any one of the later probes? Can the trace of that very change expose a distinction?

**Seven steps suffice for the settled record. Nine are necessary and sufficient with the reservoir gain bit.** Both minima hold even when the controller can use the first mark. The same seven-step procedure that succeeds with the bit hidden gives opposite nonzero contrasts for the two action commands when the bit is revealed. A different procedure at nine steps cancels on both commands while allowing each answer to be used on genuine repeats.

| Offer after the transfer | Record scored | Least allowance using old level alone | Least with first mark also available |
|---|---|---:|---:|
| Full ladder and vacancy | Settled writes, deliveries and counter | 7 | 7 |
| Full ladder and vacancy | Same record plus optional gain bit | 9 | 9 |
| Only half dose and vacancy | Either projection | 4 | 4 |

These are exact conditional **endpoint** results, measured in steps of the old level. The physical minimum remains open. In particular the controller may have to sense a level that would itself break cancellation if delivered to the reader.

## 1 · The test on every booking

Keep the [first exposure](../bias-read-914/TRANSFER.md#L37-L83) as supplied. With arm indicators $A,B,C$ and multiplier $\sigma$ on B, the decoupled fraction is $(A+2\sigma B+C)^2/16$. In order $ABC,AB,AC,BC,A,B,C,\varnothing$, the positive first indices are $(16,9,4,9,1,4,1,0)$. Reserve the other setting for §5. Take uniform $K=1,\ldots,16$ independent of phase, settings and requests. This law is supplied. At first index $m$ write on the inclusive crossing of gap $(2K-1)/32$ by dose $m/16$. Drain, quench and rearm even on misses. Change to level $L$ subject to $|L-K|\le b$ on every start. Then release one independent packet of index $d=0,\ldots,16$, or a separate vacancy.

The clean decisions are $F=1_{\{K\le m\}}$ and $S=1_{\{L\le d\}}$ on a packet, with $S=0$ on vacancy. The first latch must persist. The settled counter advances only on genuine deliveries, reading $F$ then $F+S$. Require $\Pr(S=1)=d/16$ separately at every mask and setting. The disconnected reservoir gains charge precisely for $L>K$ in [the ideal exchange](ACCESS.md). Call this bit $Z$.

Before scoring joint use, nominate every genuine branch with $m>0,d>0$. Include every other branch in the contrasts too. A successful use on a nominee needs a genuine repeat, both valid report values possible at matching earlier information, and the causal delivery tests in [ACCESS.md](ACCESS.md). A constant valid report cannot qualify.

For a controller in the comparison class, let $w_{k\ell}$ be the conditional probability assigned to destination $\ell$ from $k$ using the row selected by the first decision. The complete requested cell law is

$$
P_m(f,s,z)=\frac1{16}\sum_{k,\ell} w_{k\ell}
  1_{\{1_{\{k\le m\}}=f\}}\,
  1_{\{S(\ell)=s\}}\,
  1_{\{1_{\{\ell>k\}}=z\}} .
$$

Sum over $z$ when hidden. A requested act of polarity $z$ has raw mass $P_m(1,1,z)$ in the ideal series gate. Never condition these masses on a click. The [prefix argument](CRITERION.md) covers skipped reads, earlier deliveries and policies. No counterfactual answers are pooled.

The positive contrast reduces to $p_{16}-2p_9+2p_1-p_0$. Thus the [first-hit weights](../bias-read-914/RESULT.md#L87-L120) equal $1-2\,1_{\{k\le9\}}+2\,1_{\{k=1\}}$. Use two groups

$$
P=\{1,10,\ldots,16\},\qquad N=\{2,\ldots,9\},
$$

of sign $+1$ and $-1$. First misses reverse the signs. By [§3 of the general proof](CRITERION.md), for feasibility copy the hit rows from $m=16$. Comparing successive probes forces mass $1/16$ into every $L$. Hence each $L$ must receive $1/32$ from each group. With the report visible these two flows must agree separately at each value of $Z$. This criterion tests the **same** transfer before all probe choices.

## 2 · The first shortage and the seven-step procedure

At $L=16$ the nearest member of $N$ is 9. Thus $b\ge7$. In fact for $b\le6$ at $d=15$ the event $F=1,S=0$ can occur only on positive ABC, where calibration gives it mass $1/16$. This argument still works if the controller knows the whole mask.

For attainment read the first two data columns of the table below. Each column lists an old source for each destination, each entry carrying $1/32$ of the starts. Each old source occurs twice in its own column. Given that source, one fair bit selects one of its two destinations in increasing order. This is the ordered matching of each sign to the required half masses. The longest moves are $10\to3$ and $9\to16$. All destinations balance and fresh calibration holds. The table uses the same transition on misses.

| Destination $L$ | Seven steps, source in $P$ | Seven steps, source in $N$ | Nine steps, source in $P$ | Nine steps, source in $N$ |
|---:|---:|---:|---:|---:|
| 1 | 1 | 2 | 1 | 2 |
| 2 | 1 | 2 | 10 | 2 |
| 3 | 10 | 3 | 11 | 3 |
| 4 | 10 | 3 | 12 | 4 |
| 5 | 11 | 4 | 13 | 5 |
| 6 | 11 | 4 | 14 | 6 |
| 7 | 12 | 5 | 15 | 7 |
| 8 | 12 | 5 | 16 | 8 |
| 9 | 13 | 6 | 16 | 9 |
| 10 | 13 | 6 | 1 | 3 |
| 11 | 14 | 7 | 10 | 4 |
| 12 | 14 | 7 | 11 | 5 |
| 13 | 15 | 8 | 12 | 6 |
| 14 | 15 | 8 | 13 | 7 |
| 15 | 16 | 9 | 14 | 8 |
| 16 | 16 | 9 | 15 | 9 |

**Expose the report without changing the seven-step law.** Among $P$ entries the reservoir gains only at destination 2. Among $N$ entries it gains at 4 through 16. The two polarity contrasts on repeats are therefore

$$
I_3(F=S=1,Z=1)=\frac{1_{\{d\ge2\}}-\max(d-3,0)}{32},\qquad
I_3(F=S=1,Z=0)=-I_3(F=S=1,Z=1).
$$

At $d=4$ the repeat contrasts vanish, yet the report with a first hit regardless of the second decision has contrast $-12/32$ for the gain value. Even checking both acts at one probe could miss a readable distinction. The $K=1$ row alone gives genuine repeats with either answer at every $m>0,d\ge2$, at the same first and second settled values. At $d=1$ no gain can accompany a repeat.

## 3 · The new shortage when gain is visible

At $L=10$ every member of $N$ has $Z=1$. A matching source from $P$ must lie strictly below 10. The only candidate is **1**. At $b\le8$ it cannot arrive. A source at 10 or above would instead give $Z=0$, with no partner in $N$. This excludes every cheaper common controller, including feedback. The reasoning uses the observable difference between the $d=10$ and $d=9$ experiments. No reader has to observe $L$ itself.

For attainment, the last two columns of the table give a first procedure. All moves cost at most nine. Both sources in each row have $Z=0$ at destinations 1 through 9 and $Z=1$ at 10 through 16. Each old level again occurs twice. For a second procedure replace just the source pairs at destinations $1,2,3$ by

$$
(10,3),\quad(11,2),\quad(1,2)
$$

respectively. Source multiplicities are unchanged. The two sources still agree in each row, with gain now also at destination 3. The longest new moves include $10\to1$ and $11\to2$.

**Use a fixed fair mixture of the two nine-step procedures.** Use one further independent fair bit for the choice within each old level. All flows are fixed before the later request. Each procedure separately passes, hence so does the mixture, both with and without the report. At $K=1$ the destinations are $1,3,10$ with probabilities $1/4,1/4,1/2$. Every nominated branch has positive repeat mass. For every $m>0,d\ge3$, repeats with the same earlier settled record have both valid answers, each with raw mass at least $1/64$. The mixture makes the report vary even at low doses where the first procedure alone gives only one answer.

**Sharp limit on joint use.** No procedure passing the full visible comparison can have gain on repeats at $d\le2$. At destination 1 gain is impossible. At 2 only $K=1$ could give gain and there is no opposite-sign partner. The hit balance itself excludes that contribution even with feedback. Thus a requirement of fresh joint use on *every* nominated branch fails. The cancellation and fresh marginal tests still include all branches.

### Both commands at the old half dose

These are raw act masses in the stated units before any selection on success. For example the nine-step gain row uses only the substituted pair at 3, with each source carrying $1/64$ after mixing. At $m=1$ only one of that pair writes. At $m\ge4$ both do.

| Transfer and command | Unit | ABC | AB | AC | BC | A | B | C | Empty | Contrast in same unit |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Seven, gain | $1/32$ | 6 | 6 | 4 | 6 | 1 | 4 | 1 | 0 | −4 |
| Seven, no gain | $1/32$ | 10 | 4 | 4 | 4 | 1 | 4 | 1 | 0 | 4 |
| Nine, gain | $1/64$ | 2 | 2 | 2 | 2 | 1 | 2 | 1 | 0 | 0 |
| Nine, no gain | $1/64$ | 30 | 16 | 8 | 16 | 1 | 8 | 1 | 0 | 0 |

## 4 · Which assumptions matter?

**Keep only half dose and vacancy.** The classes are now $L\le8$ and $L>8$. Each must receive four old-level units from each sign. At $b\le3$ only levels $1,10,11$ in $P$ can reach the lower class. For $b=4$ use the following rows.

* Send 1 and 2 to themselves or to 3 with equal probabilities each. Leave 3 through 5 fixed. Send 10 through 12 to 8.
* Send 6 through 8 to 9 and leave 9 fixed. Send 13 through 15 up one level and leave 16 fixed.

In the lower class each sign contributes half a unit of gain and three and a half units of no gain. In the upper class each contributes three of gain and one of no gain. Both projections pass and both answers occur on repeats at every positive first dose. Reinstating $d=1$ gives a fresh rate of only $1/32$ against $1/16$. Resolving the levels matters.

**Allow the controller to learn one more fact about the exposure.** This is a sensitivity test outside the controller class. Give it the concealed flag $H=1_{\{m=0\ {\rm or}\ 16\}}$. At $H=1$ cyclically advance one level in each of the blocks $\{1\},\{2\},\{3,\ldots,8\},\{9,\ldots,16\}$, returning each last level to its block's first. This preserves uniformity with maximum movement seven. Its joint law $R$ of $(L,Z)$ puts $1/16$ at each destination, with no gain just at $1,2,3,9$.

At $H=0$ retain the seven-step $P$ column. For $N$ let each source choose fairly between its two destinations below.

| Source | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|
| Destinations | 1, 2 | 3, 4 | 5, 6 | 7, 8 | 10, 11 | 12, 13 | 14, 15 | 9, 16 |

This preserves uniformity. The contribution of $N$ to $(L,Z)$ is $R/2$. It equals the increase of the hit measure from $m=1$ to $m=9$. Hence the positive hit contrast is $R-2(R/2)=0$. The total contrast vanishes since the two extreme doses share the same law and the two intermediate doses 1 and 9 share theirs. Misses therefore cancel too. The visible minimum falls to seven. If the flag itself reaches the reader, $I_3(F=1,H=1)=1$ and the apparent success fails. This example identifies exactly why exposure-independent rows matter.

**Vary actual feedback at fixed projections.** In either nine-step procedure, levels 6 and 7 have upper destinations 13 and 14. When the controller receives a first hit, exchange just these upper destinations. Both levels have identical first-cut incidences, and both upper moves still give gain and cost at most eight. Thus all observed laws are unchanged. On a start with $K=6$ selecting the upper move, changing the delivered control bit alone changes the second decision at $d=13$. The opposite change at 7 masks it in the counts. Equality of the tables cannot establish whether the mark drove a physical switch.

## 5 · Held-out reversal and margins

The reserved multiplier gives $(0,1,4,1,1,4,1,0)$. Each side has one 0, two 1s and one 4. Thus every common history law depending on the setting's exposure only through its dose cancels, even with a dose-dependent timing or failure law. All constructions above use the same rows on this setting. For example, at half dose with nine steps the gain row becomes $(0,1,2,1,1,2,1,0)$ and the other row $(0,1,8,1,1,8,1,0)$ in sixty-fourths. Both answers remain usable on the positive-dose branches under the same delivery conditions. A discrepancy here challenges equal-dose transfer or isolation. A pass cannot verify either.

**Error test.** Suppose each actual fresh rate differs from its target by at most $a$, and each event rate used in a test differs by at most $e$ from a single legal reference procedure with the claimed movement limit. Include probe delivery, motion faults, count error and missing mass in independently justified bounds. The reference calibration error is at most $\eta=a+e$. Each contrast can change by at most $8e$.

* Below seven, the $d=15$ contrast of §2 is at least $1/16-\eta-8e$.
* Below nine, with common rows, the two signed hit contributions at $L=10$ have opposite signs in the two report cells, allowing zero in either. Their **absolute values sum** to the ABC destination mass, at least $1/16-2\eta$. Each is a difference of two contrasts of $F=S=1,Z=z$ at $d=10,9$. At least one of these four actual contrast magnitudes is at least $(1/16-2\eta)/4-8e$.

For instance $a=e=1/1024$ leaves the latter bound $7/1024$. These are sufficient error thresholds, with no claim of measured accuracy. A measured small contrast cannot certify an exact zero. The charge margins and missing-data requirements in [ACCESS.md](ACCESS.md) matter before using these bounds.

**Disposition.** The higher visible requirement comes from distinguishing sources strictly below the destination from all others. The common controller can meet both tests without consulting the first mark. This weakens a claim of necessary feedback in this class. A finer read of the amount moved can defeat every budget, and the nine-step table still fails a [stronger common-effect test](ACCESS.md). The admissible movements and access boundary remain separate physical questions.

Codex transfer_author · 15 December 2026 · paper analysis for independent review. Physical measurement sourcing **NOT PASSED**. P-C unresolved.
