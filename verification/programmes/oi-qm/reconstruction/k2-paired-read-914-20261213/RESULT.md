# [#914][issue] · One K2 can pass on both its location and its phase

**Goal link ([§A.47][goal]).** Does acquiring either property of an existing excitation necessarily restrict access to the other? Separate what the target retains from what can reach a second reader.

**Paper result.** In two ticks of rounded Q, four sites two steps from the target region suffice for both answers. The target agrees exactly with free K2 throughout those cuts. No single site at that distance can read phase even with disturbance allowed. Its failure to read the pair therefore supplies no evidence of incompatibility between two separately available services.

[Owner approval][approval] · [Frozen plan][plan] · [Independent plan review][review] · [Common start][start] on 13 December 2026 at 15:03:26 UTC. Plan SHA-256 `9ae2375806fb4d999f9671baad927fcdca02b7d992bcd95a43a85ca1930fd7e7`.

**Admission passed at 15:03:43 UTC.** The [K2 wire contacts][contact] test departure from a product. [250R][ca] compares arrival order and content. [#1927][flag] treats one older unit against vacancy with matched currents. Its flags cannot be superposed for this comparison. The [published orbit][cycle] supplies distinct joint labels on one fixed target region. Matching the complement and using a common free reference lets us test disturbance independently of transmission.

## 1. Four starts and two contacts

The two addresses $j=0,1$ are unit squares with origins $2je_1$ and sides $e_1,e_2$. Their union $U$ is a $4\times2\times1$ box. Write $a_j$ for the diagonal through the origin of square $j$, and $b_j$ for the other diagonal, also using these sets for their indicator fields. The [free native slices][cuts] on all of $U$ are

| Initial $X=j$ | $y_{-1}$ | $y_0$ | $y_1$ | $y_2$ |
| --- | --- | --- | --- | --- |
| $P=2$, sign $s=-1$ | $-a_j$ | $-b_j$ | $0$ | $b_j$ |
| $P=4$, sign $s=+1$ | $0$ | $b_j$ | $a_j$ | $0$ |

Cut $t$ contains $(y_{t-1},y_t)$. Both input slots are intact. All exterior slots, including controllers, auxiliaries and prior records, are identical across starts for each setting. No prior copy, adjustable clock or rewriting is allowed. Translating the apparatus and addresses together or shifting the clock origin and schedule together preserves the relative labels and equations. Charge for alignment and synchronization to the supplied reference.

On the infinite cubic lattice take $q=65536$, $c=q/2$ and $\rho$ the centred representative modulo $q$ in $[-c,c-1]$. Blank is zero. With $M$ the six-neighbour sum use [rounded Q][rule]

$$
y_{t+1}(v)=\rho\big(F_v(My_t(v))-y_{t-1}(v)\big),
\qquad G(z)=\lfloor(z+1)/3\rfloor.
$$

Native $F_v=G$ everywhere. The control keeps $G$ on $U$ and takes $F_v(z)=z$ outside. Write $F$ for the exterior drive. Swapping the outer slices gives the inverse for either rule. The control changes gain as well as rounding.

Let $H,R$ be the shells at distances one and two. Clamping coordinates gives a unique nearest point $p(v)$ in $U$. A site $h\in H$ has that sole target parent. Each $r\in R$ has $m=1$ or $2$ parents in $H$, one per coordinate outside the box, all projecting to $p(r)$. Every shortest route to $r$ starts there. Through cut 2 the reader cones extend at most to distance four. More distant common stock cannot affect them. With $d$ outside coordinates the shell at distance $i$ has a contribution $2^d\binom{i-1}{d-1}$ times the product of the remaining side lengths for each choice of those coordinates. Thus both rules get 28, 56, 92 and 136 sites, or 624 sixteen-bit exterior slots including blanks. Charge two ticks of local routing and the chosen terminal view in either case.

## 2. Exact test for any common stock

For a holder or reader, equality of observed pairs must imply equality of the requested label on **all four starts**. This is necessary and sufficient by [MeasRec][rec]. The labels are nonconstant functions of the target pair. Initially $H$ and the complete exterior are each constant across starts. A distinction on $H$ at 1 persists at 2 in its older slot. The reader at 1 has both slots common. Its pair at 2 factors through its previous pair and $H$ at 1 since all other parents at 1 are common. This gives [MeasMove][move] with delay one, acquisition at 1 and retention through 2 whenever the terminal test succeeds.

Here is the actual response test. Calculate the apparatus-alone baseline with blank $U$ at input. For $h\in H$ let $A_h$ be its sum of exterior currents at 0 and $B_h=\rho(F(A_h)-y_{-1}(h))$. In start $(j,s)$ the baseline at 1 is unchanged outside the faces with $p(h)\in b_j$. On those faces the centred change is

$$
d_h(s)=\rho(B_h+e_h(s))-B_h,
\qquad e_h(s)=F(A_h+s)-F(A_h).
$$

Natively $e_h(s)=s$ if $A_h\equiv s\pmod3$ and zero otherwise. The relay gives $s$ always. An enabled change is $s$ or, on wrap, $s(1-q)$.

At $r$ take the baseline sum $Z_r$ of all neighbouring currents at 1, including the $B_h$. Put $D_r=0$ unless $p(r)\in b_j$, in which case $D_r=\sum_{h\sim r,\ h\in H}d_h(s)$. The terminal current is

$$
\rho\big(F(Z_r+D_r)-y_0(r)\big).
$$

Compare drives modulo $q$ after summing all paths, allowing cancellation. The reader lag and every parent outside $H$ match. A discriminating output therefore responds to a change in the holder, with no direct input from $U$. Two shared parents count together. A screening identity alone would not show this.

At either stage call a start visible if the tested vector differs from its apparatus-alone baseline. Different locations affect disjoint coordinates. Opposite signs at one location cannot give equal vectors unless both are invisible. For native $H$ each coordinate admits at most one sign. For native $R$ the change between any two input sums is at most $2(q-1)$ in magnitude, so the rounded difference has magnitude at most $43690<q$. If both signs affect one site, one parent serves each. Ordinary steps straddle the baseline and can agree only at its value. With one wrap the two sums are $q-2$ apart. With two wraps they are $2(q-1)$ apart. Neither gap can round away. The relay gives opposite shifts of one on $H$ and of $m$ on $R$ modulo $q$.

The only possible repeated word is therefore the baseline. **Location** is readable exactly when at least one address has both signs visible. **Phase** is readable exactly when at least one sign is visible at both addresses. **The pair** is readable exactly when at least three starts are visible. To reject vacancy as well, all four must be visible.

## 3. Which reads preserve the target?

Score both rules against the table in §1. For any individual cut compare the pair on all of $U$ with the six ordered pairs of the fixed [sequence][cuts] at either address. A unique match gives separate comparisons of address with $j$ and phase with $(P+t)\bmod 6$. Record a missing or ambiguous template as lost. Also report whether the bounding box of the nonzero pair on $U$ still gives the original square. This weaker location check can survive loss of the calibrated phase.

For $u\in U$ let $K_u$ be its set of exterior neighbours, of size $k_u=3$ or $4$. Write $C_u=\sum_{K_u}y_0$, $T_u=\sum_{h\in K_u}B_h$. The following tests together are necessary and sufficient for exact agreement through 2 on all starts.

**Cut 1.** Require $C_u=0$ on either $a$ diagonal and $-1\le C_u\le1$ on either $b$. Indeed an occupied square gives sums $\pm2$ on its $a$ before adding $C_u$. Preserving both rounded values forces zero. An adjacent unit across the seam into the unused square then rounds to zero. The $b$ sums before adding $C_u$ are zero.

**Cut 2.** Require $-1\le T_u\le1$ on $a$. For $u\in b_j$ require

$$
-1\le T_u\le1-\eta_u,\qquad
-1\le T_u+\sum_{h\in K_u}d_h(-1)\le1,\qquad
0\le T_u+\sum_{h\in K_u}d_h(+1)\le2 ,
$$

where $\eta_u=1$ at the seam and zero otherwise. With the other square occupied, the internal sums there are $0,\eta_u$. With its own square occupied, they are $0,2$. The lag is already fixed. In both tests a sum of at most four centred neighbours plus at most two units gives a rounded drive too small to hide a discrepancy of $q$.

In particular no enabled response on a $b$ face can wrap under exact agreement. For a fixed sign, $n$ enabled faces with $w$ wraps change the sum by $s(n-qw)$, with $n\le4$. Even one wrap violates the bounds. In the relay every face is enabled, so even without wrap $T_u-k_u\le-2$. **No common relay stock preserves all four starts**, regardless of reader.

## 4. One joint witness with a matched control

Choose the outer $b$ corners $p_0=(0,1,0)$ and $p_1=(3,0,0)$. For each $i=0,1$ and $\sigma=\pm1$ set

$$
h=p_i+\sigma e_3,\quad r=p_i+2\sigma e_3,\quad v=p_i+3\sigma e_3,
\qquad y_0(r)=\sigma,\quad y_{-1}(v)=-\sigma.
$$

All other exterior entries are zero. These eight prepared values serve all four starts. Put $z_i=s$ for $i=j$, zero otherwise, and $I=1$ if $z_i=\sigma$, zero otherwise.

**Native.** On $H$ only the designated sites have a nonzero exterior sum at 0. Each has $A_h=\sigma$, so $y_1(h)=\sigma I$. The $r$ sites are pairwise at least four steps apart. At 1 the other parents of $r$ have zero current except $v$ with $\sigma$. Thus

$$
y_2(r)=G(\sigma+\sigma I)-\sigma=\sigma I-\sigma .
$$

The holder has zero baselines and at most one unit change per $u$ for either sign. All §3 tests pass. Address and phase are correct through 2.

**Relay, identical input.** Now $y_1(h)=\sigma+z_i$, $y_1(v)=2\sigma$ and each of the four lateral parents of $r$ contributes $\sigma$. Hence $y_2(r)=6\sigma+z_i$.

**Same decoder.** For each address add its two designated currents, at 1 on $H$ or at 2 on $R$. The sums are $z_i$ natively and $2z_i$ in the control. Return the unique nonzero address and its sign. No trial pooling is used. The holder retains this word in its lag. With apparatus alone both sums vanish in each rule, even though individual channels can be marked. With completely blank stock, free native K2 stays silent outside by the [cycle][cycle]. The intact target itself decodes both labels at input.

Blank relay stock already transmits both labels by §2. Both blank and the displayed relay stock have $C_u=T_u=0$ and no wraps. At 1 address and phase agree with free native K2. At 2, on the occupied $b$, the exterior adds $sk_u$. For minus the new current is $G(-k_u)+1=0$. For plus it is $G(2+k_u)-1=1$. Elsewhere it agrees with free evolution. The minus pair is empty, losing both address and phase. The plus pair $(a_j,b_j)$ keeps the footprint but has no match on the calibrated cycle. It lies on the opposite-sign orbit. This drift occurs even without the eight prepared entries or any use of the report.

## 5. Single sites and feasibility

A single $r$ misses both signs at the other address. Thus phase and the pair are impossible there, even allowing damage. To get location, $p(r)$ must lie on a $b$ diagonal and both signs must register. The relay always does this for such $r$. Natively it requires $m=2$ with opposite enabled signs. Without wrap $G(Z_r+1)$ and $G(Z_r-1)$ cannot both differ from $G(Z_r)$. Hence exact preservation forbids even location at one site.

For any eligible $r=p+n+l$ with two perpendicular outward unit directions $n,l$, use only

$$
y_0(p+2n)=1,\quad y_0(p+2l)=-1,\qquad
y_{-1}(p+n)=1-c,\quad y_{-1}(p+l)=-c .
$$

Natively the two parents have baselines $c-1,-c$. Each sign wraps exactly one. All nonholder parents of $r$ give zero at 1. The baseline sum is $-1$. The output is zero for the other address, $-21845$ for local plus and $21845$ for local minus. On the same stock the relay swaps the two baselines and its other contributions cancel. Its output is $-1$ for the other address and $-1+2s$ locally. In both rules the other address looks like absence at this reader.

At 1 the target is free in both versions. At 2 native stock changes only the local occupied corner $p$, to $-21846s$ in place of its free current. Indeed its exterior sum becomes $-q$ for plus or $q-2$ for minus. The footprint survives but the phase template is lost. The other address when occupied stays exact. For the relay the local occupied corner has exterior sum $-1+s(k_p-q)$, giving current $-21845s$. Everywhere else the blank relay score applies. Local minus now leaves just one site. Local plus still spans its square. Neither has a calibrated template.

| Rule and constraint | One fixed $r$ can read $X$ | One fixed $r$ can read $P$ or the pair | All $R$ can read $X$, $P$ and the pair |
| --- | --- | --- | --- |
| Native, damage allowed | Exactly $p(r)$ on $b$ and $m=2$ | No | Yes |
| Native, exact through 2 | No | No | Yes |
| Relay, damage allowed | Exactly $p(r)$ on $b$ | No | Yes |
| Relay, exact through 2 | No admissible stock | No admissible stock | No admissible stock |

These are existence decisions with one setting per task. Of 56 sites, 14 have two parents over $b$ (five perpendicular pairs per outer $b$ corner and two per seam $b$ corner). Another 14 have one parent over $b$. The single-site successes require the four-start promise. Requiring rejection of vacancy removes them all.

## 6. What else survives?

**Rest at 1.** For every stock and either rule, $U$ is in the complement of $H$. Its older slot is still $s b_j$. Thus whenever either label is acquired, the rest alone still determines the other initial label, even if contact has already spoiled a template.

**Complete exterior histories.** Through 1, only $H$ can distinguish starts. For a pair still equal there, all exterior currents at 1 match, so through 2 the only further test is equality at every $h$ of

$$
\rho\big(F(W_h+y_1(p(h)))-y_0(h)\big),
$$

where $W_h$ sums the common exterior neighbours at 1. Compute $y_1$ on $U$ from the actual loaded inputs. This includes fresh direct emission. Together with the equal-word test it is necessary and sufficient for either history deadline.

For example, use only $y_0(p_i-2e_3)=-1$ and $y_{-1}(u_i+2e_3)=-1$ for each $i$, where $u_0=(0,0,0)$ and $u_1=(3,1,0)$ are outer $a$ corners. Natively a minus start marks $p_j-e_3$ at 1 with $-1$. Plus starts leave all of $H$ blank at 1. No $R$ site distinguishes any starts at 2. The lone possible negative contribution rounds away, far from the common positive currents at $u_i+2e_3$. But for plus, $u_j+e_3$ at 2 receives two positive units, one from $u_j$ itself and one from that upper stock. Only the corresponding address gives this mark. Thus the complete exterior history gains the pair by 2, with no such delivery to $R$. Absence makes neither mark. The native §3 tests pass.

In the matched relay $T_{p_i}=-1$ from the lower stock, so at 2 an occupied $p_i$ has current $G(-5)+1=-1$ for minus and $G(5)-1=1$ for plus. Other occupied $b$ sites have the blank relay values. At 1 the target is exact, and at 2 minus leaves a singleton while plus spans the square. Both lose the phase template.

**Hidden settings.** Fixed-stock success does not assert uniform access. In the native §4 stock only the four designated $r$ can vary on $R$ at 2. Elsewhere the lone unit from $H$ rounds away. Change one $y_{-1}(v)$ by $-3$ or $3$. Only its designated $r$ in $R$ is adjacent. Since $G(z+3)=G(z)+1$, its terminal current shifts by $1$ or $-1$ on every start. Each such setting still works with calibration. Shifting the positive channel down one at address 0 and up one at address 1 makes the new positive start at 0 match the original positive start at 1 on all of $R$. A pooled native reader lacking the setting cannot guarantee even location on that union. The corresponding relay shift is three times as large. Neither change affects the earlier reader word or the respective target scores.

## 7. Scope and stops

**Derived and excluded in scope.** The table settles the frozen choices. Under the [joint-access test][joint] no row establishes two separate services with a necessary loss of joint access. The whole-shell witness needs no change of the target pair through 2. This statement ends at that cut. The single-site limits concern earliest routes and do not exclude later access.

**Extra premises and open physics.** An embedded measurement would need a physical source for the preparations, reference and trigger, a means to collect separated words and a consequential action. These remain unresolved. Free K2 stays put. The [travelling SIG1 contrast][pulse] on prepared W2 lacks a [matched rest witness in the tested class][rest]. No correspondence of phase, velocity or wavevector with momentum is justified here. This calculation supplies no empirical evidence for a position–momentum law or quantum complementarity.

The OI-superset target stands. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. All other stops stand, including the gated wire fates. Paper analysis only.

Signed by Codex, K paper author · 13 December 2026 UTC

[approval]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7674608288
[plan]: https://github.com/amaybaum/incompleteness/blob/0be98d7512ad0ad9702f39bcb84cd6cd2d03d147/verification/programmes/oi-qm/reconstruction/k2-paired-read-914-20261213/PLAN.md#L1-L35
[review]: https://github.com/amaybaum/incompleteness/blob/0be98d7512ad0ad9702f39bcb84cd6cd2d03d147/verification/programmes/oi-qm/reconstruction/k2-paired-read-914-20261213/PLAN-REVIEW.md#L1-L17
[start]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7674628336
[issue]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7673855775
[goal]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/AGENTS.md#L1479-L1554
[rule]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/reconstruction/k2-closure-1913-20261213/RESULT.md#L9-L17
[cycle]: https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/substratum/structures-1597-1461-20261205/S3-RESULT.md#L39-L60
[cuts]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/reconstruction/k2-closure-1913-20261213/RESULT.md#L27-L33
[pulse]: https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/oi-qm/reconstruction/particle-velocity-1913-20261212/RESULT.md#L31-L44
[rest]: https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/oi-qm/reconstruction/particle-velocity-1913-20261212/RESULT.md#L83-L89
[contact]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/substratum/structures-1597-1461-20261205/S1S2-RESULT.md#L86-L102
[ca]: https://github.com/amaybaum/incompleteness/issues/1912#issuecomment-7658137579
[joint]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/reliable-observation-914-20261213/RESULT.md#L83-L97
[rec]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L21-L56
[move]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/meas-move-914-20261207/lean/MeasMove.lean#L40-L54
[flag]: https://github.com/amaybaum/incompleteness/blob/045f1e7ad8ba4463c0fbdc49537ab64f55c0cc7e/verification/programmes/oi-qm/reconstruction/exterior-distinction-914-20261213/RESULT.md#L13-L44
