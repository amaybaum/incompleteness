# Critic K2 on direction 19
Own program `p1.py`, 0.3 s; one tiny algebra check ran outside the meter.

| Claim | Verdict |
|---|---|
| R0, R1, R5 (linear) | CORRECT |
| **R3, constraints good to relative k²** | **NOT PROVED as written; false for the rule as written.** Repairable |
| R4, equal speeds | CORRECT inside its ansatz |
| Planar test | Correct, but doesn't test the rule |
| "Now supported" lifetimes | Too strong |

## 1. The existence claim
**A real error.** R3 needs the free rule M₀ to follow general relativity's equations at order ε². It doesn't. R0's stress is T_minimal + G, with

> G_ij = −(c⁴/4)(∂_i∂_j − δ_ij Lap)x².

R0 mentions this "double curl" and then drops it. It has the *same* order in k as T. The linear constraints don't notice it, since its divergence vanishes. At the next order, products h·G spoil the identity at relative order **k⁰**.

*Test:* I added G to the author's planar program. Fall of the error per doubling, last step:

| | Scalar | Vector |
|---|---|---|
| without G | 3.95 | 3.98 |
| with G | 1.02 | 1.10 |

**Repair:** subtract G on the net, that is, add (c⁴/4)(D_iD_j − δ_ij Lap)x² to T. This is exactly divergence-free, so nothing else suffers.

**Further gaps**
- *The kick.* M₀ contains T(x), so it isn't linear. "2M₀N" must be the linearised M₀ at u_t applied to N.
- *The rule isn't written out.* "Centring forbids relative order k" must be shown term by term.
- *Starts* that satisfy the constraints at ε⁴ are assumed.
- *One-to-one is no achievement:* the second copy makes any rule reversible, and the copies may drift apart.

The bound covers the false source *per tick*, at one order, in lapse 1. It isn't convergence of solutions.

## 2. Equal speeds
One generator moves matter and tensor, so a mismatch leaves c_m² − c_g² at order k⁰. This assumes that matter reads h as a metric. Direction 20 reaches the same from other assumptions: Hamiltonian packets, general deflection, no medium. Neither covers a medium that marks rest, and a net marks rest. Equality is a *condition for consistency*, not a mechanism; here it is supplied.

## 3. The planar test
It checks an identity at one instant, for differences in space. There are no ticks, no M₀ and no evolution. With q = diag(A,A,B) there are **no gravitational waves at all**. So it shows that centred differences approximate Einstein's constraint identity in this sector, as expected. It couldn't see the error in section 1.

## 4. Lifetimes
Not supported beyond the free-fall time. Reaching T_g needs wave laws for lapse and shift. Its non-linear form, stability and short-wave growth aren't treated. Write "conjectured".

## 5. Is it more than a difference scheme?
**No, not in substance.** After repair: a consistent, reversible difference scheme for general relativity at second order, with local error k². Small additions: linear constraints and free source are exact, and free matter follows OI's unrounded law.

## 6. Statement I would sign
> *Let R0's stress be corrected by the double curl above, and let N be general relativity's second-order terms, centred in space and time. Then a one-to-one finite-reach rule on a fixed net should violate the four constraints, at order ε⁴ and for smooth starts that satisfy them, by a share of order k² per tick, while the expansion holds. The argument is a sketch: the rule hasn't been written out or run. Tensor, vertex, equal speeds, gauge and starts are supplied; contents are fractions.*

**For the owner:** *If one puts Einstein's equations into a grid by hand, long waves should obey them approximately; this doesn't derive gravity from OI.*

**Next:** write out the corrected rule and run it in three dimensions, in ticks, with a tensor wave.
