# B. A sharp comparison on five joint events

**Goal link (§A.47).** For #914, #1723, #1958 and #1973 M1–M3, quantify what a finite set of complete launches can exclude under the incoming information and timing assumptions in [A](A.md). These are population probabilities. Sampling uncertainty and realization of the required instruments are separate questions.

## Exact statement

Take $(D,V)=(4/5,3/5)$ and $s_\pm=-cZ\pm dX$. Use the events $Q=Z(+,-)$, $U=X(+,+)$ and $W=X(+,-)$ in the notation of A. At $(c,d)=(12/13,5/13)$, the smallest possible maximum absolute error on the following **five probabilities** is $1/96$ for a calibrated source and the common stochastic response class of A.

| Event | Target | Attaining response |
|---|---:|---:|
| $U(s_-)$ | $1/130$ | $113/6240$ |
| $W(s_+)$ | $1/130$ | $113/6240$ |
| $Q(X)$ | $1/20$ | $29/480$ |
| $Q(-X)$ | $1/20$ | $29/480$ |
| $Q(-Z)$ | $1/10$ | $43/480$ |

`Source.sharp` characterizes all feasible common error tolerances. The assumption of calibrated hemisphere reads enters attainment. The lower bound holds for the positive-part source independently of this calibration.

## A one-sided allowance

Write $r_-,r_+,r_0,r_X,r_{-X}$ for the five densities, with $r_0$ at $-Z$. Define $m=\min(r_-,r_+)$ and
$$
G=cQ(-Z)-U(s_-)-W(s_+)-d[Q(X)+Q(-X)].
$$
For general admissible response masses $0\le q\le1$, $u,w\ge0$, `Integral.fiveBound` proves
$$
G\le L([cr_0-d(r_X+r_{-X})-m]_+)+L(m[q-u-w]_+).
$$
Pointwise, $r_-u+r_+w\ge m(u+w)$. After subtracting that lower bound, the coefficient of $q$ beyond $m$ contributes at most its positive part. The remaining term is at most $m[q-u-w]_+$. Integrate by order and linearity. If $h_Z,h_X$ are the two first-plus masses and $h_X=u+w+f$, with $f$ the first-plus mass with no valid late cross answer, the second positive part is at most $f+[h_Z-h_X]_+$ (`coverage`). Retain all such launches. Conditioning on successful answers would change the bound.

For the exact causal sphere both terms vanish. The two positive-part inequalities for $s_-,s_+$ give the density bound pointwise, and $q\le u+w$ follows from the pointwise first record. Thus $G\le0$ by `Source.five_le`. Coordinate errors in the displayed order have weights $1,1,d,d,c$ for $c,d\ge0$ (`Five.cost`). Apply each allowance only once.

On target, the two tilted entries are $(1-cD-dV)/4$. The equator entries are $(1-D)/4$ and the pole entry is $(1-D)/2$. Hence $G=1/26$, and the absolute coefficient sum is $2+2d+c=48/13$. Uniform error $e$ must satisfy $(48/13)e\ge1/26$.

Two changes give different tests. With tilt $(35/37,12/37)$, the deficit is $7/185$ and the coefficient sum is $133/37$, giving $e\ge1/95$. Keeping the original tilt but using only $U(s_-),W(-Z),Q(X),Q(-Z)$, A gives deficit $1/52$ with absolute coefficient sum $42/13$, hence $e\ge1/168$. The two settings at $-Z$ require matched launches. Neither changed comparison has an upper bound asserted here.

## Attainment from hemisphere reads

Use the open wedge $R(a,b)$ defined by $a(-\lambda_Z)>b|\lambda_X|$, where $a,b>0$ and $a^2+b^2=1$. Its halves are selected by $\lambda_X>0$ and $\lambda_X\le0$. On each half use the hemisphere $H$ with normal $-aZ\mp bX$ respectively. On the southern support the opposite transverse half lies wholly in that hemisphere. Each slice therefore has mass $(1+a)/2-1/2=a/2$. At the corresponding equatorial input only the matching half has positive density, and the wedge has mass $(1-b)/2$. These reductions also handle ties with the stated partition (`Source.south_reduction`, `Source.along_reduction`). Calibration on strict hemispheres fixes their integrals.

