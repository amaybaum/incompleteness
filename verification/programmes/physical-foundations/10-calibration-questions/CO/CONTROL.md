# The coordinator's control for thread A (written before any return was opened)

One chiral half, leading lattice term: iωφ = Wφ′ + gφ‴, W = 1 + v, g = ε²/24.

1. **Zero frequency.** With ρ = φ′ the equation is gρ″ + Wρ = 0. The outgoing mode without a partner inside is the solution that decays inside. Conservation of the norm current gives b₀ = 2KA²/(W₊C²): A = ∫ρ, C = amplitude of ρ outside, K = √(W₊/g).
2. **Linear flow:** ρ is the Airy function, and b₀ = 2π/κ exactly.
3. **W = D tanh(κx/D):** solved with hypergeometric functions. b₀ = (2π/κ) coth(√6 π D^{3/2}/(κε)). The shift isn't zero, but exponentially small.
4. **General smooth flow:** the first-order mode near the horizon gives b₀ = (2π/κ)(1 − ε²c₂/6 + …), c₂ = coefficient of x² in 1/(1+v). It is zero for the two flows above, not in general.
5. Numbers in `ctl.out`: three flows agree with 3 and 4; at finite ω the ratio goes to the same limit.

**Left out:** the other chiral half, the full dispersion near the zone edge, the start of new modes when space stretches.
