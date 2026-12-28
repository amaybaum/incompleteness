# Critic K2 on direction 17
Own program `n1.py`, 0.6 s. Symbols as in D17: weights w_i, ρ; n = ln(clock rate); T temperature.

| Claim | Verdict |
|---|---|
| Theorem 1 | CORRECT, one line; **fails for whole ticks, OI's case** |
| "the induced 1/G is zero" | TOO STRONG |
| Theorem 2, 0.2527 | CORRECT; the reason given is wrong |
| 46% misfit | No content |
| "One entry is free of this"; "negative G" | WRONG |
| Verdict "no-go" | Holds, but only through the derivative-free part |

## 1. Theorem 1
It is the Gaussian integral over momenta. The dictionary is right: at fixed w, ρ carries exactly e^(−4n), so it does concern Newton's potential.

**Hidden hypothesis: continuous time.** For a rule in ticks, x′ = 2x − x_before − ρ⁻¹Kx, the kept energy contains the cross term p·ρ⁻¹Kx. I find

> F = (T/2)[ln det K − Σ ln ρ + ln det(1 − ρ⁻¹K/4)].

The last term couples places. So ρ *does* get gradient energy, and it is positive: 0.0119·T|∇ln ρ|² at w/ρ = 1/4 (formula and direct determinant agree).

**Worse for OI:** its value w/ρ = 1/3 is the stability limit. Let w/ρ vary by 5% about it, slowly: the largest eigenvalue of ρ⁻¹K rises from 4 to 4.08. Short waves then grow, and there is no thermal state. So the set-up can't be applied to OI's own value.

**What is really shown for continuous time:** F contains 2T·n per cell, linear, at fixed w. So the coefficient of |∇n|² depends on the dictionary. Read ρ as √−g|g⁰⁰|(1 + β|∇n|²): long waves notice nothing at leading order, but F gains −(T/2)β|∇n|², of either sign. "No gradient" is exact for the *weights* only.

**Masses.** (1a) is right. One slip: √−g = √ĝ·e^(−2n), so P1 needs m²e^(−2n), not e^(+2n), and e^(−n)R̂ in (iii).

**Missing from "Not covered":** whole ticks, and a coupling ½ξRφ². The latter gives a curvature term at first order, (ξ/2)⟨φ²⟩∫√−g R, with a sign of choice. It supplies R by hand; Theorem 2's term remains.

## 2. Theorem 2
Proof, sign and number are right. No further kind in this class can cancel the term, since all contributions are convex. A fixed mass term keeps this.

**Marked directions aren't the reason.** A perfectly round cut-off |k| < Λ in fixed coordinates gives the same form, with 1/5 instead of 0.2527. The reason is a *fixed set of places* that doesn't adapt to the metric.

**A cut-off that follows the metric escapes:** with ĝ^{ij}k_ik_j < Λ² the leading term is a constant times √ĝ. On a net this means that the number and arrangement of places change with the metric.

## 3. Two-derivative terms
**The 46% can be removed completely.** A redefinition u → u + c·∂²u, coefficients up to 0.024, turns the table into the exact curvature pattern (checked for variation along one axis). The misfit measures nothing.

**The "convention-free" entry isn't free.** The leading term has a slope, so non-linear redefinitions matter:

| Link weight as mean of λ | Gradient coefficient (×T) |
|---|---|
| geometric (D17) | 0.030 |
| arithmetic | 0.051 |
| harmonic | 0.009 |

(Wavelength 32.) Changing how ρ is read can reverse the sign.

*Rule:* while a derivative-free term exists, no induced G is defined, neither zero nor negative.

## 4. The strongest fair no-go
> *On a net with a fixed set of places, let free massless waves with nearest-neighbour energy Σp²/2ρ + ½Σw_i(Δφ)², in continuous time, be in classical equilibrium at one temperature. Their free energy per cell then has the derivative-free part (T/2)[⟨ln Σw_iε_i⟩ − ln ρ] for each kind. For no number of kinds is this a function of √−g alone, so at long waves the induced action isn't Einstein's, with or without a cosmological constant.*

This needs no gradient terms. For ticks it isn't proved.

**"Sakharov's road is closed for OI" would be far too strong.** Sakharov's proposal concerns the *quantum* vacuum. Open are:
- quantum fields, where kinds can contribute with opposite signs (section 6 has one sign);
- cut-offs that follow the metric, and changing nets;
- interactions, curvature couplings, kinetic energies that link neighbours;
- states out of equilibrium. OI's rounded rule heats.

## 5. Main objection
The calculation concerns a supplied medium, not OI. Movable weights, a thermal state and continuous time are added, and OI's own weight lies where the medium becomes unstable. The negative result comes from fixed places: in substance the known cut-off problem of induced gravity.

**"Equal-action noise" isn't the decisive question:** fixed places should again give a shape term (section 6 finds one). Ask instead whether *changing connections* can make the number of places follow the metric.

**Required changes:** add "continuous time" and the tick formula; delete "1/G is zero", the 46% and "negative G" as results; say "the places are fixed", not "the net is marked".
