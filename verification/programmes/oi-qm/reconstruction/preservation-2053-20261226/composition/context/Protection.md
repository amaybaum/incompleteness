# What restricting interactions alone can protect

## Question, record and verdict

**Conditional mathematical result, #868 and #2035.** For one complete binary pair with two separately available sharp readings, there is an exact boundary between preserving a nontrivial hidden parity and losing it. With independent labelled products the boundary extends to arbitrary finite joint tests, even without a physical supply of point masses. Inside it, interactions alone cannot select the quantum circle by consistency of the allowed probabilities. Separate constraints on which preparations can actually occur could still do so. Outside it a witness to failure of equivalence exists, even if much effort is needed to see it.

This adds a test to #2044's measurement-separation criterion, not a new assumption of OI. The algebra is exact. The identification of two complete binary contents and the set of transcripts with a physical subsystem is conditional. The records of the two-colour dynamics make this qualification important.

## 1. The weakest restriction for a fixed pair

A preparation P is a probability table on two signs x,y. Write + and − in this order. Fix a complete finite protocol, including the source used as reference, any choice rule, failure records, notes and continuations. Let K(t|x,y) be its distribution of transcripts. This common response must apply under both preparations. This can require including more variables in the content. A different hidden label or correlated apparatus that changes the kernel invalidates the two-sign reduction.

Suppose distinct preparations U,V agree on each coordinate separately. Their difference is κ times the matrix with diagonal 1 and off-diagonal −1, for some nonzero κ. Thus a test preserves agreement **if and only if**, for each transcript t,

    K(t|+,+) + K(t|−,−) = K(t|+,−) + K(t|−,+).                     (1)

The response may be stochastic. The same calculation applies to signed U,V. It is enough to check measurable events in place of atoms when an output is continuous. For an infinite record, equality on every finite cylinder implies equality on the generated sigma algebra. This does not license a physical infinite decoding operation.

For a finite stochastic K, put p_t = K(t|+,+), u_t = K(t|−,+) − p_t and v_t = K(t|+,−) − p_t. Under (1) the minimum is m_t = p_t + min(0,u_t) + min(0,v_t). Subtract m_t. The remainder is the sum of two nonnegative parts, one depending only on x with values max(0,−u_t), max(0,u_t), and the corresponding y part with v_t. Each part has the same total for either input because the slope sums vanish. These totals, together with the sum of m_t, are nonnegative and add to one. Normalise nonzero parts. Thus the channel is statistically a lottery of x-only, y-only and constant channels, with input-independent weights. The converse follows by addition. A deterministic channel can only be constant or depend on one coordinate, since it is an extreme stochastic channel. No assertion that a physical apparatus can actually make the lottery is needed.

For U and V uniform on even and odd parity respectively, the transcript total variation distance is one quarter of the sum of the absolute defects of (1). For a general pair it is |κ|/2 times that sum. In particular, a product receiver K(r,s|x,y) = A(r|x)B(s|y) gives the even/odd distance

    TV(A+ , A−) TV(B+ , B−).

This follows immediately by factoring the defect. Even a pair of weak separate records breaks exact equality if the *pair* can be used together and both channels have nonzero contrast. Correlated noise requires the actual joint law. A failure record cannot be removed from the test by conditioning.

## 2. One protected advantage constrains every joint experiment

**Hypotheses.** Let u,v be independent fair signs. A source labelled u,v supplies an arbitrary nonnegative conditional law P_uv(x,y). Individual x and y are available guesses of u and v. Write

    a = E[ux],   b = E[vy],   r = E[uy],   s = E[vx],   c = E[uvxy].

Assume a + b > 1, with exact operational equivalence of the mixtures conditioned on uv = + and uv = −. In particular E[uvx] = E[uvy] = 0. For each n and each admitted joint protocol, assume independent products of the four labelled procedures are testable as companions in any of the other slots. The marginal parity comparison uses the same companions in either case. Assume a common, possibly noisy and adaptive, transcript response given the n complete pairs. Test the hidden equivalence in every input position for each such choice. If a source cannot be repeated this way, keep only the statement on the tested companion span.

**Span lemma.** All four laws are linearly independent. The two signs ux,vy satisfy (1−ux)(1−vy) ≥ 0, so c ≥ a+b−1. Since |u±v| has mean one, |s| ≤ 1−a and |r| ≤ 1−b. The matrix of correlations of rows (1,u,v,uv) and columns (1,x,y,xy) is

    1   E[x]  E[y]  E[xy]
    0     a     r   E[uxy]
    0     s     b   E[vxy]
    0     0     0     c .

