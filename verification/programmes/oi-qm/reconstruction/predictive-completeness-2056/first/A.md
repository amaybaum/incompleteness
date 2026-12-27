# Independent first return

Before starting I reported no known prior exposure to a proposed answer. I used the supplied brief, general mathematical knowledge and my own deductions only. I have no text of #2055 or definition of OI here. I cannot assess a specific study or attribute a physical postulate to it. I did no searches, reading of files, consultation, machine computation or formal verification. My only command is this write-only delivery. The finite check below is proposed, with hand calculations stated separately.

Write S = J − 2I for the five-setting signs and take t ≥ 0. Relabelling all Bob outcomes deals with negative t by replacing t with |t|. Positivity alone allows t ≤ 1. All constructions with zero means give the required full probabilities since the two means and the product expectation determine the four probabilities. Where necessary multiply both outputs by a common independent fair sign. Include the sign in the record if preserving certainties. Shrinking correlations can be done by a private sign flip on Bob with the appropriate mean.

## 1. Endpoints

**Local maximum 3/7.** For deterministic strings u,v the functional with weights W = 5J − 13I has value at most 60. Set the sum of v nonnegative by a simultaneous flip. Its possible sums 5,3,1 give sums of absolute entries of Wv equal to 60,36,60, respectively. The target scores 140t. For equality mix identical constant strings with probability 2/7 and (u,−u) with probability 5/7 where u is uniformly permuted with sum 1. Symmetrize signs. In the second term the diagonal is −1 and the off-diagonal is 1/5 since the square of the sum is 1. This gives the entire local interval by shrinking.

**Quantum maximum 5/11.** Let H = 2J/5 − I. This real orthogonal reflection has H:S = 11, where the colon denotes entrywise contraction. Use a purified state Ω and commuting Alice and Bob reflections A_i,B_j. This upper-bound model covers tensor-product binary measurements by ancillary dilation, using one embedding and one reflection per setting. For example each self-adjoint contraction T has a reflection with diagonal blocks T,−T and both off-diagonal blocks sqrt(I−T²) on a doubled wing. With F = H:C, one has

    2(5−F) = Σ_i ||(A_i−(HB)_i)Ω||² = Σ_i ||(B_i−(HA)_i)Ω||².

Hence the bound. The construction below attains it. A bound based only on a single four-correlation CHSH score would allow substantially larger t.

**What equality forces.** Conditional quantum laws average to the observed law with the same weights for every setting pair. Thus at the endpoint equality holds almost surely conditionally. Use one conditional realization at a time. The Alice vector state τ is tracial on the Alice algebra since A_i can be passed across the state as (HB)_i, which commutes with every Alice word. Cyclicity for words follows by iteration and linearity. An Alice polynomial vanishing on Ω therefore vanishes on the Alice cyclic space since τ(X*X)=0 implies τ(Y*X*XY)=0 by cyclicity and boundedness. All following Alice identities are on that space.

Put M = Σ_i A_i/5. Since (2M−A_i)Ω = B_iΩ, commuting the two operators yields (2M−A_i)² = I. Thus

    {M,A_i} = 2M²,    [M²,A_i] = 0.

The second identity follows by commuting the first with A_i. Certainty makes A_i = sI for some s = ±1, by its zero variance. Then M² = sM, giving central sectors M = sI and M = 0. On the first sector every A_j = sI by extremality of the average. On the second, Σ A_j = 0. Two equal certain signs s there are impossible. In fact the remaining three projections P_j = (I+sA_j)/2 would sum to I/2. Each would then be bounded by I/2 and hence zero. This also rules out three certain settings by the pigeonhole principle. The simpler parity argument for five scalar signs does not rule out two opposite certainties with three noncommuting observables.

Let m² = τ(M²). At equality m² = Σ C_ij/25 conditionally since the two wing averages agree on the state. Its overall mean is 3t/5 = 3/11. If K ≥ 3 then only the common-sign sector can occur, K = 5 and m² = 1. Consequently

    P(K=5) ≤ 3/11,    K ∈ {0,1,2,5},    E K ≤ 2 + 3(3/11) = 31/11.

These statements need neither access to a microscopic label nor a simultaneous measurement of incompatible observables.

**Sharpness and named settings.** Use a fair common constant sign on both wings with weight 3/11. On the other 8/11, fix a preferred Alice index i and choose j uniformly among the other four. Set A_i = sI, A_j = −sI with s fair. Use three coplanar trine reflections on the remaining indices, e.g. cos θ Z + sin θ X for θ = 0, 2π/3, 4π/3 with Pauli Z,X. Take the maximally entangled two-qubit state and B_k = −A_k transposed. In this part the diagonal is −1. The special pair has product +1, mixed trine and scalar pairs have product zero, and distinct trine pairs have product 1/2. After averaging j every off-diagonal is 1/4, including pairs avoiding i, which are both trines with probability 1/2. Both means vanish after averaging s. The stated mixture has correlations −5/11 and 5/11 and simultaneously attains both bounds when the branch, signs and j are recorded.

