# A reusable receiver with fresh data and an explicit exit path

**One finite region of the eight-level lattice can read any binary stream, one bit every 1,628 ticks.** The signal changes the position of an oscillator. Both oscillator walls and the internal probe return exactly, on two full local slices, independently of the bit. A right-going train carries away every old bit. The [preceding closed apparatus](../selection/renew.md) repeated the same data.

The new receiver is open. It needs one independently timed pulse from the left per bit and one fixed balancing pulse from the right per bit. The entire input train may be prepared on the two initial slices. One can choose independent fair bits there. No fresh randomness, permanent internal log, autonomous construction of the supplies or physical extraction of the polarization scanner's hidden record follows.

## Search and controls

1. **R1, probe reuse.** Vary the phase and spacing of the two incident pulses around a bouncing probe. A short candidate restores the local pair once but fails on the very next bit. In the notation below take $T=868$ and add $-P_{328+jT}(w,t)-P_{324+jT}(-w,t)$ for $j=0,1$ to the receiver. The two tests on $|w|\le90$ give true, false. An isolated reset is insufficient.
2. **R2, exported information.** Test counterpropagating pulses for changes of lag. Two crossing phases each advance only one pulse. The third fails the two-pulse fit in the tested range. Choose the phases so the advance always goes to the departing pulse.
3. **R3, bounded memory.** Put $r(t)$ at zero with $-P_c(w,t)-P_0(-w,t)$ at $-132,-131$. Of 49 lags $c=-96,-92,\ldots,96$, 33 restore the oscillator alone within $|w|<8$ at 131 and 132. The decisive test is restoration of the entire local state, including the recirculating probe, under arbitrary changes of input. The construction below passes this stronger test.

## Preparation

Use transverse period four, infinite axial coordinate $w$, and raw field
$X_t(x,y,w)=3+(-1)^y[(x+y)\bmod4=0]d_t(w)$.
A second independent displacement can occupy stripe 2 with the same sign convention. Transverse displacements cancel in pairs at every site. Oddness of rounding on integers gives the exact axial reduction

$$
d_{t+1}(w)=\left\lfloor\frac{1+d_t(w-1)+d_t(w+1)}3\right\rfloor-d_{t-1}(w).
$$

All displacements stay within $[-3,3]$, so no modular wrap is needed. Let $r(t)$ repeat $(1,0,-1,0)$ and $f$ be $(1,0,-2,0,2,0,-1)$ at indices zero through six, zero elsewhere. Define

$$
P_c(w,t)=-(-1)^t f(3w-t+c-2),\qquad
B_c(w,t)=r(t)[|w|=72]+P_c(w,t).
$$

Here the sign in $P$ is the negative of the earlier write convention. Use $T=1628$. In round $j\ge0$ encode bit one by $L_j=310$ and zero by $L_j=514$. At $t=-1,0$ only, set

$$
d_t(w)=B_0(w,t)+\sum_j\left(P_{jT+L_j}(w,t)+P_{jT+310}(-w,t)\right).
$$

Each input uses one pulse. Changing a bit translates its initial pulse by 68 layers. At tick $jT+660$ the raw value at $(0,0,72)$ is 4 for one and 3 for zero. In fact throughout ticks 620 through 730 relative to the round, layers 70 through 80 carry just $r(t)$ at 72 for one or at 76 for zero. At ticks $jT-1,jT$ the entire region $|w|\le90$ equals $B_{jT}$, including for the next start after a finite train.

## Why the rounds compose

**One round.** The [integer replay](renewal.py) starts with a single pair of inputs and checks both possible lags $L$. At 899 and 900 the entire displacement equals

$$
B_{780}(w,t)+P_{L+52}(w,t)+P_{470}(-w,t).
$$

From 899 through 1628 the two outgoing terms alone describe the region $|w|>80$. The internal part at 1627 and 1628 is precisely $B_{1628}$. The two axial ends of the finite computation stay at zero throughout, so extension by zero also gives the infinite-axis solution for this check. The central profile is restored as a field. Individual pulse identities through collisions need no interpretation.

At 660 the other controls give the following raw values.

| Preparation | Early | Late |
|---|---:|---:|
| Intact | 4 | 3 |
| Omit initial probe | 3 | 3 |
| Omit both walls | 3 | 3 |
| Omit balancing pulse | 4 | 4 |
| Omit data pulse | 3 | 3 |

**Crossings.** Free motion follows by substituting $f$ and checking its support extended by three. Suppose a right-going output of lag $C$ meets a left-going input of lag $D$, with $C-D=2\bmod6$. The crossing changes only $C$, to $C-4$. Indeed translate to

$$
w_0=(D-C+2)/6,\qquad t_0=(C+D-2)/2.
$$

The lags in local coordinates are 2 and 0, up to a common sign on the field. The replay starts this pair at $-30,-29$ and checks the outgoing pair at $29,30$ with occupied layers within 18 throughout. Reflection gives the corresponding left exit. At lag difference zero the replay finds no outgoing pair with both changes even and in $[-12,12]$. This last observation is only a control.

**Every crossing uses the required phase.** For output $i$ crossing input $j>i$, let $h=j-i-1$ be the number of earlier crossings on this output. Orient the axis toward the exit. The lags in the two exterior regions are

| Exit | $C$ | $D$ |
|---|---|---|
| Right | $iT+L_i+52-4h$ | $jT+310$ |
| Left | $iT+470-4h$ | $jT+L_j$ |

Since $T+4$ and $514-310$ are divisible by six, both rows give $C-D=2\bmod6$. Hence each incoming wave keeps its original lag through every earlier encounter. This also proves the $-4h$ correction inductively.

For isolation, substitution gives $w_0\ge229$ in the oriented coordinates and $iT+1149\le t_0\le jT-323$. Thus each crossing is after the corresponding outgoing pair has separated and before the incoming round begins. Along either pulse, successive centers are at least $(T-204-4)/2=710$ ticks apart. Parallel pulses on a given side are separated in lag by at least $T-204-4$ even allowing one crossing shift, since adjacent outgoing pulses differ by at most one earlier encounter at a given time. These margins exceed the entire crossing check and its stencil. Through tick 898 of an isolated round, all occupied layers are within 300 by direct check. The previous outgoing group already lies beyond 350 and the next inbound group remains beyond 340 until then, including the crossing shifts. From 899 through the end of the round, the core lies within 80 and the next inputs stay at least 100 away from zero. Thus in the central region each isolated round applies unchanged. Between encounters superposition uses disjoint update stencils. This establishes the result for every finite train, and hence for an infinite train by finite propagation speed.

## Where the bits go

For $n$ bits with no later pulses, on the final two slices $nT-1,nT$ every output $i$ has had $n-1-i$ crossings. The right-going lags are

$$
iT+L_i+52-4(n-1-i).
$$

The outgoing packets remain separated and these lags recover every bit. The left outputs have fixed lags $iT+470-4(n-1-i)$. The replay checks both complete final slices for all eight length-three words and finds eight different right-hand records. A separate raw six-neighbour run on $4\times4\times1280$ sites checks both bits on different stripes, including both final slices, for one round.

For independent fair inputs the right-hand record therefore contains exactly $n$ bits of information about the word while the reset region contains zero. More generally the two-slice rounded update on a fixed lattice is injective because the earlier slice can be recovered by subtraction. Whenever a local pair is identical for all $2^n$ prepared words, the exterior pair must still distinguish all of them. This uses a property of this update and needs no general premise of microscopic reversibility. Bounded local memory and indefinite operation alone permit full export. A claim of durable inaccessibility would need a restriction on the use of the outgoing record.
