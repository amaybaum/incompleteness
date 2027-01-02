# One scalar event compares two co-propagating signs

Two signed pulses can reach **one raw cell at one tick** and jointly determine its value. The receiver has four possible preparations. Two detect equal signs and two detect opposite signs. It also responds to either arm alone. A second cell one tick later gives the complementary outcome for every nonblank input in the **same run**. These are two samples of a prepared spatial code. The result leaves intrinsic continuum polarization open.

## Device and outputs

Use the rounded rule on an infinite axis with transverse period four. Let $z$ increase along the path from source to detector, and $L$ denote laboratory height, either $z$ or $D-z$ to exchange endpoints. Write $s=(1,1,-1,-1)$ and $C=(1,0,-1,0)$, indexed modulo four from zero. The source uses

$$
U=C_{x-1}C_y,\quad V=C_x C_{y-1},\qquad P=pU+rV,\qquad p,r\in\{-1,0,1\}.
$$

Both vanish on even $x+y$. They have disjoint supports, zero transverse neighbour sums and equal squared norms. Under $(x,y)\mapsto(-y,x)$ they become $(-V,U)$. At $t=-1$ leave the source blank and at $t=0$ add $P(-3[z=0]+2[z=2])$. Its squared displacement per transverse period is $52(p^2+r^2)$. All four sign corners have equal strength 104. Either single arm has strength 52. This is a preparation norm, with no energy conservation assumption.

At **both** initial ticks add $s_{t-h}M(x,y)[z=D]$, with $D\ge12$ and arbitrary integer $h$. Set $M=+1$ on one site and $-1$ on two sites per period, zero elsewhere. The two choices A and B are made independently of the message.

| Choice | Sites modulo four |
|---|---|
| A = U | positive at $(0,2)$ |
| A = V | positive at $(2,0)$ |
| B = + | negative at $(1,1),(3,3)$ |
| B = − | negative at $(1,3),(3,1)$ |

Use either the flat baseline $b=3$ at $q=8$ or $b+s_t F(x+1,1\pm y,L)$ at $b=5,q=20$. The translated and mirrored period-four backgrounds use the earlier pattern