Thus **any one prespecified i** can be guaranteed with the realization chosen for it. Guarantee alone need not give K = 1. Keep just the sign of A_i in this construction to get K = 1 on every run, since every other setting has a nonzero chance of a trine measurement with fair output in each sign class. Coarse graining is a valid conditional quantum mixture, realizable by direct sums. A blank record gives K = 0. The same named guarantee and exactly-one example extend downwards in t by Bob noise.

## 2. One fixed source

At the quantum endpoint even **two different** guaranteed indices from alternative nondisturbing records are impossible if the source state on the wing algebras and the measurements stay fixed, and each record gives an ensemble of that same state. A common dilation can be fixed. For a guaranteed index i every conditional state has τ([A_i,A_k]*[A_i,A_k]) = 0 for all k, by the equality argument. Averaging and passing to the original cyclic space makes A_i central. Two such indices split the source jointly into sectors of fixed signs. The sectors inherit the Alice identities above. In the M = 0 part the two signs must be opposite, and on the constant part identical. Thus C_ij = τ(A_i(2M−A_j)) = 1, contradicting 5/11. This proof uses equality of the underlying wing state on products of local operators. Equality of just the observed probability table for alternative preparations would not supply that premise. No joint readout of the records was assumed. For a common classical refinement certifying all five simultaneously, locality already follows from Alice determinism and conditional no-signalling.

Under conditional no-signalling a single guaranteed index exists up to t = 1/2. Given fair r = ±1 let Alice's means be r at i and zero elsewhere, Bob's means r t S_ij at j, and all products t S_kj. The biased binary probabilities (1+aα+bβ+abC)/4 are positive or zero since 2t ≤ 1 on the other rows. This has exactly one certainty. Conversely the restriction to two Alice choices including the certain one is local conditionally. Sample the other Alice outcome and use Bob's corresponding conditional response, which also works on the certain row by no-signalling. A frustrated two-by-two square then gives 4t ≤ 2. If an abstract third party may choose among incompatible decompositions with only no-signalling imposed, take the displayed construction separately for each choice i as the law of r,a,b given i,x,y. All subsystem marginals obey no-signalling, including the unchanged averaged two-wing table. This is an abstract extension and provides no physical readout mechanism.

## 3. Conditional no-signalling scores

**Fully predictable fraction.** Given K = 5 a law is local. The other laws score at most 140 algebraically on W. Thus the sharp fraction is

    q = min(1, 7(1−t)/4).

For t ≥ 3/7 mix the local endpoint with weight q and the fair box with product S_ij on every pair otherwise. Record the local strings on the local part only. In fact K ≥ 4 already gives a local conditional law by the same single-uncertain-row sampling argument, so its optimal fraction is also q.

**Best guessing probability.** The sharp answer is G = (1+q)/2. To see why partially predictable laws cannot improve the mixture, let α_i,β_j denote conditional means and w_ij = |W_ij|. Then

    1−S_ij C_ij ≥ |α_i−S_ij β_j|,
    Σ w_ij |α_i−S_ij β_j| ≥ 16 Σ |α_i|.

The first line follows by bounding the difference between the two signs a and S_ij b by twice their mismatch indicator. For the second, cut every signed mean z at the same h uniform in (0,1), replacing z by sign(z) times the indicator |z| ≥ h. Expected absolute differences are exactly preserved, including opposite signs. For ternary α, with k nonzero entries, start β at zero for cost 28k. In each column subtract max(0,2p−28,2n−28), where p,n are weights of positive and negative S_ij α_i. This minimizes over ternary β. The minimum costs for k = 0 through 5 are 0,28,56,76,80,80 by counting signs up to permutation and reversal. For instance a balanced split at k = 5 saves 3·8+2·18, and all equal saves 5·12. A finite enumeration is specified below. Integrating proves the claim. Hence 140(1−t) ≥ 16 E Σ |α_i| and uniform x gives the bound and sharpness.

At 5/11 the pair (q,G) is (21/22,43/44). At 1/2 it is (7/8,15/16). These are conditional no-signalling answers. The five-choice table at 1/2 is impossible in quantum theory.

**Observed score.** Commit to a guess g using R,x and independent private randomness only, with no outcome or y leakage. Then

    E[25 W_xy ab + 80 ga] ≤ 140.

