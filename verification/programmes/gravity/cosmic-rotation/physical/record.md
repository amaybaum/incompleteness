# A comparison that survives its own readout

**The two signs reach one memory. A later, identical probe returns at the designated time exactly for the chosen relation.** At a selected site with even $y$ on the flat eight-value lattice the raw answer is 5 or 3. A missing arm never gives 5 in that slot. The record can wait indefinitely in isolation and withstand any finite number of correctly spaced reads. No external decision is made between the write and the probe.

The change from the [earlier joint detector](../interaction/interact.md) is important. This is a new pulse-count encoding using the [earlier oscillator](../interaction/decision.md). It serializes the two signs on the same stripe. It does not show that the previous mask itself has lasting memory or that these signs are intrinsic components of a light wave.

## An example

Each of two senders independently writes one or two incoming pulses on a stripe. On a partner stripe the counts are exchanged. Thus changing either sign costs the same total input strength. A receiver oscillator moves four layers toward the source with each pulse and keeps the resulting position. A stripe testing opposite signs behaves as follows.

| First sign | Second sign | Total pulses | Stored position | Return time relative to probe lag |
|---|---|---:|---:|---:|
| + | + | 4 | −16 | −12 |
| + | − | 3 | −12 | +12 |
| − | + | 3 | −12 | +12 |
| − | − | 2 | −8 | +36 |
| Either missing | | 0, 1 or 2 | 0, −4 or −8 | +84, +60 or +36 |

An equality stripe interchanges one sender's two counts. The two banks can be installed independently of the signs, including both in the same run. They occupy different locations. The setting selects a bank of a fixed code. It does not rotate an analyzer continuously at one site.

## Preparation

Use displacement $d$ above 3 at $q=8$ or above the [mirror backgrounds](../interaction/decision.md) at $q=20$. On the latter the background is $5+s_t F$ with either mirror and $s_t$ repeating $(1,1,-1,-1)$. Set $w=z-D$, $b=t-3D$ for integer $D\ge12$. Use an infinite axis and transverse period eight. Each active stripe has $k=(x+y)\bmod 8$ even. Its multiplier is $\eta=(-1)^y$. All displacements on odd stripes vanish. Use the following fixed assignments.

| $k$ | $e$ | $h$ | Selected relation |
|---|---:|---:|---|
| 0 | + | + | Opposite |
| 2 | + | − | Equal |
| 4 | − | + | Equal |
| 6 | − | − | Opposite |

Let $p,q'$ be the input signs with zero denoting absence. The four incoming slot indicators on each stripe are

$$
I=([p\ne0],[p=e],[q'\ne0],[q'=h]).
$$

