# Independent follow-up review of fixed degrees and early records

QR-WP2-20261229-01, #2100 under #1973 M1–M5. Reviewer role degree. I checked the specific additions in review-source/DEGREES.md and review-note/EXTENSIONS.md, plus the rank correction in review-source/REVIEW.md. The background packet h6 is attributed to revision 9021e628b15184f283b61414e6fc23ddd461ca0b. I verified all supplied manifests and file digests before opening the evidence.

**Verdict.** All four reviewed claims survive. The correction to C/FIRST.md line 132 is necessary. The stronger graph rank uses linear columns and fails for homogeneous quadratic phases. The supplemental projection argument repairs the asymptotic order for all fixed degrees. The two-shift note bound and the sixteen-label TV result hold with the stated one-specimen, prior and timing assumptions. The latter counts the retained classical record, including correlated shared coins, and concerns an early quantum measurement. A sender who already knows the input has a different task.

## Fixed-degree edge ranks

Work over the binary field on n coordinates. A label A specifies a polynomial f_A(u)=Σ_S A_S ∏_{i∈S} u_i, with coefficients for the allowed sets S. The homogeneous experiment includes only |S|=r, while the graph experiment includes degrees one and two. The preparation has amplitudes (−1)^f_A(u)/√(2^n). At a late nonzero shift s the target samples a uniform unordered edge {x,y} with x+y=s and reports f_A(x)+f_A(y). This bit is a linear form on A. Select K edges with distinct nonzero shifts, with no restriction on how an edge was selected for any given shift. Let A_{≤r} have rows consisting of differences of all squarefree monomials evaluated at the two endpoints, for degrees zero through r. Let A_{=r} keep only degree r. Write D(n,t)=Σ_{j=0}^{min(n,t)} binom(n,j).

### Why the finite correction is necessary

For four coordinates, using the low bit as the first coordinate, take all shifts of weight one or two and the shifts 7 and 11. Choose the zero vector and a singleton for each unit shift, and the two relevant singletons for each weight-two shift. The quadratic row is zero throughout this set. Choose endpoints 3,4 for shift 7 and 3,8 for shift 11. The two remaining quadratic rows have just the same nonzero coordinate, for the product of the first two bits.

These twelve shifts exceed the shattering threshold 1+4+6=11 and contain all projections on the three low bits. The quadratic rank is one. The proposed stronger graph formula at h=3 would give 3+ceil(1/3)=4. If linear columns are actually present, the four unit rows are independent and the additional quadratic row raises the rank to five. I confirmed both ranks and all 64 homogeneous coefficient assignments in projection.py.

**Correction.** Reserve h+ceil(binom(h,3)/h) for the graph family with the linear columns. For the purely quadratic family on a shattered h-set, retain ceil(binom(h,3)/h) from the complementary-monomial argument at h≥3. Use the corresponding rank in the information bound. The example disproves the rank substitution. It alone need not falsify every weaker finite numerical consequence that one might obtain by other arguments.

### Projection for arbitrary fixed r

I attempted to break the projection argument by concentrating first endpoints, letting projected endpoints coincide and using polynomials that produce lower-degree terms. All three issues are handled, provided the same original edges are used throughout.

