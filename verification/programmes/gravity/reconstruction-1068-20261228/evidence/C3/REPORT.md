# Second check 3: K1's proofs on streams D, E, C, N
Derivations: `PROOFS.md`. Program: `c3.py`, 0.7 s.

**1a. Copied variables: CORRECT, hypotheses to add, slightly stronger.** Each cluster adds the width of a polytope. Laplacian + 2 turns it into a positive measure on finitely many arcs. Countably many arcs have area zero, but a constant density needs a uniform measure.
*Signed:* "In a shift-invariant state with independent variables, each fully copied to a fixed finite cluster (countably many types), a finite nonzero flat boundary density isn't constant on any open set of directions."
*Not covered:* random shapes, partial copies.

**1b. Fast-fading states: CORRECT.** Re-derived: cell terms, error T(D), second difference η₀/(16D²) ≤ 4T(D).
*Signed:* "If ε(r), the worst-case information from beyond distance r over all conditionings on nearer earlier cells, is o(r⁻³), the density can't be isotropic and nonzero."

**2. Reach theorem: CORRECT, full proof supplied.**
- *Reach:* Cayley–Hamilton gives reach ≤ tV + C. The largest root at imaginary wave number gives reach ≥ tV exactly. Neither needs stability. Checked on 300 exact integer 3×3 laws up to t = 12: no violation; V was below the naive reach in 79.
- *Speed:* log|largest root| − Vκ is bounded and subharmonic in the half-plane, and ≤ 0 on its edge. So it is ≤ 0 everywhere.
- *Touching modulus 1:* fractional leading powers below 1 are impossible, since some conjugate root would exceed 1.
- *Equality:* Hopf's lemma, then irreducibility.
- *Directions:* a touching point has only one supporting plane, so it lies inside a facet.

*Signed:* K1's statement, adding: "the law isn't nilpotent; V is measured as a flat front; equality removes dispersion for that eigenvalue on that line."

**3. Boost form: CHANGED STATEMENT.**
*Heat:* the identity is right, but "don't change" holds only up to the response tail. "Every local Hamiltonian law" needs an invariant Gibbs state, integrable brackets and a proved bound on responses. It holds in the continuum too.
*Signed:* "In such a state, |C(x,t) − C(x,0)| ≤ T × the summed mean response. Where this is negligible, any boost form errs by at least half of |C(y,0) − C(x,0)|, y² = x² − c²t²."

*Net or continuum?* A short new argument, stronger than the exact one: at great distance, two points with different x² − c²t² have nearly equal times. So F varies by at most 2ε.
*Signed:* "A stationary field with finite point variance v, continuous in mean square, with fading equal-time correlations, misses every boost form by at least **v/4** somewhere, on a net or in the continuum."
A net with finite cell variance always falls under this; a continuum field can escape by infinite point variance. The error sits near the cone at unlimited boosts. For limited boosts equal action can fit well; heat can't. **The useful division is heat against equal action, not net against continuum.**

**4. Freezing: CORRECT for unitary steps and Hamiltonian flows, with hypotheses.**
- *Unitary:* if T commutes with everything that commutes with E = F⊗1, then T is a function of E (double commutant), so T = f(F)⊗1.
- *Flow:* interior brackets with F(c) vanish. This needs a product phase space.

*Signed:* "If the generator equals, **as an exact identity on a full product space**, an outside quantity, nothing inside changes. For unitary steps 'generator' means: T is a function of E. Mere conservation of E isn't enough. Constrained or only approximate cases aren't covered."
*K1's classical theorem:* CORRECT, and simpler for one-to-one laws: a content sharing its energy with at least two others then never moves.

**Most useful for the programme:** 2 (complete) and the v/4 bound in 3, which needs its own check.
