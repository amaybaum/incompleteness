# KB: reworking of investigator B (V1 unless stated)
Notation as in B: C(q) = mean of cos q_i, cos w = C, x now, y before.

## 1. Necessary condition *(reworked, correct)*
The law is odd, so it has no quadratic term. At order four in the amplitude, conservation of Q = Q1+Q2+Q3+Q4 reads: Q2's cross term with the cubic force f3, plus Q4 after minus Q4 before, equals 0. Q3 only enters at orders 3 and 5. Q1 (charge P) enters at orders 1, 3, 5. On four waves with sum q = 0, sum w = 0 the Q4 difference has the factor e^{-i sum w} - 1 = 0. This needs only that **Q4 is finite there**.
- Finite range or absolutely summable: finite, theorem holds. Slowly decaying kernels may have the pole 1/(sum w): excluded by nothing here. In a finite box every Q analytic near the calm state has finite Q4, so there locality isn't even needed.
- Reflection of the net is a symmetry of the law, so odd and even parts are conserved separately. *Correct.*
- **Modulo something:** if Q changes only by multiples of a constant, then near the calm state continuity makes the change 0 (finite box). No escape.
- **Time-dependent density,** bounded in time with common range: its average over time is a time-independent conserved one with the same resonant condition. No escape. Unbounded: Q taken back to time 0 is trivially constant, but its range grows.
- **One quantity per chequerboard world:** add its shifted copy for the other world (they don't influence each other): translation-invariant again. No escape.
- **Not covered:** quantities not analytic at the calm state; V2; V3.

## 2. B's example by hand *(correct)*
U_a = sum over pairs (q_b.q_c)|q_e|² of the other three. Example (1;1,0), (1;0,1), (-5/3;-1,-4/3), (-1/3;0,1/3): U = 1/3, -5/9, 1/3, -7/3. Energy sum W U = 1/3 - 5/9 - 5/9 + 7/9 = 0. Momentum sum q U = (0, -16/9). V = -U/(2d²), so B's formula should give 8/9·(0,2)/(2d²) = (0,16/9)/(2d²). It does. The part from (d_i phi)^4 has a vertex equal for all four waves and gives 0 exactly (checked with fractions). ✓

## 3. A stronger theorem with a simpler proof
**Mirror quartet**, exactly resonant on the lattice and in periodic boxes, no long waves needed: b one component, a, c the others,
 q1 = (a,b), q2 = (c,-b), q3 = -(a,-b), q4 = -(c,b); w1 = w(a,b) = -w3, w2 = w(c,b) = -w4.
Two waves meet and exchange the sign of b. By symmetry V3 = V1, V4 = V2. With A = C(q1), B = C(q2), s = C(q1+q2), u = C(q1+q3), v = C(q1+q4):
 V1 = A - Bs - Au - Bv + 2AB², V2 = the same with A, B exchanged.
For beta = sin q_b: **defect = 2 sin b (A-B)(1+s+v-u-2AB)**, for long waves in d = 2: b³(c²-a²), as B's formula gives. Not zero for a != ±c, b != 0.
**Theorem 3'.** d >= 2. A conserved, translation-invariant quantity with a finite-range or summable density, analytic near the calm state, has **no odd quadratic part at all**: beta = 0, not only "no beta = bq".
*Proof.* Put g(a) = beta(a,b) - beta(a,-b), b fixed. The condition is g(a)V1(a,c) = g(c)V1(c,a). If g isn't zero near some point, take a, c, e there and multiply three such equations: V1(a,c)V1(c,e)V1(e,a) = V1(c,a)V1(e,c)V1(a,e) on an open set, hence (analytic) everywhere. But for long waves with the remaining components 0, b = 1, X = a², Y = c², m = d-1: V1 is proportional to f(X,Y) = m(XY+1) + X - 3Y. With the third value 0 the two sides are f(X,Y)(m+Y)(m-3X) and the same with X, Y exchanged; the coefficients of X²Y are -3m²-3 and m²+9. Contradiction. So g = 0: beta is even in b, and likewise in every component. As beta is odd under q -> -q, beta = 0. ∎ (Exact fractions, d = 2 to 5: the identity fails.)
B's restriction beta = bq + O(q³) can therefore be dropped.
**d = 1:** the vertex vanishes, the law is linear. d >= 2 is needed.

## 4. Runs (2.0 s of 30; sheets 1, 2 sealed)
Vertex obtained from the law by algebra with squares of amplitudes set to 0, not from B's formula.
| | momentum defect (relative) | energy |
|---|---|---|
| angle law, d = 2 / 3, scales 3, 0.5, 0.05 | 1.00 / 0.59 to 1.00 | <= 1e-7 (rounding) |
| control (d_i phi)^4 | <= 5e-12 | <= 2e-16 |
Direct run, 12 x 12 box, 400 ticks, 4 waves, **total momentum 0 at the start**: drift/eps⁴ = 6.594, 6.609, 6.636 for eps = 0.02, 0.04, 0.08; predicted 6.5885. Opposite phase: opposite sign. Control law with minus (d_i phi)^4: 0.0004, 0.004, 0.056 (goes to 0). Wave rule: 1e-16.
*Failed first:* my control with plus sign blew up from eps = 0.04 (unstable shortest wave). I changed the sign, sheet 2.

## 5. Theorems 1, 2
Reworked: correct. Own program, boxes 5x4 and 4x4x4, half of the tests with exact zero sums: errors <= 4e-15 (e, p), <= 1e-14 (Theorem 2); wrong flow 6.7 to 14.5. "Unique up to circulations" is quoted by B, not proved; I didn't prove it either.

## 6. Size *(heuristic)*
- Aligned phases: relative change per tick about k·slope², **either sign**, so it is an exchange, not a "loss". Random phases: zero on average at this order; the lasting decay is of order slope⁴ (T²), the same order as wave fading in F3, section 6.
- Compared with the interaction itself: 0.6 to 1, at every wavelength.
- As a source: the relative failure of the three momentum balances is about slope². Energy density in cell units is about slope². If cells have Planck size, the gravitational field over a length R (in cells) is about slope²·R². So the error is smaller than gravity's own neglected second-order terms by about 1/R². An **approximate** source for linear gravity is conceivable. Against it: errors in the constraints can add up over time; heat dominates the slope; ordinary matter isn't a weak wave.

## 7. Papers
- **H-count, GR 2.3:** s_H is the count "up to an energy-independent constant", with "the hidden sector's energy being the energy of the horizon first law". GR calls the identification with the energy conserved by the dynamics "an assumption", and says S1-S4 "do not supply it". The clash needs this identification. Given it, the volume entropy clashes in **every** state of finite temperature, not only calm ones: dS/dE = 1/T with extensive S. The wave rule and any ordinary heat bath clash too.
- **SM 4.2:** SM itself says for the wave rule "positive semidefinite at alpha = 1/d, with constant and, for even L, staggered null modes" and noncompact shells. E = 0 for the angle law: two free angles, a torus on even boxes. Compactness is a real gain. But SM asks for a "real positive-definite **quadratic** shell"; E isn't quadratic, so the sphere-Gaussian step isn't delivered by compactness.
- **Scalars:** SM 4.8.1 calls the basic object "a real scalar bijection, the lattice wave equation"; the two chequerboard worlds are there in SM 4.8 too ("the bipartite structure of the lattice itself"), read as staggered components. The massless scalar and its double exist already for the wave rule. The SM 9 sentence is about LHC searches and the H-link branch. New is only the reason (shift of an angle), not the number.
- **Balances, 4.10 and 4.12:** quoted rightly. But the wave rule's waves are free and "don't feel" the field, its density "can be negative in places", and 4.12's numbers have "no size and no sign". The angle law's density is never negative.
