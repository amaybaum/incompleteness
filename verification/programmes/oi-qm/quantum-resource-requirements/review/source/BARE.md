# Independent derivation before seeing packets

WP-2 internal non-author C and SEED audit. 2026-12-29 UTC. At this point I have read only BRIEF.txt for this review, and retain exposure to my own sealed initial A work. The present argument uses its posterior viewpoint, not its measurement family. No review packet contents or manifests have been read.

## What the promise has to say

Let V be the binary n-cube with XOR denoted +, N=2ⁿ, n≥1. Let C be uniformly independent bits for all nonconstant squarefree monomials of degrees 1 through p in a Boolean polynomial q. Initially p=2. A constant bit is irrelevant. Write φ_p(x) for the vector of these monomial values at x, and w(x,y)=φ_p(x)+φ_p(y). The sign on an edge with shift s≠0 is (−1) to the power C·w(x,x+s). The quantum superposition with amplitudes (−1)^q(x)/√N permits a measurement in the ± bases of the shift's disjoint pairs. Every pair is observed with probability 2/N and its relative sign is certain. Asking only for some valid pair and correct sign is weaker.

A complete pre-choice classical record L can contain continuous or shared variables. Assume the shift S is uniform nonzero independent of C,L, and the answer depends only on L,S and fresh randomness. Include any decoding-side shared randomness in L. A correct valid response scores +1 and a wrong one −1. Abstention scoring zero or invalidity scoring nonpositively causes no problem. For each l,s a deterministic edge maximizing absolute posterior bias β(l,s)=max_x |E[(−1)^(C·w(x,x+s))|l]|, with its best sign, bounds every stochastic expected score. The mean b=E β is at least the achieved signed score ε. If ε merely means positive without a scale, no superlinear bound follows. Sending the parity for a single fixed shift and edge costs one bit and scores 1/(N−1) overall by guessing elsewhere. A random branch revealing the full input only with probability ε also has arbitrarily small average information for vanishing ε. The principal claim should concern a score bounded below by a positive constant as n grows, or give explicit dependence on ε.

## Entropy from rank for any degree

Let R_p(K) lower bound the binary rank of any K edge masks selected with distinct shifts. For 1≤K≤N−1 let a=(K−1)/(N−1) and take the K largest posterior biases per l. If their last value is t_l, then E_s β(l,s)≤a+(1−a)t_l. At least R_p(K) of those masks are linearly independent. Under the uniform input prior, the associated parities are independent fair bits before conditioning. For each fixed posterior, apply relative entropy contraction to this fixed linear map and use conditional entropy subadditivity. The map is chosen per posterior, so this is a pointwise comparison of the posterior with the original uniform law, before averaging. With F(t)=1−h₂((1+t)/2),

    I(C;L) ≥ R_p(K) E_l F(t_l) ≥ R_p(K) F(((ε−a)/(1−a))_+).

Convexity and monotonicity give the last step. Also F(t)≥t²/(2 ln 2). The same proof for an arbitrary prior loses the prior entropy deficit from uniform, since E_l D(P(C|l)||uniform)=I(C;L)+D(P(C)||uniform). Mere per-coordinate randomness without joint uniformity is insufficient. For example all coefficients can be the same random bit. If only some coefficients are independent uniform given the remaining coefficients, one can grant the latter to the decoder and apply the proof to the corresponding projected masks conditional on them, checking the shift law again.

## Quadratic rank by two alternatives

With the linear terms as diagonal, the mask is exactly the symmetric matrix M_s=xxᵀ+yyᵀ for the chosen endpoints. It has rank at most two and diagonal s. Its vectorization on one triangle, including the diagonal, preserves rank of the family. Let K distinct nonzero shifts be given. Set k≥1 with 2^(2k)≤K/4 and let u≥1 satisfy 2^u ≤ K/(4·2^(2k)).

First suppose every subspace of dimension at most 2k contains an endpoint of at most K/2 selected edges, counting each edge once. Grow an ordered list of k edges with all 2k endpoints independent. At any stage exclude edges with an endpoint in the previous span and edges with shift in that span. At least K/4 choices remain, all giving two independent new endpoints over the quotient. For a completed list, its sum of masks equals WWᵀ where W has independent columns the 2k endpoints. Its image is exactly their span, since Wᵀ surjects. Thus any fixed sum identifies a 2k-dimensional space containing all chosen shifts. At most 2^(2k²) ordered lists can have that sum, using uniqueness of the chosen edge per shift. Counting sums inside the rank-r span gives

    r ≥ k(log₂ K−2−2k).

Otherwise some U of dimension ≤2k contains an endpoint for ≥K/2 edges. For the quotient map P modulo U, their projected masks P M_s Pᵀ are (P s)(P s)ᵀ. There are at least K/(2·2^(2k)) distinct projected shifts, allowing zero. Grow a list of u independent projected shifts, at each stage with at least K/(4·2^(2k)) choices. Each completed sum has image the span of the u projected shifts, so at most 2^(u²) choices per sum. The projected rank is at most r. Hence

    r ≥ u(log₂ K−2−2k−u).

