# A common comparison at the detector and the receiver

**Goal link (§A.47).** For #914 with #1723, how much of an apparent restriction on joint access must already hold at an earlier physical stage? [Scope](PLAN.md) · [Registered comparisons](TESTS.md) · [Lean proof](Joint.lean)

## Where would the doubles have to go?

**A quantitative comparison.** Imagine clean, equally frequent single responses with no blanks or doubles. Suppose two independent yes/no responses preceded them and the only possible intervention was turning a double into a single. At least half of those starts must have been doubles. This comparison allows unequal earlier margins. Insisting on two earlier independent half-response rates would already give blanks that this intervention cannot fix.

Use the first fresh balanced opportunity within one fixed choice and a specified transferable population. Count masses per original start. Write $T=(m,x,y,d)$ for blank, only 0, only 1 and double at the later cut. An actual detector test needs two **matched** cuts. For [H4](H4.md) compare a diversion of only the write-induced return throughout the exposure against a live return. For [H5](H5.md) compare committed edges against powered increments if every singleton is served and service can suppress at most one lead of a double. These are different tests. At either comparison retain the same origins, losses, dark history, gains, available energy and deadlines. The change may operate only on doubles.

If a mass $u$ of earlier doubles becomes only 0 and a mass $v$ becomes only 1, the earlier table must be

$$
T^-=(m,x-u,y-v,d+u+v),\qquad 0\le u\le x,\quad 0\le v\le y.
$$

This relation is a physical restriction. It cannot be inferred from a pair of count tables alone. A late mark, lost singleton, added response, a double reduced to silence, changed eligibility or a different opportunity denominator can break it.

Define $\Delta(T)=xy-md$. For a positive mass table, $\Delta=0$ exactly when the two bits are independent after normalization. For instance $(x+d)(y+d)-d(m+x+y+d)=xy-md$. A zero cross product makes the double probability the product of the two one-site probabilities, which fixes the other three cells. Separate full product **support** from this restriction on **weights**.

[`PairedResponse.change`](Joint.lean) bounds the increase for arbitrary earlier dependence. Expanding the difference gives

$$
0\le \Delta(T)-\Delta(T^-)
=m(u+v)+u(y-v)+xv
\le (m+\max(x,y))(u+v).
$$

