# Independent first attempt

I declared before starting that I had no known prior exposure to this problem or a proposed answer. I used only the supplied brief and my own mathematical knowledge. I did no retrieval, file inspection, consultation, software calculation, or formal verification. The only tool invocation is for depositing this text. Calculations below are by hand. I do not have a study for #2055 or a definition of OI beyond the question.

## Examples and scope

I take the positive ray, writing S = J − 2I and C = tS with J all ones. Reversing all Bob signs covers negative t with |t| in the thresholds. For signs, the conditional table with means m, n and correlation c is (1 + am + bn + abc)/4. Simultaneously reversing both wings by a fair common sign always permits a correlation construction to give the requested fair full table. Whether that sign or the branch is in the record matters.

My starting examples were all signs aligned and an almost balanced Alice list opposed by Bob. The first has diagonal and off-diagonal correlations (1,1). In the second, permute a list with sum 1 uniformly and use its negative for Bob. The pair is (−1,1/5) since the square of that sum is 1. Mixing with aligned weight 2/7 gives t = 3/7. Trying to make the list sum zero fails for five signs, but works for four. It also works for five quantum observables by taking one opposite scalar pair and three planar directions 120 degrees apart. This last example cautions against concluding that a predictable setting forces classical behavior of the entire table.

I assume the same distribution of records for every input pair. Conditional quantum means a bipartite state with local binary measurements and no bound on dimension. Each record may have its own realization. Null exceptions are ignored. Certainty always concerns the conditional probability law. There is no requirement of a hidden list for uncertain settings.

## Five settings

**Local threshold 3/7.** Use W = J − (13/5)I and the entrywise score W·C. For an Alice sign list with sum m ≥ 0 after a global flip, the best Bob score is the sum of |m − 13a_j/5|. For m = 1,3,5 these values are 12, 36/5, 12 respectively. The ray scores 28t. The opening example attains equality, and independent fair outputs interpolate to zero.

**Quantum threshold 5/11.** Write H = (2/5)J − I, symmetric orthogonal. Dilate binary contractions to reflections if necessary, for instance with diagonal blocks A, −A and both off-diagonal blocks sqrt(I − A²), on a common doubled space per party. Purify and suppress tensor identities. For v_i = A_i ψ and w_j = B_j ψ,

    5 − H·C = (1/2) sum_j || w_j − sum_i H_ij v_i ||².

The ray scores 11t. At equality the Alice Gram matrix is C H = (5/11)(2I + J/5), diagonal 1 and off-diagonal 1/11. This matrix is positive, and choosing unit vectors with this Gram and their H transforms yields the table. For any such real vector construction one can use anticommuting Hermitian reflections Γ_k (e.g. Z on previous qubits, X on qubit k, identity afterwards), A(u) = sum u_k Γ_k, and the transposed version for Bob on a maximally entangled state. Normalized trace gives the dot product and zero means. A simpler equality construction below also tracks certainty.

**Necessity under quantum conditioning.** Equality holds almost surely for each conditional score, since each is at most 5. Write L = sum A_i. The vector equations are

    B_j ψ = ((2/5)L − A_j)ψ,       A_i ψ = sum_j H_ij B_j ψ.

On Alice's reduced support the A_i preserve that support by the second equality (project onto its orthogonal complement and use the reduced density). The first equality, commutation across wings and B_j² = I imply ((2/5)L − A_j)² = I there. Indeed an Alice operator annihilating ψ vanishes on the support. Thus

    {L,A_j} = (2/5)L²,      [L²,A_j] = 0.

The commutator follows by commuting the anticommutator with A_j. Certainty of i is exactly A_i = sI there, s = ±1. Then L² = 5sL. The only sectors are L = 0 and L = 5sI, reducing every A_j. On the latter all A_j = sI by positivity of I − sA_j.

On a nonzero zero-sum sector three scalar signs are impossible. The remaining two reflections would sum to ±3I or ±I. The first violates the norm bound, and for U + V = I squaring I − U = V gives U = I/2, impossible. Negation covers −I. Two equal scalar signs are also impossible. For two + signs the other three reflections sum to −2I, so their positive projections (I + A_j)/2 sum to I/2. Each would have to vanish. Consequently two certain settings on this sector must be opposite.

Put f_r = ||Lψ||²/25 for each conditional realization. Always 0 ≤ f_r ≤ 1, and its mean is 3/11 by summing the observed Alice Gram above (the conditional Gram is C_r H). When at least one setting is certain, f_r is exactly the aligned sector weight. Hence

    K ∈ {0,1,2,5},   1[K=5] ≤ f_r,   1[K=2] ≤ 1 − f_r,
    K ≤ 2 + 3 f_r.

