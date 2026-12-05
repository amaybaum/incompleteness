# #1597 and #1461, stages L0, S1 and S2: result

**Status.** WIP / UNVERIFIED, for independent review. Hand derivation only: no script or program was written or run. S3 has not been entered; it waits for the review of S1 and S2. Nothing here changes a manuscript, a premise or a status.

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

The placements are reduced by 𝒢: rotation about $\ell$, $x\mapsto-x$, translation, oddness and time shift. They are also reduced by P0, keeping only the same-sublattice joint orbits.

| Structure–wire | Placements (shape) | Reduction | Cases |
|---|---|---|---|
| K1–W1 | d1 $m=(0,1,0)$; d2s $(0,2,0)$; d2d $(0,1,1)$ | Oddness maps $(p,a)\to(p+3,-a)$, and translation by 1 merges $x_0$, so each shape is one class | 3 |
| K1–W2 | d1, d2s, d2d | $c_0=\pm a$ gives 2 classes; reflection merges $c_1$ | 6 |
| K2–W1 | Near edge at $y_0\in\{1,2\}$ | $q=t_K+p\in\mathbb Z_6$ | 12 |
| K2–W2 | $y_0\in\{1,2\}$ | $c_0c_1=\pm1$ | 4 |
| **Total** | | | **25 ≤ 40** (the plan's bound was ≤ 34): no gate stop |

### Per-case tables

DEP entries give the first violation of criterion C as (reading tick; site; sum). "Fate" is extra information beyond the decision rule; untraced fates are marked.

**K1–W1** (the representative is the background with $V_{-1}=-1$, $V_0=0$):

| Case | Label | First violation | Fate |
|---|---|---|---|
| d1 | DEP(1) | $t=1$; wire site $(0,0,0)$ reads K1, so the sum 1 leaves the isolated value 2 at $t=2$, while the joint value is 0 | Traced to $t=12$. K1 keeps its orbit. $(0,0,0)$ is pinned at 0, and $(\pm1,0,0)$ lock in anti-phase. A ternary disturbance spreads along the wire ($x=\pm2,\pm4$ by $t=12$). No breach. |
| d2s | DEP(2) | $t=2$; bridge $(0,1,0)$; sum 2 | BREACH at $t=5$: $y_5(0,1,0)=G(-2)-1=-2$ |
| d2d | DEP(2) | $t=2$; bridges $(0,1,0)$ and $(0,0,1)$; sum 2 each | From $t=2$ the square $\{(0,1,1),(0,1,0),(0,0,1),(0,0,0)\}$, which includes a wire site, runs the plaquette orbit (period 6). The wire disturbance spreads; ternary through $t=12$. K1 is converted into a plaquette. |

**K1–W2** (the sign of K1 is $a$):

| Case | Label | First violation | Fate |
|---|---|---|---|
| d1, $c_0=-a$ | DEP(1) | $t=1$; bridge $(1,1,0)$; sum $-2$ | Proved for all $t$: K1 keeps its orbit and the wire is unchanged. An unending speed-1 ternary trail runs along $y=1$ towards $+x$, with row$(x,t)=s(x,t-1)$. |
| d1, $c_0=a$ | DEP(1) | $t=1$ | Traced to $t=12$. The K1 site follows the K1 orbit shifted by 2 ticks and the wire is unchanged. A speed-1 trail runs towards $-x$. Ternary, no breach. |
| d2s, $c_0=-a$ | **INDEP(2)** | none: the bridge sum $u+s(0,t)=0$ at every even $t$ | Product for all $t$ (JP) |
| d2s, $c_0=a$ | DEP(2) | $t=0$; bridge $(0,1,0)$; sum $2a$ | Proved for all $t$: K1 keeps its orbit, the wire is unchanged, and an unending one-sided speed-1 trail runs along $y=1$ (the side is set by $c_1$) |
| d2d, $c_0=-a$ | **INDEP(2)** | none: both bridges have sum 0 at every even $t$ | Product for all $t$ (JP) |
| d2d, $c_0=a$ | DEP(2) | $t=0$; bridges $(0,1,0)$ and $(0,0,1)$; sum $2a$ | At $t=2$ both K1 and the wire site $(0,0,0)$ are 0, and a two-dimensional disturbance follows. Ternary through $t=4$; **not traced beyond $t=4$** (gated) |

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
| 1 | $c_0c_1=+1$ | DEP(1) | $t=1$; bridge $(-1,1,0)$; sum 2 |
| 1 | $c_0c_1=-1$ | DEP(1) | $t=2$; bridge $(2,1,0)$; sum 2 |
| 2 | both | DEP(2) ×2 | $A$ needs $s(0,t_K)=-1$ and $s(0,t_K+4)=+1$, but W2 has period 4. The representatives violate at $t=0$, bridge $(0,1,0)$. |

The K2 DEP fates (12 of 13 cases) and K1–W2 d2d beyond $t=4$ are not traced. They need a two-dimensional trace beyond the contact sites, which is the gated exact-integer computation of §4, and it is not run. The decision rule needs only the first violation, so this is not a stop of S1.

**Totals:** 5 INDEP, 20 DEP, 0 OPEN.

**Second recomputation of the favourable cases:**
- K1–W2 d2s and d2d with $c_0=-a$: the bridge sums at $t=0,2,4$ are $(a+c_0),-(a+c_0),(a+c_0)$, all 0. The common neighbours of $m$ and $\ell$ are exactly the listed bridges.
- K2–W1 $y_0=2$, $q=3,4,5$: $(v(q),v(q+1))=(0,-1),(-1,-1),(-1,0)$. This was recomputed twice.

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
| K-PAR | Pass. In E4 as published, W1 is on $\sigma=0$ and W2 at $z=3$ on $\sigma=1$. At distance 3 there is no bridging site, and C classes the pair as a product, in agreement with P0. |
| K-SEP | Pass. With W2 shifted by one tick ($\sigma=0$, separation 3) there is no bridging site; product (MQ2(b)). |
| K-PAR2 | Pass. W2 at $z=2$ shifted by one tick ($\sigma=1$): the only bridge, $(24,0,1)$, never reads two nonzero values at once; product, in agreement with P0. |
| K-NEG (i) | Pass. Read from the UNIV-1 check source on `main` (the `wire_W1`, `line_W2` and `crossing` definitions; read, not run). W1 background: $V_{-1}=-1$, $V_0=0$, so $V_2=+1$ at $x=24$. W2 at $y=0$: $y_0=-1$; $y_1(\pm1)=\pm1$ from the background, so $y_2(0)=G(0)+1=+1$. The bridge $(24,0,1)$ reads $-1$ at $t=0$, nothing at $t=1$, and $1+1=2$ at $t=2$. So C first fails at $t=3$, as E4 reports. The signals are outside the light cone at $t\le3$. |
| K-NEG (ii) | Pass. The #1782 junction: rail $R_2$ has value $-1$ at $(1,2,1)$ at $t=1$; C reads $A+D=2$, $G(1)=0\ne1$, failing on tick 2 for α started at tick 1. |
| K-LIN | Pass by citation. OI-STRING §5.2 excludes D1 structures for the exact linear rule under its stated conditions ($d\ge2$, α a unit modulo each prime factor of $q$, infinite lattice). It is not re-derived. |
| Screen | No case falls in X1–X5. The K2 placements are in the $z=0$ plane, near-edge parallel to $\ell$, with a single wire, so they are not X1's two-rail junction. |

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

**K1: Π1-STABLE.** 0 of 6 non-null classes breach, and all are confined and periodic.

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

**K2: Π1-FRAGILE.** The first breaching class is b−, at $t=1$. 9 of the 11 same-sublattice classes breach, within 6 ticks.

## What is and is not established (scoped to the classes treated; unreviewed)

All of the following is at hand-derivation level [W], unreviewed, and holds for RZ in the ternary window, for 𝒦 = {K1, K2 in the $z=0$ plane with its near edge parallel to the wire} and for single bare straight W1 and W2 wires on their own sublattice.

- **R3 is complete for these 25 cases.**
  - At distance 1, every catalogue–wire contact is DEP.
  - At distance 2 the only products are:
    - K1 beside W2 in the anti-sign phase ($c_0=-a$), both shapes;
    - K2 beside W1 at $y_0=2$ with $q\in\{3,4,5\}$.
  - Every other case is DEP, with its first violating tick, site and sum.
  - This is a same-sublattice contact table, not an obstruction outside 𝒦, outside these placements or wires, or for other orientations of K2.
- **DEP is not destruction.** Several DEP contacts leave the structure in its orbit and the wire unchanged while emitting an unending trail (K1–W2 d1 $c_0=-a$; K1–W2 d2s $c_0=a$; proved for all $t$). Others breach (K1–W1 d2s at $t=5$) or convert K1 into a plaquette (K1–W1 d2d). Fates beyond the listed windows are not established.
- **Π1:**
  - K1 is Π1-STABLE: every single-entry ternary perturbation gives a confined periodic state.
  - K2 is Π1-FRAGILE: 9 of its 11 same-sublattice single-entry perturbations breach within 6 ticks.
  - This says nothing about larger, non-ternary, multi-entry or thermal perturbations, nor about any relaxation, which bijectivity excludes.
- **Not established:** formation, motion, any interaction or transfer (S3 has not been run), K2 in other orientations, or any physical reading.

**Consequence for S3 (recorded for the reviewer, not executed).** The entry condition of S3 (an INDEP case in R3 and a Π1-STABLE entry in S2) is met. However, the fixed I2 and I3 placements are:
- K1 at $(24,0,1)$, $(24,0,2)$, $(24,1,0)$ and $(24,2,0)$;
- relative to W1, these are of shape d1 or d2s, all DEP;
- and $(24,0,2)$ is also at distance 1 from the shifted W2.

So no I2 or I3 case qualifies under the plan's "entered only if R3 gives INDEP" clause. I1 remains admissible.

## Stops

- No gate stop: the count is 25 ≤ 40.
- No control failed. No premise was needed and no scope exit occurred.
- Named but not run, as gated exact-integer computation (§4): the post-contact fates of the 12 untraced K2 DEP cases, and of K1–W2 d2d beyond $t=4$.

## §A.31 classification

The productivity test is met: a complete R3 table for the fixed list is better than coherence.

| Item | Class |
|---|---|
| R3 contact table, including the four ALL-DEP cells at $r=1$ and the phase-selective INDEP at $r=2$ | NEW (pending review) |
| K2 Π1-fragility | NEW (pending review) |
| K1 Π1-stability | POSITIVE |
| Controls and the K-NEG re-derivations | CONFIRMING |

Assumption-watch marker: P0 makes opposite-sublattice placements inert, and S1 shows that same-sublattice contact at distance 1 always couples for 𝒦. Any interaction S3 seeks must therefore come from distance-1 contact, or from distance 2 in a non-INDEP phase.
