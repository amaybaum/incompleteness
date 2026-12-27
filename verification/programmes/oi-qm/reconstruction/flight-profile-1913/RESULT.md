# #1913 F5 · A front obstruction to a three-tick flight on blank Q

[Frozen plan](PLAN.md) · [Plan review](PLAN-REVIEW.md) · [Admission](ADMISSION.md) · [Owner decision](https://github.com/amaybaum/incompleteness/issues/1913#issuecomment-7723783891)

**Goal link (§A.47).** Can a finite pattern advance one site every three ticks through local interaction alone, restoring blank space behind it? This tests one candidate for carrying a physical record.

**Scoped impossibility on paper.** On centered rounded Q, no nonblank finite pair on a blank background can satisfy $Y_{t+3}=\tau_{e_1}Y_t$ with all magnitudes at most four and transverse support in a fixed $4\times4$ square. The planned nine-tick limit on occupation of each axial plane can be dropped. A first arrival would force a later value of magnitude four. The next required signed sum is at least 17, while the transverse edge limits it to 15.

## 1. Reduction in both directions

On $\mathbb Z^3$ write $i=(x,r)$ with $r\in\mathbb Z^2$, $Y_t=(y_{t-1},y_t)$ and $(\tau_{e_1}y)(x,r)=y(x-1,r)$. Use the [six-face update][gain], with $\rho$ reduction modulo $65536$ into $[-32768,32767]$ and blank zero.

$$
y_{t+1}(i)=\rho\left(G\left(\sum_{j\sim i}y_t(j)\right)-y_{t-1}(i)\right),
\qquad G(s)=\left\lfloor(s+1)/3\right\rfloor .
$$

Exchanging $y_{t-1}$ and $y_{t+1}$ recovers the older value by the same modular subtraction. Each step in either direction has support within the two input supports and the face neighbours of the middle slice. Finite cuts stay finite. The update commutes with translation, so one equality of complete pairs implies the equality at every integer time by forward and inverse iteration. Bounds imposed over the repeat extend to all times by the same translation.

Set $a_{n,r}=y_n(0,r)$. Iteration in both directions gives

$$
y_t(x,r)=a_{t-3x,r}.
$$

For $s=0,1,2$ and every integer $k$, $a_{s+3k,r}=y_s(-k,r)$. Thus the profile is finite since the three slices are finite. It is nonempty since its vanishing would force every slice blank. Translate time so the first occupied slice on plane zero is at $n=0$. Translate the transverse coordinates into $B=\{0,1,2,3\}^2$. On plane $x$ the occupied times are those of plane zero shifted by $3x$. The planned nine consecutive ticks therefore give 144 integer entries on $[0,8]\times B$, each in $[-4,4]$, zero elsewhere, with some $a_{0,r}\ne0$. Holes are allowed.

Conversely any such profile defines finite slices by this formula. For fixed $t$, each $n$ gives at most one integer $x=(t-n)/3$, at most three axial positions in total per slice. Both slots translate since for $s=t-1,t$ one has $s+3-3x=s-3(x-1)$. The nonzero at time zero gives a nonblank pair. It remains to enforce the update.

At $n=t-3x$ the neighbour sum is $S=a_{n-3,r}+a_{n+3,r}+T a_n(r)$, where $T a_n(r)$ sums the four transverse face neighbours at index $n$. The memory and output are $m=a_{n-1,r}$ and $z=a_{n+1,r}$. Here $|S|\le24$, $|G(S)|\le8$ and $|G(S)-m|\le12$, so reduction acts trivially. For integer inputs $G(S)=m+z$ exactly when $3(m+z)\le S+1<3(m+z)+3$. Equivalently the necessary and sufficient rows are

$$
R(n,r)\qquad
\left|a_{n-3,r}+a_{n+3,r}+T a_n(r)-3(a_{n-1,r}+a_{n+1,r})\right|\le1 .
$$

Every $(n,r)$ occurs at $x=0$. The 540 rows on $-3\le n\le11$, $r\in\{-1,0,1,2,3,4\}^2$ suffice. Beyond either range every term vanishes. This includes empty centres, the transverse exterior and updates across all phase boundaries. Both spacetime parities $t+x+r_1+r_2\equiv n+r_1+r_2\pmod 2$ remain present.

## 2. Contradiction for every root

For an edge site $b\in B$ (including corners), step one site outward along a boundary normal to $c\notin B$. Only $b$ among the four transverse neighbours of $c$ lies in $B$. The axial and temporal entries at $c$ vanish. Hence $R(n,c)$ forces $|a_{n,b}|\le1$. Use this at $n=2,3$.

Rows $-3,-2$ give $|a_{0,r}|,|a_{1,r}|\le1$ everywhere. Let $q$ be the lexicographically first nonzero position at index zero and put $\sigma=a_{0,q}\in\{-1,1\}$. The following inequalities hold for each sign individually. Row $-1$ at $q$ gives

$$
|a_{2,q}-3\sigma|\le1,\qquad \sigma a_{2,q}\ge2 .
$$

This rules out every edge position. For an interior $q$, row 1 gives

$$
8\le 3(1+\sigma a_{2,q})-1
\le \sigma\big(a_{4,q}+T a_1(q)\big)
\le 4+4=8 .
$$

Equality forces $a_{2,q}=2\sigma$ and $a_{4,q}=4\sigma$. Row 3 now gives

$$
17=3(2+4)-1
\le \sigma\big(a_{0,q}+a_{6,q}+T a_3(q)\big)
\le 1+4+2\cdot1+2\cdot4=15 ,
$$

impossible. Each interior position has two edge neighbours and two interior neighbours, which gives the last bound. This covers $12\cdot2$ edge roots and $4\cdot2$ interior roots regardless of the other entries. There is no symmetry quotient, gain pruning or enumeration.

## 3. Removing the duration limit

Keep only the 324 rows with $-3\le n\le5$ in the same transverse range. For any longer normalized profile the restriction to indices $0,\ldots,8$ keeps the first nonzero entry and every term of these rows unchanged. Negative indices were blank and the largest index used is $5+3=8$. This is a necessary projection. It need not satisfy the discarded rows.

The same proof uses the exterior rows at 2 and 3, the bounds at $-3,-2$, then rows $-1,1,3$ at $q$. Thus the 24 edge and eight interior roots all fail again, using no entries later than index 6. Finiteness of the three phase slices in §1 already implies finite duration on each plane, so no uniform duration bound is needed. This argument uses no second search.

## 4. Controls

[profile.py](profile.py) checks the [specified controls][controls]. Its sparse modular step visits both supports and every face neighbour of the current support. Outside this set the memory and all neighbours vanish. The two windows below are checked in full, forward and backward.

- **Spread and reduction.** From blank memory a lone $\pm2$ gives exactly six units of that sign. With six neighbours at $-32768$, $G(-196608)=-65536$ reduces to zero at the origin.
- **Transient gain.** Use [the short window][window] with $y_0=2\delta_0$. At times $-1,+1$ put units on $\{\pm e_1,e_2\}$ and $\{\pm e_3,-e_2\}$ respectively. For either triple $\{\pm u,v\}$ the slice one tick farther from zero is $-\delta_0+\delta_{v+u}+\delta_{v-u}$. At the origin the gain forward at $-1$ and backward at $+1$ is $G(3)-(-1)=2$. The memory has height one and each neighbour alone gives zero. Omitting memory or the whole triple gives one. Omitting any single member still gives two. This window establishes only transient interaction.
- **Full pair.** For $A=\delta_0+\delta_{e_1+e_2}$ and $B'=\delta_{e_1}+\delta_{e_2}$ the K2 slices at $-1,\ldots,6$ are $A,0,-A,-B',0,B',A,0$. The pair returns at six. At three the newer slot matches the shifted blank but $-B'\ne\tau_{e_1}A$.
- **Documented background control.** [SIG1][wire] shifts the difference word $22$ through $121,121$ to $22$ one site ahead. Its infinite W2 background gives $Y_{t+3}=-\tau_{e_1}Y_t$. The far wire violates the unsigned shift and the pair lacks finite support.
- **Admissibility and evidence.** Blank satisfies the homogeneous rows but has no first nonzero entry. For $|v-3u|\le1$, $u=1$, the toy checker rejects a proposed exclusion starting by deleting feasible endpoint 4. It accepts witness 2 on $[0,4]$ and deletion of 0 then 1 to exhaust $[0,1]$. No class certificate depends on this checker.

## 5. Reproduction and counts

The paper proof covers all 32 roots in each argument. There were zero search nodes, splits or class deletions. No witness exists in scope, so witness-specific removals do not apply. For the controls use Bash on Linux from this directory with CPU 0 available.

```bash
ulimit -v 524288 -f 32768 -c 0
TIMEFORMAT='elapsed_s=%3R user_s=%3U system_s=%3S'
time taskset -c 0 timeout --kill-after=1s 5s python3 -IB profile.py
```

Expected standard output follows. Timing and Linux peak memory go to standard error.

```text
spread +2 and -2 to six signed units each, wrap at origin 0
transient forward and reverse gains 2, omit memory/triple/one unit 1/1/2
K2 return at 6, unit shift at 3 rejected by older slot
blank profile rejected
toy false deletion 4 rejected, witness 2 on [0,4], excluded [0,1]
```

Source SHA-256 before and after the run was `7f455c0f442e445bf8e7fced796ae2c92cdf5eff8c5b5ef34ac8411d707a094c`. One serial standard-library run at 2026-12-15 04:47:21 UTC on Python 3.12.14 exited zero. Elapsed time was 0.044 s including launch, 0.003633 s on the script clock. Process CPU was 0.021855 s and peak RSS 7,168 KiB. No retries or author replay. The program creates no files. Author logs and hashes occupy under 8 KiB of payload. Charge 10 s conservatively against the author's 30 s including setup and diagnostics. Independent verification is separate.

## 6. Meaning and limits (§A.47)

This is a mathematical incompatibility in the stated class. It arises at the front before a longer wake can help. [#1923][gain] gives necessary gain and clearance conditions. Here the first arrival, interior update and edge drive cannot all agree. Other translating periods, larger transverse extent and higher amplitudes remain open under this test. Native formation from independent stock, persistence through interactions, species identity, robustness, selection, readout, Bell correlations and history orthogonality remain unresolved. There is no identification of mass or energy. No new physical premise is adopted under §A.29. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Claude remains suspended.

Codex · F5 scientific author · 2026-12-15. [Independent result review](RESULT-REVIEW.md) is required for both the bounded and duration-independent conclusions. Scientific acceptance and preservation remain separate decisions.

[gain]: https://github.com/amaybaum/incompleteness/blob/08c603a255b955ca6df581d39802660f71a648aa/verification/programmes/oi-qm/reconstruction/propagation-gain-1913-20261213/RESULT.md#L13-L113
[controls]: https://github.com/amaybaum/incompleteness/blob/08c603a255b955ca6df581d39802660f71a648aa/verification/programmes/oi-qm/reconstruction/propagation-gain-1913-20261213/RESULT.md#L125-L147
[window]: https://github.com/amaybaum/incompleteness/blob/08c603a255b955ca6df581d39802660f71a648aa/verification/programmes/oi-qm/reconstruction/k2-closure-1913-20261213/RESULT.md#L35-L42
[wire]: https://github.com/amaybaum/incompleteness/blob/08c603a255b955ca6df581d39802660f71a648aa/verification/programmes/oi-qm/reconstruction/particle-velocity-1913-20261212/RESULT.md#L31-L44