For K = 2 the aligned sector is absent, since its two signs would be equal. These give maxima 3/11 for P(K = 5), 8/11 for P(K = 2), and 31/11 for E[K], subject to the constructions next. This argument does not assume a sector decomposition into the two stated types when K = 0.

**Attainment and named settings.** Use aligned fair signs with probability 3/11. Otherwise choose a pair, assign opposite scalar signs with fair orientation, and use trine Pauli reflections on the remaining three positions on a maximally entangled qubit pair. Bob uses negative transposes of all five Alice observables on this branch. The zero-sum Alice Gram has off-diagonal mean −1/4 after uniform pair permutation. In fact one can always include a prescribed i in the pair and randomize just its partner. The i row has off-diagonal mean −1/4, the other rows have zero sum, and symmetry gives −1/4 for their remaining off-diagonals too. Bob's correlations on this branch have diagonal −1 and off-diagonal 1/4 after averaging. Thus the mixture yields diagonal −5/11 and off-diagonal 5/11 with fair marginals. Including branch, signs and pair in R attains all three upper bounds together. A preferred i is certain every trial. This does not guarantee K = 1.

For exactly one certain setting every trial, retain only the sign at i in this preferred construction, with the branch forgotten. Conditional on sign s the other Alice means are s/11, and Bob's means are −5s/11 there at i and 5s/11 elsewhere. The correlations are unchanged under conditioning on that sign. The conditional mixture is quantum by direct sums. Forgetting everything gives K = 0 every trial. Exactly two every trial is impossible.

**One source versus several.** Selecting a new construction for each preferred label is valid. With jointly available classical records and joint quantum conditioning, two guaranteed distinct labels are impossible. They would make the Alice Gram entry for that pair equal to 2f_r − 1 on each trial and hence −5/11 on average, contradicting 1/11. Even separate remote readings on one fixed quantum state with fixed Alice and Bob operators, each leaving the same unconditioned state, cannot guarantee two labels by two perfect readings. In each ensemble guaranteeing i, the conditional Alice supports reduce every A_j by the equality equations, and A_i is scalar on each. Their closed span is the original Alice support. Thus A_i commutes with every A_j there. Two such labels give common reducing sign sectors, equivalent to joint quantum conditioning by projecting onto these sectors. This conclusion requires the common implementation and state, or the joint conditioning hypothesis. Choice-dependent memories are outside the stipulated fixed classical R.

Here is a countercheck on weakening the joint hypothesis. Two jointly known signs s,u can each separately condition to quantum tables even when their joint refinement is only no-signalling. Take fair signs equal with probability 6/11, set A_1 = s, A_2 = u. When equal, the remaining Alice means are s/6 and Bob's means are 0,0,5s/6,5s/6,5s/6. For remaining Alice rows use correlations 5/6 in the first two columns and 0 elsewhere. When opposite, remaining Alice means are zero and Bob's means are −s,−u,0,0,0. Use correlations 0 in the first two columns of remaining rows and S_ij in the remaining square. Deterministic rows use the required product with Bob's mean. The sign probability formula is nonnegative in each case. Averaging gives the target, and conditioning on either individual sign gives exactly the preferred one-sign quantum law above (global sign symmetry fixes the correlations). Thus separate conditional tables alone do not establish a common quantum preparation. Under just no-signalling, even two named settings can be guaranteed here.

## No-signalling optimization

For t in [0,1] set p = min(1,7(1 − t)/4). The optimal fully predictable fraction is p and the best probability of a correct Alice guess is (1 + p)/2. At 5/11 the two answers are 21/22 and 43/44. At 1/2 they are 7/8 and 15/16.

For full predictability the conditional table is local since Alice's fixed list factors from Bob's marginal. Its W score is at most 12, while the unrestricted algebraic maximum is 28. This gives p as an upper bound. Equality above the local threshold uses the local endpoint with weight p and the fair t = 1 box otherwise, flagging local deterministic lists. Below threshold use a deterministic refinement of a local model. These examples attain the guess formula as well.

For the guess upper bound, for each record let m_i,n_j be conditional means. For e = sign W_ij,

    1 − e C_ij ≥ |m_i − e n_j|.

