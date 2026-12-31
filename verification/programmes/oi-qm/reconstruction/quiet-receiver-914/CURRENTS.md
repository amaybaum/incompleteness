# Agreement of every current off the two holders

**Goal link (§A.47).** For [#914][issue], could checking every current at the read certify that the retained mark is the only distinction within reach? This is the stronger attainment check in the [local comparison](RESULT.md). The stock below is a finite pair of slices for each sign. It supplies no release procedure.

**Yes to matching the currents, no to certification.** The three states below agree with vacancy on every current outside the holders and on all the other slots of $P(12)$. Each sign still has a different lag within $P(13)$. The proof uses the bottom of the centred alphabet. In particular the negative of the stored value $-32768$ reduces back to $-32768$. Treating the two signs by negating the entire field would miss this.

## Specifying the states

Use the [vacancy geometry, clock and rule][empty] and the following names in either channel.

$$
T=R+z,\quad U=S+z,\quad
C=B+u,\quad E=B-u,\quad F=B-v,\quad
I=H-u,\quad J=H-v,\quad Z=H-z .
$$

The six neighbours of $A$ are $B,S,X=H+v,V=A+u,N=A-u,M=A+v$. Write $O=A+2u$. The two channels share $N$ and $M$.

For either present sign $x$, use coordinates in the axes of channel $x$, with $H=(2,0,1)$ there. A prime denotes the opposite channel, thus $H'=(0,2,1)$. In particular, when $x=-1$ exchange the first two coordinates to return to the original frame. In formulas with one parameter put $k=0$ for $x=+1$, $k=1$ for $x=-1$. Keep the actual vacancy as the third state.

Take $y_9$ equal to vacancy except for $H_9=x$. Thus its only other nonzero values are $x$ on $R,U$ and $-x$ on $R',U'$. Use the following **entire** $y_8$, zero off the table. There is only one entry for each shared site.

| Site in the axes of channel x | x = +1 | x = −1 |
|---|---:|---:|
| (3,0,1) | −1 | −1 |
| (0,3,1) | −1 | 1 |
| (4,0,2) | −32767 | −32767 |
| (3,−1,2) | −32768 | −32768 |
| (2,−2,2) | −32768 | −32768 |
| (1,−1,2) | −32767 | −32767 |
| (0,0,2) | 0 | −3 |
| (3,0,3) | −32762 | −32764 |
| (1,0,3) | 32767 | 32767 |
| (2,−1,3) | −5 | −3 |
| (5,1,2) | 32767 | 32767 |
| (4,1,3) | 32762 | 32764 |
| (1,1,4) | −32767 | −32767 |
| (2,1,5) | 32767 | 32767 |
| (1,2,5) | 32767 | 32767 |
| (1,−1,0) | 16384 | 16384 |
| (4,−1,1) | −32760 | −32766 |
| (2,0,−2) | −32763 | −32766 |
| (−1,1,2) | 0 | 6 |
| (−2,2,2) | 0 | −9 |
| (−1,1,0) | 0 | −3 |
| (−3,2,1) | 0 | 12 |
| (0,2,−2) | 0 | 6 |

Every listed site has distance at least three from **both** actuators. The cut has 22 occupied 16-bit slots for the positive sign and 28 for the negative. The extra lags five steps out control the earlier history. Nothing is clamped at any boundary. The two slices determine the complete original histories by the recurrence, including all unused fields. All nonzero entries have even coordinate sum plus time. This parity is preserved forwards, backwards and under the edits below.

## The cancellation

The construction uses one side current at 7 whose representative differs from its unreduced value by a whole modulus. Large individual sides then cancel in the bridge sum. At 10 some lags return through the lower endpoint. This makes cancellation at the later bridge possible even after erasing its first response. The opposite channel and the other parents of the actuators must work on those same slices.

Use subscripts for times. Write $s_t$ for the ordinary sum of the six face currents, $G(s)=\lfloor(s+1)/3\rfloor$ and $\rho$ for reduction modulo 65536 into $[-32768,32767]$. On the original histories use

$$
y_7=\rho(G(s_8)-y_9),\qquad y_6=\rho(G(s_7)-y_8).
$$

For the forward check take **any** donor at 9. Write $(h,h')$ for the resulting holder currents in this frame, one of $(0,0),(x,0),(0,-x)$. Their lags are zero. The current at 10 is the reduced negative of the table everywhere except that $S,T$ have $x$, $S',T'$ have $-x$, and the bridges have $(b,b')=(h,h')$. Indeed the only nonzero drives from slice 9 are the doubled inputs on the squares and the matching holder and $R$ at a bridge. Cross-channel shared exterior inputs cancel. Include the separate bridge erasure on the original sign by taking $(h,h')=(x,0)$ and replacing $(b,b')$ with $(0,0)$, with zero bridge lags. At 11 subtract the actual donor slice 9 from the drive.

Here are all the large side contributions at distance two, together with the matching terms on the other channel. In the two columns for sums a slash gives values for signs +1 and −1 in that order. The last sum column omits the indicated bridge term, which is added **before** taking $G$. At these sites $y_9$ vanishes.

| Site | Sum at 8 | Current at 7 | Sum at 10 before bridge term | Term | Current at 11 |
|---|---|---:|---|---|---:|
| C | −98298 / −98300 | −32766 − k | 32762 / 32764 | b | 10921 |
| E | −3k | −k | 3k | b | k |
| F | −98308 / −98306 | 32767 | −32764 / −32766 | b | −10921 − k |
| O | 32762 / 32764 | 10921 | −32762 / −32764 | 0 | −10921 |
| C′ | −x | 0 | x | b′ | 0 |
| E′ | 3k | k | −3k | b′ | −k |
| F′ | −3k | −k | 3k | b′ | k |
| O′ | 0 | 0 | 0 | 0 | 0 |

For example at $F$ the three lower lags $-32768,-32768,-32767$ and the input $-5$ or $-3$ give $G=-32769$ and hence $32767$ at 7. At 10 only the latter two change sign, giving the displayed sums before $b$. At $C$ the inputs at 8 are $-32767,-32768,-1$, the value at $(3,0,3)$ and two zeros. At $O$ the values at $(4,0,2)$ and $(5,1,2)$ cancel. At $E,E'$ the shared term at $(0,0,2)$ enters both. Adding $b\in\{0,x\}$ or $b'\in\{0,-x\}$ leaves each displayed bin intact on its respective sign.

The remaining currents needed through distance two from either actuator are as follows.

| Site | Original current at 7 | Current at 11 with any allowed edit |
|---|---|---|
| H, H′ | −x, 0 | $G(1+b)-h$, $-h'$ |
| R, U | −x, −x | 0, 0 |
| R′, U′ | x, x | 0, 0 |
| A, A′ | 0, 0 | b, b′ |
| All other sites at distance two from either A outside these two tables | 0 | 0 |

To verify the zero entries, the three extra inputs at $R$ sum to zero at 8 and again at 10. The two clock neighbours $S,T$ supply $2x$ at 10. Adding $b$ still gives drive $x$, cancelling the lag. The primed inputs give drive $-x$. At each $U$ the extra lags at heights four and five cancel. The other sites see sums of magnitude at most one at 8 and 10.

* At $S+u$ use $(3,0,3)$ and $(4,1,3)$. At $S-u$ use $(1,0,3)$ and $(1,1,4)$. At $S+v$ there are no extra terms. The last two sites are shared. The remaining primed outer site has just its single clock contact at 10.
* At $X+u$ and its primed counterpart only a detector contributes, of magnitude one. At $X-u,X+v,X-z$ and their reflections all sums vanish.
* At $V+v$, $A+2v$ and their reflections all sums vanish. Together with the two tables these exhaust the neighbours of $B,S,X,V,N,M$ and their reflections. Sites at distance one have zero currents at 7 and 11 by parity.

At $H$ the detector alone at 8 gives zero drive. At 10 it has current 1 and there can also be $b$, accounting for the possible nonzero drive at 11. In particular the positive donor on the positive remainder gives $H_{11}=0$. A presumed free continuation after the read would give the wrong value.

## Closing the earlier equations

At $B$ the side sum $C_7+E_7+F_7=x$ reduces the sum with $H_7,R_7$ to $-x$. At $B'$ the sides cancel and only $R'_7=x$ remains. Hence both bridge currents at 6 are zero. Both are also zero at 7, 8 and 9, as are both actuators from 6 through 9. The square contacts $S,S'$ see sums $-2x,2x$ at 7. At $T$ the inputs beyond $R,U$ in directions $+u,-u,-v,+z$ give $-10921,0,-2+k,10922$. At $T'$ the corresponding four give $0,-10922,0,10922$. Thus $S_6=T_6=-x$ and $S'_6=T'_6=x$. The other two corners per square at 6 are zero by parity. All square pairs over 7–9 match vacancy.

For the inward check, the following are the six currents at 7 in order $+u,-u,+v,-v,+z,-z$ for each channel's **own** axes. The column names refer to the unprimed axes on unprimed rows and the reflected axes on primed rows.

| Site | +u | −u | +v | −v | +z | −z |
|---|---:|---:|---:|---:|---:|---:|
| I | −x | −k | 0 | −5461 | −k | 5461 |
| J | −21843 − 2k | −5461 | −x | −10923 | 32767 | 5461 |
| Z | 0 | 5461 | 0 | 5461 | −x | −10921 − k |
| I′ | 0 | −k | 0 | k | k | −k |
| J′ | 0 | k | 0 | k | −k | −k |
| Z′ | 0 | −k | 0 | −k | 0 | 2k |

For instance the $+u$ input at $J$ comes from the sum of $-32768,-1$ and the entry at $(4,-1,1)$. Its $-u$ input comes from $-32767+16384$. The two inward triples have zero lags at 8 and all six row sums have magnitude at most one. This gives blank slice 6 there. Slice 7 vanishes by parity, and 8 and 9 are blank by specification. At each holder the currents at 6 and 8 vanish and the drives at 7 and 8 are zero. This verifies the original prefix, with both slots at every tested cut. The diagnostic edits retain that prefix up to the replacement.

## Closing the later equations

The three side currents at each bridge sum to zero at 11 for every donor and the bridge erasures. The remaining sum at $B$ and at $X$ is $G(1+b)-h+b$, of magnitude at most one, and the analogous primed sum is $-h'+b'$. At $V$ the terms $C,O$ cancel, and at $N$ the terms $E,E'$ cancel. The two shared sites $N,M$ receive at most one nonzero actuator current. At $S$ there is at most the actuator unit. Thus the six inputs to each actuator at 12 in order $B,S,X,V,N,M$ are

$$
(-b,-x,0,0,0,0),\qquad (-b',x,0,0,0,0).
$$

Bridge currents at 11 and 13 vanish by parity. The actuator currents at 12 vanish by parity and at 13 are $-2b,-2b'$ after subtracting their own lags. These are the same complete starts and local controls as in the [donor and route check](RESULT.md). On the vacancy remainder the same equations apply with the vacancy field in place of the lag table, as proved there.

The large cancellations are legal for the supplied alphabet. No robustness to variation, common source, physical control over the lags, reset or empirical support is inferred. This is a paper witness, subject to independent review. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved.

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[empty]: https://github.com/amaybaum/incompleteness/blob/c855230cb71d62219f37a3af28425e8c0ef80b91/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/VACANCY.md#L16-L51

Signed by Codex · quiet_author · scientific author · 2026-12-15 14:17:01 UTC