This follows by uniform independent sampling and E[ga] ≤ E Σ |α_i|/5. Only realized data enter. The score witnesses a tradeoff and does not infer an exact K from a finite sequence of correct guesses.

## 4. Four-setting menus

I interpret matching as the same four indices on the wings and differing as each omitting a different index. In either case I first ask about the isolated subtable, then the existence of a five-setting extension in the specified family.

**Matching.** Local and quantum maxima both 1/2. S_4/2 is orthogonal, giving the quantum upper bound by the earlier squared-norm argument. Mix common constants with weight 1/4 and uniformly balanced strings opposite on the wings with weight 3/4, symmetrizing signs. The latter has diagonal −1 and off-diagonal 1/3. Thus even at 1/2 the isolated table can be completely classically predictable.

**Differing.** Order the three common indices first and the distinct extras last. The local maximum is 3/7. Use weights −8 on the first three diagonal positions, +3 on their off-diagonal, and +6 on every other position. The target scores 84t. Set the last Bob sign positive. If p of the first three are negative, the first three row sums against Bob are 15−6p−11v_i and the last is 24−12p. Their absolute values sum to 36 for every p = 0,1,2,3. Restriction of the five-choice local example attains the bound.

The quantum maximum is 5/11. Take real unit vectors for wing observables applied to Ω with the real part of the inner product. Average their Gram matrix under transposition exchanging wings and simultaneous permutations of the three common indices. Let U,U' be the centroids of the common triples and V,V' the extra vectors. Write u = ||U||² = ||U'||² and g = U·V = U'·V'. The cross products in the order (U,V) against (U',V') are (t/3,t / t,t), written row by row. Centering corresponding common vectors gives inner product −4t/3 and squared norms 1−u, so u ≤ 1−4t/3. The Gram inequalities for sums and differences across wings give

    |g±t| ≤ sqrt((u±t/3)(1±t)).
    2t ≤ 1−t + sqrt((1−5t/3)(1−t)).

For t > 1/3 squaring after subtracting 1−t gives 22t² ≤ 10t. The full quantum construction supplies equality. Merely applying the four-by-four orthogonal argument here would fail because the differing sign matrix has nonorthogonal rows.

For completeness the differing menu has the same no-signalling q,G formulas as five. Use its 36 versus 84 score for q. For G the signed-threshold argument with these new weights has minimum costs 0,20,36,48,48, at least 12k. Restrict the full constructions for sharpness. On matching menus analogous interpolation between 1/2 and 1 gives q = min(1,2(1−t)), G = (1+q)/2. Use unit weights with S_4, local score 8 versus 16, and ternary costs at least 2k.

**Extension.** The requested five-setting family extends locally exactly up to 3/7 and quantumly exactly up to 5/11. Hence at 5/11 a matching menu has a local explanation in isolation yet its fully deterministic Alice decomposition cannot persist in a conditional quantum extension. Four certain Alice settings on every run would already imply locality of the full law. At 1/2 a matching menu does not even have the requested quantum extension. Differing menus already detect both thresholds. A four-versus-five restriction contains a differing menu and inherits both thresholds by restriction in both directions. Statements of existence of an extension of probabilities do not assert extension of an arbitrary realization.

## 5. Precision, sequential use and physical premises

Here is an explicit loose robustness estimate, derived analytically and not machine checked. Count K_e with best conditional error at most e per counted setting, 0 ≤ e < 1/2. Assume conditional quantum laws. In a conditional state put d = sqrt(2(5−F)), m² = ||MΩ||², l = d + 2 sqrt(e). Every counted setting satisfies ||(A_i−s)Ω|| ≤ 2 sqrt(e). Then

    1_{K_e ≥ 3} ≤ m² + 346d + 24 sqrt(e).

For details set R_i = 2M−A_i. The squared-norm identity bounds each mirror error by d, with ||R_i||,||(HB)_i|| ≤ 3. Since B_i commutes with R_i, ||(R_i²−I)Ω|| ≤ 4d. Thus E_i = M²−{M,A_i}/2 has ||E_iΩ|| ≤ d and norm at most 2. Replacing A_iΩ by (HB)_iΩ gives ||E_i A_iΩ|| ≤ 5d. Hence ||[M²,A_i]Ω|| ≤ 12d using [M²,A_i] = 2[E_i,A_i]. For a counted i, replacing R_i by 2M−s in the commuting square argument gives ||(M²−sM)Ω|| ≤ l.

If K_e ≥ 3 choose two counted indices of the same sign s. Write ψ = (I−M²)Ω. Then ||Mψ|| ≤ 2l by factoring M−M³, the mirror errors on ψ are at most 13d by the commutator bound, and both chosen sign errors on ψ are at most 12d+2 sqrt(e). With Y the sum of the three remaining projections (I+sA_j)/2 this gives

    ||(Y−I/2)ψ|| ≤ 5l + 12d + 2 sqrt(e) = L.