This follows by bounding the mean difference by the expected absolute difference of the two signs. The right side is the integral from 0 to 1 of |d_i − e h_j|, where d_i is sign m_i if |m_i| exceeds the integration variable and zero otherwise, and h_j is defined similarly. Opposite signs add their magnitudes, equal signs give their difference in magnitude. This integral technique avoids any vertex classification.

For ternary d,h the weighted sum of these absolute differences is at least (16/5)k, k the number of nonzero d_i. Here is a reproducible finite check. For each d, let m = sum d_i and D_j = k + (3/5)|d_j|. Minimizing over each h_j gives column cost

    min(D_j, 28/5 − |m − (13/5)d_j|).

The first choice sets h_j = 0, the second picks its best sign. For k ≤ 2 the sum is 28k/5. For k = 3 use min(D_j,28/5 − D_j) as a lower bound, summing to 56/5. For k = 4, |m| = 0,2,4 give respectively 16, 92/5, 92/5. For k = 5 the local score calculation gives at least 16. Equivalently loop k = 0,...,5 and q = 0,...,k, forming d from q plus signs, k − q minus signs and 5 − k zeros, and check the displayed column sum against 16k/5. I checked the cases algebraically, without executing a program.

Integration gives 28 − W·C_r ≥ (16/5) sum |m_i|. The best guess probability at r is 1/2 + sum |m_i|/10 by uniform x. Therefore for any actual pre-outcome guess g(R,x) the trial statistic

    Z = 25 W_xy ab + 32 1[g=a]

has expectation at most 44. This uses no counterfactual outcomes. The score tests the conjunction of the assumptions and the observed guessing performance. A low score from a poor predictor does not upper bound the knowledge of a better observer. In particular the bound on a full-list fraction alone would not justify the optimal guessing bound.

## Four-setting menus

I read a menu as a restriction of the observed table, allowing a new realization unless an extension is specified. For two four-element subsets there are just two cases up to relabeling.

**Matching labels.** The local and quantum thresholds are both 1/2. Mix aligned lists with weight 1/4 and balanced opposed lists with weight 3/4, symmetrized. The matrix S_4/2 is orthogonal, so the same vector bound gives 8t ≤ 4.

**Different labels.** Order three shared labels first, then the distinct extra labels last, so only the first three diagonal cells are negative. The local threshold is 3/7. Restrict the five-setting model for the lower bound. For a deterministic list write z = a_4 b_4 using the menu positions, and U,V for the first three positions differing from the respective last sign. Set u,v to their sizes, d to the intersection size and h = uv − d. Then

    |1 − 2(u+v)/9 − 8d/9 + h/3| ≤ 1.

To check, loop 0 ≤ u ≤ v ≤ 3 and max(0,u+v−3) ≤ d ≤ u. The numerator after multiplying by 9 is 9 − 2(u+v) + 3uv − 11d, so endpoints suffice. For u = 0,1,2,3 the ranges over allowed v,d are respectively [3,9], [−3,9], [−9,4], [−9,−9] as enclosing bounds. Multiply the expression by z and average. Expanding membership indicators (1 − a_i a_4)/2 and their Bob counterparts gives E z = t, E z(u+v) = 0, E zd = −3t/2, E zh = 0. The resulting 7t/3 ≤ 1 improves on a two-input test.

The different-menu quantum threshold is T = (3 sqrt(6) − 2)/10. For real unit correlation vectors let p,q be the means of the first three Alice and Bob vectors and a,b their last vectors. Symmetrize by party interchange via direct sums so ||p||² = ||q||² = D. Then p·q = t/3, p·b = q·a = a·b = t. The mean centered inner product of corresponding first-three vectors is −4t/3, so D ≤ 1 − 4t/3 by Cauchy. Apply Cauchy separately to p+q with b+a and p−q with b−a to obtain

    2t ≤ sqrt((1−t)(1+t)) + sqrt((1−5t/3)(1−t)).

Feasibility requires t ≤ 3/5. The right side decreases and equality holds at T, where the two terms are (2+T)/3 and (5T−2)/3. For attainment at t = T, use orthonormal e,f and trine unit directions r_i in a perpendicular plane. Put

    p,q = sqrt((1−t)/2)e ± sqrt((1−5t/3)/2)f,
    b,a = sqrt((1+t)/2)e ± sqrt((1−t)/2)f,

with first-listed vector taking plus. Use p + sqrt(4t/3) r_i and q − sqrt(4t/3) r_i for the shared positions. They are unit vectors with the required products. The earlier matrix realization and fair noise give the entire interval.