1. **Control of endpoint mass.** Distinct shifts give a simple graph. The degree sum 2K gives fewer than √K vertices with degree above 2√K. Fewer than K/2 edges can join two of those vertices. Orient the remaining edges with a low-degree vertex first. Under a uniform retained edge, each first endpoint now has probability at most 4/√K.
2. **A useful linear image.** Choose an m by n random binary matrix P with iid fair entries. For two independent first endpoints, let c be their collision probability before projection. Distinct endpoints collide after projection with probability 2^(−m). Thus the expected squared distance of the projected mass function from the uniform vector is exactly c(1−2^(−m)). As c≤4/√K, Cauchy–Schwarz gives some P with TV at most √(2^m/√K). No surjectivity assumption is used.
3. **Projected classes.** Group by (a,b)=(Px,Py). Each class with fewer than L distinct first endpoints has probability at most 4L/√K. There are at most 2^(2m) classes. Consequently at least a fraction η=1−√(2^m/√K)−4·2^(2m)L/√K of the m-cube occurs as a first image a in at least one class with L distinct first endpoints. Here L≥2 is an integer. A negative estimate provides no positive lower bound.
4. **Interpolation.** Let ψ(a) be the vector of evaluations through degree r−1. All weight-at-most-r−1 points of the m-cube form an evaluation basis by the triangular inclusion matrix. Translation acts invertibly on polynomials of bounded degree, so all translates give bases. A uniform translate contains, in expectation, at least ηD(m,r−1) good points. Their evaluation rank is at least this amount. Retain one suitable projected class for each good first image. Greedily choose a class when ψ(a) is outside the span of the projected evaluations at both endpoints of all previous classes. At termination the span contains every good ψ(a), with dimension at most twice the number of selected classes.
5. **Rank increments.** At each selected class choose a linear functional that is zero on the previous span and one at ψ(a). Its evaluations are a polynomial h of degree at most r−1. Every component of z h(Pz) has degree at most r after reduction by z_i²=z_i. Its difference on an edge is a linear image of the row of A_{≤r}. This image vanishes on all previous classes. On the new class it equals x+h(b)y. If h(b)=0 there are at least L different first endpoints. If h(b)=1 the results are distinct original shifts, even for a=b. Thus the image has at least L points and its span has dimension at least log₂ L. Since the previous row span is in the kernel, the new rows add at least that dimension. The map can change at the next step because each comparison is with the entire previous row span.

This proves

    rank A_{≤r} ≥ (η/2) D(m,r−1) log₂ L,
    rank A_{=r} ≥ rank A_{≤r} − D(n,r−1) + 1.

The second line deletes at most D(n,r−1)−1 effective columns, since the constant column is zero. It is essential. Pulling a polynomial back through P can lower its degree through repeated variables. For example z₁·z₁=z₁. Thus the first line cannot itself be interpreted as a homogeneous rank bound.

For K=floor((2^n−1)/n), m=floor(log₂ K/10), L=2^m, the choice L≥2 holds for sufficiently large n. Then η≥1−5K^(−1/5), m/n→1/10, and for every fixed r≥2,

    liminf rank A_{=r}/n^r ≥ 1/[2·10^r (r−1)!].

The construction is uniform in the choice of the K original edges. The witness P and separating polynomials may depend on those choices. There is no assertion of one P simultaneously good for all edge graphs, or an asymptotic estimate uniform in growing r.

### Alternate coefficient for powers of two

For a power of two r, project the K distinct shifts as a uniform source. The collision calculation with c=1/K gives projected support fraction at least γ=1−√(2^m/K)/2. Retain one edge per image. A projected shift of zero contributes a zero row and presents no exception to the identity.

For |I|=2r−1 multiply each degree-r projected row coordinate indexed by S⊆I by the complementary shifted monomial indexed by I∖S and sum. In the expansion the multiplicity of an origin term of size j<r is binom(2r−1−j,r−1). Its parity is odd precisely at j=0. Indeed all low bits of r−1 must occur in the top argument, which lies between r and 2r−1. Thus the sum is the single shifted monomial indexed by I. The same argument fails at r=3.

On projected images the translated-basis count and subtraction of lower degrees give at least γD(m,2r−1)−D(m,2r−2) dimensions among the degree-2r−1 columns. Each projected row coordinate is an original through-r column combination on the retained rows. Multiplying by any single complementary monomial acts as a diagonal linear map on these columns. The span of all resulting columns has dimension at most binom(m,r−1) rank A_{≤r}. This proves the claimed ratio when m≥2r−1. With m=floor(log₂ K−3log₂ n), m/n→1 and γ→1. After the same original-column subtraction, the leading lower coefficient for rank divided by n^r is (r−1)!/(2r−1)!. In particular the quadratic coefficient is 1/6. This is a rank coefficient. A fixed nonperfect score generally introduces an information factor below one.

