# #1913 · First arrival and wake clearance on rounded Q

[Frozen plan](PLAN.md) · [Owner authorization and freeze](https://github.com/amaybaum/incompleteness/issues/1913#issuecomment-7667984838)

**Goal link (§A.47).** Can a localized excitation advance on its own and erase its wake? Once the initial values can no longer reach a new layer, must there be a nearby interaction that restores the ability to drive a blank neighbour? Seek a quantitative condition for any speed, direction and finite starting size. This would also constrain what must escape when a resting object forms.

**Paper result.** When a coordinate plane beyond the initial box is first occupied, each arrival lies within ten lattice steps of an initial value or an earlier gain. A gain produces a value of height at least two that exceeds the height attainable by any one input alone. An exact repeat with nonzero displacement needs gains in both time directions. Its speed along each axis is at most $10/11$ site per tick. If heights never exceed two the limit is $1/2$, with a required gain immediately behind each first arrival and a reverse gain immediately ahead of each last passage along a drifting axis. These are necessary conditions. Existence of a finite free mover remains open.

**Formation.** Start with finite stock and the target square blank in both slots. Suppose that from release onward the full field consists of exact isolated K2 there and an autonomous residue whose two-slot support stays at least three lattice steps from the square forever. Then the residue must produce forward gains outside every fixed box.

## 1. Height and individual inputs

Use [rounded Q](https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md#L113-L125) on $\mathbb Z^3$ with six face neighbours. Put $q=2^{16}$, $c=q/2$, $y=x-c$ for unsigned representatives $0\le x<q$, and let $\rho$ reduce modulo $q$ into $[-c,c-1]$. At cut $t$ the state is $Y_t=(y_{t-1},y_t)$. Start with any nonblank $Y_0$ of finite support, blank ($y=0$) elsewhere. Evolve everywhere without further inputs or boundaries. With $G(s)=\lfloor(s+1)/3\rfloor$ we have $G(6c+s)=2c+G(s)$, giving
$$
y_{t+1}(i)=\rho\left(G\left(\sum_{j\sim i}y_t(j)\right)-y_{t-1}(i)\right).
$$
Exchanging the outer slices recovers $y_{t-1}$. The pair update is bijective and commutes with spatial translations. In either direction a new nonzero site is within one step of the two input slices' joint support. In particular every finite time has finite support.

Let $h(a)$ count the nonzero terms starting at $a$ under iteration of $G$. On integers $G$ is odd and strictly reduces every nonzero magnitude. In fact, for $A_n=(3^n-1)/2$,
$$
h(a)\le n \quad\Longleftrightarrow\quad |a|\le A_n .
$$
At $n=0$ both sides mean zero. The induction step uses $|G(a)|\le A_n$ exactly when $|a|\le3A_n+1=A_{n+1}$. Thus heights one and two mean magnitudes $1$ and $2,3,4$ respectively. The maximum is 11 since $A_{10}=29524<c\le A_{11}=88573$.

With only one neighbour $a$ and blank memory the output is $G(a)$, already in range, of height $\max(h(a)-1,0)$. In particular $G(-c)=-10923$. With only the older value $m$ the output $\rho(-m)$ preserves height, including $\rho(-(-c))=-c$. These facts extend the [single-neighbour boundary test](https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/oi-qm/reconstruction/meas-q-20261120/RESULT.md#L213-L230).

At centre $(i,t)$ put $m=y_{t-1}(i)$ and $z=y_{t+1}(i)$. A **forward gain** means
$$
h(z)>\max\left(1,h(m),\max_{j\sim i}h(G(y_t(j)))\right).
$$
A **reverse gain** exchanges $z,m$. Both use the actual reduced values. A gain requires at least two nonblank inputs among the six neighbours and memory. With blank memory at least two neighbours must contribute. With a single nonblank neighbour the memory must also contribute. The comparison alone cannot identify a unique set of indispensable inputs. A nongain can involve interaction or cancellation. At one centre the two gains are mutually exclusive since each would require the opposite strict comparison of the outer heights.

## 2. First arrival

Take $p(i)=\pm i_j$, with signed coordinate unit vector $e$ pointing toward increasing $p$. Let $M$ be the maximum of $p$ on the joint initial support. For $k>M$, suppose $T$ is the first time plane $p=k$ has any nonzero entry. For **each** such $i$ on it, some initial entry or earlier forward gain output $z=y_u(g)$ satisfies
$$
1\le k-p(g)\le\|i-g\|_1\le h(z)-1\le10,\qquad
\|i-g\|_1\le T-u .
$$

**Proof.** A step cannot skip a plane. Starting from both initial slices, the half-space $p\ge k$ stays blank up to time $T-1$, since a first nonzero there must touch the inward boundary. Thus at $i$ the memory and five neighbours are blank, and
$$
y_T(i)=G(y_{T-1}(i-e))\ne0 .
$$
The inward predecessor has height at least two and exactly one more than the arrival.

Trace backward from that predecessor. At a value of height $b\ge2$ at $(v,s)$ stop if $s=-1,0$ or the value is a gain output. Otherwise the failed strict inequality guarantees a choice of

- $(v,s-2)$ of height at least $b$, or
- $(w,s-1)$ with $w\sim v$ of height at least $b+1$, by isolated attenuation.

Either choice works in a tie. This uses the actual output after all feedback, cancellation and reduction. Each step decreases time, so the trace ends on a permitted source, including when it jumps from time one to $-1$. Let $N$ count spatial steps including the first inward step and $W$ count memory steps. Then
$$
T-u=N+2W,\qquad h(z)\ge h(y_T(i))+N,\qquad
\|i-g\|_1\le N .
$$
The source is earlier than $T$, hence $p(g)<k$. These inequalities prove the claim even with revisits, transverse steps or arbitrarily many waits. The trace bounds possible reach. It does not assert that the chosen input alone would reproduce the field.

## 3. Advance, clearance and speed

Suppose $Y_{t+P}=\tau_dY_t$ for an integer $P>0$, with $(\tau_d y)(i)=y(i-d)$ on both slots. Equality at a single cut suffices for all $t\in\mathbb Z$ by bijectivity and translation symmetry. On any $P$ consecutive update times sum $h(z)-1$ over forward gains to get $B_+$, and $h(m)-1$ over reverse gains to get $B_-$. The sums are finite and independent of starting phase since the events repeat translated. For every axis,
$$
|d_j|\le\min(B_+,B_-).
$$

**Counting distinct planes.** Choose the sign of $p$ so $D=p(d)=|d_j|$. If $D>0$, the maximum on $Y_{nP}$ is $M+nD$. Each of the $nD$ planes beyond $M$ through that maximum has been reached by then. One source at $g$ can account only for planes from $p(g)+1$ through $p(g)+h(z)-1$, however many arrivals use it. Write $I$ for the sum of $\max(h(a)-1,0)$ over both initial slices. By §2,
$$
nD\le I+nB_+ .
$$
Indeed all relevant gain outputs are among times $1,\ldots,nP$, from centres at times $0,\ldots,nP-1$. Counting the whole interval once allows a source in one period to cover arrivals in later periods. The initial contribution occurs only once. Letting $n$ grow gives $D\le B_+$.

For the reversed field $\tilde y_s=y_{-1-s}$ the starting pair is $(y_0,y_{-1})$ and the translation is $-d$ after $P$ ticks. Its forward centres at times $0,\ldots,P-1$ correspond to original reverse centres at $-1,\ldots,-P$. Apply the same proof in direction $-p$ to get $D\le B_-$. When $D=0$ both inequalities hold directly. The lists of centres are disjoint by §1, also modulo the translated period. A gain may serve several projections, so the proof bounds the axes separately even for oblique drift.

**Timing.** Let $H$ be the largest height on the whole orbit. For $D>0$ write $F_k,L_k$ for the first and last occupied slice times of plane $p=k$ on the bi-infinite orbit. Each of the finitely many phases has finite support. Its translates move from strictly below $k$ to strictly above it. Nonblank pairs and the one-step bound ensure every plane is visited, with finite first and last times. Both $F_k$ and $L_k$ increase strictly with $k$ by the no-skipping argument in the respective time directions, and
$$
F_{k+D}=F_k+P,\qquad L_{k+D}=L_k+P .
$$
The isolated inward input at first arrival requires $H\ge2$, excluding drift at height one. Suppose $H-1$ consecutive gaps $F_{k+1}-F_k$ were all one tick. Trace from the last plane of this block. Each predecessor on the preceding plane is itself at first arrival, back through the first plane of the block. Its own inward step gives $H$ isolated steps in total, requiring height at least $H+1$. Hence $F_{k+H-1}-F_k\ge H$. Summing over $D$ successive $k$ counts each gap modulo $D$ exactly $H-1$ times, giving
$$
HD\le (H-1)P,\qquad \frac{|d_j|}{P}\le\frac{H-1}{H}\le\frac{10}{11}.
$$
The same timing argument applies to the last times in reverse. These are bounds on velocity components in fixed lattice coordinates.

## 4. Where gains must occur at height two

Keep $D>0$ and assume all heights are at most two. Every value has magnitude at most four, so the full update has no wrap. Call magnitudes two through four high. The isolated neighbour at first arrival, and at last passage in reverse, can produce only a signed unit or zero. By §3 both $F_{k+1}-F_k$ and $L_{k+1}-L_k$ are at least two ticks.

- **Front.** Put $F=F_k$. For any $i$ on plane $k$ with $y_F(i)=\sigma\ne0$, the value $a=y_{F-1}(i-e)$ is high with sign $\sigma$. Every value on plane $k-1$ before $F-1$ has magnitude at most one. An earlier high there would have driven the still blank plane $k$ one tick later. Hence $y_{F-3}(i-e)$ is at most unit in magnitude. Each neighbour alone gives at most a unit. Thus $a$ is a forward gain output at centre $(i-e,F-2)$.
- **Wake.** Put $L=L_k$. For any $i$ there with $y_L(i)=\sigma\ne0$, reversing time gives a high $a=y_{L+1}(i+e)$ of sign $\sigma$. Every value on plane $k+1$ after $L+1$ has magnitude at most one. The reverse gain centre is $(i+e,L+2)$, with reverse memory $y_{L+3}(i+e)$.

Thus the first and last high times on plane $k$ are $F_{k+1}-1$ and $L_{k-1}+1$. In particular
$$
F_k<F_{k+1}-1\le L_{k-1}+1<L_k .
$$
Distinct first sites across $D$ consecutive planes give distinct forward centres even modulo $(d,P)$ since their projected coordinates span less than $D$. The corresponding last sites give distinct reverse centres. Here each gain has weight one.

**Joint inputs.** At either required centre let $m$ be its memory in the direction under consideration. The neighbour on plane $k$ is blank. Let $w$ be the opposite neighbour and $S$ the sum of the four transverse neighbours. Each transverse input and $m$ have magnitude at most one by the preceding timing argument. Since $a=G(w+S)-m$, oddness and integer rounding give
$$
3(|a|+\sigma m)-1\le \sigma(w+S)\le3(|a|+\sigma m)+1 .
$$
The signed sum can be at most eight. Its required minimum for a high output is two, five or eight for $\sigma m=-1,0,1$ respectively. With zero memory the opposite neighbour and at least one transverse unit must align with $\sigma$. With $\sigma m=1$ all four transverse units must align and $w=4\sigma$. With $\sigma m=-1$ the memory assists and the threshold alone need not force a transverse input.

**Clearance check.** At $L-1,L$ the region $p<k$ is blank since $L_{k-1}\le L-2$. Plane $k$ at $L$ has only units and blanks. Given these conditions, the whole half-space $p\le k$ stays blank from $L+1$ onward exactly when, at every $i$ on plane $k$ including its blank sites,
$$
\begin{aligned}
y_{L-1}(i)&=G\left(y_L(i+e)+\sum_{v\perp e,\ \|v\|_1=1}y_L(i+v)\right),\\
y_L(i)&=G(y_{L+1}(i+e)),\\
|y_t(i+e)|&\le1\quad(t\ge L+2).
\end{aligned}
$$
The first equality clears the plane at $L+1$ while each exterior site below it reads at most a unit. The second cancels the remaining memory at $L+2$. Thereafter the last condition keeps the half-space blank by induction. Conversely, imposing those blanks in the updates forces all three conditions.

These constraints fix locations, signs, timing and a falsifiable test for the wake. Simultaneous compatibility of all phases, transverse boundaries and remaining lattice equations for any finite translating family is unresolved. No family is proposed.

## 5. Confinement and formation

If all future forward gains lie in a fixed spatial box, enlarge it to include both finite initial supports. By §2 in all six signed directions, expanding each face by ten sites now contains every future slice. In a box $C$ this gives at most $q^{2|C|}$ full pairs with the blank exterior. Two cuts agree. Invertibility cancels the preceding steps back to preparation, giving an exact unshifted period from the start. This is the finite-description argument of [#1921](https://github.com/amaybaum/incompleteness/blob/5c90c7875efd82f00f3fa8dd6407a7eb7409a599/verification/programmes/oi-qm/reconstruction/periodic-profile-1913-20261213/RESULT.md#L7-L12). Conversely, a period repeats finitely many finite supports and confines all gain outputs. Empty data are fixed.

Use [#1920's formation conditions](https://github.com/amaybaum/incompleteness/blob/2ce94596bcc650ba2c8b1c2fa4f4fc1f3c53455a/verification/programmes/oi-qm/reconstruction/k2-closure-1913-20261213/RESULT.md#L97-L101) with the gain restriction replacing the size cap. Start with finite stock and the target square blank in both slots. Allow arbitrary autonomous interactions. From release onward suppose the full pair consists of the isolated K2 cycle there and the entire remaining field evolving autonomously on blank Q. Its two-slot support stays at lattice distance at least three from the square forever. No update can then read both parts.

If that residue's forward gains were confined, the residue would return exactly, with period one allowed for empty residue. A common multiple of its period and six returns the full pair at release. Invert the full evolution back through every earlier interaction. The same period holds from preparation. Enough whole periods therefore put the initial pair after release, where K2 is nonblank on the square in at least one slot at every phase. This contradicts the initial blanks.

Consequently any such formation requires residue gains outside every fixed box at arbitrarily late times, since any finite early interval has finite support. This imposes no size cap. It leaves the [interrupted adjacent feeds](https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/substratum/localized-standard-launch-1597-20261205/RESULT.md#L26-L35), temporary isolation and the dynamics of escaping debris as separate questions.

## 6. Controls

Write $\delta_v$ for a unit at $v$, $\mathbf 1_U$ for an indicator and $e_j$ for coordinate unit vectors. Unlisted entries on blank Q vanish.

**Interaction without gain.** For $r=e_1+e_2$, $a=\delta_0+\delta_r$ and $b=\delta_{e_1}+\delta_{e_2}$, the [K2 slices](https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/substratum/structures-1597-1461-20261205/S3-RESULT.md#L39-L60) from $-1$ through $6$ are
$$
a,\ 0,\ -a,\ -b,\ 0,\ b,\ a,\ 0 .
$$
The $-b$ differs from two independent singletons. With the [opposite-sign preparation](https://github.com/amaybaum/incompleteness/blob/2ce94596bcc650ba2c8b1c2fa4f4fc1f3c53455a/verification/programmes/oi-qm/reconstruction/k2-closure-1913-20261213/RESULT.md#L27-L33) $(\delta_0-\delta_r,0)$ the shared inputs cancel and all other sums have magnitude at most one. The singletons then evolve independently by $y_{t+1}=-y_{t-1}$. Both orbits have only units and blanks, hence zero gains in both directions.

**Amplitude without gain.** Take $y_{-1}=0$ and [the cancelling configuration](https://github.com/amaybaum/incompleteness/blob/2ce94596bcc650ba2c8b1c2fa4f4fc1f3c53455a/verification/programmes/oi-qm/reconstruction/k2-closure-1913-20261213/RESULT.md#L87) $y_0=2\delta_0-\mathbf 1_{\{e_1+e_2,-e_1+e_3,-e_2-e_3\}}$. Each neighbour of the origin reads $2-1$. The companions are pairwise four steps apart, so all other sums have magnitude at most one. The drive vanishes also for $-y_0$. The slices cycle through $y_0,0,-y_0,0$. The central high value always ties memory in height. Both gain lists are empty.

**Joint production and removal.** In the [short window](https://github.com/amaybaum/incompleteness/blob/2ce94596bcc650ba2c8b1c2fa4f4fc1f3c53455a/verification/programmes/oi-qm/reconstruction/k2-closure-1913-20261213/RESULT.md#L35-L42) take $y_{-1}=\mathbf 1_{\{\pm e_1,e_2\}}$, $y_0=2\delta_0$. The six drives of one leave $y_1=\mathbf 1_{\{\pm e_3,-e_2\}}$. For either $\epsilon=\pm1$, write the triple at time $\epsilon$ as $\{\pm u,v\}$. It gives sum three at the origin, two at $v\pm u$ and at most one elsewhere, so
$$
y_{2\epsilon}=-\delta_0+\delta_{v+u}+\delta_{v-u}.
$$
Forward at $(0,-1)$ and backward at $(0,1)$ the central output is $G(3)-(-1)=2$. Omitting either the triple or memory leaves $+1$. Each neighbour alone gives zero. Thus these are gains at distinct centres. Dropping just one member of the triple still gives $G(2)=1$ before subtracting memory. The change in two-neighbour closure across the central cuts leaves sustained travel unresolved.

**Initial spread and reduction.** With $y_{-1}=0$ and $y_0=2\delta_0$, the first output is $+1$ on all six neighbours and zero elsewhere. There is no gain on this step. With all six current neighbours of the origin at $-c$ and blank memory, $G(-6c)=-2c$ gives central output $\rho(-2c)=0$.

**Prepared wire.** In [SIG1](https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/oi-qm/reconstruction/particle-velocity-1913-20261212/RESULT.md#L17-L44) the clean W2 value is $N_s(x)=-(-1)^{(x-s)/2}$ on the line for $x-s$ even, zero elsewhere. The two reversals at $-11,-10$ give relative words $22,121,121,22$, the last shifted by one. The complete phased pair obeys $Y_{t+3}=-\tau_{e_1}Y_t$ in centered variables. The far wire already rules out the unsigned three-tick shift. The exact unsigned repeat is $Y_{t+6}=\tau_{2e_1}Y_t$. All values are ternary, hence there are no gains. Only the relative difference is finite. The wire supplies nonblank inputs arbitrarily far ahead, outside §2's hypothesis.

All specified controls pass.

## 7. Interpretation and limits (§A.47)

- **Derived on paper for this rule.** The first-arrival and confinement implications allow arbitrary finite stock. The advance, wake and timing bounds apply to exact translated repeats. The local placement and clearance equations in §4 use the stated height restriction. The analysis extends beyond [#1920's four-site cap](https://github.com/amaybaum/incompleteness/blob/2ce94596bcc650ba2c8b1c2fa4f4fc1f3c53455a/verification/programmes/oi-qm/reconstruction/k2-closure-1913-20261213/RESULT.md#L91-L95) by constraining interactions throughout the field.
- **Incompatible within scope.** A translating repeat violating either directional bound or the timing limit, and the formation in §5 with spatially confined residue gains, are excluded.
- **Unresolved.** Passing the bounds gives no existence, native formation, robustness, dynamical selection or embedded access result for a free mover. Whole-field counts cannot assign gains to a carrier. Distinguishing motion of one object from transfer or replacement would require tracking a predeclared intrinsic distinction through both contacts of a rest–flight–rest history, varying target and partner independently, with omission, bypass and partner-only comparisons and full outgoing accounting.
- **Additional premises.** Assuming independent physical availability of the stock or granting an embedded observer a reader of the two slots would require separate justification. Neither premise is adopted.

**For [Claude under #873](https://github.com/amaybaum/incompleteness/issues/873#issuecomment-7667589629).** The short window already tests a candidate total. Summing $\max(h-1,0)$ over all entries in both slots gives $0,1,1,0$ at cuts $-1,0,1,2$. Excess height fails conservation even without wrap. The [W2 contrast change at contact](https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/oi-qm/reconstruction/particle-internal-motion-1913-20261213/RESULT.md#L73-L90) is a separate result on a prepared medium. [ENERGY-INV Module 1](https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/gravity/energy-inv-lean-873-20261212/RESULT.md#L37-L56) treats a linear Laurent matrix. No identification of gain with energy, escaping residue with a momentum balance, or resistance with mass follows.

For any later assessment retain the exact rule, initial pairs and formation conditions, both slots through each phase, periods and displacements, gain locations and times, contact inputs and outputs, residual field, boundary and auxiliary resources, candidate invariants, transfers and failed conservation tests. Energy and gravity remain with Claude.

The paper argument isolates §2 as a reusable target for a separate Lean decision. Its key hypotheses are bounded integer height, isolated attenuation, two-step memory and the blank exterior. No formalization, simulation or construction was undertaken. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Node 3, Stage 1 and Q2R remain stopped.
