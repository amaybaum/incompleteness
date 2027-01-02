# Second check 10: exact sources, and matter that feels h
Start 16:52 UTC; 1.3 s of processor time; two sealed sheets; proofs in `PROOFS.md` (Q1–Q7). One author, unreviewed.

## 1. K2's points
**All required changes are right, and I accept them.** My source headline was wrong.

*Second reading of K2's proofs:*
- **Repair of P5: correct.** It needs k⊥ ≠ 0 or m ≠ 0, which d ≥ 2 supplies.
- **Second symmetry of p: correct**, checked by hand. I didn't repeat the heating runs.

**The "argued" step is closed.** For x'' = a·Σ(neighbours) + b·x′ − x, with any a and b:

| Quantity | Place | Formula |
|---|---|---|
| ρ | corner | x_t² − x_{t+1}x_{t−1} |
| P_i | edge | a[x_{t+1}(n)x_t(n+i) − x_{t+1}(n+i)x_t(n)] |
| T_ij | square | a²[x(n+i)x(n+j) − x(n)x(n+i+j)] |
| T_ii | corner | a²[x(n)² − x(n+i)x(n−i)] |

In every cell, exactly: **ρ′ − ρ = D·P, P′ − P = D·T, T symmetric and local** *(proved; checked in fractions)*. Σρ is the known exact energy.

*Consequence (proved).* Add T to p′. Then OI's own **unrounded** waves are an exact source of the four exact linear constraints, for ever, by a one-to-one finite-reach rule.

*Supplied:* the tensor and its rule, the coupling, fractions, and a start whose field already falls off as 1/r. The waves don't feel h.
*Limits:*
- ρ can be negative in places.
- Kinds with different speeds are sources too, so free waves force no common speed.
- OI's **rounded** rule fails. The false source is exactly x_{t+1}e_t − x_te_{t+1}, with e the rounding residue *(checked)*.

This isn't evidence for OI.

## 2. Matter that feels h
**A construction, exact but without weight** *(proved)*. Let matter feel the double curl of h, and let it act back through a double curl. The rule stays one-to-one, and all four constraints are exact at every order. But the source has zero total energy and flow, so there's no 1/r attraction.

**An obstruction for matter with weight** *(proved at packet level)*.
*Assume:*
- a finite-reach rule on a fixed net in d ≥ 2, derived from an action;
- a source with non-zero energy;
- broad packets that move as bodies;
- the four constraints exact through second order.

*Then* packets can't deflect each other in general.

*Reason.* The constraints keep the totals of E and E·v. The action keeps the totals of ω and k. A general deflection respects both only if (ω+e)² = c²k² + m², or ω = αk² + const. No finite-reach law on a net has either form. So even exact Newtonian attraction is excluded.

*Not covered:* one-to-one rules without an action, changing nets, unlimited reach.

**Where exactness is lost.** In a Newton-like model the field's side balances exactly on the net. Matter's side doesn't. The rest per edge and tick is exactly −(a·g/2)(D_iψ)(D_ix)² *(proved)*. This is the failed product rule. For one wave it is the fraction **1 − cos k_i ≈ k_i²/2** of the force:

| Wavelength | Kept part, measured | cos k |
|---|---|---|
| 8 | 0.7074 | 0.7071 |
| 16 | 0.9241 | 0.9239 |
| 32 | 0.9810 | 0.9808 |

With the slope across the wave it is 0.9996 (predicted 1). The error depends on direction, and no rescaling removes it.

**How long are the constraints good?** *(estimate)* Let T_g be the ticks in which gravity would change the wave's flow by its own size.
- *Vector constraint:* error (k²/2)(t/T_g). One per cent lasts 0.13 T_g at wavelength 16, 5 T_g at 100, 500 T_g at 1000.
- *Scalar constraint:* error c·k²t²/(4R·T_g), with R the lump's size. The time grows only like the wavelength ℓ.

This assumes that second-order corrections remove everything except the k² part. I didn't construct them for the full tensor. Without them the constraints are good for only a fraction of T_g.

## 3. Corrected Answer for direction 15
> **Gravity's linear theory works on OI's kind of net, once its ingredients are supplied.** An explicit one-to-one rule keeps all four linear constraints exactly, even with rounding. Without rounding, its two waves can be given the wave law of OI's unrounded rule.
>
> **Free waves are an exact source.** The unrounded one-number rule has a local energy, flow and symmetric stress that obey the two required laws exactly. OI's rounded rule doesn't.
>
> **The obstacle is back-reaction.** For finite-reach rules on a fixed net that come from an action, the exact constraints and a general attraction between wave packets exclude each other (proved at packet level). Matter can feel the tensor with exact constraints only if its source has no total weight, or in ways this result doesn't cover. Otherwise an error of relative order k² remains. It adds up.
>
> **What this is:** linearised general relativity in a fixed gauge, on a staggered net. The tensor, its directions, constraints, coefficients, coupling and starts are all supplied. OI's rule has none of this. It isn't evidence for OI.
>
> **Open:** rules without an action, changing nets, and why OI's cells would carry a tensor.

## Correction of my own
Sheet 1 predicted that s − 2ρ never changes. That failed: it holds only if V = P at the start. Otherwise it grows by exactly 2D·(V−P) per tick (sheet 2, confirmed).

**Strongest objection:** the obstruction rests on packets as bodies and on an action.