The upper coefficient already follows from [#1942's finite service bound](https://github.com/amaybaum/incompleteness/blob/bbd9c42125e5b2f6e5d62a297e4ed0bc0dafbfb6/verification/programmes/oi-qm/reconstruction/detector-literature-914/L3.md#L22) on dividing the table by its positive total. With no gains, one minus the smaller later marginal equals the blank fraction plus the larger singleton fraction. Restore the original mass scale on both sides. The exact change above and the converse for a prescribed table and suppression budget below are the focus here.

The middle expression uses measured masses at a common scale, including misses. For a cap $c\ge0$ on the mass converted, [`PairedResponse.fits_iff`](Joint.lean) proves exactly when **some earlier independent table** is possible in this unrestricted real-mass comparison.

$$
0\le\Delta(T)\le (m+\max(x,y))c.
$$

For a positive excess and $y\ge x$, set $u=\Delta(T)/(m+y)$ and $v=0$. This is admissible since $\Delta(T)\le xy$, and attains the bound. Exchange the sites for $x\ge y$. For zero excess choose no conversion, including when the denominator vanishes. A negative excess rules out this product comparison with pure suppression. If only $\Delta(T^-)\le k$ is justified, the necessary upper bound becomes $k+(m+\max(x,y))c$. For the balanced clean example of mass $\rho$, $m=d=0$ and $x=y=\rho/2$ require $c\ge\rho/2$.

The converse constructs a table for one command. It neither funds a controller nor shows that whole indivisible bookings realize those masses. Fixing both earlier margins, enforcing timing, requiring the same policy at both delays or measuring intermediate states can be more restrictive. When the two comparisons really apply in sequence on the same starts, a converted double is already a singleton at the next cut. Count it only once. Do not add bounds from different apparatus preparations. Without an earlier independence constraint, opposed readiness could supply the entire excess with zero conversion.

## One history through the protected tests

Start with the [#1943 fresh table](https://github.com/amaybaum/incompleteness/blob/bbd9c42125e5b2f6e5d62a297e4ed0bc0dafbfb6/verification/programmes/oi-qm/reconstruction/beam-splitter-914/MODEL.md#L28). On an isolated armed row with monotone accumulation and no early return, the fresh threshold bits are $\mathbf 1[g_i\le d_i]$ for effective drives $d_i$. In H4 the live comparison uses the entire time-dependent inhibited margin instead. Preserve gain asymmetry and inclusive ties. Use $(L,L)$ for balance, $(L/2,L/2)$ for A and $(L(1-\cos\delta),L(1+\cos\delta))$ for the supplied unmarked interferometer. Unread orthogonal tags give balance under the stated optical model. A selected plus polarization at B gives $(\eta L(1-\cos\delta)/2,L)$ with unused drive retained in the loss account. B′ is unchanged. The separate-minus comparison requires a third funded contact. Apply the same setting-independent preparation, timing and response procedure to the rest of [the finite menu](https://github.com/amaybaum/incompleteness/blob/bbd9c42125e5b2f6e5d62a297e4ed0bc0dafbfb6/verification/programmes/oi-qm/reconstruction/beam-splitter-914/MODEL.md#L13). The optical inputs are supplied. A port transfer that does not supply those drives needs a replacement map.

For the isolated threshold cases, the orientations in a balanced single-response class define two groups. In each, A resolves the gap of the **writer** at the lower cut $L/2$. With a stable silent contact retaining fraction $r_{iw}$ of the first dose, B resolves the gap of the **partner** at $(1+r_{iw})L$. Neither operation determines the other's gap without a joint constraint. Include switches and doubles and score silent sites after blanks too. The [#1944 identity](https://github.com/amaybaum/incompleteness/blob/bbd9c42125e5b2f6e5d62a297e4ed0bc0dafbfb6/verification/programmes/oi-qm/reconstruction/beam-readiness-914/MODEL.md#L9) applies at constant calibrated retention on a transferable class. With variable retention retain the rowwise indicator, never a mean. Feedback or a different transfer can invalidate that identity.

For each complete origin and program follow both alternatives through actual release and delivery, fresh edges and powered increments. At wait $w$ and instruction $a$, the entry $(f,g)$ is the mass of the original starts with first bit pair $f$ and subsequent **fresh** pair $g$, in order $00,10,01,11$. Use the same rule at each cut, keeping multiplicities, earlier marks, delayed pulses and their physical origin. A separate mass is needed when the row cannot be scored. Count unresolved starts only in bounds consistent with their partial records. A calculated clean fraction $p$ on mass $\rho$ contributes $\rho p$ per offer. All remaining starts keep their actual responses. An isolated tag, one selected output or a conditional count after filtering cannot replace these tables.

The uniformity requirement concerns the **procedure** generating starts and responses. Each independently assigned wait has to be deliverable on the same first history. A pulse already in flight may be influenced at a later switch. A late first possible influence at every available point defeats that change, even when a command exists. Conversely, prepositioned energy and timely local routing defeat an argument based on source latency alone. A clean timing comparison needs the command route, envelope, actual edge times and remaining sensitivity at both contacts. Preserve unmatched and contaminated starts. Do not turn apparatus ticks into calibrated seconds.

Compare funded service on both actual continuations after common first closure. A site must give exactly one timely new increment on packet and none on vacancy, with the earlier mark preserved on both. Include helpers, external storage, buffered pulses, mobile or returning records, alternate encodings and prior preferences available by the actual deadline. A readable distinction without such service need not be usable. If only separate success masses $p,v$ are known on mass $m$, use [the existing range](https://github.com/amaybaum/incompleteness/blob/bbd9c42125e5b2f6e5d62a297e4ed0bc0dafbfb6/verification/programmes/oi-qm/reconstruction/beam-readiness-914/L5.md#L9) $[\max(0,p+v-m),\min(p,v)]$ until joint evidence narrows it. Waiting longer or changing access beyond a justified horizon is a change in the question.
