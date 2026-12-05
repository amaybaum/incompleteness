# #1597 and #1461, stages L0, S1 and S2: result

**Status.** Accepted after independent non-author review (#1782 c.7442982414). Hand derivation only: no script or program was written or run. S3 is reported in `S3-RESULT.md`. Nothing here changes a manuscript, a premise or a status.

**Goal link (§A.47).** This serves #1597 (existence and stability of localized structures, first) and the prerequisite of #1461 and G3-B. It decides two things: which same-sublattice contacts at distance 1 or 2 between the catalogue 𝒦 = {K1, K2} and a straight W1 or W2 wire are products (R3), and whether K1 and K2 stay confined under single-entry ternary perturbations (S2). It does not decide formation, motion, readout, universality or any physical law.

**Authorization.** Owner `amaybaum`, #1597 comment 7442222623, 2026-12-05:
"I recommend completing the bounded paper investigation after the reviewer confirms the revised plan."
"If the case count exceeds 40, retain the existing computation gate rather than expanding the hand analysis."
"No additional scope expansion is needed. The parity result and any subsequent findings should remain restricted to the dynamics and structure classes for which they are established."
The plan is accepted at `097d99d7` (#1782 c.7442303133). Its definitions, classes, controls and decision rules are used here unchanged.

**Conventions.** The rule is RZ, $y_{t+1}(r)=G(\sum_{s\sim r}y_t(s))-y_{t-1}(r)$, with $G(s)=\lfloor (s+1)/3\rfloor$. So $G(0)=G(\pm1)=0$, $G(\pm2)=G(\pm3)=G(\pm4)=\pm1$ and $G(5)=2$. The sublattice index is $\sigma=|r|_1+t \bmod 2$.

The two wires lie on $\ell=\mathbb Z e_1$ and are taken on $\sigma=0$:
- **W1.** At tick $t$ the active sites are $x\equiv t$, all carrying $V_t=v(t+p)$, with $v(0..5)=(0,1,1,0,-1,-1)$ and $v(q+3)=-v(q)$. Translating the wire by 1 is the same as changing its phase, so all six phases lie on $\sigma=0$.
- **W2.** $s(x,t)=c_{x\bmod2}(-1)^{(x+t)/2}$ for $x\equiv t$, with $(c_0,c_1)\in\{\pm1\}^2$. The two line neighbours of each site cancel, so each site runs $(a,b)\mapsto(b,-a)$ with period 4.

K1 is the one-site state $(1,0)$. K2 is the plaquette α of the plan, §1.

**Representatives.** Every case starts from the two slices $(-1,0)$. First-violation ticks are those of the representative listed here; another member of the same class can first violate at a different tick. For example, the K2–W2 member $(c_0,c_1)=(-1,-1)$, $y_0=1$, $t_K=1$ passes C through reading tick 4 and first violates at reading tick 5, bridge $(-1,1,0)$, sum $A+s(-1,5)=-1-1=-2$.
- **K1.** $t_K\in\{-1,0\}$ is the tick at which K1 is nonzero on the wire's sublattice $\sigma=0$: $t_K=-1$ for $|m|_1$ odd (d1), and $t_K=0$ for $|m|_1$ even (d2s, d2d). $a$ is K1's value at $t_K$; the other slice at $m$ is 0.
  - For d1 the state at $m$ is $(y_{-1},y_0)=(a,0)$.
  - For d2s and d2d it is $(0,a)$.
- **W1.** The representative is $p=0$: $V_{-1}=-1$ and $V_0=0$.
- **W2.** $(c_0,c_1)$ as in the formula above, which fixes its values at $t=-1$ and $t=0$.
- **K2.** $t_K$ is the tick at which α shows word $a$: $A$ and $D$ current $+1$, with $B$ and $C$ previous 0. The square is $A=(0,y_0,0)$, $B=(1,y_0,0)$, $C=(0,y_0+1,0)$, $D=(1,y_0+1,0)$.
  - $y_0=2$: $t_K=0$ and $p=q$.
  - $y_0=1$: $t_K=1$ and $p=q-1$.
  - The K2–W2 representatives are $(c_0,c_1)=(1,1)$ and $(1,-1)$, with $t_K=1$ at $y_0=1$ and $t_K=0$ at $y_0=2$.

A "reading tick" $t$ is the slice that criterion C reads. A violation at reading tick $t$ makes slice $t+1$ differ from the product.

## L0. Literature

Web search was available. Only bibliographic records, abstracts or abstract summaries, and secondary descriptions were read. No full text of any listed source was read.

| Source | What was read | Decides an S1–S3 question for a second-order reversible floor map? |
|---|---|---|
| MacKay and Aubry, Nonlinearity 7 (1994) 1623 | Repository abstract summary and later papers' descriptions: breathers proved by continuation from the uncoupled limit, for weakly coupled time-reversible or Hamiltonian networks | No, as far as the abstract shows. The method needs a small coupling parameter and smooth dynamics. RZ has neither, but that is a remark about the abstract, not a reading of the proof. |
| Toffoli and Margolus, Physica D 45 (1990) 229 | Bibliographic record and a secondary description of its §5.4 (second-order construction: any neighbourhood function, inverse of the same form) | No. It is the general reversibility construction that RZ instantiates (already on `main`: UNIV-1, MEAS-Q). |
| Takahashi and Satsuma (1990); Tokihiro et al., PRL 76 (1996) 3247 | Secondary descriptions of the box–ball system and its ultradiscretization link; the 1996 abstract was not found | No. These are integrable one-dimensional systems with no stated contact rule for a lattice of this kind. |
| Aubry (1997); Flach and Willis (1998); Flach and Gorbach (2008); Bogolyubsky and Makhankov (1976); Gleiser (1994); Rosenau and Hyman (1993); Toffoli and Margolus (1987) | Not read | Not assessed |

No result below depends on any of these sources. The search found no prior decision of the R3 or Π1 questions, but it was too shallow to support any novelty claim (§A.19). Novelty is therefore not claimed.

## S1. Same-sublattice contact table (R3)

### Reduced case list (written and counted before any tracing)

The placements are reduced by the subgroup of 𝒢 generated by lattice translations, rotations about $\ell$, $x\mapsto-x$, oddness and time shift. Time reversal is **not** used. They are also reduced by P0, keeping only the same-sublattice joint orbits.

| Structure–wire | Placements (shape) | Reduction | Cases |
|---|---|---|---|
| K1–W1 | d1 $m=(0,1,0)$; d2s $(0,2,0)$; d2d $(0,1,1)$ | Oddness maps $(p,a)\to(p+3,-a)$, and translation by 1 merges $x_0$, so each shape is one class | 3 |
| K1–W2 | d1, d2s, d2d | $c_0=\pm a$ gives 2 classes; reflection merges $c_1$ | 6 |
| K2–W1 | Near edge at $y_0\in\{1,2\}$ | $q=t_K+p\in\mathbb Z_6$ | 12 |
| K2–W2 | $y_0\in\{1,2\}$ | $x\mapsto-x$ about $x=0$ maps W2 $(c_0,c_1)\to(c_0,-c_1)$, so $c_0c_1\to-c_0c_1$. It fixes $A$ and $C$ and maps α to the plaquette current on the other diagonal, which is $-α$; oddness restores α and keeps $c_0c_1$; translation and time shift restore the placement. So $c_0c_1=\pm1$ is one class per $y_0$. | 2 |
| **Total** | | | **23 ≤ 40** (the plan's bound was ≤ 34): no gate stop |

The 23 are case representatives, an upper bound on the number of classes: that the 12 K2–W1 values of $q$ lie in pairwise distinct classes is not shown here, and no conclusion depends on it. The count under the full 𝒢, with time reversal, is not derived on paper here, and no conclusion depends on it.

### Per-case tables

DEP entries give the first violation of criterion C as (reading tick; site; sum). "Fate" is extra information beyond the decision rule; untraced fates are marked.

**K1–W1** (the representative is the background with $V_{-1}=-1$, $V_0=0$):

| Case | Label | First violation | Fate |
|---|---|---|---|
| d1 ($a=1$) | DEP(1) | Reading $t=1$; wire site $(0,0,0)$. The isolated sum is $V_1+V_1=2$, while the joint sum adds K1's $y_1(m)=-1$ and is 1. So $(0,0,0)$ is 1 alone and 0 jointly at $t=2$. | Traced to $t=12$. K1 keeps its orbit. $(0,0,0)$ is pinned at 0, and $(\pm1,0,0)$ lock in anti-phase. A ternary disturbance spreads along the wire ($x=\pm2,\pm4$ by $t=12$). No breach. |
| d2s ($a=-1$) | DEP(2) | Reading $t=2$; bridge $(0,1,0)$; sum $y_2(m)+V_2=1+1=2$ | BREACH at $t=5$: $y_5(0,1,0)=G(-2)-1=-2$ |
| d2d ($a=-1$) | DEP(2) | Reading $t=2$; bridges $(0,1,0)$ and $(0,0,1)$; sum 2 each | Within the traced window $2\le t\le12$, the square $\{(0,1,1),(0,1,0),(0,0,1),(0,0,0)\}$, which includes a wire site, runs the plaquette orbit (word $a$ at $t=2$ and $t=8$). The wire disturbance spreads; ternary through $t=12$. That the plaquette orbit persists beyond $t=12$ is not established. |

**K1–W2** ($a$ is K1's value at $t_K$; the representatives have $a=1$ and $c_1=1$):

| Case | Label | First violation | Fate |
|---|---|---|---|
| d1, $c_0=-a$ | DEP(1) | Reading $t=1$; bridge $(1,1,0)$; sum $y_1(m)+s(1,1)=-1-1=-2$ | Proved for all $t$ (Proposition T1 below): K1 keeps its orbit and the wire is unchanged. An unending speed-1 ternary trail runs along $y=1$ towards $+x$ for $c_1=-c_0$, and towards $-x$ in the mirror member. |
| d1, $c_0=a$ | DEP(1) | Reading $t=1$; bridge $(1,1,0)$; sum $-1-1=-2$ | Traced to $t=12$. The K1 site is 0 at $t=3$, then follows the K1 orbit shifted by 2 ticks. The wire is unchanged. A speed-1 trail runs towards $-x$. Ternary, no breach, within the window. |
| d2s, $c_0=-a$ | **INDEP(2)** | none: the bridge sum $u+s(0,t)=0$ at every even $t$ | Product for all $t$ (JP) |
| d2s, $c_0=a$ | DEP(2) | Reading $t=0$; bridge $(0,1,0)$; sum $2a$ | Proved for all $t$ (Proposition T2 below): K1 keeps its orbit, the wire is unchanged, and an unending one-sided speed-1 trail runs along $y=1$ (the side is set by $c_1$) |
| d2d, $c_0=-a$ | **INDEP(2)** | none: both bridges have sum 0 at every even $t$ | Product for all $t$ (JP) |
| d2d, $c_0=a$ | DEP(2) | Reading $t=0$; bridges $(0,1,0)$ and $(0,0,1)$; sum $2a$ | At $t=2$ both K1 and the wire site $(0,0,0)$ are 0, and a two-dimensional disturbance follows. Ternary through $t=4$; **not traced beyond $t=4$** (gated) |

**K2–W1** (with $q=t_K+p$; the condition at $y_0=2$ is $v(q)\ne1$ and $v(q+1)\ne1$):

| $y_0$ | $q$ | Label | First violation |
|---|---|---|---|
| 2 | 3, 4, 5 | **INDEP(2)** ×3 | none: the bridge sums lie in $\{-1,0,1\}$ through a joint period (JP) |
| 2 | 0 | DEP(2) | $t=1$; bridge $(1,1,0)$; sum 2. Fate: K2 broken at $t=4$ ($A=0$ instead of $-1$); ternary through $t=4$ |
| 2 | 1, 2 | DEP(2) ×2 | $t=0$; bridge $(0,1,0)$; sum 2 |
| 1 | all 6 | DEP(1) ×6 | With $t_K=1$ and $q=p+1$: $p=0,1$ at $t=1$, bridge $(-1,1,0)$, sum 2; $p=3,4$ at $t=1$, wire site $(0,0,0)$ sum $-1$ and site $B$; $p=2$ at $t=2$, site $(1,0,0)$ with $A_3=-1$ against 0; $p=5$ at $t=2$, bridge $(2,1,0)$, sum 2. General argument: a nonzero near-edge value and $V\ne0$ at the same reading tick make the wire-site and bridge conditions contradict each other. |

**K2–W2:**

| $y_0$ | Class | Label | First violation |
|---|---|---|---|
| 1 | one class ($c_0c_1=\pm1$ merged) | DEP(1) | Representative $(1,1)$: reading $t=1$; bridge $(-1,1,0)$; sum $A+s(-1,1)=2$. Member $(1,-1)$: reading $t=2$; bridge $(2,1,0)$; sum $B+s(2,2)=2$. Member $(-1,-1)$: reading $t=5$ (see Representatives). |
| 2 | one class | DEP(2) | $A$ needs $s(0,t_K)=-1$ and $s(0,t_K+4)=+1$, but W2 has period 4. Representatives with $c_0=1$ violate at reading $t=0$, bridge $(0,1,0)$. |

The K2 DEP fates (10 of 11 classes) and K1–W2 d2d beyond $t=4$ are not traced. They need a two-dimensional trace beyond the contact sites, which is the gated exact-integer computation of §4, and it is not run. The decision rule needs only the first violation, so this is not a stop of S1.

**Totals:** 5 INDEP, 18 DEP, 0 OPEN.

**Second recomputation of the favourable cases:**
- K1–W2 d2s and d2d with $c_0=-a$: the bridge sums at $t=0,2,4$ are $(a+c_0),-(a+c_0),(a+c_0)$, all 0. The common neighbours of $m$ and $\ell$ are exactly the listed bridges.
- K2–W1 $y_0=2$, $q=3,4,5$: $(v(q),v(q+1))=(0,-1),(-1,-1),(-1,0)$. This was recomputed twice.

### All-$t$ fates of two DEP classes (proofs on paper)

**Common facts.**
- In both cases, $x\mapsto-x$ fixes $m$ and $c_0$ and maps $c_1\to-c_1$. So it suffices to take $c_1=-c_0$; the other member is the mirror image.
- Write $w(x,t)$, $r(x,t)$ and $k(x,t)$ for the values at $(x,0,0)$, $(x,1,0)$ and $(x,2,0)$.
- The strip $Y_2=\{y\in\{0,1\},z=0\}$ and the strip $Y_3=\{y\in\{0,1,2\},z=0\}$ are closed. A site outside either has at most one neighbour in it.
- By MQ1 and induction (MQ2(a)), if every value in the strip is ternary at every tick, every site outside stays 0. The strip then evolves by RZ with zero outside.
- Facts about W2:
  - The two line neighbours cancel: $s(x-1,t)+s(x+1,t)=0$.
  - $s(x,t+1)=-s(x,t-1)$.
  - $s(x,x)=c_0$ for $x$ even and $-c_1$ for $x$ odd; so $s(x,x)=c_0$ for every $x$ when $c_1=-c_0$.
  - $s(1,t-1)=c_1(-1)^{t/2}=-s(0,t)$ for $t$ even, when $c_1=-c_0$.
- On $\sigma=0$, the value $r(x,t)$ can be nonzero only when $x+t$ is odd.

**Proposition T1 (K1–W2 d1, $c_0=-a$, $c_1=-c_0$).** The initial slices are: K1 at $m=(0,1,0)$ with $(y_{-1},y_0)=(a,0)$, and the bare W2. Then for every $t\ge0$:
- $w(x,t)=s(x,t)$ for all $x$;
- $r(x,t)=s(x,t-1)$ for $0\le x\le t-1$, and $r(x,t)=0$ otherwise;
- every other site is 0.

So K1, the $x=0$ member, has $r(0,t)=s(0,t-1)=-a(-1)^{(t-1)/2}$ at odd $t$, which is its isolated orbit.

*Proof.* The base case is $t=0,1$. At $t=0$ the statement holds directly. At $t=1$:
- $r(0,1)=G(w(0,0))-a=-a=c_0=s(0,0)$;
- $r(x,1)=G(s(x,0))=0$ for $x\ne0$;
- $w(x,1)=G(0)-s(x,-1)=s(x,1)$.

For the step, assume the statement at $t-1$ and $t$, with $t\ge1$, and take $r(x,t+1)=G(r(x-1,t)+r(x+1,t)+w(x,t))-r(x,t-1)$.
- If $x+t$ is odd, every term is 0 by parity, so the value is 0, which is the target.
- For $x+t$ even, there are four cases:
  - *$1\le x\le t-2$:* the sum is $s(x-1,t-1)+s(x+1,t-1)+s(x,t)=s(x,t)$, so $G=0$. Then $r(x,t+1)=-s(x,t-2)=s(x,t)$.
  - *$x=t$ (the front):* the sum is $s(t-1,t-1)+s(t,t)=2c_0$, so $G=c_0=s(t,t)$. Also $r(t,t-1)=0$.
  - *$x=0$, $t\ge2$ even:* the sum is $s(1,t-1)+s(0,t)=0$, so $r(0,t+1)=-s(0,t-2)=s(0,t)$.
  - *$x=-1$, $t$ odd:* the sum is $s(0,t-1)+s(-1,t)=(c_0+c_1)(-1)^{(t-1)/2}=0$, so the value stays 0.
  - For $x\le-2$ or $x\ge t+1$, the only possible nonzero term is $w$, with $|w|\le1$, so $G=0$ and the value stays 0.
- For the wire, $w(x,t+1)=G(r(x,t))-s(x,t-1)=s(x,t+1)$, because $|r|\le1$.

All values are ternary, so the strip $Y_2$ confines the evolution. ∎

**Proposition T2 (K1–W2 d2s, $c_0=a$, $c_1=-c_0$).** The initial slices are: K1 at $m=(0,2,0)$ with $(y_{-1},y_0)=(0,a)$, and the bare W2. Then for every $t\ge0$:
- $w=s$;
- $r(x,t)=s(x,t-1)$ for $0\le x\le t-1$, and 0 otherwise;
- $k(0,t)=s(0,t)$, which is K1's isolated orbit $a(-1)^{t/2}$, and $k(x,t)=0$ for $x\ne0$;
- every other site is 0.

*Proof.* The base case is $t=0,1$. At $t=1$:
- $r(0,1)=G(w(0,0)+k(0,0))=G(2c_0)=c_0=s(0,0)$;
- $r(x,1)=0$ for $x\ne0$;
- $k(\pm1,1)=G(k(0,0))=0$;
- $w(\cdot,1)=s(\cdot,1)$.

For the step, the row-1 updates are those of T1 except at $x=0$, where the sum gains $k(0,t)=s(0,t)$. On row 2 the value can be nonzero only when $x+t$ is even (sublattice; on row 1 it is odd), so only those cases are treated below.
- *Row 1, $x=0$, $t\ge2$ even:* the sum is $s(1,t-1)+s(0,t)+s(0,t)=s(0,t)$, so $G=0$ and $r(0,t+1)=-s(0,t-2)=s(0,t)$.
- *Row 1, $x=-1$, front and interior:* as in T1. The front at $t=1$ reads $r(0,1)+s(1,1)=c_0-c_1=2c_0$.
- *Row 2, $x=0$, $t$ odd:* the sum is $k(\pm1,t)+r(0,t)=s(0,t-1)$, with magnitude ≤ 1. So $k(0,t+1)=-k(0,t-1)=s(0,t+1)$.
- *Row 2, $x=\pm1$, $t$ even (these sites touch both K1 and the trail):* the sum is $k(0,t)+r(\pm1,t)$.
  - For $x=-1$ it is $s(0,t)+0$.
  - For $x=+1$ it is $s(0,t)+s(1,t-1)=0$ when $t\ge2$, and $s(0,0)+0$ when $t=0$.
  - Every case has magnitude ≤ 1, so the value stays 0.
- *Row 2, $|x|\ge2$:* the sum is $r(x,t)$, with magnitude ≤ 1, so the value stays 0.
- *Row 0:* as in T1.

All values are ternary, so the strip $Y_3$ confines the evolution. ∎

### Stage labels

| Wire | $r=1$ | $r=2$ |
|---|---|---|
| K1–W1 | ALL-DEP | ALL-DEP |
| K1–W2 | ALL-DEP | MIXED: INDEP for d2s and d2d with $c_0=-a$; DEP for $c_0=a$ |
| K2–W1 | ALL-DEP | MIXED: INDEP for $q\in\{3,4,5\}$; DEP for $q\in\{0,1,2\}$ |
| K2–W2 | ALL-DEP | ALL-DEP |

### Controls (all green)

| Control | Outcome |
|---|---|
| K-ISO | Pass. The K1, K2, W1 and W2 isolated orbits reproduce the published words; checked by hand. |
| K-PAR | Pass, but vacuous for criterion C. In E4 as published, W1 is on $\sigma=0$ and W2 at $z=3$ on $\sigma=1$. At distance 3 there is no bridging site, so C has nothing to read. The product verdict agrees with P0, but this control does not exercise C. |
| K-SEP | Pass, but vacuous for criterion C. With W2 shifted by one tick ($\sigma=0$, separation 3) there is no bridging site, so the product verdict comes from MQ2(b), not from C. |
| K-PAR2 | Pass. W2 at $z=2$ shifted by one tick ($\sigma=1$): the only bridge, $(24,0,1)$, never reads two nonzero values at once; product, in agreement with P0. |
| K-NEG (i) | Pass. Read from the UNIV-1 check source on `main` (the `wire_W1`, `line_W2` and `crossing` definitions; read, not run). W1 background: $V_{-1}=-1$, $V_0=0$, so $V_2=+1$ at $x=24$. W2 at $y=0$: $y_0=-1$; $y_1(\pm1)=\pm1$ from the background, so $y_2(0)=G(0)+1=+1$. The bridge $(24,0,1)$ reads $-1$ at $t=0$, nothing at $t=1$, and $1+1=2$ at reading tick 2. So C first fails at reading tick 2, and slice 3 is the first that differs from the product, as E4 reports ("fails at $t=3$"). The signals are outside the light cone at $t\le3$. |
| K-NEG (ii) | Pass. Geometry and derivation are given below the table. |
| K-LIN | Cited, not exercised. OI-STRING §5.2 excludes D1 structures for the exact linear rule under its stated conditions ($d\ge2$, α a unit modulo each prime factor of $q$, infinite lattice). No linear case was traced here. |
| Screen | No case falls in X1–X5. The K2 placements are in the $z=0$ plane, near-edge parallel to $\ell$, with a single wire, so they are not X1's two-rail junction. |

**K-NEG (ii), detail.** Geometry of the withdrawn plan `39e04b9f`, as reviewed at #1782:
- The plaquette is $A=(0,2,0)$, $B=(0,3,0)$, $C=(0,2,1)$, $D=(0,3,1)$.
- Rail $R_1=\{(-1,k,0)\}$ carries W1 with previous $-1$ on odd $k$ and current blank at $t=0$, so its values are $v(t)$.
- Rail $R_2=\{(1,2,k)\}$ carries the sign reversal $-v(t)$: previous $+1$ on odd $k$.
- α starts at tick 1, with $A=D=1$ current at $t=1$.
- C's rail neighbour $(1,2,1)$ has value $-v(1)=-1$ at $t=1$.
- C's own sum is $A+D=2$, so $G(2+(-1))=G(1)=0\ne G(2)=1$.
- C therefore fails at reading tick 1, and slice 2 differs ("C on tick 2").
- The rails and α are on one sublattice: $|(-1,1,0)|_1-1$ and $|A|_1+1$ are both odd.

## S2. Stability under single-entry perturbations (Π1)

These are the plan's controls (classifier controls, not Π1 cases). All are green:
- **K-SAME:** the input $(0,-1)$ is K1's own successor and is classed SAME-ORBIT.
- **K-BREACH:** the input $(2,0)$ gives $y_1=-2$ at $t=1$ and is classed BREACH.
- **K-BREACH-T, re-derived:** K1 at $0$ and $(2,0,0)$, both $(1,0)$:
  - $y_1=-1$ at both ends; $y_1(1,0,0)=0$.
  - $y_2(1,0,0)=G(-2)-0=-1$.
  - $y_3=1$ at both ends, since $G(-1)=0$ and $-y_1=1$; $y_3(1,0,0)=0$.
  - $y_4(1,0,0)=G(2)-(-1)=2$. It is classed BREACH at $t=4$, and every value up to $t=3$ is ternary.

Breach is judged on $\partial\,\mathrm{cl}_2$ of the initial perturbed support (MQ3). Each trace below ran at most 24 ticks.

### K1: 27 raw entries, 7 classes

| Class (entry) | σ | Outcome |
|---|---|---|
| Site 0, previous slice $1\to0$ | — | NULL |
| Site 0, current slice $\pm1$ (2 classes) | opposite | OTHER by P0: K1 on both sublattices at one site, period 4 |
| Neighbour, previous slice $\pm1$ (2 classes) | opposite | OTHER by P0: a separate K1 on the other sublattice, period 4 |
| Neighbour $n$, current slice $\varepsilon=\pm1$ (2 classes, traced) | same | **OTHER**, exactly period 4 for all $t$: two K1 components in quadrature |

Trace of the last row:
- $(y_{-1},y_0)$ is $(1,0)$ at 0 and $(0,\varepsilon)$ at $n$.
- The values are: $t=1$: 0 holds $-1$. $t=2$: $n$ holds $-\varepsilon$. $t=3$: 0 holds 1. $t=4$: $n$ holds $\varepsilon$. This is the initial state again.
- Proof for all $t$: at every tick at most one of $0$ and $n$ is nonzero. Adjacent sites of the cubic lattice share no neighbour. So every neighbour sum lies in $\{-1,0,1\}$, $G\equiv0$, and each site runs the K1 map alone.
- The second recomputation by this argument agrees.

These are the plan's I1 partner states with orbit index 1 and 3; they are recorded here only as S2 cases.

**K1: Π1-STABLE.** No class breaches: 0 of the 6 non-null classes, and every one is confined and periodic. The test covers single entries of Σ and its distance-1 shell, which is what Π1 tests. It does not cover entries farther out: K-BREACH-T places a single ternary entry, a second K1, at distance 2, and it breaches at $t=4$.

### K2: 78 raw entries, stabilizer of order 8

The stabilizer is generated by the diagonal reflection (B↔C), the anti-diagonal reflection (A↔D) and $z\mapsto-z$. The site orbits are:
- O1 = {A, D}; O2 = {B, C};
- O3 = the in-plane outer neighbours of A and D (4 sites); O4 = those of B and C (4 sites);
- O5 = A±z and D±z; O6 = B±z and C±z.

These classes were listed before tracing.
- **Opposite-sublattice classes (12, decided by P0, OTHER: K2 plus a K1 on the other sublattice):** O1 previous slice, O2 current, O3 current, O4 previous, O5 current and O6 previous, each with sign ±1.
- **Same-sublattice classes (11, traced; within HB2 = 16):**

| Class | Entry | Outcome |
|---|---|---|
| a | A current $1\to0$ | OTHER: K1 at D, period 4 |
| b+ | B previous $+1$ | BREACH at $t=3$, C: $G(-2)-1=-2$ |
| b− | B previous $-1$ | BREACH at $t=1$, B: $G(2)+1=2$ |
| c+ | $(-1,0,0)$ previous $+1$ | BREACH at $t=6$, D: $G(2)-(-1)=2$ |
| c− | $(-1,0,0)$ previous $-1$ | BREACH at $t=4$, $(-1,1,0)$: $G(-2)-1=-2$ |
| d+ | $(2,0,0)$ current $+1$ | **OTHER**, period 6 for all $t$: the domino $\{A,D,(2,0,0)\}\leftrightarrow\{B,C,(2,1,0)\}$ with words $a',b',0,-b',-a',0$ |
| d− | $(2,0,0)$ current $-1$ | BREACH at $t=3$, C: $-2$ |
| e+ | $(0,0,1)$ previous $+1$ | BREACH at $t=6$, D: 2 |
| e− | $(0,0,1)$ previous $-1$ | BREACH at $t=5$, $(1,1,1)$: the dynamics fills the unit cube and gives $G(-2)-1=-2$ |
| f+ | $(1,0,1)$ current $+1$ | BREACH at $t=4$, $(0,1,1)$: $G(-3)-1=-2$ |
| f− | $(1,0,1)$ current $-1$ | BREACH at $t=3$, C: $-2$ |

Each breaching site lies in $\partial\,\mathrm{cl}_2$ of the initial perturbed support, and every value before the breach is ternary. c+ and e− were recomputed a second time.

The favourable d+ was recomputed a second time over the full slices:
- $t=1$: B, C and $(2,1)$ are 1 (sums 3, 2 and 2).
- $t=2$: every site is 0.
- $t=3$: B, C and $(2,1)$ are $-1$.
- $t=4$: A, D and $(2,0)$ are $-1$.
- $t=5$: every site is 0.
- $t=6$: the initial state returns.
All single-neighbour exterior sums lie in $\{-1,0,1\}$.

**K2: Π1-FRAGILE.** The first breaching class is b−, at $t=1$. 9 of the 11 same-sublattice classes breach, each within 6 ticks. These counts are of classes; the number of raw entries is not derived here.

## What is and is not established (scoped to the classes treated)

All of the following is at hand-derivation level [W]. An independent reviewer (#1782) checked on paper the stage labels, the S2 per-class outcomes, the K2–W1 $y_0=1$ first violations, and T1 and T2. The other first-violation entries (tick, site and sum) were checked on paper only where the acceptance diff touched them, and the fates traced beyond the first violation are not independently checked. The results hold for RZ in the ternary window, for 𝒦 = {K1, K2 in the $z=0$ plane with its near edge parallel to the wire} and for single bare straight W1 and W2 wires on their own sublattice.

- **R3 is complete for these 23 cases.**
  - At distance 1, every catalogue–wire contact is DEP.
  - At distance 2 the only products are:
    - K1 beside W2 in the anti-sign phase ($c_0=-a$), both shapes;
    - K2 beside W1 at $y_0=2$ with $q\in\{3,4,5\}$.
  - Every other case is DEP, with its first violating tick, site and sum.
  - This is a same-sublattice contact table, not an obstruction outside 𝒦, outside these placements or wires, or for other orientations of K2.
- **DEP is not destruction.** Several DEP contacts leave the structure in its orbit and the wire unchanged while emitting an unending trail (K1–W2 d1 $c_0=-a$ and K1–W2 d2s $c_0=a$, proved for all $t$ in Propositions T1 and T2). Others breach (K1–W1 d2s at $t=5$). In K1–W1 d2d a plaquette orbit runs on a square that includes a wire site, through the traced window $t\le12$. Fates beyond the listed windows are not established.
- **Π1:**
  - K1 is Π1-STABLE: every single ternary entry of Σ or its distance-1 shell gives a confined periodic state. A single entry at distance 2 can breach (K-BREACH-T).
  - K2 is Π1-FRAGILE: 9 of its 11 same-sublattice single-entry classes breach within 6 ticks.
  - This says nothing about larger, non-ternary, multi-entry or thermal perturbations, nor about any relaxation, which bijectivity excludes.
- **Not established:** formation, motion, any interaction or transfer (S3 is reported in `S3-RESULT.md`), K2 in other orientations, or any physical reading.

**Consequence for S3.** The entry condition of S3 (an INDEP case in R3 and a Π1-STABLE entry in S2) is met. However, the fixed I2 and I3 placements are:
- K1 at $(24,0,1)$, $(24,0,2)$, $(24,1,0)$ and $(24,2,0)$;
- relative to W1, these are of shape d1 or d2s, all DEP;
- and $(24,0,2)$ is also at distance 1 from the shifted W2.

So no I2 or I3 case qualifies under the plan's "entered only if R3 gives INDEP" clause. I1 remains admissible.

Two of I1's three traces are already decided by S2: the partner at $(1,0,0)$ in orbit index 1 or 3, i.e. the neighbour current-slice classes $\varepsilon=-1$ and $\varepsilon=+1$. Their joint evolution is the exact product for all $t$, since $G\equiv0$ at every site. So they cannot be BOUND.

## Stops

- No gate stop: the count is 23 ≤ 40.
- No control failed. No premise was needed and no scope exit occurred.
- Named but not run, as gated exact-integer computation (§4): the post-contact fates of the 10 untraced K2 DEP classes, and of K1–W2 d2d beyond $t=4$.

## §A.31 classification

The productivity test is met: a complete R3 table for the fixed list is better than coherence.

| Item | Class |
|---|---|
| R3 contact table, including the four ALL-DEP cells at $r=1$ and the phase-selective INDEP at $r=2$ | NEW |
| K2 Π1-fragility | NEW |
| K1 Π1-stability | POSITIVE |
| Controls and the K-NEG re-derivations | CONFIRMING |

Assumption-watch marker: P0 makes opposite-sublattice placements inert. S1 shows that same-sublattice contact at distance 1 always couples, for K1 and for K2 in its tested orientation, beside straight bare W1 and W2 wires. For these wires, a wire-mediated interaction therefore needs distance-1 contact, or distance 2 in a non-INDEP phase. This marker says nothing about structure–structure interaction, which is I1.