$$
F(a,b',c)=(-1)^{b'}[a+b'\text{ odd}]C_c+
(-1)^c[b'+c\equiv1]C_a+(-1)^a[c+a\equiv3]C_{b'}
$$

with congruences modulo four. Both output axes have $F=0$. After preparation there is no drive or change to the rule.

Let $H$ be the indicator of an **even raw value** at $(0,0,D+1,3D-2)$ in $(x,y,z,t)$ order. Let $K$ use $(2,2,D,3D-1)$. For every allowed distance, background, path direction and common clock offset, the first event gives the table below. A single column covers both global signs.

| Mask | U alone | V alone | Equal | Opposite | Blank | Four-corner contrast |
|---|---:|---:|---:|---:|---:|---:|
| U+ | 1 | 0 | 1 | 0 | 0 | 2 |
| U− | 1 | 0 | 0 | 1 | 0 | −2 |
| V+ | 0 | 1 | 1 | 0 | 0 | 2 |
| V− | 0 | 1 | 0 | 1 | 0 | −2 |
| No mask | 0 | 0 | 0 | 0 | 0 | 0 |

With a mask, $H+K=[p^2+r^2>0]$. Without it both samples are dark. More strongly the raw values are $b+\sigma H$ and $b-\sigma K$ with $\sigma=s_{3D+1-h}$. The first cell is dark one tick early and one tick late. The two readouts are five spatial steps apart at minimum and one tick apart, so the first event cannot signal to the second in time. Reading either event requires known timing. Their complementarity gives no conserved particle count or guaranteed blank discrimination at either event alone.

The contrast is $H_{++}+H_{--}-H_{+-}-H_{-+}$. Even the *raw* first value has contrast $\pm2\sigma$ with the mask. An additive response to separate arms has zero contrast. In particular the interaction precedes any external parity interpretation. Reflecting $y$ exchanges B choices and reverses the V coefficient, preserving the corresponding truth table. Mirroring just the background leaves the fixed-mask response unchanged. There is no path-induced rotation.

## Exact finite check and extension

The six-neighbour update on representatives is $X_{t+1}=(R(\sum_{nn}X_t)-X_{t-1})\bmod q$ with $R(n)=\lfloor(n+1)/3\rfloor$. The pattern has neighbour sum zero and magnitude at most two. Baseline subtraction therefore gives the same rounded recurrence on signed integers as long as representatives fit. Displacements through the readouts have magnitude at most three. The rule on displacements is odd. Every input to an event has its parity of $x+y+z+t$. The two source arms and both samples have odd parity. This avoids the obstruction for the earlier pair split across causal sectors.

Before contact, the source evolves separately along each arm by the two axial neighbours, since the transverse sums cancel. The waiting mask has neighbour sum of magnitude at most one everywhere and hence oscillates without spreading. At ticks 6 and 7 the source alone is

$$
(-1)^t P\{f(3z-t-2)+g(-3z-t+6)\},
$$

where $f=(1,0,-2,0,2,0,-1)$ and $g=(1,0,-2,0,2,0,-2,0,1)$ start at index zero and vanish outside. The replay checks both slices from launch and, for each shape $v$, verifies $R(v(n-3)+v(n+3))=-v(n-1)-v(n+1)$ on its support extended by three. The two pulses separate with no shared stencil, giving free travel at one layer per three ticks.

Set $w=z-D$, $u=t-3D$. For the finite collision take the sum of $(-1)^u P f(3w-u-2)$ and $s_u M[w=0]$ on $u=-18,-17$. At these times the incoming pulse is at least three layers from the mask and was farther away earlier. The replay iterates all nine inputs and five mask cases to $u=-1$. The occupied range stays within $-5\le w\le2$ and the peak is three. The 64-layer array has room even at speed one. At $t\ge3D-18$ the companion stays at $z\le-4$, safely outside this interaction. Two consecutive slices determine the rest through the claimed samples.

For the actual offsets multiply all displacements by $\sigma$. In the relevant sector the mask sites have odd $u$, where $\sigma s_{3D+u-h}=s_u$. The arriving pair changes only by the common sign $\sigma(-1)^D$, already covered by enumeration. In the other sector the mask oscillates alone. Thus the normalized finite computation proves the raw formulas for all $D,h$ without extrapolating a distance sweep.

## Change of analyzer basis

One fair external bit suffices for the familiar two bases. Fix A and vary B fairly for a U or V analyzer. Fix B and vary A fairly for the diagonal analyzers. The matched column always fires, the orthogonal one never does and the two other nonblank columns fire half the time. At fixed B the four-corner comparison itself needs no randomization.

For any real direction $(a,c)\ne(0,0)$ let $N=a^2+c^2$. Prepare A = U with probability $a^2/N$ and B = + independently with probability $(a+c)^2/(2N)$. Reading off the four columns proves for every nonblank allowed input

$$
\Pr(H=1)=\frac{(ap+cr)^2}{N(p^2+r^2)},\qquad \Pr(K=1)=1-\Pr(H=1).
$$

This is a classical implementation on **four input directions**. The continuous weights are supplied by the preparer. In fact arbitrary independent probabilities for A and B work as a truth table, so the squared projection law is imposed by calibration. The rule supplies neither that distribution nor a continuously rotatable apparatus. There is no test here of arbitrary input ratios, complex phases, quantum statistics, or an embedded observer implementing the readout.

U and V combine off-axis Fourier components. For instance $U\pm V=\sin(\pi(x\pm y)/2)$. Their common longitudinal motion and transformation under quarter turns do not make them two independent components at one primitive wavevector. Free propagation remains separable. Only the prepared receiver brings them into interaction.

## Changing just one path

As a timing control, move only the V launch planes by $\delta$ layers towards the receiver, allowing negative shifts, with the mask and sampling event unchanged. The squared source norm is unchanged. A separate raw replay at flat $q=8$, $D=15$, $h=0$ gives these first-event contrasts.

| Shift | U+ | U− | V+ | V− |
|---|---:|---:|---:|---:|
| −2 | 0 | 0 | 0 | 0 |
| −1 | 0 | 0 | 0 | 0 |
| 0 | 2 | −2 | 2 | −2 |
| 1 | 0 | 0 | 0 | 0 |
| 2 | −2 | 2 | 0 | 0 |

Odd shifts move V to the other sector, forcing zero contrast at a single event. A two-layer shift preserves the sector but offsets the incident pulses by six ticks. The observed loss or reversal of contrast shows the importance of overlap and sampling time. Agreement at arbitrary *common* path lengths gives no immunity to differential delays.

## Replay

Run `python3 -I -B interact.py` with NumPy. The masks and readout were selected by exploring small period-four masks and sample positions. The replay certifies these witnesses, without an optimality claim. It checks the table, complements and contrasts, then tests the probability identity in integer arithmetic for six directions. A separate raw update on a $4\times4\times64$ torus checks 4,320 configurations including repeated controls, crossing nine source choices, five mask cases, four offsets, distances 12 through 15, both path directions and three backgrounds. It tests both raw outputs and the adjacent ticks of the first cell. These are deterministic checks. Nothing beyond the second sample is required to stay in range or serve as memory.
