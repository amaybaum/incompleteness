# Further results from the audit

These deductions are independent additions after reading the packet. They are optional refinements of its constants and scope. All logarithms are natural unless a bit unit is indicated. Write m for the number of shifts and v for a nonnegative signed mean. Receiver information includes the coins and any side information used. All one-way claims require the shift independent of the joint input and record, with the record sufficient for the response once the shift is given.

## A sharper low-moment inequality

Suppose the sign law matches independent signs on every positive even product of distinct signs of length at most 2p, with even p≥2. For fixed t select a signed edge per shift by the posterior rule of PROGRAM. Let Z be the mean of the m selected signed edge products. The choice of edges has been frozen when taking prior expectations. Put

    Y = g²−1,  g standard normal,
    M_j = E Y^j,  M_0=1, M_1=0,
    M_j = 2(j−1)(M_{j−1}+M_{j−2}) for j≥2.

The recurrence follows from (1−2z) d E exp(zY)/dz = 2z E exp(zY). For j≤p,

    |E Z^j| ≤ M_j / (2m)^(j/2).

Indeed the reduced monomials in Z^j have even length ≤2j. Compare the normalized independent-sign form √(2m)Z with the Gaussian form in BARE.md. With the nonnegative symmetric matrix B of Frobenius norm one there, tr B=0 and 0≤tr B^j≤1 for j≥2. Nonnegativity follows by expanding closed walks. The log Gaussian moment generating series is coefficientwise bounded above by

    (1/2) ∑_{j≥2}(2z)^j/j = ln E exp(zY).

Exponentiating preserves coefficientwise order for these nonnegative series. This explains the inequality for each coefficient separately. It would be invalid to infer coefficientwise order from pointwise domination alone.

Let α=M_p/(2m)^(p/2). For j≥p we have |E Z^j|≤E|Z|^p≤α by |Z|≤1. The preceding argument already improves the threshold probability in PROGRAM to min(1,α/θ^p). One can also dispense with a threshold. For λ≥0 and L=λ√(2/m)<1, split the exponential series immediately before its pth term to obtain

    E exp(λZ) ≤ exp(c(L)) + α exp(λ),
    c(L) = (−ln(1−L)−L)/2.

This expectation uses the sign prior at each fixed t. Average with the independent record marginal, then apply the variational inequality to the true joint distribution. The posterior rule earns at least v. Thus both I(signs;T) and I(program;T) are at least

    λv − ln(exp(c(L))+α exp(λ)).

For 0<v<1 take λ=ln[v/((1−v)α)] when λ≥0 and L<1. The resulting lower bound is at least

    v ln(1/α) − h(v) − c(L).

For v=1 any allowed fixed λ still works. The more elementary bound using the finite polynomial ∑_{j<p} M_j (λ/√(2m))^j/j! and tail α∑_{j≥p} λ^j/j! works for every λ≥0. In particular when p=2, α=1/m and E Z=0. Then E exp(λZ)≤1+(exp(λ)−1)/m. For m>1 and v≥1/m, optimizing gives binary KL between Bernoulli laws with parameters v and 1/m. On the full menu this reaches vn−h(v)/ln 2+o(1) bits at fixed v. For even n the public mixture of the exact cubic protocol and random guessing costs vn in expected bits.

For n=40, m=2^40−1, p=16, v=49/50, the centered moment is 114562300528369920. Here α≈2.09509224×10^−82, λ≈191.9642, L≈0.000258902. The displayed bound gives approximately 265.7630 bits. The strict comparison with 265 is certified by rational arithmetic in additional_tests.py. In detail, 49/α < (8/3)^200 < exp(200), so L<1/3000 and 50c(L)≤50L²/(4(1−L))<ln 2. The integer comparison (v/α)^49(1−v)>2^(50·265+1) proves the claim. This argument also applies with an attained score above 0.98 by keeping the same nonnegative λ.

## Expected and maximal feedback

For uniform independent inputs and a binary interactive protocol with independent tapes in T, each posterior on shifts is uniform on a nonempty leaf set of size m_t. Write r_t=(conditional score)_+ and R=E r_t≥v. The pointwise moment bound and Jensen give A≥F(√2 E[r_t√m_t]), where A=I(X;T), F(u)=(u−ln(1+u))/2. For R>0, Jensen with probability weights r_t/R gives

    E[r_t√m_t] ≥ R√m exp(−E[r_t ln(m/m_t)]/(2R))
                  ≥ R√m exp(−B/(2R)),
    B=E ln(m/m_t)=I(S;T).

