# Terminal statement and endpoint review

Operator reviewer, 26 December 2026 UTC. Non-author source and statement reading only, with no build or replay. I compared lean/Preservation.lean and the inherited Forecast.Avg definition with §§6–7 of global/Reference.md and checked the finite-menu argument in global/Endpoint.md.

## Preservation

**Retain the conditional terminal inequalities.** Take a state in Exclusion.keep to be the unnormalized surviving branch. At each prefix the yes weight plus the next surviving mass is at most the current mass. Every later yes weight can decrease by at most δ in this transition. The final residual mass must be nonnegative. Conservation and the absolute-error version of (4) imply these weaker one-sided requirements. Only the ordered prefixes of the list enter, with the test understood as covering all later entries. For a zero-mass branch physical weights can all remain zero.

Exclusion.extend charges a tail of length k at most kδ. Exclusion.prefixBound bounds the sum of all original yes weights by initial mass plus the accumulated tail costs. Exclusion.triangular gives twice this cost as K(K−1)δ, with count defined by zero and successor in the scalar field. For K=50 this is a penalty of 1,225δ and must be less than 1/32 to preserve the strict five-setting gap when charged alone. Exclusion.threshold takes δ=0, unit start, a positive denominator L+B and the exact transfer identity as hypotheses, giving score ≤ B. The all-zero coefficient matrix needs its separate trivial case. The proof covers the inequality without identifying every actual first-yes weight with its initial calibration.

Exclusion.support uses a common positive linear expectation p and pointwise domination g≤df with d≥0. The event is a common nonnegative remainder rule. For saturating and white transcript densities f and g, the assumed inequalities give r−ε ≤ E[g event] ≤ d E[f event] ≤ dε. This is the claimed terminal error bound after taking r=B/(L+B), d=D^k and dividing by 1+d. In five, r=5/16 and D=11/6 give 15/136 for one copy. Forecast.Avg alone imposes no finite enumeration. A finite transcript experiment with a common reference measure is a valid specialization.

**Boundary of verification.** The file does not construct the reference, prove its exclusivity, derive its transfer identity, prove instrument availability or supply the quantum updates. It does not derive the transcript densities, the likelihood bound D^k, either calibration assumption, or the numerical substitutions. Uniform-controller polynomial continuation, the almost-sure stopping argument, and the characterization of quantum product tables remain written arguments. No positivity of every intermediate weight, source model, independence, or physical law is inferred from the algebraic lemmas.

## Endpoint

**Retain the strengthened cap and closure exclusion.** With one common state, fixed local measurements and cross-wing commutation, the positive absolute value R of each T dominates both signs of T and commutes with each Alice effect. Orthogonality of Q removes all cross terms in the sum of the T², without requiring Bob's measurements to commute with one another. The total second moment is at most five. The singleton target is b=11t/5. The equal-sign conditional target is ±a for a=√122 t/5, since QM=(10I+J)/5 and the gain numerator is 11·11+1.

For a direct limit check fix these target constants and set c=2b−a, so a≥c≥0 for t≥0. For each i on any approximating quantum table let F₊₊, F₋₋ be the pair effects, P their sum, p=E(P), β=E(A T) and Δ=E((F₊₊−F₋₋)T). Then E(R)≥β and E(P R)≥Δ. Expanding the two positive weighted squares with fixed centers a and c yields

    E(T²) ≥ 2(a−c)Δ + 2cβ − a²p − c²(1−p).

Sum these right sides over i to obtain an upper bound of five on a continuous affine expression of observed probabilities. No convergence of states, operators, conditional means or Hilbert dimensions is needed. In the limit p=1/2, β=b and Δ=a/2, so each summand becomes (a²+c²)/2. Thus

    [121+(√122−11)²] t² ≤ 25.

The cap is strictly below 5/11. This excludes the interval above the new cap through the singleton endpoint even in the closure. Equality at the new cap remains undecided. The eight-setting contrast and the lower five control at 1/√6 have the previously reviewed shared-read scope.

**Reading qualification.** Each Alice measurement must also use the same effects across Bob's choices when forming the sums over j. Read “Only the Bob observables” within the usual fixed-local-measurement hypothesis. The special reuse is of Bob's singleton operators across Alice's different settings. Alice's distinct singleton and pair measurements need no mutual operator identifications. Five additional Alice settings suffice here. No minimality of that count follows.