For two of these projections P,Q the real part of ⟨ψ,PQψ⟩ is at least −13d ||ψ||. Indeed PQ−PQP = [P,PQ], and replacing P on the bra and ket by its commuting Bob mirror costs at most twice 13d/2 times ||ψ||. Expanding (Y−I/2)² thus gives ||ψ||²/4 ≤ L² + 78d ||ψ||. Consequently 1−m² ≤ ||ψ|| ≤ 312d+2L, as claimed.

For the averaged table let δ = 5−H:C and D = Σ C_ij/25. The two wing averages differ on the state by at most d/sqrt(5), by Cauchy-Schwarz. Therefore E m² ≤ D + sqrt(2δ/5). Averaging the estimate gives

    P(K_e ≥ 3) ≤ min(1, D + sqrt(2δ/5) + 346 sqrt(2δ) + 24 sqrt(e)),
    E K_e ≤ 2 + 3 P(K_e ≥ 3).

This can be vacuous away from very high precision. Exact exclusions at equality should not be extrapolated literally. For example admixture of arbitrarily little local noise carrying exactly three deterministic Alice outputs and two fair coins can introduce K = 3 arbitrarily near the endpoint. Conversely arbitrarily small independent output noise can erase exact certainties for the given record. The linear no-signalling score works off the family without a fit for t.

With memory require fresh uniform settings independent of the past and current record, and the model conditional on history on every retained trial, retaining all trials. Conditional score bounds then add. For example the observed guessing score lies in [−280,280], so for a prespecified n the probability its sample mean exceeds 140+h is at most exp(−2nh²/560²) by the bounded martingale difference inequality in range-length form. Similarly estimate F,D by 25H_xy ab and ab, allowing simultaneous confidence margins for their average conditional expectations before substituting in the bounds. Adaptive stopping needs a time-uniform test or preallocated error budgets. Imperfect guesses give lower bounds on available guessing success, not an identification of which trials were certain.

Randomly interleave reading, sham interaction and bypass on the same preparation procedure before fresh settings. Keep the full menu available in every arm, audit timing, losses and read failures, and compare full joint frequencies for every setting pair including marginals and any additional independent preparation checks. Use predefined equivalence margins. Test the guesses on the read arm. A change can invalidate transfer to the unprobed source. Agreement on a restricted menu cannot establish equality of microscopic states or preservation of untested options. Trusted informationally complete checks on randomized sacrificial copies and calibration of the read instrument can strengthen that premise where available.

For an OI application one must justify operationally the availability and timing of the classical record to an embedded observer, free settings after its production, preservation of the preparation and alternatives, sampling without selection, and at least conditional no-signalling or the stronger conditional quantum premise as appropriate. Observed no-signalling alone does not imply conditional no-signalling. A supplied ensemble is an existence example, not evidence that a particular observer can extract its labels. A basis choice after learning x or a read which changes the source calls for its own model. The conditional quantum theorem cannot select quantum theory.

## Reproducible finite check and formal status

Proposed Python, not executed. It checks the finite weighted inequalities including the ternary minima. All nonfinite arguments above are hand proofs.

    from itertools import product
    for n,shared,diag,off,extra in [(5,5,8,5,0),(4,3,8,3,6),(4,4,1,1,0)]:
        I = range(n)
        W = [[extra if max(i,j)>=shared else
              (-diag if i==j else off) for j in I] for i in I]
        def signs():
            return product((-1,1), repeat=n)
        print(max(sum(abs(sum(W[i][j]*v[j] for j in I)) for i in I)
                  for v in signs()))
        best = [1000]*(n+1)
        for a in product((-1,0,1),repeat=n):
            k = sum(map(abs,a))
            c = sum(min(sum(abs(abs(W[i][j])*a[i]-W[i][j]*b)
                            for i in I) for b in (-1,0,1)) for j in I)
            best[k] = min(best[k],c)
        print(best)

No Lean files or library versions were inspected. No statement is newly Lean-verified here. Candidates for reuse include finite-sum commutation and monotonicity (Finset.sum_comm, Finset.sum_le_sum), Matrix.mul_apply, finite case decision over Fin indices, inner-product expansion and Cauchy-Schwarz. The deterministic and ternary inequalities can be separate decidable integer lemmas. Formal gaps include the threshold integral or a sorted finite-cut substitute, dilation, tracial support and ensemble arguments, robustness estimates, explicit realizations and statistical concentration. I cannot certify the existence or applicability of any project-specific theorem.
