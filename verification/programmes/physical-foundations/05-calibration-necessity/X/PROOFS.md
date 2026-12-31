# Coordinator's proofs (written before reading any return)
Notation: s(A) hidden entropy as function of horizon area (nats). First law on a horizon h with surface gravity κ: dA/dE = 8πG/(c²κ) in the energy seen at the horizon. j = m'(0) (energy clause at first order: j = 1). β = s'(A)·j·8πG/(c²κ). τ = f·2πc/κ (H-slope: f = 1). e, ω: energy step and frequency of a probe, both on the clock that normalizes κ. a = e/ω at ω→0.

## X1. A two-state probe needs no reversal symmetry [PROVED, LEAN `two_state_balance`]
Let φ be any map of the total states (one-to-one or not), w a weight, finite on the shell. Divide the shell into "up" and "down". If w(φ⁻¹(up)) = w(up), then w(down→up) = w(up→down).
*Proof.* w(up) = w(up→up)+w(up→down); w(φ⁻¹ up) = w(up→up)+w(down→up). ∎
So P(d→u)/P(u→d) = w(u)/w(d) exactly. For uniform weight on a finite shell and one-to-one φ this is Ω(E−e_u)/Ω(E−e_d). No Θ, no reversal-even coarse states.
With three states a circular flow is possible (`three_state_current`: flows 1 and 0 at uniform weight). So GR's reversal condition is needed for several probe states at once, not for one two-state probe. Everything else, other visible matter included, then belongs to "the rest". Its weight function must have slope β; if that matter is spread over energies small on the scale 1/s'', it is β at leading order [ARGUED].
One-to-one is used only to make the uniform weight invariant.

## X2. One portable probe: two of three [PROVED, LEAN `portable_forces_count`, `one_slope_suffices`]
**Portable** = the ratio a = e/ω of one probe transition is the same at the horizons compared (both on the local static clock; a change of clock multiplies e, ω and κ alike).
At h: s'(A_h) j_h (8πG/c²κ_h) a = f_h 2πc/κ_h, so **a = c³ f_h /(4G s'(A_h) j_h)**. κ and the clock cancel.
(i) Portable ⇒ f_h/(s'(A_h) j_h) is the same for all h.
(ii) With f = j = 1 for all h of a family whose areas fill an interval: s' constant, **s = ηA + const. The area law is forced.**
(iii) Area law, j = 1, portable, slope at ONE horizon ⇒ slope at every horizon.
(iv) So of (a) the same s'(A) everywhere, (b) f = 1 everywhere, (c) one a for all horizons, a = c³/(4Gη): any two give the third.
Different probes at one horizon agree without further premise, since τ and β belong to the horizon.
**Reach within one background, fixed Λ:** black-hole areas run over (0, A_N), cosmological ones over (A_N, A_dS) as the mass runs from 0 to its largest value (A_N the common limit). One probe can visit both. So s' is forced constant on (0, A_dS) without comparing different Λ. Different Λ: comparison only, nothing carries a probe across.
**What it needs:** H-slope at each horizon used (textbook for black holes in the free-fall state; in Schwarzschild–de Sitter separately for each horizon's exchange), first law there, j = 1 there. Portability itself isn't derived from OI.
**Other gravity theories:** if the first law reads dE = (κ/2π)·dW·(const), the count must be proportional to W, not to A.
**A logarithm is excluded:** s = ηA + b ln A gives a_h = a∞/(1+b/(ηA_h)), unless f_h carries the same factor.

## X3. Compensation [PROVED from X2]
(τ, β) → (λτ, λβ) from t → λt is only a change of clock. On a fixed clock f must be matched by s'·j. ħ alone can't show this. Two readings can: S = A/4 fails by f/j (X4), and second order (X5).

## X4. What fixes the 1/4 [PROVED]
With l_p² = G a/c³: dS/dA = s'(A) = **f/(4 j l_p²)**. ε, σ and the area law have dropped out. 1/4 needs first law, one slope, and f = j. It doesn't need s ∝ A. The integrated S = A/4l_p² needs f = j along the family and s → 0 at A → 0.
In essence known: GR §5 names Hawking 1975. New is only that f and j can compensate and that the count isn't used.

## X5. Second order: exact thermality and a finite horizon [PROVED, LEAN `second_order`, `no_common_law`]
Second-order clause at fixed Λ: s(E−e)−s(E) = −β(e + e²/E_dS)+O(e³) (GR). Let e(ω) = aω + dω².
Exact thermal ratio to second order (H-balance), ln R = −τω: d = −a²/E_dS, so e isn't proportional to ω, and d depends on the horizon. A portable e(ω) then can't exist for two horizons with different E_dS.
If instead e = ħω for all: **ln R(ω) = s(E−ħω) − s(E)**, not −τω. For de Sitter: −τω(1 + ħω/E_dS+…).
So "full H-balance gives E_n = ħω_n + E_0" (GR §2.3) holds only when the curvature of s is neglected. Size at ħω ~ 1/β: about 1/(2 s_H).
For a black hole textbook tunnelling has the form s(M−ħω)−s(M).

## X6. The link count at first order in the shape [COMPUTED exactly, shape.py; use ARGUED]
Sphere r = R(1+δ·K₄), K₄ = n₁⁴+n₂⁴+n₃⁴−3/5: dA/A = 0 but dN/N = 0.3 δ. l = 0: both 2δ. l = 2: both 0.
So a sphere's average 3/2 isn't enough. An exchange that also deforms the horizon with l = 4 changes the count at first order without changing the area. Then β depends on where the energy goes, and one ħ for all exchanges fails. Universality forces the count to depend on area alone, not on shape or direction.
Limit: assumes that the horizon's shape in the lattice frame equals its deformation.
