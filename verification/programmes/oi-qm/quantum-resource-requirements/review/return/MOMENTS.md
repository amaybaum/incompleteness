# A second route to a finite test on the real system

This is a post-exposure extension of the sealed independent argument in BARE.md, prompted by RETURN.md's observable and finite-table targets. It is additional first-pass work, not part of the reviewed author or critic packets. No novelty or optimality claim. The two proofs use different information. The bare norm estimate remains useful as stated.

## Assumptions and tests

On the full real symmetric r by r state cone with ordinary trace, r≥2, let E encode into an arbitrary finite complex matrix register, and D decode. Both maps are positive linear trace preserving. ED acts positively on every register input with an idle qubit. Use right-to-left composition, write T=DE and h=T*. Fix a real coordinate plane with projection Q and extend its Pauli X,Z by zero to get X_r,Z_r. For A=X_r or Z_r let U_(A,+), U_(A,−) be the two nonzero eigenprojectors for eigenvalues +1 and −1. Use the binary effects (I_r±A)/2. A matched trial prepares one of those projectors and checks its own sign, which succeeds with certainty on the ideal input. Define

    m_k(A) = Tr A T^k(A) / 2,
    a_k = [ m_k(X_r) + m_k(Z_r) ] / 2,
    t_k = (1−a_k)/2.

Here t_k is the mean failure probability of the four equally likely matched settings at return depth k. This follows by taking the signed difference of the two preparations at each axis. Let η=1−a_1=2t_1 and q=Tr (I_r−Q) T(Q/2). Under the assumptions,

    0 ≤ q ≤ η,
    2 max(a_2,0)² − 1 ≤ 2√(η(1−q)) + q.                         (A)

The second depth in (A) only needs the mathematical composition T². Experimentally testing both depths requires the same memoryless map at both uses. The one-depth consequences below do not require a second physical use.

## Proof of (A)

A two-dimensional real source has a positive completion on a qubit. In detail, for the images A_0,C_0 of its slot projectors and B_0=E(X_r/2), seek a positive block matrix with diagonal A_0,C_0 and off-diagonal B_0+iJ for some Hermitian J. Orthogonal projection of the positive block cone onto Hermitian off-diagonal blocks has closed image, since it preserves trace and positive matrices of bounded trace are bounded. The dual within that subspace consists of positive block matrices with Hermitian off-diagonal. Each such test decomposes into positive sums or limits of a real rank-one two-dimensional matrix tensor a positive register matrix. For blocks S,U,U,V first take S invertible, diagonalize S^(−1/2) U S^(−1/2)=Σ b_j P_j, and use the outer products of (1,b_j) with themselves tensor S^(1/2) P_j S^(1/2). The remaining lower corner V−U S^−1 U is positive. Singular S follows by adding a small identity. Positivity of E on all real pair inputs therefore makes the proposed projected matrix nonnegative against the whole dual cone. Separation supplies the desired completion.

Use the completion divided by two as a reference-qubit and register state ω. The associated map L from the complex-qubit Hermitian matrices sends I,X,Y,Z to A_0+C_0, 2B_0, 2J, A_0−C_0, respectively, using ordinary Pauli matrices with upper-right entry −i for Y. It is positive by contraction of the completed block matrix against conjugated vectors, and agrees with E on the real pair. Thus

    ω = [I ⊗ L(I) + X ⊗ L(X) − Y ⊗ L(Y) + Z ⊗ L(Z)] / 4.

No trace preservation of L on all qubit inputs is needed. Neither L nor J has to be a generated device. The full idle-qubit hypothesis applies to this positive matrix.

Let Γ_0=DL(I/2)=T(Q/2), Γ_y=DL(Y/2), and Γ_±=Γ_0±Γ_y. Both signs give positive **real symmetric** matrices with trace one on average. Put R=I_r−Q. For any real orthonormal u_1,u_2 in Q let U_j=u_j u_j^t and set

    b_1 = Tr U_1 T(U_2),    b_2 = Tr U_2 T(U_1),
    g_j = Tr U_j Γ_0.

The positive qubit functional Tr U_j DL(·) has diagonal entries 2g_j−b_j and b_j, up to ordering in that basis. Its imaginary off-diagonal part is bounded by √(2g_j b_j). Real basis rotations preserve Y up to sign, so

    |Tr U_j Γ_y| ≤ √(2g_j b_j).

