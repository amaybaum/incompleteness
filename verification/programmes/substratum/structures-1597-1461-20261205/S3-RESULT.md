# #1461 and #1597, stage S3 (I1 only): result

**Status.** WIP / UNVERIFIED, for independent review (rev1, revising the reviewed version `86015f16`). Hand derivation only: no script or program was written or run. No manuscript, premise or status changes.

**Goal link (§A.47).** This serves #1461 (stable interacting structures) through the plan's I1 question: do two K1 components at fixed same-sublattice placements form a confined composite that differs from their product? The answer decides whether the fixed I1 list contains a bound pair. It decides no motion, scattering, transfer or label change.

**Authorization.** Owner `amaybaum`, 2026-12-05, #1782 c.7443018066: "Continue S1 and S2 under the accepted scope. Retain the 40-case computation gate and begin S3 only after the existing review conditions are met." Later in the same comment: "Keep S3 subject to the existing review conditions." S1/S2 is accepted at `ade4fe2c` (#1782 c.7442982414). The plan is `097d99d7`, §S3. Its definitions, budgets and controls are used unchanged.

**Scope.** I1 only. I2 and I3 do not qualify: the accepted S1/S2 record gives DEP for every fixed mediator and label placement against W1. No I2 or I3 case is entered.

**Conventions.** RZ: $y_{t+1}(r)=G(\sum_{s\sim r}y_t(s))-y_{t-1}(r)$, with $G(s)=\lfloor(s+1)/3\rfloor$. For ternary $v$, $G(2v)=v$ and $G(v)=0$. The sublattice index is $\sigma=|r|_1+t \bmod 2$. K1 is $(y_{-1},y_0)=(1,0)$ at one site.

## I1 case list (fixed by the plan)

| Trace | Partner | Disposition |
|---|---|---|
| I1-a | K1 at $(1,0,0)$, orbit index 1, state $(0,-1)$ | Decided in S2 (accepted record), class "neighbour, current slice $\varepsilon=-1$". Joint evolution is the exact product for all $t$: at each tick at most one of the two sites is nonzero, adjacent sites share no neighbour, and $G\equiv0$ everywhere. **Not BOUND.** Not retraced. |
| I1-b | K1 at $(1,0,0)$, orbit index 3, state $(0,1)$ | As I1-a, with $\varepsilon=+1$. **Not BOUND.** Not retraced. |
| I1-c | K1 at $(1,1,0)$ in phase, state $(1,0)$ | Traced below. |

The in-phase partner at $(2,0,0)$ is decided by K-BREACH-T (BREACH at $t=4$) and is not retraced. Its outcome is recorded under Controls.

## I1-c: in-phase partner at $(1,1,0)$

**Common-sublattice check (before tracing).** For the K1 at $O=(0,0,0)$, the nonzero entry is at $t=-1$, so $\sigma=0-1\equiv1$. For the partner at $P=(1,1,0)$, the nonzero entry is also at $t=-1$, so $\sigma=2-1\equiv1$. Both components lie on $\sigma=1$, as the plan requires for I1.

**Geometry.** $O$ and $P$ share exactly two neighbours, $X=(1,0,0)$ and $Y=(0,1,0)$, the bridging sites. This is the plan's in-phase partner (slice $-1$ sum 2). The operative fact is the violation of C at reading tick 1, sum $-2$. The square $Q=\{O,X,P,Y\}$ is closed: an exterior site has at most one neighbour in $Q$. Every site of $Q$ lies in $\partial Q$.

**Pass 1 (reduced by the two diagonal reflections of $Q$, which fix the initial state).** Let $u_t=y_t(O)=y_t(P)$ and $w_t=y_t(X)=y_t(Y)$. Within $Q$, $O$ and $P$ read $X+Y$, and $X$ and $Y$ read $O+P$. So, while all values are ternary and the exterior is 0,
$u_{t+1}=G(2w_t)-u_{t-1}$ and $w_{t+1}=G(2u_t)-w_{t-1}$.

| $t$ | −1 | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|---|---|
| $u_t$ ($O$, $P$) | 1 | 0 | −1 | 0 | 0 | 0 | 1 | 0 |
| $w_t$ ($X$, $Y$) | 0 | 0 | 0 | −1 | 0 | 1 | 0 | 0 |

