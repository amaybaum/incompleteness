# A counterexample to a broader one-block claim

This is my own analysis after reading A. It addresses the last question in A/FIRST.md about the finite Walsh experiment. It is separate from the author's claims and requires independent scrutiny. It does not contradict the low-error lower bounds, the universal exact result, or the joint m-block result.

Let d=2^n with n≥32. Under the independent uniform label prior of the one-block experiment there is a classical one-way simulator with mean TV strictly less than .30 and I(X;L) ≤ 12d/n bits. It also admits an implementation using independent shared coins at expected prefix-free length ≤ 1 + 24d/n + 2 log₂(d+1) bits. At TV 1/3 it can use fixed length O(d/n) with shared coins. No efficiency claim is intended.

## Noisy sign record

Set w=√(n/(8d)), ρ=√(12/n), u=wρ=√(3/(2d)). All are in (0,1). Alice independently flips each bit of X so that the resulting W_i has conditional mean ρ X_i. Take L=W. This has mutual information d [1−h₂((1+ρ)/2)] ≤ d ρ² by convexity of Φ(v)=1−h₂((1+√v)/2) on [0,1], or its nonnegative series coefficients summing to one. Its unconditional entropy is d bits. The distinction is important.

For a sign string r, write

    H_a(r) = (∏_i(1+a r_i) + ∏_i(1−a r_i))/2.

For fixed W,Y set r_z=W Y χ_z using coordinatewise multiplication and D=Σ_z H_w(r_z)/d. Bob samples z with probability H_w(r_z)/(d D). These are positive and normalized. This is equivalent to tilting by cosh(atanh(w) Σ_i r_{z,i}). No setting reaches Alice.

## Normalization costs little

Each r_z is uniform over the cube under the label experiment, even at any fixed W. Thus E D=1 and

    E H_w(r_z)² = ((1+w²)^d+(1−w²)^d)/2 ≤ exp(dw²).

For z≠z' each sign occurs d/2 times in χ_z χ_{z'}. Expanding the product and integrating over Y gives E H_w(r_z) H_w(r_{z'}) = (1−w^4)^(d/2) ≤ 1. Hence Var D ≤ exp(n/8)/d ≤ 2^(−3n/4), using ln 2 ≥ 1/2. Dropping D changes the score vector in mean half-L1 by E|D−1|/2 ≤ 2^(−3n/8)/2. The unnormalized vector need not itself be a probability distribution. Convexity of the norm permits the same bound after averaging W given X,Y.

Independence of the flips gives E[H_w(W Y χ_z)|X,Y]=H_u(X Y χ_z). The target is V_z²/d for V_z=Σ_i X_iY_iχ_z(i)/√d. Averaging over labels and summing over z thus gives

    mean TV ≤ (2^(−3n/8) + E|H_u(R)−V²|)/2,

with R a single uniform sign string and V=Σ R_i/√d. Here Y is averaged only after the per-label absolute differences. This is exactly the order used by A.

## A finite bound

Direct expansion gives E V⁴=3−2/d and E V² H_u(R)=1+(d−1)u², as the tilted signs have pair correlation u². The previous second moment calculation and 1+x≤e^x give E H_u(R)²≤cosh(du²)=cosh(3/2). Consequently,

    mean TV ≤ [2^(−3n/8) + √(cosh(3/2)−2+1/d)]/2 < .30

for n≥32. The last inequality follows from cosh(3/2)<2.353, checked by a rational series in audit.py. The estimates are intentionally loose. This argument does not give a pointwise guarantee over the labels.

## Communication with shared randomness

Use an independent public list R of iid uniform sign strings. Alice draws K~Bin(d,(1+ρ)/2) independently of X and R. She sends the positive integer J indexing the first list entry with exactly K coordinates matching X. Given X,K this index is geometric with parameter p_K=binom(d,K)/2^d. It is finite almost surely and the selected entry is uniform on that Hamming shell. Mixing over K gives exactly the required law of W given X. Bob uses that entry and the decoder above.

Coding J as its binary expansion preceded by floor(log₂ J) zeros is prefix-free. Jensen conditional on K,X gives an expected bit length at most

    1+2 E[−log₂ p_K] = 1+2 H(K)+2 d [1−h₂((1+ρ)/2)].

The equality follows from divergence of the two binomial laws, or from H(W|X)=H(K)+E log₂ binom(d,K). This proves the stated expectation. This implementation has full cut L'=(R,J), so I(X;L')=I(X;J|R) ≤ E length. Its raw storage including public randomness can be very large. The noisy sign record bound alone would not have established this expected message bound.

For TV 1/3 one can cap the code length at B equal to the ceiling of 32 times the stated upper bound on expected length. Transmit a one-bit flag plus B padded bits, using an arbitrary output on overflow. The extra mean TV is ≤1/32 by Markov, so the total is below 1/3. Only the public candidates with code length at most B are needed. The number of public coins or local operations may be enormous.

## Scope

The natural variable W saves information and leaves storage entropy d. Shared coins permit a separate short-message interpretation. Even though the construction works at TV 1/3 in one block, outputs with this marginal error in each of five blocks are not guaranteed to have joint TV 1/3. In particular the normalization estimate and the scalar discrepancy estimate do not tensorize into that promise. No conclusion about the minimum achievable error, interactive protocols, arbitrary POVMs, or the precise scaling at errors below .30 follows from this construction.
