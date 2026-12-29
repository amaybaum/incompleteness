# Review supplement on independent monomials of arbitrary fixed degree

This supplement is **after** reading C. BARE.md contains the sealed pre-packet argument for degree at most r. Here I give the passage to independent coefficients of exactly degree r, a second proof with a better asymptotic coefficient for powers of two using C's identity, and a refinement for losses. These are paper derivations for independent checking. No claim of priority or of formal verification.

## Rank for a prescribed shift set

Write x,y for binary n-vectors. An edge has x+y=d≠0, in binary arithmetic. Fix K edges of **distinct** shifts, chosen by any rule. Let φ_{n,r}(x) be the evaluations of all squarefree coordinate monomials through degree r, including 1, and D(n,r)=Σ_{j=0}^{min(r,n)} binom(n,j). The matrix A_{≤r} has the K row differences φ_{n,r}(x)+φ_{n,r}(y). Its constant column vanishes. A_{=r} keeps only columns of degree r. Always

    rank A_{=r} ≥ rank A_{≤r} − D(n,r−1) + 1.                         (a)

This is a comparison of two matrices built from the **same chosen edges**. No lower-degree coefficients or randomization need be present in an experiment testing the homogeneous family. In particular one can append fictitious lower-degree columns for a proof, but must subtract a bound for their rank before using the result.

For clarity here is the whole argument for rank A_{≤r} as a sequence of elementary bounds. The simple undirected edge graph has K edges. Fewer than √K vertices have degree >2√K and fewer than K/2 edges can be internal to those vertices. Orient at least K/2 edges so that their first endpoint x has degree ≤2√K. For a uniform draw from the retained edges each particular x now has mass ≤4/√K.

Choose a binary linear map P of the coordinates into m bits. It need not be a coordinate restriction or be injective. A uniform random m by n matrix sends each nonzero difference to zero with probability 2^(−m). If p_a is the mass of P x=a then

    E_P Σ_a (p_a−2^(−m))² ≤ 4/√K.

Indeed the first term after completing the square is a collision probability, separating identical x and distinct x. Cauchy gives a P with TV(p,uniform)≤√(2^m/√K). For that P, group retained edges by (a,b)=(P x,P y). For any integer L≥2, classes containing fewer than L **distinct first endpoints** have total mass at most 4·2^(2m)L/√K. Therefore the set of a admitting some remaining class occupies at least a fraction

    η=1−√(2^m/√K)−4·2^(2m)L/√K

of the m-cube. Call these a good and retain one such class for each.

On any fraction η of the m-cube the evaluations φ_{m,t} have rank at least ηD(m,t). The points of weight at most t supply a basis, by triangularity of the subset-inclusion matrix. Any translate is also a basis, since the translation substitution preserves the degree bound and is invertible. Average the number of specified points in a randomly translated basis. Apply this to the good points for t=r−1 and denote the resulting evaluation map by ψ.

Greedily choose good classes whose ψ(a) is outside the span of all previous ψ(a'),ψ(b'). This gives at least ηD(m,r−1)/2 classes since a maximal such span contains every good ψ(a), and each added class contributes at most two dimensions. For each chosen class a functional on these evaluation vectors vanishes on all earlier projected endpoints and takes value 1 at ψ(a). It is evaluation of a polynomial h of degree ≤r−1. Use the n test polynomials z_i h(Pz). Each is a linear combination of degree-at-most-r monomials after reducing powers with z_i²=z_i. Their edge differences constitute a linear map on the rows of A_{≤r} that kills the earlier classes. The new class maps to x+h(b)y. These are either its ≥L distinct first endpoints or its ≥L distinct shifts. Thus the new rows increase rank by at least log₂ L. In particular

    rank A_{≤r} ≥ (η/2) D(m,r−1) log₂ L.                              (b)

For fixed r≥2 take m=floor(log₂ K/10), L=2^m. Then η≥1−5K^(−1/5). For K=floor((2ⁿ−1)/n) the leading lower coefficient of n^r from (b) is 1/[2·10^r(r−1)!]. The subtraction in (a) is only O_r(n^(r−1)). This proves order n^r rank for exactly degree r as well, including r=3. The small positive constant and subtraction make this a poor finite bound at modest n. No uniform order in growing r is inferred. The simple splitting strategy for degree one demonstrates why r=1 gives no superlinear claim.

## Combining C's identity with almost-full linear images

For powers of two r≥2, an alternative improves the coefficient. Take the K **shifts** themselves as the uniform source for a random linear map P into m bits. The same collision bound gives a P for which the set of projected shifts occupies fraction at least γ=1−√(2^m/K)/2 of the m-cube. Repeated projected shifts cause no problem. Pick one projected edge for each image point and work with those rows. Even if its projected shift is zero, the monomial identity below is true.

Using C (6), for |I|=2r−1, each monomial d'_I of the projected shift d'=P d equals

    Σ_{S⊆I, |S|=r} [(P x)_S + (P y)_S] d'_{I minus S}.

Products are written by subscripts. The binomial coefficient for an origin term of size j<r is binom(2r−1−j,r−1), which is odd only at j=0 for these r. Each bracket is a column combination from A_{≤r}, including any lower-degree terms introduced by P. Multiplying a space of functions by one fixed complementary monomial raises no dimension. There are binom(m,r−1) such monomials. The degree 2r−1 columns span at least γD(m,2r−1)−D(m,2r−2) dimensions by the translation argument. Thus for m≥2r−1,

    rank A_{≤r} ≥ [γD(m,2r−1)−D(m,2r−2)] / binom(m,r−1).             (c)

Take the preceding K and m=floor(log₂ K−3log₂ n). Then m/n→1, γ→1. This gives lower coefficient (r−1)!/(2r−1)! at n^r for all-degree-through-r and via (a) for degree exactly r. For the graph including linear terms the coefficient is 1/6. This improves the sealed 1/9 estimate in BARE.md using C's idea. It also avoids requiring a coordinate subcube of almost full dimension at fixed positive error.

## Acceptance and information

Let the preparation have q coefficient bits A, pre-choice record Z, K selected nonzero shifts out of M=2ⁿ−1, acceptance a>0, signed score β. Use the screen and uniform independent late shift of C (1). At z let t_z be the K-th largest absolute posterior parity bias across shifts, after maximizing over edges for each shift. Let R be any of the applicable uniform rank lower bounds for those K best edges. With F(t)=1−h₂((1+t)/2), independent linear forms under the reference fair law give q−H(A|Z=z)≥R F(t_z). This inequality at z also holds for nonuniform priors since the entropy loss is against the fair law. Let a_z be the conditional valid probability averaged over shifts and δ=(K−1)/M. At most K−1 shifts have bias strictly above t_z, so β≤δ+E[a_z t_z]. Multiplying the pointwise entropy inequality by a_z≤1 and using Jensen with weights a_z/a gives

    I(A;Z) ≥ a R F((β−δ)_+/a) − [q−H(A)].                             (d)

This implies C's quadratic-loss form using F(t)≥t²/(2 ln 2), and can be stronger at high conditional accuracy. With uniform coefficients, fixed positive score and the indicated K, (a),(b),(d) give Ω_r(n^r) bits for every fixed r≥2. Sending binom(n,r) independent coefficients of the homogeneous family suffices. The unbounded controller/set of fresh choices, and the assumption that a complete classical pre-choice record screens all later responses, have exactly the same status as in C. Nothing in this proof treats a promise of degree at most r alone as random access to independently distributed monomials.
