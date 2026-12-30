# A stored choice routes a fresh pulse

A pulse can leave a small oscillator in either of two places. Later, a second pulse bounces off that oscillator. Its echo comes back **24 ticks earlier** in one case. The second pulse is identical for both choices. The oscillator keeps its position, so the same operation can be repeated.

This is an autonomous action of the [stored correlation carrier](../limits/native.md). With registered preparation, separate sets of cells act on the two input signs in the same run. A blank activates neither set of early outputs. No program reads the record and then chooses the next input. All probes are in the initial pair of slices. There is no common event that combines the two signs in this code.

The criterion here is a later change in a fresh probe with fixed device preparation, reproduced by the stored state alone, absent without the probe or oscillator, and separated from earlier signals. The construction and finite checks are exploratory.

## Preparation and reduction

Use the notation, sign patterns $A,B$, receiver $H(t)=\sigma R_0(t-h)$ and backgrounds of the [record construction](../limits/native.md). The rule is $X_{t+1}=(R(\sum_{nn}X_t)-X_{t-1})\bmod q$ with $R(n)=\lfloor(n+1)/3\rfloor$. Work in displacement from the flat background 3 at $q=8$ or the [two mirror backgrounds](../structure/em.md) at $q=20$. Use an infinite axis and $D\ge18$. Here the initial data contain **pure right-going pulses**. This avoids assuming that the earlier compact source's left-going companions are harmless to the probes.

Take $(s,p)=(0,A),(-1,-B)$ in turn. Put $w=z-D$, $b=t-s-3D$, $h_s=H(D+s)$, $P=p h_s$, $r=(1,0,-1,0)$ repeated and $f=(1,0,-2,0,2,0,-1)$ indexed from zero and zero outside. On both initial slices $t=-1,0$ add the following for each class, multiplied by $(-1)^D h_s$.

$$
r(b)[w=0]+(-1)^b\left(P f(3w-b-2)-\sum_{j=1}^{N} f(3w-b+L_j-2)\right).
$$

Set $L_0=0$ and choose each gap $L_j-L_{j-1}=200+12n_j$, with any nonnegative integers $n_j$. The probe term is independent of $p$. For a blank put $P=0$ in both classes. The terms for a given class live only on $w+b$ even. Except for the indicated multiplier we use normalized displacements below.

Just as in the earlier construction, the axial law is
$d_{b+1}(w)=R(d_b(w-1)+d_b(w+1))-d_{b-1}(w)$.
At each $z,t$ the physical displacement is odd under simultaneous inversion of the two signs $p,\sigma$. Every such function of two signs is a linear combination of them. Both have zero transverse neighbour sum, so this solves the full six-neighbour rule even during collisions. Blank and missing-device variants use the same argument. The bounds below keep all actual values in range.

## What the stored state does

The data pulse leaves the reference oscillating at $w=-4m$, where $m=[P=1]$. A blank leaves it at zero. For every subsequent query $j$ the returned displacement is

$$
-(-1)^b f(-3w-b+L_j-10-24m)
$$

until its next encounter with another query. The oscillator resumes the same motion. At $w=-16$ the arriving query gives $+2$ at $b=L_j-52$. At the same site the two later values at $b=L_j+12,L_j+36$ are exactly $(2m,2(1-m))$. Thus even a **single** later raw value can change with the stored bit. These times label physical outcomes. No timing operation is supplied to the recurrence.

For registered sign outputs write $B_0=B|_{u=v=1}$. In the carrier table with $x+y=2k$ or $2k+1$ and $x-y=2i$ or $2i+1$, set $c=(-1)^i$ on even sites and $c=(-1)^k$ on odd sites. Choose $H(D-1)=-c B_0$. This is allowed because $cB_0$ still has the form $(-1)^y$ times a sum of diagonal sequences. The reference and queries use the known carrier and registration, never the two data signs. At $s=-1$ the early output now fires precisely on

* even sites with $c=v$,
* odd sites with $c=u$.

