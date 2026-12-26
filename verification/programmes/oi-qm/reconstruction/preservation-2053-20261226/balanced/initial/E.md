# E · Independent first attempt on the eight settings

I read the supplied blinding scope first and then E-eight. I have no known earlier exposure to this particular question, its intended argument or any other attempt. I know general CHSH vector bounds, no-signalling extensions, and the idea of controlling maximal correlation under wirings. I cannot audit training exposure. I used no further documents, external results, computations, experimental inputs or contact with other investigators. The derivations below give the arguments I rely on.

## Conclusions and assumptions

Write \(W_{ij}=(-1)^{i\cdot j}\), \(D=W/2\), and \(Q\) for the embedded two-by-two block divided by \(\sqrt2\). Here are the exact CHSH maxima with two external settings per party and a final sign on every trial, allowing the finite protocols below.

| Independent shared resources available | Maximum | Quantum status of shared read statistics |
|---|---:|---|
| \(D\) only | \(2\) | Impossible already on the single-sign menu |
| \(Q\) only | \(2\sqrt2\) | Realizable, including the two-sign reads |
| Both | \(2\sqrt2\) | Impossible on the full menu |

I take each source type and pairing as fixed ahead of its use, or chosen before the external inputs by independent advice. Independent copies can be addressed in any local order. The choice of what to do at one end can depend on its own transcript, setting and randomness. It cannot change the other end's source. Advice and random tapes are independent of both the source randomness and the external choices. Local preparations and reads can supply private random draws. The final answer is any local sign function, with no discarded trials. An answer in \([-1,1]\) can be converted to a sign with that conditional mean. A transcript includes local choices, indices, outcomes, stopping and any locally known advice and tapes. No hidden source data are given to the parties.

## One read

Use \(m=1\) or \(2\) returned signs, gains \(g_k\) (one for a singleton), distinct labels \(i_k\), and \(w=\sum_k g_k s_k e_{i_k}\). Uniform signs have mean zero and orthonormal coordinate functions. Thus the factor \(1+w\cdot z\) normalizes, is nonnegative by Cauchy-Schwarz on its support, and gives
\[
 E s_k=g_k z_{i_k},\qquad E s_1s_2=0\quad(m=2).
\]
The state constraint is exact. A two-coordinate norm above one would let a read point against that projection and give negative probability. The single-sign mean fixes the calibration, including its sign. The gained marginal is also the singleton sign followed by independent sign noise of mean \(g_k\).

The gain disk is sufficient and necessary for the stipulated pair law, by testing a unit vector in the two-coordinate plane aligned against the gains. It remains necessary for any affine joint law calibrated on every preparation. Indeed write its probabilities as \((1+s u z_i+t v z_j+st\,k(z))/4\) where \(k\) is affine. For fixed \(s,t\) test the outcome \((s,t)\) at \(z=-(su e_i+tv e_j)/\sqrt{u^2+v^2}\) and its opposite outcome at \(-z\). Averaging requires \(1+st\,k(0)\ge\sqrt{u^2+v^2}\) for both products, unless the gains vanish, when the claim is immediate. This affine argument covers randomized one-read procedures with classical processing.

For a shared pair the zero uniform means normalize the joint law and give both uniform marginals. Given the actual outcome \(w'\) at the second end, the first end has exactly the local law with \(z=Cw'\). In reverse the state is \(C^\top w\). For \(D\) every coordinate of either state is bounded in modulus by \(\|w'\|_1/2\) or \(\|w\|_1/2\), at most \(1/\sqrt2\). For \(Q\) even the full Euclidean norm is at most one by the block isometry. This proves positivity and membership in the stated preparation set. No global unit-ball hypothesis is needed. In particular a singleton on \(D\) steers to a vector of length \(\sqrt2\). Coarsening a remote observation mixes these states, still allowed by convexity. A single reported sign from a pair steers using just its signed gained coordinate. The cross means are \(E s_k t_l=g_k g'_l C_{i_k j_l}\).

## Ordering and no-signalling

