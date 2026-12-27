# Task: a detector at rest in an expanding space, lattice-type dispersion

Use only this file and your own knowledge and calculations. Don't open other files of the repository, other branches, GitHub or websites. Don't commit or push. Standard Python packages may be installed with pip.

## Setting
One space dimension, c = 1. Space expands exponentially with constant rate κ (a(t) = e^{κt}). A free massless real field has comoving wavenumbers q. The physical wavenumber is k = |q|e^{−κt}. With z = k/κ, which falls in time, each mode of the field obeys

χ″(z) + [Ω(k)²/k²] χ = 0, where Ω(k) = (2/ε) |sin(kε/2)| and ε is a fixed physical spacing.

For Ω = k this is the usual massless field, and χ = e^{iz} (up to normalization) is the usual vacuum mode.

A pointlike detector sits at rest at x = 0. It couples to the field itself. For signal frequency ω, the amplitude from one mode is A(ω) = ∫ dt e^{−iωt} χ(z(t)), up to a phase convention, and all modes give the same |A(ω)|² up to a factor that doesn't depend on ω. Let R(ω) be the ratio of the rate at which the detector gains ω to the rate at which it gives up ω, and b₀ = −d ln R/dω at ω = 0. For Ω = k, b₀ = 2π/κ.

## Questions
1. Suppose each mode starts at k = π/ε (the edge of the lattice's range) in the instantaneous ground state there. How does (κ/2π)b₀ − 1 depend on κε for small κε? Give the leading power, the coefficient, and whether the sign is fixed.
2. The same when each mode starts in an adiabatic state (the slowly varying WKB solution, to the highest useful order), at a chosen k below the edge. Is there a term of order (κε)²? Of order (κε)⁴? Say what your numbers can and can't exclude.
3. Treat the switching-on of the detector's sensitivity with care: a sharp cut at the start adds its own terms. Say how you separated them. Say whether an unsmoothed start would change your answer to 1.
4. How much of the answer to 1 comes from the mixing of e^{iz} and e^{−iz} at small z, and how much from the dispersion along the way?

Derive the answer first, then check it numerically with at least four values of κε between 0.02 and 0.2, and with a control (Ω = k) that could fail. Keep each run under a minute.

## Return
Your final message is the return, at most 900 words: answer, derivation, table of numbers, what is proved, computed or argued, weakest point, the decisive script, and what you knew about this question before.