The inner wedge uses $(4/5,3/5)$ and the outer $(12/13,5/13)$. They are nested. Latch plus with probability $69/1920$ on the inner wedge, $949/1920$ on the outer difference and zero elsewhere. On plus, answer path minus or report the stored transverse sign. On minus, always give a late plus. `Source.attainer` checks every branch.

The outer difference has mass $8/65$ at $-Z$ and $7/65$ at either equator. Weighting gives the last three entries of the table. On the active positive half $r_-=cr_0-dr_X$, with the reflected identity on the other half. Each tilted entry therefore equals $(12/13)(43/960)-(5/13)(29/480)=113/6240$. This gives error $1/96$ on all five entries. No wedge or event frequency is fitted as a hypothesis.

The very same kernel gives first-plus probability $29/480$ at $X$ against target $1/2$ (`Source.missed_marginal`). Thus it supplies no matching error guarantee on the complete tables. This restricted construction assumes the stated binning, sampling, storage and readout. A discrepancy would challenge those source and response assumptions jointly and would not identify which physical assumption failed.

## Kernel check

Use the distribution, clean directory and commands in [A](A.md#kernel-check). Add the following sources from the same revision and continue there.

```sh
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Sectors.olean Sectors.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Discrepancy.olean Discrepancy.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Wedges.olean Wedges.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Witness.olean Witness.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Attainment.olean Attainment.lean
```

| File | Source SHA-256 | Combined output SHA-256 |
|---|---|---|
| [Sectors](Sectors.lean) | `d1c0bda04c2c5ffc8b8bf4b00a3645f39b40cd569ef431f5ca1e2134b191d4c3` | `a2988fa83676c085e5d891e4f63f35256c2dec9c9a9fcbe6ab70f74ff2482b2c` |
| [Discrepancy](Discrepancy.lean) | `a56469de54d94a58bcac4e1419bc8ed8ebe1cbd2bb73c55125e17bef63b454fe` | `7bac196b9b8b4ddcd5adf4fc3335444186f4437d611d45b04bb0f60b4fe82528` |
| [Wedges](Wedges.lean) | `15a57d5dad0a2813b99d839460c9d69a195a27a6e608cc1182e850b42eeaa814` | `a848bbda0cdd93e5e08f84d0d36eac1a975ddd42a0970adc952b56a4f5c82c46` |
| [Witness](Witness.lean) | `da390bcdfc834ee1e26be59bd56e97a10a62aa9814e1440d42fd2a49f456d1ed` | `fdf83df5c497c9a65e122985c7af2077665750e88924ac7e2a3d2d4c8f4b3f82` |
| [Attainment](Attainment.lean) | `a65e014f75e07d95060dbc304c44295e618b95451aaf75c1b753154edb4b6001` | `abfbd1dc9eead655c747e442123c8e2157c1a687c7516e5355219325a3eb337b` |

Each final command exited with status 0. The `#print axioms` commands name the principal declarations.
The reports list exactly `propext`, `Classical.choice` and `Quot.sound` for `Records.coverage`, `Records.Integral.fiveBound`, `Records.Source.five_le`, `Records.Five.cost`, `Records.Five.bound`, `Records.reference`, `Records.coefficients`, `Records.directions`, `Records.Source.lower96`, `Records.Source.changed95`, `Records.Source.three168`, `Records.Source.wedge_formula`, `Records.Source.south_reduction`, `Records.Source.along_reduction`, `Records.Source.south_slice`, `Records.Source.south_wedge`, `Records.Source.along_wedge`, `Records.Source.nested`, `Records.Source.attainer`, `Records.Source.paid_support`, `Records.Source.paid_transfer`, `Records.Source.gate_masses`, `Records.Source.paid_masses`, `Records.Source.recorded`, `Records.Source.attained`, `Records.Source.sharp`, `Records.Source.missed_marginal`.

These are local checks of the displayed implications. Independent review and clean replay are separate checks.