**Extension.** At t = 1/2 both menus are quantum and only the matching one admits a fully predictable classical list. Neither has the prescribed five-by-five quantum extension. At 5/11 both extend in the quantum sense, yet the matching local explanation cannot persist as four certain Alice settings in a quantum refinement of that extension. At any t > 3/7 joint measurability of four Alice measurements with all five Bob options would yield a local model on a differing menu by using the joint outcome as a list, impossible. In fact four versus five has local threshold 3/7 and quantum threshold 1/2. For the latter take four orthonormal Alice vectors, the S_4/2 transforms for matching Bob positions and half the sum of Alice's vectors for his extra position. This shows why a one-sided extension test alone can miss the five-setting obstruction. No-signalling extensions of the prescribed fair table exist up to t = 1. Extending a particular physical device is stronger than extending a table.

## Operational qualifications and verification

* For any measurement errors in estimating the table use the actual linear scores with confidence bounds. The local and quantum inequalities and the no-signalling guess inequality need no ray fit. With fresh uniform inputs independent even of history and the current pre-input record, the no-signalling score bound holds conditional on history. With guesses committed before outcome information and every trial included, Z lies in [−40,72]. For fixed N, a bounded-increment exponential bound gives probability at most exp(−2Nδ²/112²) of a mean above 44 + δ under the null. The same method applies to bounded Bell scores. Drift permits conclusions on average conditional laws, without assuming identical preparations. Optional stopping would need a time-uniform test or prespecified correction.
* Exact certainty is discontinuous. Mixing tiny unflagged fair noise can destroy it. One can instead predeclare a subset of labels and signs per trial and measure wrong marked guesses with uniform input sampling. Guess fairly outside that subset. If the mean marked count is M and the unconditional chance of a marked error is e, accuracy is 1/2 + M/10 − e. Substitute this in the score inequality. Errors on a believed full list must be counted too.
* For the quantum endpoint I obtain qualitative stability of the upper bounds as the mean quantum score deficit and marked error tend to zero. Here are details to avoid assuming finite-dimensional quantum correlations closed. Take the compact space of commuting-reflection vector moments on all words, with positivity on squares, normalization, reflection relations and cross commutation. It is closed in a countable product of unit disks. The positive inner product on word polynomials modulo null vectors gives a cyclic representation by left multiplication, since generators act isometrically. Include finitely many marking patterns. Probability measures on this compact metrizable space have convergent subsequences. In any limiting ensemble both nonnegative deficits vanish almost surely. At score equality the state on Alice words is tracial, since the transferred Bob combination for each generator can move past every Alice word and back to the other side of the expectation. Thus an Alice polynomial killing the cyclic vector vanishes on the Alice cyclic space by traciality (its squared norm on Xψ is bounded by ||X||² times its squared norm on ψ). The earlier identities and scalar arguments hold there for every perfectly marked label. Hence the limiting mean marked count is at most 31/11 and the fully marked fraction at most 3/11. For the two-fixed-label contradiction also require the limiting observed table, not only its score. This compactness argument supplies no practical numerical modulus. A precise finite-noise quantum tradeoff remains open in this attempt.
* Randomly interleave no read, sham read and real read before fresh settings. Keep preparation, timing, input distribution, registration and all alternative measurements available in each arm. Compare unconditioned full distributions, losses and other diagnostics by arm, with prespecified equivalence margins. Where trusted, add informationally complete probes on randomized control preparations and tests for both the state and measurement operations. Check for leakage, adaptive filtering and changed access to settings. Equality of selected observed tables cannot by itself certify microscopic identity or absence of disturbance. If reading changes the source, predictions concern the read experiment. One cannot transfer them to an unread experiment without further evidence.
* An external convex decomposition proves possibility for a suitably flagged preparation. It gives no protocol for an embedded observer to obtain the flags. OI would need to entail the relevant availability and timing of a classical record, free fresh choices, retained alternatives and preparation, correct sampling, and the indicated conditional physical constraints, or supply independent reasons for them. In particular observed no-signalling does not imply conditional no-signalling, and quantum conditioning cannot select quantum theory. I cannot attribute a more specific claim to #2055 from the brief.

No Lean result was inspected or newly machine-verified. Candidate reusable library facts include finite-sum permutations, Cauchy–Schwarz, trace cyclicity for matrices, real square-root identities and finite enumeration by decidability. The rational sign checks and menu inequalities are suitable first formalization targets. Remaining formal work includes support reduction or the moment representation, conditional integration and disintegration, compactness and the sequential concentration argument. I have given mathematical derivations and reproducible finite loops only.