$(u,w)$ at $(5,6)$ equals $(u,w)$ at $(-1,0)$, so the joint orbit has period 6. Every value is ternary.

**Pass 2 (full slices from tick 0; each site updated separately, exterior included).** "ext" is any of the 16 exterior neighbours of $Q$. Each has exactly one neighbour in $Q$.

| $t$ | $O$ | $P$ | $X$ | $Y$ | ext | Derivation |
|---|---|---|---|---|---|---|
| −1 | 1 | 1 | 0 | 0 | 0 | input |
| 0 | 0 | 0 | 0 | 0 | 0 | input |
| 1 | −1 | −1 | 0 | 0 | 0 | $O,P$: $G(0)-1$. $X,Y$: $G(0+0)-0$. ext: $G(0)-0$ |
| 2 | 0 | 0 | −1 | −1 | 0 | $O,P$: $G(0)-0$. $X,Y$: $G(-2)-0=-1$. ext: $G(-1)-0=0$ |
| 3 | 0 | 0 | 0 | 0 | 0 | $O,P$: $G(-2)-(-1)=0$. $X,Y$: $G(0)-0$. ext: $G(-1)-0$ |
| 4 | 0 | 0 | 1 | 1 | 0 | $O,P$: $G(0)-0$. $X,Y$: $G(0)-(-1)=1$. ext: $G(0)-0$ |
| 5 | 1 | 1 | 0 | 0 | 0 | $O,P$: $G(2)-0=1$. $X,Y$: $G(0)-0$. ext: $G(1)-0=0$ |
| 6 | 0 | 0 | 0 | 0 | 0 | $O,P$: $G(0)-0$. $X,Y$: $G(2)-1=0$. ext: $G(1)-0=0$ |

Slices $(5,6)$ equal slices $(-1,0)$. The two passes agree in every row. All values are ternary at every tick, and every exterior site stays 0 (MQ1). The state returns exactly at period 6, so by determinism (a return to the initial two slices) the joint evolution is this period-6 orbit for all $t$. This is a finite check, not a windowed claim, and lies well within HB3's 48-tick budget.

**Comparison with the product.** Run alone, each K1 gives $O$ and $P$ the values $1,0,-1,0,1,0,\dots$ and leaves $X$ and $Y$ at 0. The joint run first differs from the product at slice 2, where $X=Y=-1$. This follows the violation of criterion C at reading tick 1, bridging sum $-2$. It also differs at slice 3, where $O=P=0$ against the product's 1.

**Outcome: BOUND** under the plan's definition. The joint class stays confined (finite check, all $t$), never breaches (all values on $\partial Q$ ternary), and differs from the product.

