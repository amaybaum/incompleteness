# B · The price and the limits of repeated observation

**Question.** An apparatus may improve, cooperate, change strategy and take more space. Which of those changes can buy a lasting advantage on fresh independent data? The analysis concerns a specified experiment. An observer may know a great deal about its world while failing this one.

## 1. Cuts that can actually be audited

Use finite random variables on any finite horizon, in bits. The initial joint equipment stock T₀ includes all records, pre-positioned helpers, timing, seeds, correlations, spare parts and future reserves counted as already installed. At trial i, set E=(T₋,U), where T₋ is the previous final stock and U any additional material then brought inside. X is a pair of binary targets. M includes whatever suffices to make both candidate responses at the late-request interface. R is a fair request independent of (X,M). A and B are success probabilities conditional on the respective request. Count invalid or absent answers as misses. The final stock T is what is carried onward after the actual request, including discarded copies if they remain inside. Record any other imports before the next trial in its U. There need be no fixed bound on the world's size. Use a common finite causal domain per horizon, or explicitly include incoming and escaping variables. A domain that omits later return paths without charging them is unsound.

A decoder may depend on M and the selected question using a kernel independent of X **given (M,R)**. Independence given only M would allow the coin X₁ XOR R when M is constant. It is marginally independent of the fair pair but exposes X₁ given R. It must not consult X again while producing that answer, unless its extra input is included in M. No hypothetical joint measurement is required. Each conditional score can be calculated from the **same distribution** of X,M. Decode a missing answer arbitrarily for the entropy argument. Given the guess and its XOR error we know the bit. Conditioning reduces entropy, and the Markov condition gives

    1 − H(Xⱼ|M) ≥ g(pⱼ),     g(p) = 1 − h₂(max(p, 1/2)).

Here h₂ is binary entropy, pⱼ the actual all-trial success rate at that request. Above chance completion cannot lower g. Below chance the bound is zero. Conditional subadditivity gives g(A)+g(B) ≤ J = 2−H(X|M). The gap includes I(X₁;X₂|M). If M gives only parity of a fair pair, J=1 yet both hits are 1/2. An information allowance need not be usable.

## 2. Open-system identity

All right-hand terms use the actual trial law. No injectivity or deterministic evolution is needed for this identity.

    J = H(T) − H(T₋) − H(U|T₋) + [2 − H(X|E)]
        + H(E|M,X) + H(M|T,R)
        − H(M|E,X) − H(T|M,R) − I(T;R).

Expand H(X,E,M) in the orders X,E,M and M,X,E. Thus H(X|M) = H(X|E)+H(E)+H(M|X,E)−H(M)−H(E|X,M). Then expand H(M,T|R) in both orders and use H(M|R)=H(M). This proves the signs, including both loss charges. Correlated data, randomization, export and renewed source access have different effects. The identity itself does not let the observer measure the hidden terms.

With initial and final capacities K₀,Kₙ in distinguishable slots and D₀=log K₀−H(T₀), define

    Pₙ = D₀ + log(Kₙ/K₀) − Σ H(U|T₋)
         + Σ [2−H(X|E) + H(E|M,X) + H(M|T,R)].

Telescoping and dropping nonpositive terms gives

    2n g(p̄) ≤ Σᵢ [g(Aᵢ)+g(Bᵢ)] ≤ Pₙ,

where p̄ is the arithmetic mean over all 2n hits, with no postselection. The first inequality follows from convexity of g, whose right derivative at chance is zero. It also applies to any common lower bound p. With no imports, independent uniform fresh data, injective acquisition for each datum, recoverable M from (T,R) and equal capacities, Pₙ=D₀. Recovery means zero conditional entropy on support. The inverse need not be physically executable. Nonlinear and nonreversible laws elsewhere are allowed. A sufficient condition for a positive balanced deficit uniform over a family of improved observers is Pₙ/(2n) ≤ 1−δ for δ>0. A sublinear Pₙ forces mean success at most 1/2+o(1). Since 1−h₂(p) ≥ 2(p−1/2)²/ln 2 above chance by the second derivative, the excess is at most √(Pₙ ln 2/(4n)). This does not bound every late trial individually.

If reconstruction of a K-valued old register from the variables on the corresponding conditioning bar errs with probability e, its ambiguity is at most h₂(e)+e log(K−1) for K≥2. Condition on the error flag and count remaining alternatives. Here the estimate lies in that K-symbol alphabet. Complete erasures first and measure the completed error, or on a flagged erasure separately allow up to log K bits of ambiguity. An always-erased fair bit still has entropy one, even though a miss is certain. For a singleton the ambiguity is zero. A K-state loss confined to independently reported missing paths need not cost all log K. Conversely a small error probability need not be cheap uniformly over growing equipment. Dropping a waste register W when (T,R,W) restores M costs at most H(W|T,R). Counting a returned W as a fresh independent blank would count it twice.

A new alphabet of size L only cancels log L of added capacity when its full L symbols really arrive uniform and independent. If the data are biased or correlated with material, 2−H(X|E) is the sum of their departure from uniform and I(X;E). On a finite cone the bound applies at each horizon with its actual inflows and joint preparation. No finite-speed or finite-alphabet assumption alone bounds Pₙ/n.