### Acceptance and information

Let A have q binary coefficients. Let Z be a pre-choice classical record, and s uniform on the M=2^n−1 nonzero shifts, independent of (A,Z). Given Z,s the response is screened from A. Correct and incorrect valid parities score +1 and −1 respectively, invalid responses score zero. Write a>0 for total acceptance and β for mean score.

At z, maximize absolute posterior parity bias over edges separately for each shift. Rank the shifts by these maxima and let t_z be the K-th value. Among the K selected rows there are at least R independent linear forms for any applicable uniform rank lower bound R. Complete these forms to a basis on coefficient space. Entropy subadditivity gives

    q−H(A|Z=z) ≥ R F(t_z),    F(t)=1−h₂((1+t)/2).

This remains true for an arbitrary prior because the reference entropy q is that of uniform coefficient bits. At most K−1 exceptional shifts have bias strictly above t_z. Hence β≤δ+E[a_z t_z] with δ=(K−1)/M and a_z the conditional valid probability averaged over shifts. The entropy deficit is nonnegative, so it can first be multiplied by a_z≤1 for a lower estimate. Weighted Jensen for convex increasing F on [0,1] yields

    I(A;Z) ≥ a R F((β−δ)_+/a) − [q−H(A)]    bits.

The argument of F is at most one since β≤a. This proof allows strategic erasures and selected edge biases. Uniform independent coefficients and a fixed strictly positive score give order n^r in information, and the coefficient string suffices for exact sampling. Small acceptance alone gives no such order, and a degree cap alone supplies no entropy. For example choosing all monomial coefficients from one common fair bit leaves only one bit to transmit. Available external preparation records, leaked settings or uncharged shared correlated data would invalidate the intended resource inference. The proof does not bound a microscopic propagation speed or assert cheap preparation as r varies.

## Two-shift information bound

Use one preparation x/√d, a real sign vector on the binary group of size d. The prior need only have zero products in expectation on every set of two or four distinct indices. A pre-choice quantum instrument yields an early classical note t and any remaining quantum memory. A late shift s is drawn independently with probabilities π_s on at least two nonzero shifts. The receiver can report an edge {i,j} of the matching for s and a sign σ. Its valid signed score is σ x_i x_j. Failures contribute zero. Let v be its mean and v_+=max(v,0). There is no other preparation-correlated input to the instrument.

For continuous notes one can work entirely on the d-dimensional input. Take the positive operator measure of the early note and use its trace measure as reference. Its density E has trace one almost everywhere. The prior average of xx* is I, so the marginal note law is that reference measure divided by d. For each s the valid joint note and late-label densities H_l satisfy Σ_l H_l≤E. Positivity and domination hold simultaneously outside a common null set because there are finitely many settings and labels. On the support of R=√E, put F_l=R⁺H_l R⁺ using the inverse on that support. Thus H_l=R F_l R and Σ_l F_l≤I. This construction makes no rank assumption on the remaining memory.

The sign moments reduce the conditional mean contribution of label l to 2σ Re(H_l)_{ij}. The signed swap operator on {i,j} is the correct matching projector P_l minus the opposite one, hence is bounded above by P_l. Apply Hilbert–Schmidt Cauchy–Schwarz to the positive matrices √R F_l√R and √R P_l√R summed over l. The first sum of squared norms is at most tr R²=1 because the positive matrices sum to at most R and cross traces are nonnegative. The second is the sum of ⟨p_l,Rp_l⟩² over matching basis vectors. For a pair, the two squared diagonals sum to

    (R_ii+R_jj)²/2 + 2(Re R_ij)².

Let D be the ordinary diagonal of R, a=||D||₂ with Hilbert–Schmidt norm, and b=1−max_s π_s. The diagonal contribution is at most a². The off-diagonal contribution averaged over s is at most (1−b)(1−a²), because every unordered pair occurs in only one matching. Cauchy–Schwarz over all shifts and notes gives

    b E_t[1−a²] ≤ 1−v_+².

