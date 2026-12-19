# A. Two joint laws from one committed record

**Goal link (§A.47).** For #914, #1723, #1958 and #1973 M1–M3, determine the exact restriction imposed by one incoming information channel on both records across a genuinely later choice. A comparison of two scores alone cannot check the required cells.

## Statement and hypotheses

Let $s=(z,x,y)$ be any real unit vector, with the path coordinate first. This permutes the usual $(x,y,z)$ to $(z,x,y)$. The signs $b,t$ are $+1$ for true and $-1$ for false. The first sign must be committed before an independent choice, available at every preparation, between a direct path read $Z$ and a recombination read $X$. Use the full probability per launch at fixed setting. The exact binary target requires every missing, late, invalid or multiple read to have zero mass.

For $0\le D,V\le1$ the two tables are
$$
4P_Z(b,t\mid s)=(1+tz)(1+btD),\qquad
4P_X(b,t\mid s)=1+bDz+tVx.
$$
The first-sign laws at opposite poles have total variation $D$. Summing the cross table over $b$ gives the unsorted port law $(1+tVx)/2$, with visibility $V$ for $x=\cos\phi$ on the equator.

**Conditional result.** Under the source and read assumptions below a common stochastic response for the two tables exists if and only if $D+V\le1$ (`Records.Source.region`). Necessity follows from [`Records.necessary`](Incoming.lean#L109) applied to a matching response. For sufficiency, [`Records.Source.selector`](Selector.lean#L115) constructs the response and [`Records.Source.selector_exact`](Selector.lean#L129) verifies both tables under the stated calibration.

* The input space is arbitrary. At point $i$ let $\lambda(i)$ be a unit vector. Each input law weights one common positive linear functional $L$ by $r_s(i)=[s\cdot\lambda(i)]_+$, with $L(r_s)=1$. The admissible functions include all used coordinates and responses and are closed under constants, addition, subtraction, products and strict positive thresholds. Only their integrals enter. `Integral.pair` instantiates the laws by a two-term weighted sum. That check does not model the continuous sphere.
* All preparation information available to the response must be included in the incoming point. An auxiliary may be absorbed into the common response if its conditional law given the point is common. An auxiliary whose marginal alone is fixed can encode the preparation jointly with the point. In that case the density premise must be retested on the full input.
* At every point the two nonnegative four-cell rows have mass one and the same marginal for each first sign. This permits feedback and storage. `Kernel.stages` draws the first sign with this marginal and factors each joint cell through the chosen normalized conditional response, assigning a fixed plus on empty rows. Only the chosen test is read. `Source.normalized` transports the constraints to each preparation.
* Sufficiency uses calibrated hemisphere reads and arbitrary probabilistic staging. Necessity uses neither calibration nor physical availability of this staging.

## Necessity

At an incoming point write $q,u,w$ for the conditional probabilities of $Z(+,-),X(+,+),X(+,-)$. Write $Q,U,W$ for their integrated values, e.g. $Q(s)=L(r_s q)$. Since the first plus agrees at each point, $0\le q\le u+w\le1$. Matching averages alone would miss this step.

Take $c,d\ge0$ and $s_-=-cZ-dX$. The positive part gives $cr_{-Z}\le r_{s_-}+dr_X$ because $-cZ=s_-+dX$. With $v=[q-w]_+$ one has $v\le u,q$ and $q\le w+v$. Multiply the density order by $v$, add the $w$ term and integrate to obtain
$$
cQ(-Z)\le U(s_-)+cW(-Z)+dQ(X).
$$
`Kernel.three` also covers other densities satisfying this order. The two settings on $-Z$ use matched launches.

When $c^2+d^2=1$, substituting the targets gives four times left minus right equal to $c-1+d(D+V-1)$. If $e=D+V-1>0$, set $h=e/2$, $c=(1-h^2)/(1+h^2)$ and $d=2h/(1+h^2)$. Then $0<h<1$, the tilt is a unit vector and the expression is $dh>0$. This contradicts the inequality. The tilt depends on the excess. No single tilted test proves the entire bound.

## Sufficiency

Select a route with weights $D,V,1-D-V$ before the choice.

| Weight | First sign | Later path | Later cross |
|---|---|---|---|
| $D$ | Sharp path | Repeat that sign | Fresh fair sign |
| $V$ | Fair sign | Sharp path | Sharp cross |
| $1-D-V$ | Fair sign | Sharp path | Fresh fair sign |

For the last two routes the early coin is independent of the retained signal. `Source.routes` expands the three contributions. A sharp read along $n$ has plus probability $(1+s\cdot n)/2$. Thus the path cell is $D\mathbf1_{b=t}(1+tz)/2+(1-D)(1+tz)/4$. The cross cell is $[D(1+bz)+V(1+tx)+1-D-V]/4$. These simplify to the targets for every sign pair, including zero weights. `Source.selector_exact` proves both expansions give the requested law.

## Continuous interpretation and limits

On the unit sphere use bounded Borel functions and $L(f)=\int f\,d\Omega/\pi$. Each density is continuous. In polar angle about $s$ its integral is $2\int_0^{\pi/2}\cos\theta\sin\theta\,d\theta=1$. The base has mass four. Linear combinations, products and strict thresholds preserve bounded measurability. The great circles of ties have surface measure zero. Surface measure is unchanged by inversion and the half-turn about $n$, whose action on a direction is $2(n\cdot\lambda)n-\lambda$. Conditional division on positive rows and constant continuation elsewhere preserve measurability and return bounded probabilities.

Those facts instantiate the assumptions analytically. `Source.hemisphere` proves their algebraic implication. Inversion and null ties give $P_s(H_n)+P_{-s}(H_n)=1$ for $H_n=\mathbf1_{n\cdot\lambda>0}$. The difference is $L((s\cdot\lambda)H_n)$. Averaging this integrand with its half-turn gives $(s\cdot n)r_n$, whose integral is $s\cdot n$. This recovers the hemisphere calibration. The kernel proof quantifies over the functional and its laws. It does not construct surface measure in Lean.

The result concerns the two displayed sign laws. No adaptive continuation, resetting mechanism, physical isolation, accurate selector, renewal, empirical exclusion, general quantum instrument comparison or rule selecting outcome probabilities follows. A different input channel or disclosure of a selector or stored label changes the test. The proof uses ordinary linearity of expectation without imposing microscopic linearity, reversibility or a finite total state space.

## Kernel check

Use the Linux distribution for `leanprover/lean4:v4.33.0`. SHA-256 for the distribution archive is `4b3fb03c29a1e0a253fb1d11f9bae3725f19a0dc6fc09b3ea16d2c9df3349e2c`, for the executable `e8baaa71855a616dc351028f3ad2200051b0671f423a1696a100e809302d5550`, and for `Std.olean` `bd7dd991679db475b373dde6a810bec0c216fa058b4401bf206ca3fdfefad077`. Place only the named sources together in a clean directory. Use that executable as `lean` throughout. The imports here start at Std and proceed in the order below.

```sh
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Observables.olean Observables.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Responses.olean Responses.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Sphere.olean Sphere.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Incoming.olean Incoming.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Selector.olean Selector.lean
```

| File | Source SHA-256 | Combined output SHA-256 |
|---|---|---|
| [Observables](Observables.lean) | `30a4652d72162c8c84a37dc91f3668f48837ee1c55be960b62c6c9fb72d6bc73` | `2ad467ce13ece9f4a5a4023124034d1fe39e76845f62bfcc965ea9985413a3ba` |
| [Responses](Responses.lean) | `dd85a35d05a3c591108ceb3df393d84db9ccfb369e7cbddec64027e29358342d` | `2baa3435359b77948de61facf4b3defcea15763a38c598211b87422f962a1f4b` |
| [Sphere](Sphere.lean) | `8fa718258f35540eb9ee01983c0e82badb47a34f6d91e3a04f1ca09220a99910` | `1a6c335e1c11e9b8ec30342ba1648844502b0beeb2796d3538f6a5ea68aa5180` |
| [Incoming](Incoming.lean) | `2158124d3d1a25b62cfc65f239eb4c62b20dd710cc5b3d05d8e9ff3afe9c69ee` | `a752ac4b145f65cefd9460c30cc14a1d427f6760e593322018cf40e8ed54a823` |
| [Selector](Selector.lean) | `db576732218bf96bf232d0a033821c4eab8808c2698ab3089eae3b2d69bff7fc` | `aa81d62ca20939f240a06a71a72f31e8959502f3479e0c76c9368955ce056f6e` |

Each final command exited with status 0. The `#print axioms` commands name the principal declarations.
The reports list exactly `propext`, `Classical.choice` and `Quot.sound` for `Records.Integral.pair`, `Records.Integral.weighted`, `Records.Kernel.causal`, `Records.Kernel.observed`, `Records.Kernel.three`, `Records.Kernel.stages`, `Records.Source.normalized`, `Records.Source.hemisphere`, `Records.Source.three`, `Records.fourTargets`, `Records.Matches.test`, `Records.tiltWitness`, `Records.necessary`, `Records.Source.routes`, `Records.Source.cells_row`, `Records.Source.selector`, `Records.Source.selector_exact`, `Records.Source.region`.

These are local checks of the displayed implications. Independent review and clean replay are separate checks.