**Approximate late independence.** If the conditional distribution of (X,M) under each fair request differs from its marginal by TV at most δⱼ, the same decoder on the marginal scores at least pⱼ−δⱼ. Use g(max(0,pⱼ−δⱼ)) and add Σ I(M;R) to Pₙ, from the exact identity without M independent of R. For a decoder with extra access, use this correction only if the joint response probabilities themselves admit a justified approximation by such a decoder. A small per-use discrepancy can become detectable in a long transcript.

## 3. Equality, counterexamples and selection

Choose 2n independent mask bits with zero probabilities pⱼ≥1/2. Supply fresh independent fair data and XOR them onto successive masks without changing the data. Read the requested result, or use a reversible controlled swap to a designated output and retain both bits. The pair is uniform after acquisition. All earlier results are carried inside the stock. Each fixed-data operation and fixed-request continuation is injective. This realizes any hit profile pⱼ at D₀=Σ g(pⱼ). It trades a preparation deficit for a physical record. It presupposes these gates and the prepared tape. A finite reused head on a stream of independent prepared masks can run without a last trial if spent cells leave on a counted output stream. This supplies the entire stream, with no account of its manufacture.

For the closed fresh case let e be the 2n completed correctness bits, Q the whole independent uniform request word, and Z the final stock. From Q, Z and e one can recover all launched data and initial stock by the backward argument below. For deterministic laws, conditional on Q, this is a bijection on the support. Thus the exact slack has a useful diagnostic form. Let P be the joint law of (Z,e) given Q. Let U be uniform on Kₙ slots, and Pⱼ the unconditional law of eⱼ. With D'=log Kₙ−H(T₀),

    D' − Σ g(pⱼ) =
      E_Q KL₂(P || U × ∏ Pⱼ)
        + Σ [1−H(eⱼ)−g(pⱼ)].

Indeed expand the relative entropy as log Kₙ+ΣH(eⱼ)−H(Z,e|Q) and substitute H(Z,e|Q)=H(T₀)+2n. Every term is nonnegative. Equality forces a uniform final stock and independent errors with this same product law for almost every request word, plus no coordinate loss from clipping or invalid replies. This is an ensemble statement. It does not license experimentally reading all errors from one trajectory. With slack η, Pinsker's inequality and Jensen give mean TV at most √(η ln 2/2) to the displayed product.

Three controls isolate the resource. Overwrite uniform equipment with the pair, and H(E|M,X) pays two. Set initial equipment equal to X while giving it a uniform marginal, and 2−H(X|E) pays two. Copy fresh X to blanks, read and use X a second time to undo the copy. H(M|T,R) pays two even though the two XORs are reversible. A transient read is possible forever this way, but no permanent external copy was deposited. Deposit it and it must be in T or in accounted export. These mechanisms refute bounds that omit the respective terms.

**Conditioning on formation.** From uniform K-state stock a selection event F of probability s that preserves full joint freshness (conditioned on F the selected stock is independent of all fresh pairs and requests, and their joint law is the same uniform product) gives maxₜ P(t|F) ≤ 1/(Ks). Hence D₀|F ≤ log(1/s) for the same K. In the closed case balanced conditional performance p≥1/2 requires s ≤ 2^(−2n g(p)). At p=3/4 this costs about 0.37744 bits per trial. A selection of blank masks achieves equality at p=1. Merely preserving the joint data and request marginal fails. A fair independent stock digit t selected on t=X_R passes that marginal test and has selection probability 1/2. On that population t gives the chosen answer for free, with the condition injecting information about the request. The joint freshness restriction excludes this selection. This is a cost of selecting a starting population, not a law that predicts how often an observer forms. Continued inflow, many opportunities, or survival conditioned on outcomes changes the experiment.

**Unsorted tail.** For a fixed request word inject each launch into (Z, both errors). For at least k actual hits there are at most Kₙ 2ⁿ Σ_{j=0}^{n−k} binom(n,j) possible codes, counting the unasked coordinates freely. An invalid answer cannot add a hit. Hence sum this many largest launch masses for that word, capped at one, then average. Under uniform independent data and stock this becomes (Kₙ/K₀) times the fair binomial tail, capped at one. For unrestricted postselection on actual hits the n-cost can be attained by guessing a fair sequence, subject to a physical way to check it. Conditioning on that event need not leave late requests independent, so the 2n-cost for selected stocks cannot simply be used here.

## 4. Formal and executable scope

See FORMAL.md. FIRST.md and its controls are preserved separately. check.py tests 1,536 two-round combinations of two-state stocks, 16 data toggle tables, four request toggle tables, eight specified reply tables and three weight profiles. It enumerates every launch, checks actual versus common-cut counts, injectivity, the clipped and mean inequalities and the tail. Exactly 544 meet equality in the clipped inequality. Three two-round mask controls reach equality, including weights with zero probability outside support. The replay control fails injectivity with two distinct codes for eight launches. These are finite checks. Reproducing a formula by computation does not verify the physical availability of the experiment.