This step uses only distinct shifts and independence of the early note from the choice. A common invariant subspace of diagonal matrices is harmless because diagonal entries alone carry no sign information.

For a trace-one nonzero effect a>0. Set S=D/a, B=E−S². Then tr B=0 and tr RS=a. Even without commutation, 2B=(R−S)(R+S)+(R+S)(R−S), so the product trace-norm inequality gives

    ||B||₁ ≤ ||R−S||₂ ||R+S||₂ = 2√(1−a²).

The posterior likelihood ratio is x*Ex=1+x*Bx. Its prior mean absolute difference from one is bounded by tr |B| because E_prior xx*=I. Its variance is 4Σ_{i<j}(Re B_ij)² by the sign moments, at most 2||B||₂²≤||B||₁² since the positive and negative eigenvalue masses agree. Using E−I/d in the same variance formula also gives an upper bound 2(1−1/d). Averaging over notes gives the joint chi-squared divergence from the product of marginals. Jensen under the joint law bounds the mean log likelihood by the logarithm of one plus this divergence. Thus

    I(X;t) ≤ ln(1+min{2(1−1/d), 4(1−v_+²)/b})    nats,
    E_X TV(P(t|X),P(t)) ≤ min{1,√((1−v_+²)/b)}.

This establishes the claimed improvement without replacing the separate dimension estimate's spectral parameter by b. With one shift only, measuring the matching early gives perfect performance and reveals a parity bit. With two shifts in a proper subgroup, projection onto a coset can preserve perfect score at reduced quantum dimension while revealing no information about the sign table. A prior with different fourth moments, another copy, or access to a preparation log changes the argument. This ceiling on information read from a specimen does not provide a way to extract an arbitrary hypothetical hidden record.

## Four points and sixteen retained labels

Take the full uniform sign prior on four points and uniform independent choice among all three nonzero shifts. After the early quantum measurement only a classical record remains. Count the entire retained label including shared coins. Distances below average conditional TV to uniform correct-edge answers over the input and shift.

Each retained label may randomize its late answers. For a linear score this is a mixture of deterministic profiles with one signed edge or a refusal for each shift. Write G for the signed adjacency matrix and E for a label effect normalized to trace one. Its conditional signed score for that profile is tr(EG)/3. Three valid selected edges form a triangle or a tree. The spectral radius of a tree here is at most √3 by bipartite block form and the Frobenius norm of its off-diagonal block. Partial profiles also have spectral radius below two. A triangle has maximum eigenvalue two exactly when its edge signs multiply to +1. This follows by diagonal sign changes to the positive triangle or the negative triangle, whose top eigenvalues are two and one respectively.

Equality at score 2/3 forces E to live in the top eigenspace of each profile in its mixture. Each such space is generated by a unique signed triangle vector, equal magnitudes 1/√3 on the triple and zero on the omitted vertex. Each omitted vertex and sign pattern modulo global sign fixes the three edge signs. Distinct maximizing profiles have different one-dimensional spaces, so they cannot share one retained label. This also rules out a coarse label that merges different Kraus components while preserving equality. For continuous records, aggregate by these sixteen response profiles. The lower bound concerns sixteen classes of positive probability and hence at least sixteen labels in a discrete implementation.

Index a ray by its omission o and relative signs r on the other three points, modulo an overall sign. Write c_{o,r} for its nonnegative POVM coefficient and C_o for the sum over r. The four diagonal conditions Σ_{o≠i} C_o=3 give C_o=1 for every o. Thus four labels are already necessary for optimal score. The rows (0,1,1,1), (1,0,−1,1), (1,1,0,−1) and (1,−1,1,0), divided by √3, form an orthonormal basis attaining it.

