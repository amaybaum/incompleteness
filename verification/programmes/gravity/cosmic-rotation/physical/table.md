# What an echo can compute

**With eight values per cell, a single later raw event can implement any finite Boolean table of separately supplied symbols.** One oscillator stores their combined index. Which echoes reach a fixed site at a fixed time is set by an input-independent train of probes. This gives an end-to-end polarization probability experiment for four settings. It also implements a different angular law with exactly the same source, stored state, random bit and sampling event.

This is a programmable device. Its cost grows with the table. The construction does not explain the choice of physical law. It generalizes the [joint memory](record.md) and uses its verified collision identities.

## Reading a subset of counts

Use the same axial variable $w$ and time $b$, on the active stripe $x+y=0\bmod 4$ with multiplier $(-1)^y$ and baseline 3. Start with $r(b)$ at zero and positive writes followed by negative probes, with pulse shapes and lag convention as in [the preparation](record.md#preparation). Initial slices $b=-18,-17$ suffice, or take any two earlier slices of the separated solution. The active stripe is one spacetime parity. Slots can be empty. For fixed total signal norm, divert every unused write to a separate stripe $x+y=2\bmod4$ with the same multiplier and no apparatus. The cancellation proof applies to either stripe independently.

Let $n$ range from 0 to $K$, and write $m=9n$ positive pulses using $9K$ available slots with lags $96i$ starting at $i=0$. For several inputs choose an ordinary mixed-radix index. Give each sender a separate block of slots for its own weighted digit. They never need to know the other digits. Addition of counts is performed by successive physical encounters. After $j$ writes the oscillator is at $-4j$. The separation estimate for [positive writes](record.md#writing-the-record) holds independently of their number, since the displacement of the oscillator increases the arrival advance by exactly 12 ticks per write.

For a desired subset $n_1<\dots<n_J$ of accepted indices, define

$$
M=72K+32,\qquad B=96(9K)+240,\qquad
L_j=B+216n_j+4(J-j),\qquad T=B+3M-12.
$$

Use a negative probe for each $L_j$. Inspect the single event $w=-M,b=T$ at $x=y=0$. The empty subset uses no probes. To wait longer increase $B$ by any multiple of twelve. For any count the last positive encounter ends well before reference time $B-12m$, since its center is at most $B-336-12(m-1)$. All passed writes travel away to the right. The first reflection center is at or after that reference time. In the zero-index case with only one probe it can coincide, so for a uniform pre-read snapshot one can use $B-12m-96$.

Each probe lag is divisible by four. Successive gaps are at least 212 and congruent to 8 modulo 12. Translate the [train scattering proof](../interaction/decision.md#exact-scattering-and-repetition) to the fixed oscillator at $-4m$. It needs only these spacings between probes because there is no earlier reflected data pulse. The echo of probe $j$ starts with argument $-3w-b+L_j-10-24m$. Each crossing with a later incoming probe subtracts four from that argument and leaves the incoming probe unchanged. The crossing with $k>j$ occurs at

$$
w=-4m-\frac{L_k-L_j+4(k-j)}6=-4m-36(n_k-n_j).
$$

Its distance from the origin is at most $72K$, leaving at least 32 layers to the sample site, more than the entire interaction region of radius 11. Thus **all** later probes have crossed a given echo by the time it reaches the sample. This explains the correction $4(J-j)$ in their schedule. At the sample time all incident probes have passed the site, since even $L_J\le B+216K$ and their incident times are near $L_j-3M$. No other term is present there. Each returning argument now equals

$$
3M-T+L_j-10-24m-4(J-j)=2+216(n_j-n).
$$

Only $n=n_j$ hits the support of $f$, at $f(2)=-2$. The time $T$ is even, so the displacement is 2 for a hit and zero otherwise. The raw answers are **5 and 3**. The oscillator retains the full index even after the last reflection. The remaining echoes propagate leftward. This argument covers arbitrarily large finite tables, with time and axial extent linear in $K+1$ given these spacings. The periodic stripes can be cut to a finite patch covering the backward cone for any finite experiment.

## Three complete runs

The [integer replay](table.py) iterates the axial reduction from the two starting slices, without inserting a record, echo or decision. It checks range and empty margins throughout, the stored positions before and after reflection for the tested schedules, and the raw sample.

1. **Two four-valued messages.** Reserve 0 for missing and let $i,j=1,\ldots,4$ be the [previous row and column](../interaction/comparison.md#the-physical-table). Use $n=5i+j$, $K=24$. Eight probes give exactly the earlier click table on all 16 nonblank inputs at $w=-1760,b=26244$. All nine missing-input tests give 3. The rejection of missing inputs is new, programmed explicitly here. This receiver uses eight levels per cell and a substantially longer train.
2. **Four angular settings.** Choose $a,b'$ separately from 0 through 3, in units of 45 degrees. A third source supplies a fair bit $r_*$ independent of the settings. Use $n=a+(3-b')+7r_*$, $K=13$. Accept equal settings always, orthogonal settings never, and odd differences only for $r_*=0$. The two trials per pair give exactly $\cos^2((a-b')\pi/4)$ as the click fraction.
3. **Same inputs, different response.** Reprogram the probes to accept equal settings alone, adjusting their lags for the new crossing counts. The response is now unity on matching settings and zero elsewhere. All 32 deterministic histories per angular experiment are replayed. The first setting pair separated by 45 degrees has probabilities one half and zero in the two devices.

The angular experiment uses one joint receiver that can access the random bit directly. It does not require the [two separate lookup devices](origin.md) to compress or forward their outputs. It also falls outside the restriction to randomness available to two independent four-symbol encoders. The bit distribution, table, timing, pulse preparation and choice of output event are supplied. The rule physically enacts the chosen test and retains a record. It does not force the table.

## Resource limits for a continuous curve

The following are analytic extensions, separate from the three runs. Write $P(a,b)=\cos^2(a-b)$ on angles modulo $\pi$.

**Fixed finite resolution.** Round each angle to the nearest of $H$ equally spaced directions, and choose an independent uniform seed from $L$ values. Use the combined index of the two bins and seed. For each bin pair accept the nearest integer to $LP$ seeds, evaluating $P$ at the bin centers. The error is at most $\pi/H+1/(2L)$ by the derivative bound. A difference index as above needs just $(2H-1)L$ possible counts before multiplication by nine. No deterministic protocol driven only by an equiprobable $L$-value seed can have uniform error below $1/(2L)$ on all angles, since all probabilities are multiples of $1/L$.

**Finite shared reference, arbitrary private randomness.** Suppose there are $L$ possible shared labels, independent of the settings. Given a label the senders randomize independently. The first has $k$ messages. The second and a fixed response table may even know the label. For worst error $\epsilon$, put $N=2^{kL}+1$, $\gamma=\sin^2(\pi/N)$ and $\tau=\gamma/(2k)$. On $N$ equally spaced settings, record for each label which first messages have conditional probability at least $\tau$. Two settings $a,b$ have the same list. On those recorded messages the first sender's probabilities at $a$ are at most $1/\tau$ times those at $b$. The remaining messages have total mass at most $k\tau$ per label. Thus failure at $(a,b)$ is at most $k\tau+\epsilon/\tau$ by comparison with $(b,b)$, and at least $\gamma-\epsilon$. Consequently

$$
\epsilon\ge\frac{\gamma^2}{4k+2\gamma}>0.
$$

This weak size bound makes no equiprobability assumption. It requires the first setting to reach the joint response only through the first message, given the label.

**Unbounded random scale.** There is an exact mixture of finite count experiments. At level $j\ge1$ let $w_j=(2/3)^{j-1}$ and partition each setting into $2^{j+4}$ equal nested bins. On each product cell the variation of $P$ is at most $2\pi/2^{j+4}<w_j/3$. Start with residual $P$. Subtract $w_j/3$ on a whole cell if the current residual has infimum at least $w_j/3$ there. This defines a finite Boolean table $B_j$. Previous subtractions are constant on the cell, so the variation bound still holds. If the residual was in $[0,w_j]$, after subtraction it is in $[0,2w_j/3]$. Where no subtraction is made its infimum and variation are both below $w_j/3$, giving the same bound. Induction and uniform convergence give

$$
P(a,b)=\sum_{j\ge1}(w_j/3) B_j(a,b).
$$

Choose $j$ independently of the settings with probability $w_j/3$ and prepare that finite experiment. Mean level is three. Each sender needs only $j+4$ binary setting digits with a fixed endpoint convention. Nevertheless the direct mixed-radix construction uses a number of slots proportional to $2^{2(j+4)}$, so its **mean** axial extent and runtime diverge. This is an ensemble of finite preparations with no fixed deadline or finite common label bound. It does not produce the reference or the law autonomously. The same construction works for other Lipschitz probability curves by using a sufficiently fine first grid.
