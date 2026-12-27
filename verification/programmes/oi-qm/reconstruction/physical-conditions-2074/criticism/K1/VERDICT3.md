# VERDICT3, critic K1 (K1.20 to K1.24; folders A3, R1)
OWN3.md was fixed before either folder was opened. Checks: chk3.py. A3.lean recompiled: no sorry, no added axioms.

| | Verdict | Reason / corrected wording | Layer | Known? (memory) |
|---|---|---|---|---|
| K1.20 | CONFIRMED (theorem); one supporting example REFUTED; the follow-on in R1 REFUTED as stated | Own proof, same four cases. State "one unchanging law". R1's clock hand x=sign cos(theta+t) does NOT satisfy T4: every definite angle makes x and x_s both certain. Replacement: hand with reading (cos th+cos(3th)/4)/(5/4): sharp at every t, x and x_{quarter} never both certain (sum of moduli <=1.01), 4 numbers, no disc. Or a ball with rotation. R1's "T3 dropped" test in check.py (1/2<1) tests nothing | paper | elementary; this use: don't know |
| K1.21 | CONFIRMED WITH CHANGE | No other body found under the premises; two independent proofs agree. Changes below | paper; step 2 exact and recomputed; Lean only brackets | method known (Masanes, Mueller et al.); statement with "one further number": don't know |
| K1.22 | CONFIRMED | Second order gives (v.a_perp)^2<=0, so v=0; single discrete laws via the normaliser. Holds for every body nonnegative on product readings, not only for the separable one | paper | yes for discs, probably |
| K1.23 | CONFIRMED | Two lines; needs only discs and nonnegativity. Reached by a real pair state | paper | yes |
| K1.24 | CONFIRMED WITH CHANGE | "Don't disturb" must read "**all laws AND readings used commute with y_R**". Commutant dimension 32, symmetric part 16 = complex Hermitian 4x4 (checked for two cells). Uses real theory for R plus cells, i.e. at least three cells; K1.21 delivers only pairs. y_R alone stays unreadable. Representation, not enforcement | paper | yes (Stueckelberg; universal rebit) |

## K1.21 step by step
0. Y invariant, zero on products: correct. Uses silently that preparing a product respects mixtures and gives ONE state per (a,b). Add it to the premises.
1. Normaliser: correct. Composing with flips and exchange is harmless although they needn't be laws, because they map product readings to product readings. Loophole: Y -> c-Y with c≠0 is left over. Body "separable x [0,c]", law Y->c-Y, satisfies the premises literally, since "sign change" means Y->-Y. Exact wording: "not composed of local rotations/reflections, exchange and **a reflection Y -> const - Y**".
2. Recomputed with own code over the rationals (no prime): 16 for the 9x9 block, 7 with normalisation: two rotations, J⊗J, J⊗B_w, B_w⊗J. Confirmed.
3. Every weight case checked.
   - (0,0): real parts ±gamma, shift and stretching of Y unbounded: correct.
   - (±1,±1): product of two sign-indefinite factors, correct.
   - (0,±1): (i) and (ii) recomputed; by hand and by brute force over r and kappa only r perpendicular to w with kappa|r|^2=1 survives; w=0 forces r=c=0. Correct.
   - rho'=±rho and the bracket: correct. This case isn't needed for the body: ONE one-sided set already suffices.
4. One-sided SU(2) is transitive on S^3 (tangent rank 3). So Omega contains all real pure states and all their projectors are readings. Correct. Exchange isn't needed as a law. Closure of the set of states and laws is used; harmless.

**Verdict on the body: exactly the real two-qubit states. No gap in the argument beyond the two wording changes.**

## Counterexample to "Consequence with A3" in R1
R1 says that preparing and reading cells at independent times gives A3's H1. It gives all products and all joint readings, but NOT rotation of one member of an already correlated pair. If waiting acts on both cells at once at the same speed, uniqueness fails:
 - Omega' = closed hull of the real pure states with weight at most 1/2 on the singlet.
 - It contains all products (their singlet weight is <=1/2) and is nonnegative on all product readings; its states are fixed by local statistics plus one number; common waiting preserves it; so does the non-local continuous reversible law exp(s(eps⊗sx+sx⊗eps)), because both fix the singlet.
 - The singlet isn't in it, so Omega' isn't the real qubit pair. (CHSH=2sqrt2 is still reached, by the state with XX=PP=1.)
A quarter turn of ONE cell takes that state to the singlet and destroys Omega'. Repair: add "**one cell of a correlated pair can be kept waiting while the other is held**" (or common waiting with two incommensurable speeds, whose closure contains all separate rotations). With that, K1.20 + K1.21 combine correctly.

## Which premises already carry K1.21
1. Disc with all readings sharp and separate reversible rotations: gives the 2sqrt2 bound alone and nearly fixes the weights.
2. "Exactly one further number": 8+1=9 is the dimension of real two-qubit states. Zero gives nothing (K1.22); more numbers admit other pairs (complex, 7). It is a count chosen by hand, and it selects REAL quantum theory, which isn't the observed one.
3. One interacting law reversible for insiders. Without it: mixtures of products, CHSH<=2.
Not circular: neither Hilbert space nor Y=sigma_y⊗sigma_y is put in, and Bell violation is an output. This is the strongest result on the three sheets. But none of the three follows from observational incompleteness, and K1.20 moves the disc to T1 (two numbers) and T3 (lasting sharpness), where T3 is a strong demand: it already forbids all damping, so "reversibility not assumed" is formally true but T3 nearly states it.
Scope: accessible states of one pair. Nothing for three or more cells.

## Lean
commute, wrong_sign, closes, jj_grows say what the report claims. They cover brackets only; wrong_sign and commute serve the part of step 3 that the body doesn't need. K1.20 to K1.24 must be labelled paper.

## Labels
K1.20: sufficiency; dropping any premise admits another world (T1's example to be replaced). K1.21: uniqueness, conditional. K1.22: necessity (of a non-local number). K1.23: bound = necessity, attainment = sufficiency under K1.21. K1.24: representation. Enforcement: none.