At any one stripe the total $m=\sum I_i$ satisfies $[m=3]=[p q'=-eh]$, including missing inputs. The first two slots depend only on the first sender and the last two only on the second. Use lags $T=(0,96,192,288)$. More generally take increasing multiples of twelve beginning at zero separated by at least 96. Choose the first probe lag $L_1$ a multiple of twelve at least $T_4+288$. Each further gap is $296+12n$, $n$ a nonnegative integer.

Let $f=(1,0,-2,0,2,0,-1)$ indexed from zero and zero outside, and $r$ repeat $(1,0,-1,0)$. On the two initial slices $t=-1,0$ set the displacement on each active stripe to

$$
d=\eta\left(A r(b)[w=0]+(-1)^b\left(
\sum_{i=1}^4 I_i f(3w-b+T_i-2)
-\sum_j f(3w-b+L_j-2)\right)\right).
$$

Here $A$ is one on installed stripes and zero elsewhere. The incoming probes are the same for all inputs and settings. Every data slot occupies one site of magnitude two per participating axial line on each initial slice. In one transverse period a present sender fills $32+16$ such sites, giving squared displacement 192 per slice and 384 for two senders. This counts the signal relative to the apparatus. No conservation of that norm is assumed.

The entire displacement lies on $x+y+z+t$ even. For any axial history assigned independently to each stripe and multiplied by $\eta$, the two transverse neighbours on each adjacent stripe cancel. The rounded rule reduces exactly to
$d_{b+1}(w)=R(d_b(w-1)+d_b(w+1))-d_{b-1}(w)$ after dividing out $\eta$, where $R(n)=\lfloor(n+1)/3\rfloor$. This uses oddness of $R$, zero neighbour sum of $F$ and the two-step sign reversal of its time factor. The bounds below keep representatives in range.

## Writing the record

The [integer check](record.py) repeats the three local scattering identities from the [echo proof](../interaction/decision.md#exact-scattering-and-repetition). It checks two outgoing slices at local times 18 and 19 starting from −18 and −17 with support within 11 layers throughout. Peak displacement is two. It also checks the free pulse identity over its full stencil. A positive incoming pulse $(-1)^a f(3x-a-2)$ passes the oscillator at $x=0$ unchanged and leaves $r(a)$ at $x=-4$.

If $j$ earlier pulses have passed, put $x=w+4j$, $a=b-T_i+12j$. Then $3x-a-2=3w-b+T_i-2$ and $r(a)=r(b)$. Hence the next occupied slot advances the count by one. Consecutive encounter centers differ by at least 84 ticks. At equal times parallel free pulses are at least 30 layers apart, and during each local check the others are at least $(96-19-8)/3=23$ layers from its center. The output pulses continue to the right. There are no reflected data waves to mix with the probe. With the oscillator absent all incoming pulses pass freely.

On the interval $T_4+96\le b\le L_1-128$ the only displacement in $-20\le w\le4$ is $\eta r(b)[w=-4m]$ on installed stripes. With no probe the upper bound may be removed. Thus the absolute displacements at $w=-12$ over **any two consecutive ticks** there sum to the desired bit. The memory itself is a physical oscillator. This sum is an external means of identifying it. The full position may contain more information than the comparison alone.

## Reading without erasing

A negative pulse reflects and leaves the oscillator in place. In coordinates $x=w+4m$, $a=b-L_j+12m$ its echo is $-(-1)^a f(-3x-a-10)$. Thus before the next crossing the displacement of the returning pulse, divided by $\eta$, is

$$
-(-1)^b f(-3w-b+L_j-10-24m).
$$

At $w=-32$ the incident pulse gives 2 at $b=L_j-100$ for every count. Among the five slots $b=L_j+84-24i$, $0\le i\le4$, only $i=m$ gives 2. The other four give zero. In particular, the sample at $L_j+12$ is exactly $2\eta[pq'=-eh]$ in physical displacement. The four-corner contrast in hit indicators is +2 or −2 according to the bank. The pulse has already been routed before anyone interprets this sample.

For repetition translate the [earlier train proof](../interaction/decision.md#exact-scattering-and-repetition) to the fixed oscillator at $x=0$, with no initial data reflection. Its gap condition holds since $296=200+8\cdot12$. The checked crossing leaves the incoming query unchanged and subtracts four from the argument of the outgoing echo. Indeed, for echo $k$ meeting query $j>k$ in $x$ coordinates with time $b+12m$, its argument constant is $C=L_k-10-4(j-k-1)$. The crossing center is $x=-(L_j-6-C)/6\le-50$. The entire crossing support is therefore at $x\le-39$, upstream of all sample locations $x=-32+4m$. The separation bounds of the earlier train proof only increase with these gaps. All five return samples are at least 112 ticks before the next incident sample, and the actual echo peak is at least 36 ticks after the reflection center. This proves the result for any finite preloaded train. Each additional read requires more prepared space.

## Checks and limitations

Run `python3 -I -B record.py` with NumPy. The replay includes 51 direct six-neighbour evolutions on $8\times8\times512$ sites, checking that displacements never reach the axial ends. It includes all nine input pairs at $(D,\text{background})=(12,\text{flat}),(24,\text{direct}),(18,\text{mirror})$, plus six controls at distance 12 over all four sign corners.

- Installing the final oscillator position by hand and omitting the data reproduces the return slots. Removing the probe or oscillator leaves all five slots empty.
- Installing just one bank gives its selected result while the other bank remains silent.
- A two-tick probe slip advances the count again instead of returning the probe. All nominal slots are empty. The device needs calibrated timing.

Two further four-probe axial trains cover all nine input pairs on all four stripe types and both uniform and varied spacing. All 1,440 individual echo slots agree. The finite checks validate the identities and sample the general construction. This device uses a spatially repeated, registered pulse code and a preloaded schedule. It does not supply an autonomous source of fresh probes, a general reset, an intrinsic polarization mode or a squared-cosine law.