Its determinant c(ab−rs) is at least (a+b−1)² > 0. Both changes to sign characters are invertible by orthogonality. Thus the conditional rows P_uv span the full four-dimensional space. In particular the two parity mixtures differ by (c/2)xy entrywise. This argument does not assume independent errors or the physical availability of pure inputs.

**All-product conclusion.** Fix a transcript event and an input position. Average the defect of (1) in that position over each product of other labelled preparations. The averages vanish by operational equivalence and c > 0. These product laws span the full companion table space by the span lemma, so the defect is zero at every fixed tuple of other hidden inputs. Conversely this pointwise property suffices for all the tested products. In a product sign expansion the admissible responses are exactly the stochastic kernels supported on words with one of 1,x,y at each site, never xy at the same site. The vector space has dimension 3^n. This test is on each complete event, not only each separately named marginal. It does not assert a global implementation as independently chosen one-site measurements.

## 3. Consequence and failure cases

Under the fixed menu each allowed response depends on an independent product only through the two marginals of each factor. This also holds algebraically for signed factors by multilinearity. Every pair of valid binary marginals has a positive product representative, including sharp corners. One may replace every signed factor by that representative for all such independent-product tests. Nonnegativity and normalisation of the common kernel on all hidden contents then make the whole marginal square consistent. The argument applies to the same tested kernels. Adding states could change which devices are physically available. The result neither produces a new source nor extends to primitive correlated states or untested transformation identities.

A classical control uses x=u and y=v, independent copies and one choice of coordinate per pair, with arbitrary classical management of the resulting records. It hides uv under all these enlargements and gives a=b=1. It violates the circle. Ordinary probabilities, additivity and independence can coexist with hidden parity and a large advantage, yet consistency with this restricted menu does not fix the quantum shape. If all marginal extremal preparations can be combined independently in the same apparatus the corner is an actual counterexample. Without that extra supply the claim concerns consistency only.

**Sharp qualification.** Theorem F remains intact. Failure of a particular exchange, reset or full sum circuit does not suffice. For this binary pair, the smallest relevant loss is absence of *every* event with a nonzero mixed contrast. One such event defeats protection. A successfully hidden pair with a+b > 1 therefore forces a broad restriction even on experiments using other products. For a larger content space the exact test remains the attainable differences in the orthogonal complement of the reachable response span. The one-dimensional contrast argument is specific to the binary completeness and marginal hypotheses.

**Why the qualifications matter.**

* With only a uniform companion, reading the parity of the target masked by one random companion bit can preserve it on average while leaking it at a fixed companion input. The other companion preparations are essential for the pointwise inference.
* With a retained label uv, the table on x,y may conceal the difference while the full transcript does not. Expand the contents or compare joint histories.
* A menu might permit one reading per use but allow a repeat on the same retained pair. Two coordinate readings on that pair expose parity. Repeated use on a fresh independent pair is a different experiment.
* When a+b = 1 the determinant lower bound is zero. Taking x=u and an independent uniform y gives repeated preparation rows. No full span follows.
* A nonconstant ordinary table can be a usable description of the statistics while violating preparation noncontextuality. A pointwise equality of response probabilities for equivalent measurement events and equality of preparation distributions are different tests.

## 4. Preparation and measurement verdicts

In a preparation-noncontextual description the two parity mixtures have the **same** distribution over underlying states λ. Given λ, produce both guesses with the specified single-reading responses using an artificial independent coupling. This is a mathematical coupling, with no physical simultaneous measurement assumption. The product of the guesses predicts uv with probability one half, since the conditional parity is uniform. Both guesses right entails this prediction is right. Hence the sum of their success probabilities is at most 3/2, equivalently a+b ≤ 1. This recovers the known parity-oblivious bound with stochastic responses. Mixture probabilities and label-blind downstream responses are essential. Consequently even the sharp corner control reaches preparation contextuality in its stated domain. A single admissible joint contrast destroys the required equivalence. That control supplies no native witness.

Measurement noncontextuality alone has a positive description for the one-cell *effects* in the full-span situation. Two statistically equivalent events have identical response vectors because the four preparations span the space. The ordinary table model assigns them the same responses. It need not assign the same underlying distributions to equivalent preparations. The same span argument applies to fixed-size products with all labelled products available. Full instruments, memory, transformations and native availability need additional correspondence. The two-colour result describes why a common operational comparison may itself fail. In particular it cannot by itself justify a programmable choice between two usable readings by one embedded recipient.

## 5. Verification scope

The single-cell criterion and channel decomposition are targets of BinaryChannel. The sign-correlation bounds are separate from the written all-product span and operational argument. Explicit finite controls accompany this note. Neither a new general theorem about every OI subsystem nor a novelty claim is inferred.