Condition first on independent advice and random tapes. The following argument also works for three parties. For each independent source suppose that every subset's outcome law depends only on the inputs in that subset, consistently under marginalization. Run any schedule of individual local calls preserving local order. At a source with some ends already read, draw the next output by the ratio of its enlarged marginal to the previous marginal, using just those inputs. This is a probability kernel by consistency. Zero-probability prefixes require no choice affecting the law. For a fixed set of compatible local records the factors telescope source by source to the product of the marginals for the ends actually read. Local decision rules just restrict the records to the branches taken. This gives a normalized law independent of the interleaving, even with opposite local orders. Stopped ends need never be called.

One can schedule any chosen subset of parties first, proving no-signalling of their entire transcripts. The same product rule holds for fixed local prefixes by pausing each party at its prefix. Conditional on those prefixes, untouched sources retain their independent original laws and singly used pairs leave the actual conditional states above at the unused ends. Conditioning on less information can of course produce mixtures. Averaging the independent tapes preserves transcript no-signalling. For proofs that require each source to be visited, append a fixed legal read at each skipped local end after stopping and ignore these extra data in the answer. This is a mathematical extension of the transcript.

## Mixed and block protocols

The difficult case for a two-party bound is that the filtrations can see the same sources in opposite, output-dependent orders. I give the variance calculation explicitly.

