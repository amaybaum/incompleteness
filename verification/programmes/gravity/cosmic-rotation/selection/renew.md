# One probe can be used indefinitely

**The same five pulses and three oscillators can write a joint comparison, physically read it, clear the central counter and return to the starting pair of slices every 5,152 ticks.** The period works for all input choices. No later input or preloaded sequence of future queries is needed. A second version retains the count between reads and recirculates one probe forever.

Both versions repeat the original measurement. They require a prepared probe, calibrated initial positions and an isolated region. They do not acquire fresh independent data or generate randomness. In the first version a query itself changes the stored count and the rest of the cycle restores it.

## Common preparation

Use the [earlier stripe reduction](../physical/record.md#preparation) with flat background 3 at eight levels, or the earlier two mirror backgrounds at twenty levels. Write $w$ for axial position relative to the counter, $t$ for its local tick and $k=x+y$ modulo four. Even stripes have displacement $(-1)^y d_t(w)$ and odd stripes have zero displacement. On a stripe the signed integer rule is

$$
d_{t+1}(w)=\left\lfloor(d_t(w-1)+d_t(w+1)+1)/3\right\rfloor-d_{t-1}(w).
$$

Indeed transverse neighbours cancel in pairs and the rounded force is odd. All certified displacement magnitudes are at most two. This fits the representatives in either background. The stripes can be extended periodically across an infinite plane or installed on a transverse torus of side four.

For a concrete sign test let $p,q$ be two inputs in $\{-1,0,1\}$ with zero for absence. Use $h=1$ at $k=0$ and $h=-1$ at $k=2$. Form the four slot indicators

$$
I=([p\ne0],[p=1],[q\ne0],[q=h]),\qquad m=\sum_{i=0}^3 I_i.
$$

Each sender chooses its own two indicators. The receiver never needs their values. Count three means $pq=-h$, including the rule that missing inputs do not activate either test. Thus the two stripes test opposite and equal signs simultaneously. The replay covers all 16 binary slot subsets, including combinations outside this sign encoding.

As before, let $f=(1,0,-2,0,2,0,-1)$ start at index zero and vanish elsewhere. Define $r(t)$ by repeating $(1,0,-1,0)$ and a moving pulse by

$$
P_L(w,t)=(-1)^t f(3w-t+L-2).
$$

## A closed write, query and reset cycle

On ticks $-37,-36$ alone set

$$
\begin{aligned}
d_t(w)={}&r(t)([w=0]-[w=-432]-[w=432])+P_{576}(w,t)\\
 &+\sum_{i=0}^3 \left(I_iP_{96i}(w,t)+(1-I_i)P_{768+96i}(w,t)\right).
\end{aligned}
$$

Each slot carries exactly one data pulse, placed either early or late by its own sender. The fifth pulse is the common query. The normalization of the initial data is independent of the slot choices because shifting lags by multiples of twelve translates the separated profiles on each initial slice. The late slots balance the cycle and carry the original information.

The [exact replay](renew.py) proves these identities by finite iteration for each of the 16 choices. The local counter observations below describe the entire displacement on $|w|\le22$ at the listed ticks, apart from the single sample row.

| Ticks | Result |
|---|---|
| 400, 401 | $r(t)[w=-4m]$ |
| 529, at $w=-13$ only | $1+[m=3]$ |
| 650, 652 | $r(t)[w=-4(m+1)]$ |
| 1200, 1202 | $r(t)[w=-20]$ |
| 4000, 4001 | $r(t)[w=0]$ |
| 5115, 5116, entire axis | Exactly the two initial slices |

On the flat lattice at even $y$, the designated measurement is therefore **raw 5 for yes and 4 for no**. The value changes in the interaction of the query with the stored position. The query passes through and increments the counter. The late pulses bring the total to five. The reflected data return through the counter from the other side and undo the writes. The two outer oscillators return the moving pulses to their original positions and phases.

The first and last axial sites of the 1,024-site replay stay empty in displacement on both initial slices and throughout the check. Consequently the periodic computation also gives the solution extended by zero on the infinite axis, by induction on the local update. The full return of two consecutive slices and determinism imply repetition for all time. The mirror background has period four, which divides 5,152. No minimal-period claim is needed. On a $4\times4\times1024$ torus this is a finite autonomous device.

**Controls.** Supplying just the displaced central oscillator instead of the early data, with the query and late data unchanged, reproduces the first measurement. Removing the central oscillator gives displacement 1 for every input. Removing the query or delaying it by two ticks gives zero at the nominal sample. These controls concern the first read. The raw six-neighbour replay also verifies both stripe outputs and the full return pair on four grids, two flat and one per mirror, with the input pairs listed in the output.

The result is sensitive to the input protocol. A missing sender here means all its early indicators vanish and its complementary late slots are still filled. Removing its equipment altogether is outside the periodicity proof. Timing the sample is an external interpretation. There is no demonstrated internal circuit that turns the sample into a permanent log.

## Keeping the count during repeated queries

For a separate nondestructive device use the same starting ticks and early indicators, now with

$$
d_t(w)=r(t)([w=0]+[w=-240])+\sum_{i=0}^3 I_i P_{96i}(w,t)-P_{576}(w,t).
$$

No late data are needed. The writes escape to the right. A negative query reflects from the recorded position and then from the oscillator at $-240$. Each reflection restores the relevant oscillator. The signed displacement on the left part of the axis returns after

$$
P_m=1424-24m
$$

ticks. A **single common sampling schedule** works for all counts. At $w=-38$ and $t=606+13520j$ for every integer $j\ge0$, the displacement is $2[m=3]$. A flat even-$y$ sample therefore gives 5 or 3.

Here is a finite certificate of the infinite claim. At 408 and 409 the left part $w\le12$ contains just the two oscillators, with the central one now at $-4m$, and the common incoming query. For each count the replay compares the same entire region one period later. It confirms that layers 4 through 24 remain empty during the intervening computation, and that beyond 24 the solution consists exactly of the freely escaping writes. These keep moving right by the [free pulse identity](../physical/record.md#writing-the-record). The left solution can therefore be repeated without any seam interaction. The replay checks the full set of distinct sample phases modulo each period, numbering 89, 35, 86, 1 and 83 respectively. This excludes accidental readings of an incoming probe in place of the desired return. This version needs an open escape path, since the outgoing writes could return on a finite axial ring.

## Limits on renewal

The closed cycle recovers a prepared starting state, including the old messages. The retained-count version sends the old messages away. Neither can provide a stream of fresh independent bits from a fixed finite isolated preparation. For $V$ cells with $Q$ values each, two initial slices have at most $Q^{2V}$ possibilities. Any deterministic record of the subsequent history has at most that many outcomes. Thus even with a random initial pair, $n$ independent fair reported bits require $n\le 2V\log_2 Q$. Random influences arriving from outside or an expanding support change the accounting. This count is local to a finite isolated experiment and assumes no bound on the total universe.

Run `python3 -I -B renew.py` with NumPy. All checks use integer arithmetic. The cyclic identities certify these preparations only. No stability against arbitrary extra pulses, autonomous first-probe creation, or ongoing reset under fresh messages is established.