The last expression increases with R. Thus in this rectangular setting the h(v) penalty can be dropped even for expected feedback. Arbitrary dependence in CUT §4 need not yield uniform posterior choice sets, so that section's more general argument remains useful.

For worst-case widths the 1/e penalty in CUT §5 can be removed also when a<2. Zero forward bits force nonpositive mean by independence. For a single forward bit, hold all tapes fixed. Until this bit is sent, only the receiver can communicate. The choice set splits into at most 2^b cells, specified by the receiver's prefix before the forward bit or termination. Any later receiver communication gives no further input from the sender. On a cell of size m_j apply the one-way bound with a single bit of information. Its conditional score is at most F^{-1}(ln 2)/√(2m_j), also true if the branch terminates without a forward bit. Averaging and using ∑√m_j≤√(2^b m) proves the stated bound with no penalty. The argument allows variable stopping under the same counted binary tree conventions.

## Sparse menus and sharpness

If the menu shifts are linearly independent, every selection of one edge per shift is a forest. A cycle would give a nonempty XOR dependence of its distinct shifts. The m edge products of independent signs are therefore independent fair signs, even after arbitrary fixed sign choices. For the best signed edges chosen at each t the independent-prior log moment of their sum is m ln cosh λ. Variational duality gives the exact one-way information bound

    I(X;T) ≥ m [ln 2 − h((1−v)/2)].

For equality use a uniform public translation of one predetermined edge per shift. Independently flip each of the transmitted parity bits with probability (1−v)/2. Conditional on the translation the transmitted bits are independent and uniform, and their information is exactly the bound. Each output pair is uniform. This concerns the minimum mutual information at the specified score, with no claim of a corresponding exact fixed-width noisy coding theorem.

Likewise, for perfect rectangular protocols on such a menu, a leaf with m_t choices fixes at least m_t bits, so A/ln 2≥E m_t≥m exp(−B). Equal partitions and transmission of all relevant translated edge products attain this with balanced feedback. Thus the square-root exponent in CUT is sharp in scale on the full menu. It does not describe every sparse menu.

## Exact cubic programs and odd dimensions

Take p=2 with the uniform seed on the binary field of size 2^n. Denote a chosen edge by (i,i+s). Its parity is a binary linear function of the two seed words with field-pair label

    (s, i³+(i+s)³).

The pairing (a,u)↦l(au) is nondegenerate. Consequently the span dimension of the labels counts exactly how many seed bits their joint values determine in entropy. At any perfect one-way record value choose one output for each shift in the menu. The conditional seed support lies in the corresponding affine constraint set. The information lower bound in bits is the minimum span dimension over such choices. To attain it, use a uniform public translation r of the selected edges. This applies the invertible binary linear map

    (s,z) ↦ (s,z+r s²+r² s)

to all labels. Send the evaluations of a basis of the translated labels. This also yields the complete conditional pair law. Hence the minimum span dimension gives both the information minimum and the fixed-width cost.

For even n the cube-root construction has second coordinate zero before translation. The exact answer for any menu is therefore dim span(M), since projection onto the first coordinate already gives that lower bound.

For odd n≥3 and the full menu there is an obstruction stronger than the absence of a cube root. For any selected label span V the first projection is onto. Write K={z:(0,z)∈V} and select a binary linear lift s↦(s,L(s)) into V. Thus dim V=n+dim K. With Tr the absolute binary trace, every selected label (s,z) obeys

    Tr(z/s³) = Tr(1+(i/s)+(i/s)²) = 1.

For H the orthogonal complement of K in the nondegenerate trace pairing, this forces Tr(y L(s))=1 whenever y=s^−3 belongs to H and s≠0. Cubing permutes the nonzero elements since n is odd. Write k=(2^n−2)/3. Then s=y^k and the binary weight of k is (n−1)/2. The Boolean function Tr(y L(y^k)) has degree at most 1+(n−1)/2, since Frobenius powers are binary linear and multiplication is bilinear. Its restriction to H is zero at 0 and one at every other point. In h=dim H positive coordinates the unique multilinear polynomial for this function is 1+∏_{i=1}^h (1+y_i), of degree h. The case h=0 is automatic. Thus dim H≤(n+1)/2, whence

    dim V ≥ (3n−1)/2.

The finite rank searches in independent_tests.py find equality at n=3 and 5. I make no general odd-n attainment claim. This extension is independent of the packet's stated even-n result.
