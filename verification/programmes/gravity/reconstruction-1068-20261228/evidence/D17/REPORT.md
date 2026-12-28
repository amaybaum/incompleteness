# Direction 17: induced gravity on a net
Start 16:50 UTC; processor time 1.5 s; sheet sealed before the program; all controls passed. Proofs: `PROOFS.md`. One author, unreviewed. Found on paper before the sheet: Theorem 1, convexity, the flat family.

## Verdict
**No-go for massless waves with classical heat.** They can't induce Einstein's action, even for static metrics. Site weights enter the free energy without any gradient, so Newton's potential gets no field energy. On the cubic net a term without derivatives also resists every change of shape and outweighs curvature at long waves. The only soft change without tuning is one scalar, which light doesn't feel. Mass terms change the first statement but don't rescue the form. A zero-point version (F4) also fails at leading order. So this isn't a road to gravity for OI's fixed net as it stands.

## Setting
Contents with energy Σp²/2ρ + ½Σw_i(differences)². Long waves read a metric: w_i = √−g g^{ii}, ρ = √−g|g⁰⁰|. F is the free energy at temperature T, the work for slow changes. That the weights can move is an added premise.

## 1. The two theorems
**Theorem 1** *(proved, exact)*. *Hypotheses:* classical Gibbs state; kinetic energy Σp_x²/2ρ_x; potential energy free of ρ. Any net, any number of kinds. *Claim:*

> F[w, ρ] = F[w] − (T/2) Σ ln ρ_x.

For static metrics the Einstein energy is −(1/16πG)∫√ĝ[R(ĝ) − 2|∇n|²]. Here *n* is the logarithm of the clock rate, and the w's alone fix ĝ. The term |∇n|² carries Newton's potential. Heat gives it the coefficient zero, so **the induced 1/G is zero.** This isn't special to nets.

*Not covered:* a mass or self-interaction that reads the same metric, since it contains ρ. A small mass m then gives a gradient term with 1/G = Tm/12, but terms without derivatives win for waves longer than 1/m. The curvature term has the opposite sign, so the two don't form Einstein's action *(argued on paper, after the run)*.

**Theorem 2** *(proved)*. *Hypotheses:* cubic net, nearest neighbours, positive slowly varying weights, massless waves without interaction. *Claim:* the term without derivatives is strictly convex in every change of shape. Near equal weights it is, per cell,

> (T/4)·G₀·|shear part of ln w|², G₀ = 0.2527 (Watson's number).

Coordinate freedom demands a function of Πw_i only. So the net is marked at order zero. At a wavelength of 1,000 cells a curvature term is smaller by a factor below 10⁻⁵.

*Unless:* a supplied function of the weights cancels it for *all* shapes. That tunes a whole function.

## 2. Two-derivative terms
Weights varying along axis 3 *(numerical)*:

| | b₁₁ | b₃₃ | b₁₂ | b₁₃ |
|---|---|---|---|---|
| net | 0.0097 | 0.0267 | 0.0037 | 0.0183 |
| best curvature fit | 0 | 0.0268 | 0.0134 | 0.0134 |

The misfit is 46%. Its meaning is limited: while the leading term is there, redefining the weights by their own second derivatives shifts these numbers.

One entry is free of this, the family w → λw, ρ → λρ. Its leading term is constant without tuning *(proved)*:

> F = (T/8)·G₀·∫|∇ ln λ|² + higher orders.

It's positive. Read as curvature, it would mean **negative** G.

## 3. What kind of force?
- **Shape changes:** a stiff medium. The response range is about 0.15 cell, apart from a weak tail ~T/r⁶ *(argued)*.
- **Common scaling λ:** a long-range scalar, if λ may move. Wave speed doesn't change with λ, so light isn't bent. A fixed mass term destroys the flatness.
- **Speeds:** if w and ρ are free separately, F falls without limit as speeds go to zero. There is no resting point.

## 4. Several kinds
One metric for all needs equal ratios w_i/ρ in every kind: **supplied**. The leading term is a sum over kinds, linear in the logarithm of each speed. Nothing pulls two speeds together.

## 5. Dynamics
F alone is static; inertia of the weights is a further premise. The medium's reaction isn't a local wave equation. For uniform shear the stiffness is 0.293 for changes without heat exchange between waves, and 0.253 in equilibrium. In between, energy is absorbed. This marks the medium's rest frame at order zero.

## 6. Zero-point variant (input F4)
For massless waves the uniform energy goes like ρ^(−1/2); a covariant volume term goes like ρ^(+1/2). They never agree, for any net *(proved)*. Shape changes are again stiff (0.178 ħ per cell). Gradient terms in ρ exist here; I didn't compute them.

## Limits and objections
- *Not covered:* moving metrics, off-diagonal weights, media out of equilibrium, kinetic energies coupling neighbours, changing connections.
- *Strongest objection:* Theorem 1 needs the dictionary in "Setting" and a fixed number of places. A cut-off that follows the metric could restore gradients of n.
- *Known in substance:* cut-off dependence of induced gravity; hot classical fields reduce to a static problem. Novelty unchecked.

## Recommended question
Does **equal-action noise** (energy ∝ frequency in each wave) do better? Site weights then get gradient terms. *It fails too* if its uniform term goes like ρ^(−1/2); by section 6 I expect that. Then only changing connections would remain.
