# What shape does a capability boundary have?

This is the writer's synthesis after the [three sealed attempts](exploration/SELECTION.md). Take only closed upper performance regions in the nonnegative strength quadrant. The strengths $a=2A-1$ and $b=2B-1$ are centered probabilities of correct binary retrieval, so chance maps to zero. A negative value can always be avoided when fair guessing is possible. The two axes concern *different* best installations. A point in the interior requires one strategy whose record supports either request.

Mixing presupposes independent equipment choice with the selector available at use, or an implementation of the corresponding mixed protocol. A component may be deliberately weakened by replacing an answer with an independent fair guess. These are extra capabilities. Without them we give outer bounds and explicit attainable witnesses. Taking a closure does not buy infinite memory in a finite run.

## From laws to boundaries

| Model | Attainable upper region with the stated controls | Source of shape |
|---|---|---|
| Compensated two-contact example | Entire unit square | Both signs are present on one usable record. |
| Fair paired law with compatible record and rich copy controls | $a+b\le 1$ | At least one fair alternative on every record, perfect choice of either coordinate and mixing. |
| Paired stock or first disturbance model with optimal **total** loss G | $a+b\le 2-2G$ inside the square | Recovery attains $(1,1-2G)$ and its reflection, or approaches them. |
| Paired law with rich, disjoint physical destinations | Downward convex hull of the axial vertices and $(u_i,v_i)$ | The address weights determine a possible extra vertex. |
| One-slot or two-slot reply of the additive model in B | Depends on the final actuator, programming and input encoding | A poor switch can limit output even when both input digits arrived. |

For the clipped square the upper line is the definition of G. Equality of regions **also needs** the two endpoints. In A's adaptive survey keep X exactly and tolerate the residual error only in Y, or swap first. In C read X first, estimate the disturbance from later replies and decode Y, or reverse the order. For a mixture of those endpoints the retained installation tag needs no knowledge of the unknown source. Degradation fills the lower part. Each clipped-square example requires the two endpoints and the same admissible set when scoring the interior. In the pure fair, fixed-word case there may be only axes before mixing. When $G>0$ the line is a uniform restriction. When $G=0$ that conclusion disappears, even if the corner is never reached by a finite apparatus.

A useful extra test uses parity. When two answers can be computed on one classical record, XOR of the answers is an estimate of $X\oplus Y$ and can fail only on a union of single-bit errors. Thus
$$
A+B\le 1+P^*_{\rm parity}=\tfrac32+\tfrac12\,\mathrm{TV}(P_{\rm even},P_{\rm odd})
$$
for unrestricted decoding on that record, where the two laws condition on the true parity. Sharp examples store X and a noisy Y. This does not derive a reason for parity to be hidden. Even a laboratory capable of measuring parity exactly on some runs can have a tradeoff, as the single-bit record example demonstrates. An arbitrary one-bit function of the pair can answer any one binary question, including parity, but gives at most two distinct answer pairs for four equally likely starts. Its maximum sum is $3/2$. No particular pair of starts must coincide under *all* protocols.

## Why a circle would require more

In the fair example the balanced point is $A=B=3/4$. A quarter disk in strength coordinates would instead give $(1+1/\sqrt{2})/2$ for both. A partly clipped square can meet the disk at its balanced point by choosing $G=1-1/\sqrt{2}$. It then also permits $a=1,b=\sqrt{2}-1$, where the disk permits only $b=0$. Measuring the best balanced value alone has no power to identify the whole boundary.

[RetainedStrength.lean](https://github.com/amaybaum/incompleteness/blob/0fb48b8664a1da60236bcd62d9f8c5cc694d6cfc/verification/lean-mathlib/OIBridge/RetainedStrength.lean#L44-L90) concerns a different calibration. Write the far sign q and the two near signs t,w. For each triple of signs
$$
q(t+w)\le 1+tw,\qquad q(t-w)\le1-tw .
$$
Take means under two settings, with the same near product mean up to a difference of $2D$ and calibrated correlations $(G c,V s)$ and $(G c,-V s)$. Adding gives $Gc+Vs\le1+D$. The family of unit directions, or the particular one parallel to $(G,V)$, gives $G^2+V^2\le(1+D)^2$. The small D premise alone does not produce the unit directions or those correlation identities. Nor is this G the sum loss in the rest of the report.

### A classical control with a round boundary

For comparison only, grant a *single* one-use aperture with a rigid segment of length one and a selectable direction in the positive quadrant. Two one-shot rays carrying independent fair labels are at independent uniform transverse offsets in unit-width beams. One approaches parallel to the vertical axis, one parallel to the horizontal. Choose the orientation before learning the offsets. The segment starts at the common origin. A hit deposits the label and a flag. If both hit, retain both records. An unobstructed ray and its label leave permanently. Only this segment can intercept the rays. These geometrical, absorption, stock and no-other-contact conditions are deliberate extra assumptions. A second interceptor would be an attack.

The chances of capture are the projection lengths c and s. A miss leaves no evidence about the corresponding fair label, even given the other ray. Hence $a=c,b=s$ and independent degradation gives the quarter disk. A finite mathematical approximation uses rational points $((m^2-k^2)/(m^2+k^2),2mk/(m^2+k^2))$ with $0\le k\le m$ and independent uniform offsets on the corresponding midpoint grids. Their directions become dense. This comparison imports Euclidean geometry in an ordinary classical aperture. It neither derives Euclidean geometry from embedding nor postulates a quantum measurement. It gives a warning about attributing a measured shape to one microscopic explanation.

## An operational diagnostic

1. Check separate feasibility and the actual task, in particular the audience, time, control and physical readout.
2. Test simultaneous use, including the original resource that carries the first contact's disturbance. Single-use marginals can agree perfectly across rival models.
3. Use asymmetric weights in addition to a balanced average. Estimate the support in several directions. Observed points give lower bounds on the best achievable scores. A point outside a proposed cap falsifies that model under its conditions. Failure to reach the cap is not a proof of a universal limit.
4. Vary the initial mask law, the location of the display and the routes back to the source separately. If a larger installation evades the price, identify the new resource. A finite laboratory cannot exclude all possible equipment without a physical argument.

This investigation supplies no OI-specific predicted curve, external experimental validation or quantum reconstruction.
