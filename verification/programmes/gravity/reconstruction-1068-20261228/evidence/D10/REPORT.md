# Report D10: a protected speed in three dimensions?

Start 16:18:53 UTC. Processor time 79 of 120 s. Three sheets sealed. Proofs in `PROOFS.md`, unreviewed.

## Answer
- The task's theorem is **false as stated and true with one more hypothesis**: *the light wave has a partner of the same symmetry type.*
- **Without a partner** the speed in d = 3 is a whole number of cells per tick. No change inside the class alters it.
- **With a partner** a small symmetric change shifts it.
- On-site interactions in noise still shift the speed. One further rule stops this at any coupling: *interactions don't notice a uniform content or slope.*

## 1. Whole-number theorem *(proved on paper)*
**Hypotheses.** Net Z³; a one-to-one tick with finite reach both ways, differentiable at the empty state. Each kind has two components at one place, on which the three half-turns act as on a spinor. Kinds carry separate phase labels.

> On each net axis every wave of a kind moves exactly m cells per tick, m whole. If the cone is round, c = |m|.

- Waiting is allowed. Both components have one frequency at k = 0.
- *Reason:* on an axis the half-turn separates the components. Each is then a single one-way content, as in D8's one-dimensional argument.
- In the quiet world this holds at any interaction strength.
- With handedness and a reach of one cell per axis, all kinds have c = 1.
- *Strongest objection:* two components, spinor type and labels are supplied, and carry the result.

## 2. The three-fold turn destroys it *(proved on paper)*
> With the half-turns *and* the three-fold turn, a two-component carrier has c = 0, for every step set.

*Reason:* the speed would be whole along an axis, and √3 times it whole along the diagonal.

**Critic K2's point (b).** The doubt is right.
- The Weyl walk has three half-turns, and tick reversal joined with a diagonal half-turn. Its trace coefficients on the corners are (1 ± i)/8, so unequal. It has c = 1.
- *What excludes it is the three-fold turn.* Quarter-turns or cell-wise tick reversal do so too: they make the coefficients equal.
- "The class is empty" is true only if one symmetry group joins all steps.
- So exact cubic symmetry and a moving two-component kind exclude each other. The walk's cone is round only for long waves.

## 3. A partner frees the speed *(proved on paper; checked to 10⁻¹⁵)*
Take **any** norm-keeping finite-reach carrier U, any dimension, components and symmetry. Add a partner −U⁻¹ and turn the two into each other by a small angle φ, on site:

> sin ω′ = cos φ · sin ω, so c′ = c·cos φ in every direction.

- Kept: translations, point symmetries, tick reversal, phase, reach, handedness, exact masslessness. The partner isn't light.
- For the Weyl walk *never waiting* is kept too. That rule protects nothing once four components are allowed.
- Two waiting partners at any frequency ±θ also lower c.
- *Strongest objection:* the partner is new hidden content. For a fixed list with repeated types I haven't proved that a change always exists.

## 4. Interaction in noise *(order g² on paper; computed; simulated)*
*World:* two Weyl kinds, each turned by the other's size in the cell; stationary white noise, n per component.

- **The speed falls:** c = 1 − K(gn)². K = 1.29 along x and z, 1.04 along y, summed to 34 ticks; the tail isn't bounded. Unequal couplings give unequal speeds, and the cone loses its roundness.
- *Reason:* in d = 1 a wave meets each opposite noise line once. In d = 3 waves spread, so wave and noise meet again.
- "Only opposite handedness interacts", the analogue of D8's rule, gives the same K.

| Response two cells behind the front, 6 ticks | gn = 0.3 | gn = 0.15 |
|---|---|---|
| formula (x, y, z) | 0.098, 0.082, 0.098 | 0.024, 0.020, 0.024 |
| simulation, ±0.003 / ±0.001 | 0.027, 0.034, 0.036 | 0.015, 0.017, 0.019 |

- The first run **missed my sealed margin**: too strong for order g². The second agrees with the resealed trend, one value at its edge.
- *Strongest objection:* waves fade by about (gn)² per tick, so very long ones die before they oscillate.

## 5. The rule that protects *(proved on paper; two examples run)*
Call a law **blind** if adding a uniform content plus a uniform slope to any state adds only the freely moved slope afterwards.

> Blind is *equivalent* to: long waves respond identically in every state, to first order in k. With section 1, all speeds are then whole, in any noise, at any coupling.

So for protection in *every* state no weaker rule will do. In special noise one might; I have no example.

| Law (two kinds, unequal couplings) | Error on a slope of size 2, after 2 ticks |
|---|---|
| on-site turn (control) | 6 |
| blind, norm-keeping, noise stationary | 5·10⁻¹¹ |
| blind, full translation symmetry | 4·10⁻¹⁹ |

- First runs missed the sealed 10⁻⁹ (8·10⁻⁸, 0.015). More digits removed this. The third law also needed weaker noise: it runs away in strong noise.
- **No single example has everything.** The norm-keeping law repeats every three cells, so its *linear* part isn't protected. The other isn't norm-keeping.
- *Strongest objection:* weak long waves then hardly act on each other. I see no reason for blindness in OI, and it seems hard to reconcile with a long-range force *(argued)*.

## 6. Meaning for #2030
**Supplied transport** gives a common speed, but interactions or hidden partners may shift it. **Symmetry** of the net alone doesn't protect the speed; full cubic symmetry even forbids the simplest protected carrier. **Counting** protects it, but only with a bound on hidden content: one component per one-way content and label. That covers the quiet world. In a noisy world blindness, a symmetry of the interaction, is needed too. So a protected common speed in d = 3 is *possible*, but costs three supplied rules: half-turns, bounded content, blindness. None is derived from OI. Masses, bound patterns and gravity aren't covered.

## Failed or left open
- A blind, norm-keeping, fully translation-invariant interaction: not found.
- D8's tilted walk (c = 2cos δ) lacks the half-turns, so it's no counterexample.

## Known results *(from memory, provisional)*
Weyl walk: Bisio, D'Ariano, Perinotti, Tosini. Blindness: net form of the Galileon shift symmetry. I can't check whether sections 1–3 are new.

## Level and inputs
Sections 1–3, 5: proved for their classes, no non-author check. Section 4: level 2, one world. Supplied: components, half-turns, labels, blindness; F9 (ticks, one-to-one rules). No metric.

## Recommended question
**Is there a blind, norm-keeping, fully translation-invariant interaction with finite reach, and can kinds obeying it still exert a long-range force?** *Shown wrong* by a proof that such a law is linear.
