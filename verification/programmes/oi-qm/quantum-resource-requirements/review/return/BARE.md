# Independent pre-packet argument

Screened return statement. No author or critic packet seen for this derivation. I previously wrote the initial D, including an exact return argument, so this is independence from the supplied follow-ons only. Time and commands in COMMANDS.log.

## Claim

Let E take real symmetric r by r matrices to complex Hermitian n by n matrices and D take the latter to the former. Both are positive, real-linear and trace preserving. Let ED remain positive on the full register with a qubit spectator. For r ≥ 2 write T = DE and

    δ = sup { ‖T(ρ) − ρ‖_1 : ρ real symmetric, ρ ≥ 0, Tr ρ = 1 }.

I obtain δ > 1/16, uniformly over all finite n and r. The norm is the whole trace norm. In the half-norm convention divide the bound by two. I do not claim optimality. The proof uses only positivity on one particular constructed register-qubit state. There is no assumed availability of any real three-level system as a subsystem of another theory.

## A completion of a two-dimensional real input

Fix the first two real coordinates and the corresponding projection Q. Restrict E to symmetric inputs on this pair. Write A,C for the images of the two slot projectors and B for the image of half the real off-diagonal Pauli X. Thus

    a²A + 2ab B + b² C ≥ 0    for all real a,b.

There exists a positive two by two block matrix with diagonal blocks A,C and with off-diagonal block B + iJ for some Hermitian J. Here is a proof to avoid requiring an unproved completely positive extension hypothesis.

Project the cone of positive block matrices orthogonally onto the subspace with Hermitian off-diagonal block, i.e. replace the latter by its Hermitian part. The projected cone is closed since the trace is preserved and bounded trace bounds positive preimages in finite dimension. Its dual within the subspace consists exactly of positive matrices with Hermitian off-diagonal block. Every such test matrix with blocks S,U,U,V is a sum, or limit of sums, of real two-dimensional pure projectors times positive register matrices. For S invertible diagonalize S^(−1/2) U S^(−1/2) into spectral projectors P_j with real eigenvalues b_j. Sum the outer products of (1,b_j) with themselves tensor S^(1/2) P_j S^(1/2), and add the lower diagonal remainder V − U S^−1 U ≥ 0. For singular S first add εI to S. The displayed inequality tests nonnegatively against all these dual elements, so finite-dimensional separation proves the completion.

Take the positive completion divided by two as a state ω of a reference qubit and register. Its trace is one. Equivalently let L act on complex-qubit Hermitian inputs by L(I) = A+C, L(Z) = A−C, L(X) = 2B, L(Y) = 2J for the conventional Pauli Y. Then

    ω = ( I ⊗ L(I) + X ⊗ L(X) − Y ⊗ L(Y) + Z ⊗ L(Z) ) / 4.

The map L is positive since contraction of the block matrix against a conjugated input vector gives the output on that vector's projector. It agrees with E on the real pair. Trace preservation for imaginary inputs is neither claimed nor required. In particular no ability to physically implement L has been used.

## Bounding the imaginary coefficient after real decoding

Put Γ_0 = DL(I/2), Γ_y = DL(Y/2), Γ_± = Γ_0 ± Γ_y. Both signs give positive real matrices and their average has trace one. Write R = I_r−Q, p = δ/2, q = Tr R Γ_0 ≤ p. This inequality follows from the return on the mixed state Q/2 and the effect bound by half the trace norm for traceless Hermitian errors.

For any real unit u in Q, let v be a perpendicular real unit in Q. The functional u^t DL(·)u is positive on complex qubits. In the real basis u,v its diagonal values a,b obey b ≤ p by the return on vv^t. Also a+b = 2g with g = u^t Γ_0 u. The imaginary off-diagonal part has absolute value at most √(ab), and Y in this real basis is unchanged up to sign. Hence

    |u^t Γ_y u| ≤ √(2p g).