At fixed settings of one source, any centered functions \(f,g\) of the respective outputs satisfy
\[
 |E fg|\le \rho\,\|f\|_2\|g\|_2,\qquad \rho=1/\sqrt2 .
\]
Indeed only the coefficients \(E_{\rm unif} f s_k\) and \(E_{\rm unif} g t_l\) enter the covariance, through the matrix \(g_k g'_l C_{i_k j_l}\) (here \(g_k,g'_l\) denote gains). Each coefficient vector has norm bounded by the corresponding function norm by orthonormality. The matrix has Frobenius norm at most \(\max_{ij}|C_{ij}|\,\|g_{\rm gains}\|_2\|g'_{\rm gains}\|_2\le\rho\). In fact \(D\) alone gives \(1/2\).

Fix external inputs and independent tapes, and complete skipped calls as above. Let \(T,S\) be the two full histories, \(X_i,Y_i\) the records just before source \(i\) on their respective sides, \(A_i,B_i\) the outcomes there and \(L_i=(X_i,Y_i)\). A pre-call record determines the source and input about to be used. From the prefix rule:

* Given \(L_i\), the joint outcomes at \(i\) have exactly their source kernel. In particular \(A_i\) is independent of \(Y_i\) given \(X_i\), and symmetrically for \(B_i\).
* Given \(S,X_i\), the law of \(A_i\) uses \(S\) only through \(Y_i,B_i\). Schedule all of the second side first, then the first side to this call. The reverse assertion follows by reversing sides.

For any square-integrable function \(h\) of both histories put \(H=\operatorname{Var}h\), \(M_T=\operatorname{Var}E[h\mid T]\), \(M_S=\operatorname{Var}E[h\mid S]\). Let \(U_i,V_i,J_i\) be the squared \(L^2\) norms of the increments from \(E[h\mid L_i]\) upon revealing respectively \(A_i\), \(B_i\), or both. Then
\[
 U_i+V_i\le(1+\rho)J_i .
\]
Indeed the two separate increments \(p,q\) have inner product bounded above by \(\rho\|p\|_2\|q\|_2\) by conditional centering and the one-source bound. The joint increment has inner product \(U_i+V_i\) with \(p+q\), whose squared norm is at most \((1+\rho)(U_i+V_i)\). Cauchy-Schwarz gives the result.

Orthogonal successive differences of conditional expectations along \(T\) give
\[
 M_T=\sum_i\|E[h\mid X_i,A_i]-E[h\mid X_i]\|_2^2\le\sum_i U_i .
\]
Here one first sums the squared differences in chronological order and then reindexes the differences on each path by the source actually called. The next index is already determined before its outcome. The inequality follows by projecting the \(U_i\) increment onto \((X_i,A_i)\), using the first conditional independence above. Likewise \(M_S\le\sum_i V_i\).

Starting with all of \(S\) known and then revealing \(T\) gives
\[
 H-M_S=\sum_i\|E[h\mid S,X_i,A_i]-E[h\mid S,X_i]\|_2^2
 \ \ge\ \sum_i(J_i-V_i).
\]
Indeed project each difference onto \((L_i,A_i,B_i)\). Its second term becomes \(E[h\mid L_i,B_i]\) by the second conditional independence. Its first term becomes \(E[h\mid L_i,A_i,B_i]\), giving the claimed squared norm by orthogonality. Also \(H-M_T\ge\sum_i(J_i-U_i)\). Adding gives
\[
 2H\ge M_T+M_S+\frac{1-\rho}{1+\rho}\sum_i(U_i+V_i)
 \ge\frac{2}{1+\rho}(M_T+M_S).
\]
For centered unit-variance functions \(f(T),g(S)\), flip a sign so \(r=E fg\ge0\), and take \(h=f+g\). Then \(H=2(1+r)\), while each \(M\) is at least \((1+r)^2\) by projection onto its unit function. Thus \(r\le\rho\). Constant functions have zero covariance. This proves the needed correlation bound for a finite protocol with the tapes fixed.

Let the final signs have means \(a_x,b_y\) at inputs \(x,y=0,1\). These are local by transcript no-signalling. For the unscaled CHSH sign matrix \(F\), \(\|F\|_{\rm op}=\sqrt2\). The absolute CHSH sum at fixed tapes is bounded by
\[
 \sqrt2\|a\|\|b\|+
 \rho\left(\sum_x\sqrt{1-a_x^2}\right)
      \left(\sum_y\sqrt{1-b_y^2}\right)
 \le \sqrt2\left[\|a\|\|b\|+\sqrt{2-\|a\|^2}\sqrt{2-\|b\|^2}\right]\le2\sqrt2 .
\]
The first step splits means from centered correlations. The two remaining bounds are Cauchy-Schwarz. Average the linear CHSH expression over the fixed tapes with their common setting-independent weights. Applying the correlation bound directly after mixing would be false, since shared advice alone can output a perfectly correlated random bit. Single-sign reads of the four block labels give \(Q_{xy}=F_{xy}/\sqrt2\) and attain the bound.

## Sharper result for the Walsh resource

Here is an explicit three-party extension for any two Alice inputs and one Bob input on a single \(D\). The Alice inputs are independent choices of reads for two hypothetical copies of the Alice interface. Both copies must have the original pair law with Bob, and their joint marginal must be independent of his chosen read. This extension is only a device to prove an inequality.

Pad singletons to pairs with a zero gain and a disposable uniform sign. Write Bob's gains as \(c\ge d\) after relabeling his signs, with labels \(k,l\). For one Alice copy at labels \(i,j\) and gains \(u,v\), write its sign tuple as \((s,hs)\). For \(h=\pm1\) define
\[
 r_h=(c(uD_{ik}+hvD_{jk}),\ d(uD_{il}+hvD_{jl})),\quad
 p_h=|r_{h1}|,\quad q_h=|r_{h2}|.
\]
The target pair law has Bob's \(b=(b_1,b_2)\) uniform, \(h\) an independent uniform sign and \(E[s\mid h,b]=r_h\cdot b\). Define primed quantities for the other Alice copy with its own labels and gains.

For each copy choose \(L_++L_-=1\) satisfying
\[
 \max(1/4,p_h)\le L_h\le\min(3/4,1-q_h).
\]
Indeed \(p_h\le c/\sqrt2\le1/\sqrt2\), \(q_h\le d/\sqrt2\le1/2\), and \(p_h+q_h\le(c+d)(u+v)/2\le1\). This proves each interval is nonempty with upper endpoint at least \(1/2\). Also \(p_++p_-=c\max(u,v)\le1\) by the equal entry magnitudes. If a lower endpoint is raised to \(1/4\), the lower endpoints still sum to at most \(1/4+1/\sqrt2<1\). Hence the required sum is feasible. Use any fixed selection rule.

Draw \(h,h',b_1,b_2\) independently uniformly. With probability
\[
 \lambda=\tfrac12+L_h-L'_{h'}
\]
assign Bob's first sign to the first copy and the second to the other. Otherwise interchange them. The interval bounds give \(0\le\lambda\le1\). Conditional on its parity \(h\), the first copy receives sign 1 with probability \(L_h\) after averaging \(h'\). Similarly the primed copy receives sign 1 with probability \(L'_{h'}\) after averaging \(h\). For a copy assigned coordinate \(m\) draw its \(s\) with mean
\[
 r_{hm} b_m / P_{hm},\qquad (P_{h1},P_{h2})=(L_h,1-L_h),
\]
using primed coefficients for the other copy and independent coins. These means are in the allowed interval. Averaging the assignment and other parity gives exactly the desired conditional mean at each copy. Conditional on both parities and the assignment, the copies use distinct independent uniform Bob signs, so their two \(s\)'s are independent uniform after averaging those signs. Thus the Alice pair marginal is a uniform product for every Bob input. Each Alice-Bob marginal is the required resource law independently of the other Alice input. This proves all subset no-signalling conditions, including degenerate gains. Remove dummy signs.

