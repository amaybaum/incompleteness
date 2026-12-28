# Report D6: massive waves that don't fade

Start 16:02 UTC. Processor time 22 s of 150 s. Three sheets sealed before their runs. Proofs in `PROOFS.md`. Not checked by anyone else.

## Answer
**Yes, such a class exists, massive waves included. The price is that long waves become free: no force, no conversion.** For bare waves this price can't be avoided at first order in k (result 3). One limiting speed is preserved, not explained.

## The class
Each tick has linear steps, the same in every cell: shifts and mass rotations. It also has nonlinear steps on small blocks. These keep volume, the norm N and the sums Σxʲψ for all j < n, separately for each component. Example: change only n-th differences, keeping their norm. Exchange between kinds is allowed, and so is any dimension or coupling strength. The noise exp(−N/ν) is exactly stationary.

## Results

**1. The wave k = 0 is exact.** *Proved; elementary.* Σψ follows the linear part in every state, so mass and strength at k = 0 are unchanged. Differences must be within the **same** component. The control that mixes two kinds of different mass fades at k = 0.

**2. Protection theorem.** *Proved on paper; level 6 for the class.*
- After t ticks, loss and phase error are at most a constant times t²k²ⁿ. This needs no mixing or weak coupling, for any masses.
- If the disturbances are forgotten quickly enough, the loss is at most of order t·k²ⁿ. *(Forgetting is assumed. The matching frequency shift is argued.)*

A massive wave shows its inertia after about 1/k² ticks. So:

| Order | Mass | Inertial mass | Limiting speed |
|---|---|---|---|
| n = 1 | exact | shifted; fading competes | kept if forgetting holds |
| n = 2 | exact | kept if forgetting holds | kept |
| n ≥ 3 | exact | **kept, no assumption** | kept |

- So second differences give k⁴, as proposed. Third differences need no assumption.
- For n = 1 the inertia shifts less, the smaller the mass is in cell units.

**3. Converse: unfading means free.** *Proved on paper; necessary condition.* Take **any** one-to-one law of finite reach with a stationary, independent noise. If all its k = 0 waves keep full strength over a tick, their sum follows a linear rule exactly. Every long wave then follows free motion up to an error of order k·t. Difference steps aren't assumed.
- *Limit:* this bound is small only up to 1/k ticks. It doesn't exclude forces on the longer time in which inertia shows.
- *Escape:* a "dressed" wave, a nonlinear quantity that only overlaps with the cell sum. It needs its own kept quantity.

**4. No force.** *Proved on paper.* Without noise, any packets of width ℓ, of any kind and height, move freely for times much shorter than ℓⁿ. For n ≥ 3 that covers the whole time in which inertia shows. Conversion between kinds is equally invisible. For n = 1 and 2, weak effects on that time aren't excluded.
- *Escape:* objects built from short waves can interact strongly, but aren't protected.

**5. Simulation** (one dimension, two kinds, masses 0.1 and 0.3, unequal couplings, exchange; 60 ticks).

| Case | Loss at k = 0 | Power of k (kinds 1, 2) | Predicted |
|---|---|---|---|
| n = 1 | 10⁻²⁹ | 2.05, 1.99 | 2 |
| n = 2 | 10⁻²⁹ | 4.06, 4.08 | 4 |
| n = 3 | 10⁻²⁹ | 6.06, 6.03 | 6 |
| control: on-site step | 1.2, 1.0 | – | must fade |
| control: mixed kinds | 0.44, 0.44 | – | must fade |

- The loss grows like t^0.94 to t^1.03 up to 160 ticks (n = 2, 3; one wave number). This supports forgetting there; it doesn't prove it.
- Inertia at n = 1: the frequency shift is about 0.3–0.4 k² for both kinds. That is about 11% of the free curvature at mass 0.1 and 27% at mass 0.3. For n = 2 and 3 it is at most 0.2% of it at the four smallest wave numbers.
- *Correction:* the first sealed slope range failed for n = 1, because the loss had saturated. I changed it in sheet 2 after one short n = 1 test.

## Physical meaning (point 3)
- **The symmetry:** adding a constant, or for n = 2 a linear profile, changes nothing for the interaction. For the whole law, one may add a free solution with k = 0. With mass this is a uniform rotation. Known in kind, from memory: shift symmetry of Goldstone waves; Kohn's theorem.
- **Reason or input?** A new supplied input. I found no OI reason for it.
- **One limiting speed?** Kinds of different mass and coupling keep the speeds of the linear part. Equality is supplied.
- **One action?** Only N and the sums are known to be kept, so selection still points to equal action. But long waves get there last. From starts of 1.5 and 0.5, after 400 ticks:

| | k > 1 | k < 0.2 |
|---|---|---|
| n = 1 | 0.97, 0.97 | 1.23, 0.80 |
| n = 2 | 1.00, 0.99 | 1.42, 0.50 |

So protection also shields long waves from the mechanism that equalises action. *(Computed.)*

## Reach theorem and rounding (point 4)
The free waves obey the reach theorem: those with dispersion stay slower than the front. The linear massless rule keeps Σ(x − y), the protected quantity at k = 0. Theorem 1 of B excludes it for OI's rounded rule. A changed rule that rounds each *bond difference* oddly keeps it, on whole numbers and one-to-one. No stationary noise is known for that rule.

## Strongest objections
- Nearly built in: an interaction that can't see smooth waves can't disturb them. Result 3 shows that, at first order, bare waves have no other way.
- The noise has positive norm but signed frequency (K1's point). It isn't a vacuum noise.
- "Free" concerns readouts linear in the waves.

## Inputs
Linear part with its masses and speeds; phase symmetry and equal charge (weak F8); shift symmetry of order n; one-to-one rule (F9). F1–F7 aren't used.

## Recommended question
**Can a dressed wave persist in an interacting local law with stationary noise, and still feel forces?**
*What would show it hopeless:* a proof that in every such law, a persistent long wave overlapping with the cell sum has forces that vanish with k.
