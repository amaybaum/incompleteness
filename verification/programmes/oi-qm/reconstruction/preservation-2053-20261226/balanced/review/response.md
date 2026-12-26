# Endpoint and dilution response review

26 December 2026 UTC. Independent source and mathematical check only. I read Endpoint.md, the relevant dilution arguments and the requested Lean proofs with their definitions. I ran no code or Lean checks.

**Disposition.** Retain the quantitative exclusion, including closure, and the conditional five-column batch bound. I found no algebraic error. One wording qualification matters. Each fixed Alice query must have the same effects across all Bob labels, just as each Bob singleton must be common across Alice queries. I use the ordinary common-state model with commuting opposite-wing effects and joint expectations of their products. No identity between Alice singleton and pair effects is needed.

## Endpoint

For Q = 2J/5 − I and M = J − 2I, Q² = I and QM = (10I+J)/5. Thus the singleton moment is b = 11t/5. The equal-sign pair cells have conditional means ±a for Tᵢ with a = √122 t/5, since the numerator is ±(121+1). Orthogonality cancels every ordered off-diagonal term in the sum of Tᵢ², even for noncommuting Bob operators.

For a direct closure check fix these target constants and c = 2b−a. In any approximating law suppress i and put P = P₊₊+P₋₋, p = E(P), m = E((P₊₊−P₋₋)T), s = E(AT). The modulus R = |T| yields E(PR) ≥ m and E(R) ≥ s. Expanding the two positive terms with squares (R−a)² and (R−c)² weighted respectively by P and I−P gives

    E(T²) ≥ 2(a−c)m + 2cs − p a² − (1−p)c².

Both coefficients are nonnegative. The right side is affine in the observed probabilities. Sum before passing to the limit, using the common upper bound five. At the target (p,m,s) = (1/2,a/2,b), each lower bound is (a²+c²)/2. This proves [121+(√122−11)²]t² ≤ 25 in the closure, without convergence of operators or conditioning on small probabilities. It excludes a nonempty interval below and including 5/11. The shared-read construction through 1/√6 is consistent with this bound since ‖Mw‖² = 4‖w‖² + (Σw)² ≤ 6 for a two-coordinate unit disk. Sharpness remains open here.

Endpoint.bound correctly scales x,y by five in the tangent bound, with vᵢ = E(Tᵢ²). Endpoint.reject contradicts 11t = 5. The modulus, commuting-effect argument, moment hypotheses and closure are written steps outside those Lean statements.

## Dilution

Use centered records X−μ, uniform slot average, r = √n and independent fair signs. Then tagSum is U = Σ tags/√n. Fair conditioning supplies responseAt and orthogonality supplies second. Forgetting the other tags must genuinely reproduce independent blanks for this same procedure. The full forgotten record law supplies same, while obstruction needs only the indicated transformed second moments. No coupling across remote labels is used. Avg is a positive normalized functional on all functions, suitable in particular for finite records. Transfer, calibration and actual access remain assumptions.

Five.W is 5Q. Each transformed column response is at least 11(t−ε) from diagonal coefficient −3 and four coefficients 2. Squaring Wⱼ−5U and summing gives 550(t−ε) ≤ 125(1+δ)+125 by energy, hence 22t ≤ 10+5δ+22ε. This is the linear relaxation of Dilution equation (5) via √(1+δ) ≤ 1+δ/2. The stronger written bound follows by Cauchy–Schwarz and averaging the five squared directional norms. At N=20, n=625 even the linear test excludes half strength since 5δ+22ε < 5·54/625+22/40 = 0.982. These are population bounds conditional on the procedure and its error estimates. They do not certify a physical implementation or statistical confidence.