Let H be an arbitrary real symmetric contraction. Diagonalize Q H Q on Q with eigenvectors u_j and values h_j for j=1,2. Set g_j = u_j^t Γ_0 u_j and W = Σ_j g_j h_j². The Q block of Tr H Γ_y has absolute value at most 2√(pW) by Cauchy–Schwarz. The R block is bounded by q since −Γ_0 ≤ Γ_y ≤ Γ_0. For each sign,

    |Tr R H Q Γ_±| ≤ √(Tr R Γ_±) √(Tr Q H R H Q Γ_±).

This is the Hilbert–Schmidt inequality applied to R Γ_±^(1/2) and R H Q Γ_±^(1/2). Averaging and using Cauchy–Schwarz again bounds both off-diagonal contributions together by 2√(q(1−q−W)), since Q H R H Q ≤ Q − (Q H Q)². Maximizing the resulting bound over H, including the real matrix sign of Γ_y, gives

    ‖Γ_y‖_1 ≤ 2√(p W) + 2√(q(1−q−W)) + q  for the maximizing H
            ≤ 2√((p+q)(1−q)) + q
            ≤ 2√δ + δ/2.

The last inequality is strict for δ > 0. If q > 0 the factor 1−q was dropped. If q = 0 the replacement of q by p is strict. This argument includes possible leakage into every one of the other r−2 real coordinates without a dimension factor.

## A joint state forces the opposite estimate

The register operation alongside the reference sends ω to a positive trace-one matrix ω' by assumption. Extend X,Z by zero on R to real matrices X_r,Z_r. Let M = D* X_r and N = D* Z_r be Hermitian contractions by positivity and unitality of the trace adjoint. On ω' the contractions X ⊗ M and Z ⊗ N each have expectation at least 1−2δ. Indeed the first expectation is Tr X_r T²(X_r)/2 by expansion. On each of the two real X eigenstates in the pair, T² errs by at most 2δ by contraction of trace norm under positive trace-preserving maps on Hermitian inputs. Take their signed half-difference. The same proof works for Z.

Suppose δ ≤ 1/16. The expectation of the symmetrized product of these two contractions is at least 2(1−2δ)²−1. To see this square their sum, bound its expectation below by the squared mean, and use that the sum of the two squares is at most 2I. But their symmetrized product is Y ⊗ (−i[M,N]/2), whose register factor has norm at most one. The Y coefficient in ω' is −E(Γ_y)/2. Thus

    1 − 8δ + 8δ² ≤ ‖E(Γ_y)‖_1 ≤ ‖Γ_y‖_1 ≤ 2√δ + δ/2.

At δ = 1/16 the outside expressions both equal 17/32, but the upper estimate is then strict. For smaller δ the left side is larger and the right smaller. This is a contradiction. The proof uses the ambient register's full positive cone with a reference and is not a statement about a restricted menu of physical auxiliary states or readouts.

## Attacks and limits before packet exposure

An ordinary exact isolated decoder exists by taking real part after embedding. It fails the qubit extension on a Bell state. For r = 2 an explicit admissible noisy version retains X,Z with factor 1/2 and erases Y. Its register channel is the convex mixture of identity and Pauli X and Z conjugations with weights 1/2,1/4,1/4. The worst full trace error is 1/2. This is a loose upper benchmark on any universal lower bound. Directly compressing the unknown decoding to a rebit and padding back would generally change ED, potentially losing its spectator positivity. This is why the R terms were kept. The completion is a mathematical positive state and could depend on E. Restricting the witness family could defeat this argument. No estimate of the cost of identifying that state experimentally follows.

I also considered a dual Schwarz proof using D* of two real involutions, their commutator, approximate preservation of squares and a state-dependent error estimate. The direct division into diagonal, off-diagonal and leaked imaginary coefficients above avoids the need to propagate those several errors. I did not need to invoke an exact projection theorem or to assume bounded register size across a sequence.