Both signs therefore have separate positive and negative outputs. A blank produces only late echoes. Locally, a late echo alone cannot distinguish a mismatch from a blank. An unregistered receiver still acts on the local match bit. Its early outputs need not have these directional labels. Indeed, invert the carrier sequence $P_k$ of the earlier table and invert $u$ at the same time. All $B$ values are unchanged, so with fixed device signs even the entire collection of $s=-1$ actions is unchanged. Likewise for $Q_i$ and $v$. The other class contains the pilot information. The more general [registration-independent calculation](../limits/native.md#reading-without-registration) remains an external interpretation.

For [this encoding](../limits/sectors.md), $u$ and $v$ enter opposite $x+y+z+t\bmod2$ classes. Every input to an updated event has the parity of that event, including the older value. No single event can depend on both signs with the other preparations fixed. This is a distributed action, with no joint decision or built-in report of the whole vector.

## Exact scattering and repetition

The [replay](decision.py) checks the free identity
$R(f(n-3)+f(n+3))=-f(n-1)-f(n+1)$ over the support extended by three. It starts the following separated configurations at local times $a=-18,-17$ and verifies the outgoing states at $18,19$ by the integer recurrence. Entries in the table suppress a common $(-1)^a$ on all moving terms. The oscillator, where present, is $r(a)$ at its stated site.

| Incident at local coordinate $x$ | Outgoing | Oscillator | Peak magnitude | Furthest occupied layer from center |
|---|---|---|---|---|
| $f(3x-a-2)$ | unchanged | $0$ to $-4$ | 2 | 9 |
| $-f(3x-a-2)$ | $-f(-3x-a-10)$ | stays at 0 | 2 | 11 |
| $-f(3x-a+4)-f(-3x-a)$ | $-f(3x-a+4)-f(-3x-a-4)$ | absent | 2 | 9 |

The finite axis in these checks extends 60 layers each way, beyond even unit-speed influence from the initial support through the checked interval. After the first encounter the old data exit right if $m=1$ and left if $P=-1$. Only the latter can meet incoming queries. At the oscillator take $x=w+4m$ and $a=b-L_j+12m$. Since $L_j$ is divisible by four, the second row gives exactly the stated echo and leaves the record intact.

It remains to justify that previous pulses cannot change an incoming probe. Number each left-going echo by $k$, including the original reflection as $k=0$ when present. Before meeting query $j>k$ its argument is $-3w-b+C$, where

$$
C=L_k-10-24m-4(j-k-1).
$$

This follows by induction using the last row. Indeed set $d=(L_j-6-C)/6$, $x=w+d$, $a=b-C-3d$. The two arguments become $3x-a+4$ and $-3x-a$. The common sign is preserved and the left argument loses four, while the right pulse leaves exactly as it would have without the crossing. The gap prescription gives integer $d\ge34(j-k)+4m$.

For isolation, each crossing center is at $w=-d$, $b=(L_j+C-6)/2$. Successive centers along a query have time separation at least 102 ticks and along an echo at least 98 ticks. The nearest crossings before and after a reflection at $b=L_j-12m$ are at least 108 and 92 ticks away respectively. At fixed time the free parallel pulses of each direction are separated by at least 60 layers outside their encounter intervals (successive left arguments differ by at least 200, with older echoes having at least as many shifts). Thus the 38-slice checks can be composed. The other waves stay outside each check's occupied region and update stencil. The crossings are also at least 30 layers from the oscillator and their occupied sites stay upstream of $w=-16$. Between encounters the free solutions apply. This proves the result for **any finite preloaded train**. Arbitrarily many probes cost arbitrarily much initial axial extent.

## Controls and scope

Run `python3 -I -B decision.py` with NumPy. Two four-query trains with uniform and unequal spacings pass 48 individual slot checks over the two input signs and blank, with the reference positions checked before and after each query. The raw modulo-20 tests use $8\times8\times320$ sites with $D=18$. There are 16 runs per main condition, crossing all four messages, both mirrors and two launch times (0 and 12 ticks earlier) with **fixed laboratory probe time**. Each main condition checks 4,096 individual output slots across both classes. The following are direct controls.

* With data and a registered receiver there are 512 early sign events across the 16 runs. Starting with just the appropriately placed record and probes reproduces the slots. This last preparation is a causal control with the record supplied by hand.
* Without a probe the earlier waves leave both slots empty. Without the oscillator the probes go through and both slots are empty. The incident probe is checked before the return. A separate unregistered pattern gives the predicted local match outputs. Keeping the registered labels would misclassify 512 of the 1,024 early sign positions.
* One blank run has zero early events and all late outputs. In a second blank run a two-tick probe slip moves the oscillator and both nominal slots are empty. The phase requirement matters.

A data pulse can arrive an unknown multiple of twelve ticks earlier within the separated preparation window, since this only increases the first relative gap and preserves the reference phase. The construction uses calibrated probes and a common transverse frame. It does not establish arbitrary timing tolerance, self-starting preparation, immunity to extraneous echoes, a receiver that recognizes completion, or a general observer. A suitable next test is to remove carrier registration while retaining a physical sign-selective action.
