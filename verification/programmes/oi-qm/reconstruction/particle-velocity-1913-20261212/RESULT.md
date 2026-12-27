# #1913 · Rest and slow transport on one W2 wire

[Frozen Revision 1](PLAN-r1.md) · [Owner approval](https://github.com/amaybaum/incompleteness/issues/1913#issuecomment-7660526705)

**Goal link (§A.47).** On one prepared wire, does a bounded resting defect share the local contrast and update activity of the known slow pulse? If so, can contact launch a matching structure carrying a distinction from the resting target?

**Paper result.** Of 40 preparations, 12 rest, two travel at $+1/3$ site per tick and 26 leave the allowed range. Both diagnostic controls pass. On every resting cycle the rounded drive agrees with the clean wire at every site. Along the pulse it differs at a mean of $4/3$ sites per tick. **No resting input matches the pulse in this comparison.** The plan therefore stops before contact. The existence of both speeds on the wire leaves a change of speed within one species open.

## 1. One digit per site represents the ordered pair

Use the infinite cubic lattice and [UNIV-1 §3](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md#L266). Center Q modulo $2^{16}$ at $c=2^{15}$. With $G(u)=\lfloor(u+1)/3\rfloor$ the centered rule here is
$$
y_{t+1}(i)=G\Big(\sum_{j\sim i}y_t(j)\Big)-y_{t-1}(i).
$$
Indeed $G(6c+u)=2c+G(u)$. Subtraction leaves a single $c$, with no wrap even at the first exit below. While both slices are ternary on the $x$-axis and zero off it, any exterior site has at most one nonzero neighbour. Its drive and next value vanish. On the line our preparations allow a nonzero entry at time $s$ only for $x-s$ even. This persists since an update outside that parity uses zero neighbour values and a zero older value.

Write $N^t=(N_{t-1},N_t)$ for the clean W2 pair. At zero the older odd and current even sites have $P[(x+1)\bmod 4]$ with $P=(-1,-1,1,1)$. Equivalently
$$
N_s(x)=-(-1)^{(x-s)/2}\quad (x-s\text{ even}),
$$
and all remaining entries vanish. The neighbours cancel on the line, so the active sign reverses every two ticks. For translation $\tau_h$ by $h$ sites to the right, $N^t=\tau_t N^0$ and $\tau_2N^0=-N^0$. The least unshifted period is four.

At cut $t$ each site on the line has one designated slot $s\in\{t-1,t\}$ with $N_s(x)\ne0$. Set $y_s(x)=(1-d_x)N_s(x)$. Digits $0,1,2$ mean unchanged, erased and reversed. The other slot is zero. Nonzero digits are exactly the union of differences on the two slices. Count them for support and count the sites from the first through the last, including gaps, for span.

For an older designated slot at $x$, put $b=N_{t-1}(x)$. The left and right current reference values are $-b,b$. The actual sum is $b(d_{x-1}-d_{x+1})$ and the new reference value is $-b$. Oddness of $G$ gives
$$
d'_x=d_x+G(d_{x-1}-d_{x+1}).
$$
Current digits carry over unchanged as older digits. Thus each older digit gains one for neighbour pair $20$, loses one for $02$ and otherwise stays fixed. The number of such updates is exactly $H$, the number of sites whose current rounded drive differs from W2. The counts $E,F$ are the numbers of digits $1,2$. Outside the existing differences and their neighbours every digit stays zero, so the reduction covers the infinite pair.

## 2. Free pulse and phase checks

Take [UNIV-2 K0](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/programmes/oi-qm/reconstruction/univ-2-20261120/RESULT.md#L87) in the [SIG1 orientation](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/programmes/oi-qm/reconstruction/univ-2-20261120/checks/univ2_checks.py#L189). Reverse the two active $+1$ entries at $a=-11$ and $a+1=-10$. Write $O_j(w)$ or $C_j(w)$ for a digit string starting at $a+j$ with its first digit older or current. Omit $j=0$. Unwritten digits are zero.

| Cut | Pair relative to W2 | $(E,F,H)$ | Span |
|---|---|---|---|
| 0 | $O(22)$ | $(0,2,2)$ | 2 |
| 1 | $C(121)$ | $(2,1,0)$ | 3 |
| 2 | $O(121)$ | $(2,1,2)$ | 3 |
| 3 | $O_1(22)$ | $(0,2,2)$ | 2 |

The current central reversal first subtracts one at $a$ and adds one at $a+2$. The two current erasures then drive nothing. The central reversal acts a second time, restoring $a$ and completing the reversal at $a+2$. Every site outside the displayed differences is in the same phase as clean W2, including the wake.

Write $Y^t=(y_{t-1},y_t)$. The digits shift by one while $N^3=-\tau_1 N^0$. Hence $Y^3=-\tau_1Y^0$. The unsigned three-tick claim fails already in the far background for shift one, the only shift compatible with the defect support. The update commutes with translation and centered sign reversal here. Repeating the three cuts therefore gives $Y^{t+3}=-\tau_1Y^t$ and $Y^{t+6}=\tau_2Y^t$ for every $t\ge0$. Support sizes repeat as $2,3,3$, so a translating period must be divisible by three. Six is the least unsigned one. This proves exact free transport on the line independently of the K0b ring. Its speed is below the radius-one causal bound of one site per tick.

## 3. All resting candidates and first exits

At each anchor $a=0,1,2,3$ the first digit is $1$ or $2$. A second such digit is optional at offset one or two. These give $4(2+2\cdot 4)=40$ inputs. Translation by four preserves W2. Translation by two followed by centered sign reversal also preserves both slots of W2 and commutes with the rule through every admitted cut. This identifies the cases two anchors apart. At zero even anchors start current and odd ones older.

- **Rest.** The words $1,11,101$ have no reversal. Every drive agrees with W2 forever, so every digit persists. Their spans are respectively $1,2,3$. All 12 pairs first return unshifted at four ticks and hence also at eight and twelve. Fixed nonempty finite support forces shift zero, and the far background requires a multiple of four.
- **Travel.** The two odd-anchor $22$ words follow §2. Anchor one is SIG1 translated by twelve. At ticks four and eight the words are $C_1(121)$ and $O_2(121)$, and at twelve the word is $O_4(22)$. None returns unshifted.
- **Exit.** The table gives all remaining cases. Each row starts when a reversal is current. If the initial orientation differs, prepend one unchanged digit string with $H=0$ and the opposite slot assignment. The even-anchor $22$ row applies only to its shown orientation. The exit ticks include any initial wait.

| Successive cuts through first exit | $H$ in order | Exit tick even / odd | Limit exceeded | Peak span before / through exit |
|---|---|---|---|---|
| $C(2)\to C_{-1}(X21)$ | 2, 5 | 1 / 2 | ternary | 1 / 3 |
| $O(12)\to O_1(21)\to C_1(21)\to C(X22)$ | 2, 0, 2, 6 | 4 / 3 | ternary | 2 / 3 |
| $C(21)\to C_{-1}(X22)$ | 2, 6 | 1 / 2 | ternary | 2 / 3 |
| $C(22)\to C_{-1}(X2Z)$ | 2, 10 | 1 / — | ternary | 2 / 3 |
| $C(102)\to O(1021)\to C(1021)\to O(1022)\to C(10121)$ | 1, 0, 1, 2, 0 | 4 / 5 | support | 4 / 5 |
| $C(201)\to C_{-1}(X201)$ | 1, 4 | 1 / 2 | ternary | 3 / 4 |
| $C(202)\to C_{-1}(X2021)$ | 2, 4 | 1 / 2 | both | 3 / 5 |

Here $X=-1$ and $Z=3$ are digits giving $2N_s(x)$ and $-2N_s(x)$, respectively. They breach the ternary bound. A support breach means more than three nonzero digits. In particular $1021$ spans four with only three differences. Its left erasure keeps the intervening digit at zero while the rightmost digit grows. Once that digit is a current reversal, it changes the preceding $2$ to $1$ and the following $0$ to $1$, giving four differences.

The terminal $H$ entries count drives at the exit cut without advancing it. On the line count adjacent **current** digits two sites apart differing by at least two, including the bordering zeros. Add four transverse sites per current $X$ or $Z$. For instance the current digits in $X2Z$ with borders are $0,X,Z,0$, giving two axial and eight transverse drives. Only exact erasures and reversals count toward $E,F$.

Thus 18 inputs breach only the ternary bound, four only the support bound and four both. Twelve ticks cover a common multiple of the four- and six-tick cycles. No input reaches the cap undecided. No conclusion follows here about subsequent evolution after an exit.

## 4. Does the diagnostic discriminate?

**Controls.** Clean W2 gives $(0,0,0)$ throughout. At $a=0$ a single erasure and single reversal both have support $\{0\}$. Erasure gives zero drive everywhere. Reversal gives drive $+1$ at $-1,+1$, so $H$ differs already at cut zero. At independently certified drift zero, $1$ and $11$ have distinct constant diagnostic words. Both required checks pass. Translating the whole medium and defect preserves counts by relabelling sites. Changing the time origin rotates a cycle, preserving its means and primitive word up to rotation.

| Preparation | Least unsigned repeat (ticks, shift) | Peak span | Means of $(E+2F,H)$ | Primitive word of $(E,F,H)$ |
|---|---|---|---|---|
| $1$ | $(4,0)$ | 1 | $(1,0)$ | $(1,0,0)$ |
| $11$ | $(4,0)$ | 2 | $(2,0)$ | $(2,0,0)$ |
| $101$ | $(4,0)$ | 3 | $(2,0)$ | $(2,0,0)$ |
| SIG1 | $(6,+2)$ | 3 | $(4,4/3)$ | $(0,2,2),(2,1,0),(2,1,2)$ |

There is no mean-only alias to SIG1 and no cyclic match. The equal peak span of $101$ and SIG1 hides a difference in activity. Conversely $11$ and $101$ agree even in the primitive diagnostic despite their different extents. The controls show variation at fixed support and at fixed drift. They confer no complete species test or conservation law across a change of velocity.

## 5. Scope and physical attribution

**Derived on the prepared medium.** The four-tick rest period comes from W2. The resting contrast itself is constant. The pulse has three phases of relative activity and needs six ticks for exact unsigned translation. These statements concern a localized difference against a supplied infinite line. The [linear support obstruction](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/audits/foundations/oi-string-bridge-1556-20261125/REPORT-r3.md#L103) concerns a different rule and finite pairs. The unit-speed 250R family of [#1916](https://github.com/amaybaum/incompleteness/blob/6dc973537442c00805bd4254f6f47b9d2803e1de/verification/programmes/oi-qm/reconstruction/particle-scale-1913-20261212/RESULT.md#L1) supplies no cross-rule species identification.

**Scoped obstruction.** The frozen edits, confinement and diagnostic exclude a resting counterpart to this pulse within the stated envelope. There was no eligible target for a contact test. Launch, transfer of a target distinction, replacement, survival of an individual and any record left in a scatterer remain untested. Other preparations and other signatures remain open.

**Physical bridge unresolved.** The line, its phase and the initial defects are supplied. The [W2 inlet](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/programmes/oi-qm/reconstruction/native-producer-capture-marker-914-20261202/1-NATIVE-PRODUCER-RESULT.md#L43) leaves independent formation open. Recurrence permits these prepared motions without selecting either preparation. Computing the counts uses a reference phase and both slots. Under [#1914](https://github.com/amaybaum/incompleteness/blob/04fe847b3ec168007e7a5ced3e1e11512ae6632d/verification/programmes/oi-qm/reconstruction/particle-identity-1913-20261212/RESULT.md#L1), an embedded acquisition claim would require a sourced trigger and reader, control of prior holdings and an accessible record separated from preparation residue. None is furnished here.

Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Node 3, Stage 1 and Q2R remain stopped. No new physical premise, energy, mass or dispersion assumption enters. Lean remains deferred for this model-specific paper comparison.