Use these independent extensions for all Walsh sources. Run the two Alice protocols for the two external choices as separate parties alongside Bob's protocol. The ordering proof ensures both desired transcript marginals and one joint law of the two Alice results \(a_0,a_1\) independent of Bob's choice. Consequently CHSH has modulus at most \(E[|a_0+a_1|+|a_0-a_1|]=2\), by using the respective conditional Bob means for his two choices. The argument survives shared advice by averaging. Single-sign reads on rows and columns \(000,001\) give \(F/2\), attaining 2. The extension does not couple all eight Alice choices simultaneously.

## Quantum checks and scope

For any quantum realization of the singleton correlations there are real vectors \(u_i,v_j\) with norm at most one and correlations \(u_i\cdot v_j\). Apply each local sign observable (a contraction) to a purification and take real inner products. Orthogonality \(W^\top W=8I\) follows by canceling the two values of a nonzero binary character. Thus
\[
 \sum_{ij}W_{ij}u_i\cdot v_j\le
 \left(\sum_i\|u_i\|^2\right)^{1/2}
 \left(8\sum_j\|v_j\|^2\right)^{1/2}\le8\sqrt8.
\]
The required value for \(D\) is \(32\), excluding the full menu regardless of dimension.

For \(Q\), use the maximally entangled real qubit pair \((|00\rangle+|11\rangle)/\sqrt2\), Alice axes \(X,Z\) and Bob axes \((X+Z)/\sqrt2,(X-Z)/\sqrt2\) on their respective block labels, and zero operators elsewhere. With these local operators \(M_i\) take effects \(2^{-m}(I+\sum_i w_i M_i)\). They sum to identity and are positive by anticommutation on the block. The axes have zero means and the required cross correlations, giving the whole shared law. The conditional qubit states encode precisely the block coordinates above.

If separate arbitrary local preparations are also required as probability tables, a separate sector can use one qubit per unordered coordinate pair, with Bloch components \(z_i,z_j\) along \(X,Z\) on that pair. Read the requested pair there by the corresponding effects, and a singleton on any fixed pair containing it. The product preparation reproduces the tables. The block-sector prepared states can be used for block-supported vectors. This construction makes no claim of an affine embedding of the full state space.

In fact demanding a single density matrix affine in every \(z\) would impose a stronger condition already impossible locally. Write \(\rho_0=\rho(0)\). For each singleton contraction \(M_i\), \(\rho(\pm e_i)\) are supported on its respective \(\pm1\) eigenspaces by saturation. Their average is \(\rho_0\), so on its support \(M_i\) is a reflection commuting with \(\rho_0\), and affinity forces \(\rho(z)=\rho_0(I+\sum z_i M_i)\). Positivity at the two-axis unit vectors \((\pm e_i\pm e_j)/\sqrt2\) implies \(\|(M_i\pm M_j)/\sqrt2\|\le1\) there, hence the reflections anticommute pairwise by squaring both inequalities. Three coordinates all \(1/\sqrt2\) and their negative are allowed, but the squared operator for their sum with those coefficients is \(3I/2\), a contradiction. This distinction concerns representation of preparations and leaves the shared-table conclusions unchanged.

The hardest attempted failure was opposite adaptive orders, where naively pairing simultaneous martingale steps lacks justification. The two prefix projections and the three-party construction avoid a common order assumption. Filtering is a real failure outside scope. Advice can guess a uniform pair of settings, the parties can accept locally on a match, and they can output a shared fair sign and that sign times the guessed CHSH coefficient. Coincident accepted trials then give CHSH 4. This is excluded by keeping every trial. The arguments use independent sources, private local control and fixed outcome laws. They do not cover disclosure of hidden source variables, timing signals, conditioning the sample on outcomes, or joint operations on unopened carriers. I have no remaining mathematical impasse under the stated finite-protocol assumptions.

Frozen 2026-12-26 17:34:23 UTC before comparison.
