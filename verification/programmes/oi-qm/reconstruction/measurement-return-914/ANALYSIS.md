# What two successive powered gates can read

**Goal link (§A.47).** Under [#1723](https://github.com/amaybaum/incompleteness/issues/1723), can the reader that acquired a record put two individually available capabilities together? This is the [admitted conditional comparison](ADMISSION.md). The reader, thresholds, passivity, isolation and times below are apparatus hypotheses. The end of this note identifies the precise kernel boundary.

## A single live write

For each of the sixteen equally weighted signs $(\sigma,x,u,v)\in\{\pm1\}^4$ start at slot 0 with blank gates and an empty register. Use equal envelopes, one real quadrature and energy $m^2$ per amplitude $m$. The source supplies $(s,a,z)=(\sigma x,\sigma/2,\sigma/4)$. Its total signal energy is $21/16$. Hold $z$ isolated. At slot 1 the single balanced contact gives

$$S=(s-a)/\sqrt{2},\qquad A=(s+a)/\sqrt{2}.$$

Tap one quarter of each energy. At slot 2 a powered close reports a hit at tap energy at least $1/8$. A alone writes $+$, S alone writes $-$. A double hit or neither is invalid with switch fallback $+$. Preserve both statuses. With $B=3\sqrt{6}/8$, $C=\sqrt{6}/8$, $D=1/4$, the transmitted amplitudes $S',A'$ equal $\sqrt{3}/2$ times the incident outputs. Entries below divide fields by $\sigma$.

| x | S and A powers before taps | Tap powers in S,A | S′, A′ | Sole hit | Switch on delivery | b, c |
|---|---|---|---|---|---|---|
| + | 1/8, 9/8 | 1/32, 9/32 | C, B | A | direct | B, C |
| − | 9/8, 1/8 | 9/32, 1/32 | −B, −C | S | exchange and invert both | B, C |

Slot 3 uses the **delivered** sign, seals the routes and retains the original write. Both transmitted fields change with x and the two tapped powers sum to $5/16$. The remainder, including the reserved pulse, has energy $B^2+C^2+D^2=27/32+3/32+1/16=1$. The write occurred across the two participants. Neither individual incident power distinguishes x. Before contact a blank register distinguishes nothing. After the write it distinguishes x, independently of both late signs.

Slot 4 now chooses the independent signs. It delivers $uc$ for U and $vz$ for V to separate delays. Order, requests and interventions are held fixed across matched starts. Each requested gate at slot 5 or 6 absorbs one output and commits its answer at the powered close before the next release. A closed quiet gate has a valid bit. An absent close fails. At slot 7 require an uninterrupted copy of x in the same register, a correct earlier read and a correct final reread. For each solo keep the other slot occupied by an isolated dummy, with no helper input or new memory. Stop, silence and misses are accounted for in [the control record](CONTROL.md).

## Reading one sign

Resolve the known routing convention, fold any reference reversal into the labels of the two unknown signs, and divide out $\sigma$. For reference magnitude $h$ and service magnitude $d$, a gate receives $(h\pm d)/\sqrt{2}$ and leaves $(h\mp d)/\sqrt{2}$ unused. Put $T=7/16$ and $L=\sqrt{2T}=\sqrt{14}/4$. A gate fires exactly at absolute input sum at least $L$. For $0<d<L$, a two-sign decoder exists exactly when

$$L-d\ \le h < L+d.$$

Indeed the aligned sum must fire and the opposing one must stay quiet. Equality at the upper endpoint fires twice across the two trials. An arbitrary decoder cannot distinguish two identical bits given the same prefix. Either reference sign is allowed. Here $B$ lies strictly inside both windows, for $d=C$ and $d=D$. **Both solos pass on every start at either deadline**, including the final register test.

## Sharp decision for each order

Write $d,e$ for the first and second service magnitudes and $m_d=L-d$, $m_e=L-e$. Allow any $B\ge0$ and $0<d,e<L$. Take $h=\sqrt p B$, $r=\sqrt{B^2-h^2}$ and choose positive orientation without loss for feasibility. For the two actual first signs $w_\pm=(h\mp d)/\sqrt{2}$. A passive return produces $k=\alpha r+\beta w$ with $\alpha^2+\beta^2\le1$. For a solo the whole reference is available.

| Allowed operation | Necessary and sufficient condition for perfect service in the stated order |
|---|---|
| First alone | $B^2\ge m_d^2$ |
| Both with dump, even with feedback | $B^2\ge m_d^2+m_e^2$ |
| Both with coherent return and feedback | $B^2\ge\max\{m_d^2,\ T-d^2+m_e^2\}$ |

With a dump, $h\ge m_d$ and even the best second reference has magnitude at most $r$. Conversely use $h=m_d$ and attenuate $r$ to $m_e$. At a nonzero prefix the first measured sign can never supply the next, independently chosen sign.

With return, at the aligned first input the detector necessarily consumes at least $T$. Hence

$$k^2\le r^2+w_+^2=B^2+d^2-(h+d)^2/2\le B^2+d^2-T.$$

The first inequality follows by expanding the square of the orthogonal component and allowing attenuation. This branch occurs for either orientation. For sufficiency use $h=m_d$. The aligned branch attains the last bound, and $w_-^2\ge w_+^2$. For each measured first bit set

$$(\alpha,\beta)=\frac{m_e}{r^2+w_\pm^2}(r,w_\pm).$$

The squared coefficient norm is at most one, the denominator is positive and $k=m_e$. This uses the known program and binary response only. No analog reading is granted. For a fixed program without feedback the same pair of coefficients must work at both $w$ values. A working pair at the actual loads follows below.

These necessity arguments fix the accessible prefix, earlier signs and a private random tape. For a failure on a supported sign, conditioning the decoder on the public past cannot help. Under full support a perfect randomized policy would have to succeed on the finite intersection of the probability-one tape sets for every required start. Null prefixes carry no service obligation. Choosing the order from x leaves the same two tests at each x. A stop on even one required branch fails the universal two-answer test.

## Exact specialization

The rational brackets $0.935<L<0.936$, $0.306<C<0.307$ follow by squaring. With disposal the required reference power exceeds

$$0.628^2+0.685^2=0.863609>27/32.$$

This rules out every split, both orders and any causal controller in the dump menu. There is a stronger success statement. Fix x, $\sigma$, order and random tape. If the first amplitude is too small, at most one first sign can be answered correctly. Otherwise the second is too small on **each** prefix, even granting the true first sign. At most two of the four sign pairs can pass. Fair independent challenges therefore give at most **1/2** unconditioned joint success. Equality is attained by splitting the energy equally, using all of r next and decoding fire as plus. Then $h=r=3\sqrt3/8$ distinguishes U, and V always closes quietly.

With return, the worst second power at the threshold first allocation is $1/2$ for U first and $15/32$ for V first, above $m_D^2<0.686^2$ and $m_C^2<0.630^2$, respectively. Even without knowing the first bit, use the following **strictly interior gate margins**.

| Order | First h | r | Fixed $(\alpha,\beta)$ | Lower estimate of second reference |
|---|---|---|---|---|
| U,V | 16/25 | $\sqrt{27/32-(16/25)^2}$ | (12/13, 5/13) | $(12\cdot0.658+5\cdot0.235)/13>0.69$ |
| V,U | 7/10 | $\sqrt{27/32-(7/10)^2}$ | (12/13, 5/13) | $(12\cdot0.594+5\cdot0.318)/13>0.67$ |

The smaller $w$ exceeds 0.235 and 0.318 respectively by squaring. Each first h is inside its window. Both second lower bounds exceed the required margin, and $|k|\le\sqrt{B^2+d^2}<1<L+e$. Use $p=h^2/B^2$. The second combiner leaves $(-5r+12w)/13$ to the dump. There is no gain, tuning on replies or measurement of w. The fixed settings distinguish both signs and give **joint success one** in each registered order. Orders are known before the split. If the same h had to serve both orders, V first would require $h>0.685$, while U first aligned would then leave less than $15/16-(0.685+0.306)^2/2<0.685^2$ for V. A controller can set h by request in this comparison.

A total-energy test alone sees $1>2T$ in both cases. The first indispensable restriction here is which phase-bearing output is available before the next commitment. The return removes the service conflict without adding source energy or changing the recorded bit. This is a conditional classical result.

## Verification boundary

[Return.lean](Return.lean) proves the ordered-ring obstruction. It rescales *all* amplitudes by 1000 without rounding. The ordered inputs can vary continuously. The input powers are then 93750 for C, 843750 for B and 875000 for L. The direct threshold predicate includes ties. The sign labeling may be permuted at each prefix since the half-count is invariant under those permutations. A decoder for a missing answer can be completed arbitrarily, which can only increase success. The theorem even gives the second policy the first sign. Passivity with disposal gives $h^2+k_s^2\le B^2$ for each first sign s. The proof derives the shortage and the row bound from these inputs. The reduction of passive optics to that predicate, the probabilistic interpretation, sharpness, return constructions, interventions and physical scope are analytical. No formalization of native physics or of a quantum representation is claimed.