Mean TV at most 1/6 implies mean score at least 2/3 by the bounded score, hence the above equality structure applies. For each x let c_o denote the coefficient on its agreeing ray for omission o. The probability of that omission is p_o=1/12+(2/3)c_o because the agreeing projector has probability 3/4 and each other one 1/12. For any edge {i,j}, the coefficients of rays predicting its two signs have equal total weight one by off-diagonal completeness and the two supporting omissions. Every wrong ray is nonagreeing, so the wrong mass on that edge is exactly 1/12. The total TV equals 1/6 plus any excess of correct masses above 1/2. Mean TV 1/6 therefore permits no excess at any input or shift, since each has positive prior weight.

**Independent positivity certificate.** For an input x let q_{oh} be the probability of returning the edge {o,h} with its correct sign at its unique shift. The two omissions contributing to it are the complementary two vertices. Therefore q_{oh}=1−p_o−p_h−1/12. Using Σ p_h=1 gives

    c_o = 1/16 + (3/4) Σ_{h≠o} (1/2−q_{oh}).

Every summand is nonnegative, so c_o≥1/16. Summing the same deficits for the three complementary edges gives c_o≤7/16. Every relative sign class arises for some x. Thus all sixteen coefficients are positive. Setting every coefficient to 1/4 works, so the cost is attained. If the output edge itself must also be uniform conditional on every x and every shift, all pair sums p_o+p_h must equal one half, forcing p_o=1/4 and c_{o,r}=1/4. Edge uniformity only after averaging x would be weaker.

In the supplied four-label basis the correct masses at each input and shift are 9/12 and 1/12, hence TV 5/12. For the sixteen equal weights the two correct masses are 5/12 each, hence TV 1/6. Every triangle likelihood is 3 on an agreeing quarter and 1/3 otherwise, giving (ln 3)/2 nats per retained measurement in either construction. This illustrates why the number of labels is distinct from information. With independently supplied public sign changes the four-outcome instrument can reproduce the sixteen equal weights when charged only for its message. That model omits the retained coin from the label count.

## Independent checks and limitations

* projection.py verifies the four-coordinate example and all 64 homogeneous labels. It checks the collision identity over every linear map from six bits to two for one chosen graph. For a twelve-coordinate split graph it constructs the separating polynomials in degree three by binary Möbius inversion. Both alternatives for h(b) occur, with rank increments 14,7,7,4,7,4,4. The through-cubic and homogeneous cubic ranks are 82 and 40. This finite example tests the class argument directly. Its good classes are observed, without requiring the coarse asymptotic estimate for η to be positive at that size.
* The same program exhausts the complementary identity on 2r−1 coordinates at r=2,3,4. The respective failed origin-shift counts were 0,132,0. As a separate finite arithmetic check, at n=4096, K=floor((2^n−1)/n), m=408 and L=2^m, the general lower estimate after subtraction gives at least 8,460,280 homogeneous cubic dimensions using η≥.99. This applies the proved inequality and does not enumerate the large graph.
* notes.py enumerates all 256 sign inputs for two d=8 instruments. In particular the Kraus operators (4I±X₁)/√34, with X₁ translation by the first unit, are followed by a matching measurement. On the two unit shifts with weights 3/4 and 1/4 the score is 67/68, note TV 3/34 and joint chi-squared divergence 16/289. The three equiprobable coordinate queries give score 49/51. Coset projection and the single-choice exception were also checked. These examples support the algebra and do not constitute an exhaustive instrument search.
* For d=4, notes.py checks every principal minor of 2I−G for all 125 profiles including refusals. Exactly sixteen have a kernel, each one-dimensional and different. It verifies both affine coefficient identities for all inputs and omissions by testing membership in the span of the ten POVM completeness equations over the rationals. It then checks both constructions on every input and shift and the shared-sign randomization.

I found no new blocking objection to the supplemental proofs. The finite graph-rank correction and the distinction between score and edge distribution should accompany any reuse. No other h6 result, independent review, bibliography, priority or physical implementation was audited here. The scripts are independent exact finite checks. Their outputs, the pre-check predictions, provenance and resource record are retained in this folder.
