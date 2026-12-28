# Check K2: C6 and C5
*I proposed the shift statement myself, from remembered theorems; the proof is C6's.*

## Part 1. C6, Theorem S: CORRECT, no gap
**Line by line**
1. P₁(0,k) is ± the product of the surviving roots: a non-zero whole-number sum of modulus ≤ 1, so one single term. Hence all surviving roots have modulus 1. ✓
2. Newton's identities give whole numbers; Parseval gives at most K² terms. ✓
3. The key step. Dirichlet makes all λ_j(k_i)^t return to 1 together. The limit points u_l come from r/t alone, so they are the same for all k_i, n and σ. On the other side all weights are positive, so no frequency cancels. A finite number of planes can't cover all n. ✓
4. The top power has a single term, so another power must cancel it: (m − m′)s is whole. ✓
5. Kronecker at k = 0. ✓
6. Both sides are analytic in k, so the factorisation holds everywhere. ✓

*Worth adding:* the dense open set exists because the discriminant of the square-free part is a non-zero analytic function. Dirichlet must give arbitrarily large t (it does).

**The theorem I would sign**
> Let one tick of a linear, translation-invariant law on Z^d (d ≥ 1), with finite reach and K numbers per cell, have a matrix T(k) whose characteristic polynomial has as coefficients finite sums of whole-number multiples of e^{ik·s}, s ∈ Z^d. Suppose that for every real k all eigenvalues of T(k) have modulus ≤ 1. Then there is one N ≥ 1 such that every eigenvalue is either 0 for all k, or satisfies λ^N = e^{ik·S} with a fixed S ∈ Z^d.

*(Whole-number coefficients of the law itself are sufficient for the third condition.)*

**Meaning.** Whole numbers without growing waves can only carry patterns along by whole cells; they can't make waves that spread or have a mass.

**Do the two consequences follow?**
- *No isotropic speed, d ≥ 2:* **yes**, for a speed c ≠ 0. On each branch ω = ω₀ + s·k, so the speed in direction n is n·s, with finitely many s. It can't equal c on an open set of directions.
- *No massive wave, any d:* **yes**, with m ≠ 0 *and* c ≠ 0. It fails even as an approximation to order k² near k = 0, since ω has no curvature on any branch. Not excluded: oscillation that never moves (x′ = −x_before).

**Limits to state**
- The result is exact, not about approximations. With growing K, many drift directions can imitate a round front.
- "No growing waves" excludes exponential growth only. Growth like a power of t may remain (x′ = 2x − x_before).
- Not covered: fractions, registers whose number grows, arithmetic mod q, nonlinear rules.

**Finite core (a), (b):** CORRECT.

## Part 2. C5
**R2, tetrahedral group: CORRECT with changed wording.** The proof holds: a cone at k = 0 forces U(0) = a·1; the slope matrices form a vector; a sum of one-dimensional representations contains none; the spinor types fall under T1 and T2.
- *Finite reach must be stated.* Without it a round cone is possible.
- *"However the turns act"* is too wide. They must act by constant matrices inside a cell. Components at different places in the cell aren't covered.
- *Only k = 0 is proved.* I can add: the slope along each net axis through 0 is the same whole number everywhere on it, so it is 0. By the same argument there is no round cone at (π,π,π), (π,0,0), (π,π,0) and their turned copies, nor on the three-fold axes through 0. General k stays open.

> *Correct form:* no norm-keeping, finite-reach carrier with two components at one place per cell, covariant under the twelve tetrahedral turns acting inside the cell, has a round light cone at k = 0.

**R3, partner nowhere light: CORRECT.**
- (i) Holds at every k, for any U (0 < θ < π, small coupling).
- (ii) As written, only existing light points are shown to stay. That *no new ones* appear needs one line: H² = 1 gives (iH − 1)⁻¹ + (−iH − 1)⁻¹ = −1 as matrices, so the calculation of (i) holds at every k.

*Own computation, other values (coupling 0.6, θ = 1.3), four directions, 512 grid points:*

| | speed | formula | points where the number of light waves differs | lowest partner frequency |
|---|---|---|---|---|
| waiting | 0.6422 | 0.6422 | 0 | 1.17 |
| never waiting | 0.7102 | 0.7102 | 0 | 1.40 |

**R4, no phase symmetry: CORRECT.** C² = −1, the norm is kept, c = 2cos δ.