For A=U_1−U_2, the sum b_1+b_2 is 1−q−m_1(A). The real Pauli axis B perpendicular to A has m_1(B)≤1−q by the same identity. The sum m_1(A)+m_1(B) is 2a_1 by the invariance of the trace of a quadratic form on the two-dimensional axis space. Equivalently expand A=cX_r+sZ_r and B=−sX_r+cZ_r. Consequently q≤η and b_1+b_2≤2(η−q) for every choice of basis.

Take a real symmetric contraction H maximizing Tr H Γ_y, namely a sign matrix, and choose u_j to diagonalize Q H Q on Q with values h_j. Put W=Σ_j g_j h_j². Cauchy–Schwarz bounds the Q diagonal block of this trace by √(2W(b_1+b_2)), at most 2√(W(η−q)). The R block is bounded by q because −Γ_0≤Γ_y≤Γ_0. For each sign apply the Hilbert–Schmidt inequality to R Γ_±^(1/2) and R H Q Γ_±^(1/2). Averaging the resulting bounds for Tr R H Q Γ_± and then doubling for the two crossed terms gives a bound 2√(q(1−q−W)), since Q H R H Q ≤ Q − (Q H Q)². Thus

    ‖Γ_y‖_1 ≤ 2√(W(η−q)) + 2√(q(1−q−W)) + q
            ≤ 2√(η(1−q)) + q.

On the other hand ω'=(id ⊗ ED)(ω) is a positive normalized state. Let M=D*X_r and N=D*Z_r, both Hermitian contractions. On ω' the observables X ⊗ M and Z ⊗ N have expectations m_2(X_r) and m_2(Z_r) by direct expansion. The expectation of their symmetrized product is at least 2a_2²−1, by bounding the expected square of their sum below by its mean squared and each individual square above by identity. Their symmetrized product is Y ⊗ (−i[M,N]/2), whose register factor has norm at most one. Its expectation has absolute value at most ‖E(Γ_y)‖_1 ≤ ‖Γ_y‖_1 using the Y coefficient of ω' and trace-norm contraction on real Hermitian inputs. These bounds imply (A). In particular no assumption of simultaneous joint measurement of the two Pauli observables is needed.

## Three consequences

**Two observable errors.** Suppose ‖h(A)−A‖≤ε for A=X_r and Z_r, in operator norm. Then η≤ε and a_2≥1−2ε by contractivity of h on real symmetric matrices. If ε≤3/50, the right side of (A) is at most 2√((3/50)(47/50))+3/50 < .535. Indeed replace η by 3/50 and maximize in 0≤q≤3/50, where the expression increases. The left side is at least 343/625=.5488. This excludes ε≤3/50 using only these two observables. In the author's r=3 table one can therefore omit the P column and still obtain a discrepancy greater than 3/500 among the twelve remaining probabilities. For each effect error matrix the three diagonal entries are at most t in magnitude, and the normalized positive pair sums give off-diagonal entries at most 2t. The absolute row-sum bound 5t for each effect becomes 10t for the signed observable, as required.

**Four matched trials at one depth.** I obtain t_1>1/70. For one matched input U with failure effect B, write t=Tr B T(U) and ρ=T(U). Since B≥(I_r−U)/2, the weight of ρ outside U is at most 2t. Also H=h(B) is an effect with Tr U H=t. The second mathematical failure probability equals

    Tr Hρ = ‖H^(1/2) ρ^(1/2)‖_HS² ≤ (√t + √(2t))².

Insert U+(I_r−U) and apply the triangle inequality, using UHU=tU on the first term and H≤I_r on the other. Averaging yields t_2≤(3+2√2)t_1. If t_1≤1/70 then η≤1/35 and 2t_2<1/6. The left of (A) is at least 7/18 and the right is at most 2/√35+1/35<7/18. This is a contradiction. The matched tests require both signs of each prepared axis, including the negative superposition absent from the author's six inputs.

**Eight matched trials with two depths.** I obtain (t_1+t_2)/2>1/24. If t_2≥1/2 this holds immediately. Otherwise (A) implies

    1−8t_2+8t_2² ≤ 2√(2t_1)+2t_1 ≤ 8t_1+1/3.

