# Independent calculations for the final reading

These are post-exposure checks of the arguments in the supplied packet. They concern classical predictive records and a single calibrated quantum specimen.

## Matching calculation

Let S be a uniform later shift in a menu of m distinct nonzero shifts. It is independent of the label U and the entire classical record T jointly. Write X for the sign vector fixed by U. Conditional on T, any permitted stochastic answer has mean signed score at most that of choosing one optimal signed edge per shift. Both signs are permitted so this maximum dominates abstention. The resulting score averaged over shifts at fixed X is a quadratic Q in the signs with coefficients ±1/m. Edges are distinct.

For a uniform sign table, replacing one coordinate at a time by a standard normal raises the exponential moment at any nonnegative tilt λ in the integrable range. Conditional on the other coordinates the exponent is affine in this coordinate and cosh w ≤ exp(w²/2). Writing Q=gᵀAg/2 after the replacements, A has trace zero and squared Frobenius norm 2/m. Its eigenvalues a_i obey |λa_i|≤L=λ√(2/m)<1. The Gaussian integral gives

    ln E exp(λQ) = (1/2) Σ_{j≥2} Σ_i (λa_i)^j/j ≤ [−ln(1−L)−L]/2.

The integrands are nonnegative, so integration in the replacements is legitimate. For the two-field-element prior every nonempty sign product after cancellation averages to a root frequency of a nonzero binary polynomial of degree at most d−1. The bound ζ=(d−1)2^(−s) holds also for the constant sign position since the zero exponent has coefficient 1. The absolute coefficient sum before cancellation in each power Q^j is one. Consequently this prior increases the exponential moment by at most ζ exp λ. Compare the joint law of U,T to the product of its marginals by exponential tilting. Under the product, at every T the preceding moment bound applies. Under the joint, E Q ≥ v. Nonnegativity of relative entropy gives B as in SEED. The decoder's ignorance of future choices at preparation and the independence of S from the joint pair are essential.

## Early record and interpretation

Against the law of an arbitrary single-copy POVM on I/d, the likelihood ratio for a result with trace-normalized effect E is X* E X. Its uniform-sign second moment equals 1+4 Σ_{i<j}(Re E_ij)² ≤3 by positivity and unit trace. The four-sign perturbation is bounded by ζ(Σ|E_ij|)² ≤ ζ d². Jensen applied to the logarithm under the joint law gives the logarithm of the second moment under the reference law. The chain rule removes the nonnegative divergence of the true note marginal from that reference. For joint TV β at fixed prior on p-bit labels, split each joint law into its overlap and residual. The entropy of the label given the note differs from the corresponding average with the flag revealed by a number between zero and h₂(β). The residual entropy range costs at most βp. Thus J follows. A bound on note distributions with U discarded would not suffice.

For any common-label coupling,

    I(U;T|N) = I(U;T) − I(U;N) + I(U;N|T).

The positive last term admits side information synergy. For example a uniform pad and the corresponding masked word can each have zero information alone. For independent common coins R and the remaining records W,H,D in that order, apply I(U;R)=0, H(W|R)≤bV, I(U;H|R,W)≤S, H(D|R,W,H)≤C. This proves the resource inequality for a fixed set of sites or an encoded choice of sites. Variable timing, addresses, or termination need the same accounting. The causal radius bound follows by monotonicity for positive b,A,ν.

Under the ideal late measurement the shift and returned edge are independent of U, and the parity is one bit. Hence I(U;answer|S)≤1. Measuring a privately randomized shift early gives exactly the same mutual information about U as that late output. This procedure has no assurance of answering a separate future shift. The operational distinction is predictive sufficiency for an independently selected query. The bound B−J does not require joint physical access to the two counterfactual records.

## Finite checks

The exact comparisons in audit.py use rational bounds on logarithms from the positive series for twice atanh with a geometric tail. At n=20, L<24/25 and 1004 ln 2>695 imply that the log moment is less than ln 6. The finite-width bridge loses at most (.98·695)²/(2·2²⁰) nats. The early note term before discrepancy is less than 1.6 bits by comparing fifth powers. The independent entropy calculation checks h₂(.01)<.081 by integer powers. These estimates confirm all three conservative thresholds in the paper.

At n=12, L<4/5 and exp(2c(4/5))=5/exp(4/5)<4. Also 52 ln 2>36. This yields a clean signed score at most (32 ln 2+ln 3)/36. Converting to success uses independent scorer coins on invalid outputs. A .02 TV allowance adds at most .02 to success. The separate one-carrier bound uses 2|Re E_ij| summed over one edge per shift and Cauchy, plus ζd. The .85 conditional ceiling leaves .05 to threshold .90. The missed-rejection calculation needs a separate conditional lower bound .95 on a working apparatus. Exponential Taylor lower sums confirm the two tail estimates. Additional checks cover the two matched-return trial counts and the eight-error reporting bound.

The four-address control enumerates all 64 valid deterministic answer profiles for a fixed record and three shifts. At most four of 16 possible input tables fit any profile. Four messages attain the perfect law using a public uniform translate r of {0,1,2}. In one coupling, the early fixed shift-1 measurement returns the unordered pair containing r and the correct parity. This law is a measurement of the single specimen even though the coupling uses the same r. The code checks I(X;T)=2, I(X;N)=1, I(X;answer|S)=1 and I(X;T|N)=1. The contaminated record (r, parity at r for actual S) answers every shift correctly, has I(X;record) about .31128 and passes both marginal independence checks. The joint check detects it. Entropies of enumerated populations use floating logs. The count, probability and support tests are exact. Four finite examples of probability truncation check support preservation. objections.py tests the scope exceptions discussed in REVIEW.md. No control samples experimental data.