With k=floor((log₂ K)/6), u=floor((log₂ K)/3) the hypotheses hold for large K. Thus R₂(K)≥(log₂ K)²/9−O(log K). Taking K roughly (2ⁿ−1)/n yields I(C;L)≥(F(ε)/9−o(1)) n² at fixed positive ε. This lower bound concerns information, therefore also discrete entropy and log cardinality when defined. It also holds with all higher monomials present, since projecting to the quadratic and linear portion never increases a family's rank.

For comparison a fixed splitting of coordinates into two nearly equal parts allows sending both within-part coefficient lists and all linear bits. For each s pick the pair (s_left,0),(0,s_right). Mixed monomials vanish on both. The cost at p=2 is n²/4+O(n) and the sign is exact. This solves just the edge task, without the target random pair distribution. Uniform random choices of one or a few shifts before encoding are not interchangeable with independent late choice.

## Rank growing as n^p for every fixed p

Here is a different projection proof reaching all fixed degrees. Use K distinct shifts, hence a simple graph with K edges. Fewer than √K vertices have degree above 2√K, so fewer than K/2 edges have both endpoints among such vertices. Keep at least K/2 edges oriented (x,y) with x of degree at most 2√K. Under the uniform retained-edge distribution every x has mass ≤4/√K.

Let m≥1 and L₀≥2 be integers. There is a binary linear projection P into m bits for which the marginal of P x has TV from uniform at most √(2^m/√K). Indeed for a random binary matrix, distinct inputs collide with probability 2^(−m). Therefore the expected sum of squared output probabilities minus 2^(−m) is at most the input collision probability ≤4/√K. Apply Cauchy–Schwarz for L1. Group edges into at most 2^(2m) classes according to (a,b)=(P x,P y). Classes with fewer than L₀ distinct x have combined mass at most 4·2^(2m) L₀/√K. Consequently the fraction of a in the m-cube admitting a class with at least L₀ distinct x is at least

    η=1−√(2^m/√K)−4·2^(2m) L₀/√K.

Only positive η is useful. For each such a pick one good class (a,b). Write ψ(a) for its degree at most p−1 squarefree evaluation including the constant. The ψ(a)'s for good a have rank at least η B where B=Σ_{j=0}^{min(p−1,m)} binom(m,j). Indeed points of weight ≤p−1 form a basis of evaluation rows by triangularity of subset inclusion. Every translated copy remains independent since translation induces an invertible linear action on polynomials of bounded degree. A random translate has at least η B good points on average.

Greedily take a sequence of good classes such that each next ψ(a) is outside the span of both ψ(a') and ψ(b') from every earlier chosen class. The sequence can reach at least η B/2 classes, since each class adds at most two dimensions to that span and a maximal span contains all good ψ(a). At each step there is a polynomial h in m bits of degree ≤p−1 vanishing on all earlier projected endpoints and equal to one on the new a. For every i the polynomial z_i h(P z) has degree ≤p after Boolean reduction. Its edge differences are linear functions of the original edge masks. Jointly these n probes kill all previous classes and send the new class's masks to x+h(b)y. If h(b)=0 this gives at least L₀ distinct x. If h(b)=1 the shifts are all distinct and there are at least L₀ of them. Either way the new rows increase rank by at least log₂ L₀. This proves

    R_p(K) ≥ η B (log₂ L₀)/2.

For m=floor((log₂ K)/10) and L₀=floor(K^(1/10)), η≥1−5K^(−1/5). This gives Ω((log K)^p) at each fixed p, matching coefficient-list information in order at constant score. The displayed binomial sum is the finite guarantee for varying degree. It must not be expanded as a fixed-degree asymptotic uniformly in p. For p=1 sending the n coefficients is sufficient and superlinearity is false. For p=n the full Boolean truth table modulo constant is equivalent to the coefficient list. The graph incidence rank then gives a different bound of order √K from the minimum number of vertices needed for K simple edges, after subtracting one per nontrivial component. A two-part XOR splitting provides a matching square-root-order exact edge strategy for all shifts by storing values on the two coordinate subspaces.

## Operational limits to check in review

The measured output only has O(n) bits and may be chosen by the decoder. The bound is a counterfactual menu requirement before the choice. If a source holding the input receives the shift by an uncharged query it can return a single correct parity for a fixed edge. Such a bypass breaks screening. Capacity in an actual causal volume requires a complete separating set of classical variables, including correlated auxiliaries, external memory and transit, with a bound on information per site or per use. Delaying the choice alone supplies no upper bound on that volume. If each of V sites has q states and the sites jointly screen all later responses, then V log₂ q≥I(C;L). This uses no independence of sites. Continuous precision, preexisting correlations with the source, postselection, different priors and dependencies between settings and records all need explicit treatment. Independent public coins can be included in L, but conditioning on a receiver-owned side variable that knows C for free can remove any message-only lower bound. Signed score, TV-error guarantee, heralded success and conditional accuracy must remain distinct.