**Pressure test of the favourable reading (§A.31).** The bound pair is a structure already in the catalogue. Write $a$ for the $O,P$ diagonal (the $A,D$ diagonal) and $b$ for $X,Y$. α's two-slice orbit is $(0,a)\to(a,b)\to(b,0)\to(0,-b)\to(-b,-a)\to(-a,0)$. So $-α$ at phase $t_K+5$ is the state $(a,0)$, which is I1-c's initial state $(\delta_O+\delta_P,0)$. I1-c is therefore K2 under oddness and a time shift. Two in-phase K1 components on a diagonal of a plaquette, started together, are exactly a phase of $-α$. The bound pair is K2 written as a sum of two K1 initial entries, not a new composite. (It is also the slice exchange of α's state $(0,a)$, i.e. K2 under time reversal; this is not needed for the identification.) Two consequences follow:
- **Stability.** S2 perturbed only α at phase $(0,a)$. Under oddness, a perturbation of I1-c is a perturbation of α at phase $(-a,0)$, which S2 did not test. Under time reversal it corresponds to a backward run of a perturbed α, which S2 also did not test. Neither reproduces S2's test, so the Π1 stability of I1-c is not decided here, and no perturbation was traced.
- **The operational content of BOUND is narrow.** Two K1 components placed in phase at diagonal distance 2 do not coexist as a product. They are the plaquette. No other fixed I1 placement gives a bound pair: I1-a and I1-b are products, and the in-phase $(2,0,0)$ placement breaches.

## Controls

| Control | Outcome |
|---|---|
| Plan control: anti-phase partner at $(2,0,0)$, state $(-1,0)$ | **SEPARABLE by C.** Sublattice: $|(2,0,0)|_1-1$ is odd, so the partner is on $\sigma=1$. The only common neighbour of $O$ and $(2,0,0)$ is $(1,0,0)$, and at distance 2 only condition (i) applies. At odd reading ticks the bridge reads $y_t(O)+y_t(2,0,0)=u-u=0$, and at even ticks both are 0. C holds through a joint period (4), so by JP it holds for all $t$. Pass. |
| In-phase partner at $(2,0,0)$ (K-BREACH-T, cited) | BREACH at $t=4$: $y_2(1,0,0)=G(-2)=-1$, $y_3=1$ at both ends, $y_4(1,0,0)=G(2)+1=2$. This is in the accepted S2 record and is not retraced. |
| No partner | K1 alone runs its isolated orbit (MQ5 singleton step). Pass. |
| Distance 3 | A partner at ℓ1-distance ≥ 3 is a product by MQ2(b): two closed singletons, all values ternary. Pass. |
| Oddness | Negating the I1-c input negates every row of both passes, because $G$ is odd. The outcome stays BOUND. Pass. |
| Time reversal (arithmetic only) | From slices $(5,6)$, the inverse $y_{t-1}=G(\sum y_t)-y_{t+1}$ gives, for $(O,X)$: $t=4$: $(0,1)$; $t=3$: $(0,0)$; $t=2$: $(0,-1)$; $t=1$: $(-1,0)$; $t=0$: $(0,0)$; $t=-1$: $(1,0)$. This reproduces the input. Pass. |

All controls are green. Read window: I1 has no packet, so $T_{\rm exit}$ is undefined. The exact period-6 return covers every window, including $[T_{\rm exit},T_{\rm exit}+12]$ for any $T_{\rm exit}\le33$.

## Outcome table

| Trace | Label | Tick | Basis |
|---|---|---|---|
| I1-a, $(1,0,0)$, orbit index 1 | Not BOUND (exact product) | — | S2, accepted, cited |
| I1-b, $(1,0,0)$, orbit index 3 | Not BOUND (exact product) | — | S2, accepted, cited |
| I1-c, $(1,1,0)$ in phase | BOUND, period 6, all $t$; identical to K2 (−α at phase $t_K+5$) | first difference at slice 2 | Two hand passes |
| $(2,0,0)$ in phase | BREACH | $t=4$ | K-BREACH-T, cited |
| $(2,0,0)$ anti-phase (control) | SEPARABLE | — | C, JP |

## What is and is not established (RZ, ternary window, these placements; unreviewed, hand level)

- **Established on paper.** At the fixed I1 placements, two K1 components in phase across a plaquette diagonal evolve as the time-reversed plaquette, which is confined, periodic with period 6 and not a product. At distance 1 in quadrature they are an exact product. In phase at distance 2 along an axis they breach at $t=4$. Anti-phase at distance 2 along an axis they are separable.
- **Not established.**
  - A composite outside 𝒦: the BOUND case is K2 under 𝒢.
  - Any motion or scattering of composites.
  - Any interaction at other placements, phases or partner types, including K2 pairs, which are gated.
  - Any I2 transfer or I3 label change, since neither was entered.
  - Π1 stability of I1-c: S2 tested only α at phase $(0,a)$, and neither oddness nor time reversal reproduces that test.
  - Any physical reading.
- **Novelty.** None is claimed. The literature check of L0 was shallow.

## Stops

None. The trace closed at period 6, within HB3. No case fell outside the fixed list, no premise was needed and no control failed. No computation is named, because none is needed for I1.

## §A.31 classification

| Item | Class |
|---|---|
| I1-c BOUND is K2 under oddness and a time shift | ELABORATING: it ties the I1 bound pair to the catalogue |
| I1-a and I1-b products; $(2,0,0)$ in-phase breach and anti-phase separability | CONFIRMING |

Assumption-watch marker: an I1 outcome of BOUND whose composite lies in the 𝒢-orbit of a catalogue structure is not a new composite; the entries still interact, since their joint run is not the product. A later interaction stage should screen its composites against 𝒦 under 𝒢 before classing them. Here a screen under oddness and time shift alone would have caught the case.