The second inequality is a completed square with equality only for t_1=1/18. Hence 8(t_1+t_2)≥2/3+8t_2². Equality at 8(t_1+t_2)=2/3 would require t_2=0 and t_1=1/18, inconsistent with that sum. This proves the strict mean bound.

## Operational costs and caveats

If the only null model is perfect return, every matched trial succeeds there. Draw the four matched settings uniformly and freshly at random on each independent trial, or the eight settings including depth. Reject the error-free model on one failure. Under the respective hypotheses the probability of seeing no failure is bounded by (69/70)^N or (23/24)^N. At most 321 or 109 total independent trials therefore suffice for a .01 bound. In the second protocol the expected number of return calls in a full fixed 109 trials is 163.5 and the maximum 218. These ideal tests have no tolerance for preparation or readout errors. They answer a different statistical question from simultaneous estimation of the author's table. If the ideal can itself suffer losses, a one-failure rule is unsuitable. With an independently justified bound b below the applicable mean alternative c, thresholding the independent failure fraction halfway has error in either direction bounded by exp(−N(c−b)²/2) for independent identically distributed settings under those separated hypotheses. This does not justify the assumed separation in a noisy implementation.

The hypotheses are about full real inputs, stationary linear maps, a specified return interface and positivity on the entire register-qubit cone. These tests cannot establish those hypotheses, calibrate a memory bypass, prove that a new system is complex, or identify the origin of a failure. Conditional normalization on a state-dependent herald, correlations between retained trials, or assigning a different return for each setting removes the stated inference. All constants here are sufficient and may be far from optimal.

## Locating a failed qubit extension quantitatively

There is an explicit witness even if one drops the idle-qubit premise and keeps only positive trace-preserving E,D. Assume both one-axis operator errors are at most 1/20. The earlier bounds independent of the extension still give a_2≥9/10 and ‖Γ_y‖_1 ≤ 2√(1/20)+1/20 < 1/2. The completed input ω is positive. Its formal output ω' under the register map with idle qubit is Hermitian and has trace one, but positivity is now in question.

Write U=X ⊗ M, V=Z ⊗ N, B=(U+V)/2, C=(UV+VU)/2. These are Hermitian contractions. The previously evaluated formal expectations give Tr ω' B=a_2 and |Tr ω' C|≤‖Γ_y‖_1. For λ=9/10 define the register-reference effect

    F = [(I+C)/2 − 2λ B + λ² I] / (1+λ)².

The numerator is (B−λI)² + (2I−U²−V²)/4, hence positive, and the triangle inequality gives norm at most (1+λ)². The formal probability satisfies

    Tr ω' F < (3/4 − (9/10)²) / (19/10)² = −6/361.

Thus the premise can fail on a single specified matrix input and effect with a dimension-free margin. These matrices depend on the particular E,D. Existence of their mathematical specification is not a fixed universal laboratory setting, and selecting them can itself require extensive process knowledge. In the full-register setting they are legitimate independent preparations and effects.

Here is a robustness qualification for testing that **fixed** pair. The trace-norm operator bound on id_2 ⊗ ED is at most two, even without qubit positivity. To see this first note that the trace dual of ED is positive unital, so maps a unitary with spectral resolution Σ_j z_j P_j to Σ_j z_j H_j, with positive H_j summing to identity. This sum is a compression of the block diagonal unitary with coefficients z_j by the isometry stacking the square roots of H_j. Every square matrix contraction is an average of two unitaries by singular value decomposition and representing each singular value as a cosine. Thus the trace dual contracts all complex matrices in operator norm, and ED contracts trace norm by duality. For a rank-one input dyad |v⟩⟨w| of unit vectors on reference and register, the sum of the trace norms of its four blocks is at most two by Cauchy–Schwarz on the two reference component lengths of each vector. Apply ED to each block, use the triangle inequality, and extend by singular value decomposition.

Consequently a normalized input perturbation of trace norm at most α and an effect perturbation of operator norm at most β, remaining a valid effect, can change the formal score by at most 2(α+β) for a fixed ED. If α+β<3/361 the contradiction persists. This estimate grants neither the physical generation of a nonpositive extension nor robustness to a different operation under correlated input. It estimates how far a positive extension agreeing with the assumed maps is from the specified prediction for those preparations and readouts.
