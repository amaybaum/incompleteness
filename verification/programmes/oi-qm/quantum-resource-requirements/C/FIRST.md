# C · What must reach a late measurement?

Independent first return for WP-2 QR-WP2-20261229-01, #2100 draft #2101, 29 December 2026 UTC. My only problem statement is BRIEF.txt. I do not infer the contents of the numbered milestones from their names. No priority claim is intended.

## Main finding

There is a separation with an elementary, efficiently generated family. Prepare an arbitrary graph state on \(n\) sites with independent local phase flips. Choose a nonzero binary displacement only after preparation. A reversible binary coordinate change, one Hadamard and ordinary bit readout suffice. At any fixed positive average advantage, a classical description sufficient for this late readout must carry \(\Omega(n^2)\) bits about the preparation. A quadratic number suffices. The preparation itself uses a quadratic number of choices. This is a separation in what has to be available at readout. It does not give a superpolynomial lower bound on a classical computation of the experiment. In fact this example uses only Clifford gates.

More generally, for each fixed power of two \(r\ge 2\), signs from random degree \(r\) monomials give a requirement of \(\Theta_r(n^r)\) classical bits with polynomial preparation and the same measurement. One finite design can therefore test an assumed fixed power law for the size of the classical causal past of a fast readout. For a different family with a growing preparation budget, \(\Theta(\sqrt{2^n})\) bits are necessary and sufficient, even allowing constant error. One can reach this scale with \(O(n\sqrt{2^n})\) random seed bits and \(O(\sqrt{2^n}\,\mathrm{poly}(n))\) local operations. The exponentially large preparation budget matters.

The restriction used in the lower bounds is a classical conditional probability factorization across a specified cut. It allows arbitrary stochastic, irreversible, nonlinear and context-dependent operations on each side. Its physical applicability and the resources crossing the cut need separate evidence. There is no unrestricted no-go result for arbitrary microscopic laws.

All rows below use \(n\) carrier qubits in the target construction and the same \(O(n)\) logical readout. The classical column concerns a fixed positive mean score on a single trial, with free independent shared coins and unlimited decoding time. A seed count measures the independent inputs to one preparation, separate from the reusable controller.

| Preparation family | Seed bits | Logical preparation work excluding archive | Necessary and sufficient worst-case classical bits, in order |
|---|---:|---:|---:|
| Graph with local signs | \(n+\binom n2\) | \(O(n^2)\) | \(\Theta(n^2)\) |
| Fixed monomial degree \(r=2^j\ge2\) | \(\binom nr\) | \(O_r(n^{r+1})\) | \(\Theta_r(n^r)\) |
| Field polynomial with even \(p\) polynomial in \(n\) | \(2pn\) | \(O(p\,\mathrm{poly}(n))\) | \(\Theta(pn)\) |
| Field polynomial with \(p=\sqrt{N}/4\), score at least \(1/2\) | \(n\sqrt N/2\) | \(O(\sqrt N\,\mathrm{poly}(n))\) | \(\Theta(\sqrt N)\) |
| Full signs | \(N=2^n\) | \(O(N)\) | \(\Theta(\sqrt N)\) |

The field constructions use a convenient sequence of \(n\) specified in Section 3. For arbitrary fixed positive scores below \(1/2\) one can reduce the moment parameter in (9) while keeping the same larger seed.

## 1. Operational task and physical hypothesis

Put \(G=\mathbb F_2^n\), \(N=2^n\), \(M=N-1\). Addition in \(G\) is XOR. A preparation label \(A\) determines bits \(x_A(u)\) indexed by \(u\in G\). Use independent uniform label bits unless otherwise specified. A later setting \(d\) is uniform on \(G\setminus\{0\}\). The output should be an unordered edge \(e=\{u,u+d\}\) and a bit \(b=x_A(u)+x_A(u+d)\) modulo two. The desired edge is uniform among the \(N/2\) edges of this matching. For a lower bound allow the predictor to choose any edge in the matching, with any bias. Each unordered pair occurs for exactly one setting.

A trial scores \(+1\) for a valid right answer, \(-1\) for a valid wrong answer, and 0 for a declared failure, invalid pair or timeout. Require irrevocable release of the answer or failure flag before checking the label. Let \(a\) be the probability of answering validly, \(\beta\) the mean score and \(\epsilon\) the error probability among valid answers. Then \(\beta=a(1-2\epsilon)\). Average total variation distance at most \(\eta\) from the desired law, counting failures, guarantees \(\beta\ge 1-2\eta\). High score alone need not imply uniform edges.

For the target probabilities a sufficient preparation and measurement are
\[
 |\psi_A\rangle=N^{-1/2}\sum_{u\in G}(-1)^{x_A(u)}|u\rangle,\qquad
 |e,b\rangle=(|u\rangle+(-1)^b|u+d\rangle)/\sqrt2.
\]
The squared overlap is \(2/N\) for the right bit and zero for the other. These formulas specify and motivate the operational target. The classical bounds below use the score only. They do not posit microscopic superposition.

Choose a coordinate \(j\) with \(d_j=1\). Add the pivot bit times \(d_i\) to every other bit \(i\). This sends \(d\) to the unit vector at \(j\). Measure the pivot in the Hadamard basis and the remaining bits directly. The latter give the endpoint with original pivot zero. Sending the pivot along an adjacent line and back using swaps and controlled additions, with a local classical setting tape, takes \(O(n)\) elementary operations and time with \(O(n)\) cells. The setting, output, flags and necessary fixed routing controls are included. A single independent \(n\)-bit draw can yield zero. Treat that as a separate zero-score event with known probability \(1/N\), or normalize to nonzero on a setting-only trigger. No retry of a poor outcome is involved.

The classical hypothesis to test is the following joint law, with \(Y\) the full scored output.
\[
 P(A,Z,d,Y)=P(A)P(Z\mid A)\,M^{-1} K(Y\mid d,Z).
 \tag{1}
\]
Here \(Z\) is everything at the cut that can mediate earlier preparation influences to the answer, including correlated environments, apparatus, clocks, retained waste, and hidden records as needed. Unlimited independent later randomness and unlimited computation inside \(K\) are allowed. The same \(Z\) must suffice for each possible freely chosen setting. No simultaneous values of incompatible observables or measurement noncontextuality are assumed. If the setting can reach the preparation before the cut, or an uncounted path can bring the label in afterwards, this application of (1) fails.

I use bits for entropy and information, writing \(\ln\) for the natural logarithm. If \(Z=(R,C)\) with arbitrary shared \(R\) independent of \(A\), and at most \(K_0\) possible values of \(C\) conditional on \(R\), then
\[
 I(A;Z)\le H(C\mid R)\le k,\qquad k=\log_2 K_0.
\]
This remains true with a stochastic encoder. If \(R\) is correlated with the preparation, add \(I(A;R)\) to that budget. Counting unconditional correlation permits synergy, for instance a pad and ciphertext separately devoid of label information. Equation (1) is a substantive causal hypothesis even when the *observed* label and setting are statistically independent.

## 2. Efficient preparations with polynomially large classical requirements

### Graph phases

Use \(L=n+\binom n2\) independent fair bits. Define
\[
 x_A(u)=\sum_i A_i u_i +\sum_{i<j} A_{ij}u_i u_j
 \quad(\mathrm{mod}\ 2).
\]
Starting in the uniform superposition, a sign flip on site \(i\) implements \(A_i=1\) and a controlled sign on a pair implements \(A_{ij}=1\). A line on which each pair crosses once in an adjacent swap network suffices. Alternatively move the first site across the rest, then the next across the remaining sites, and so on. At each crossing take one fresh bit before swapping. Restoring order costs another quadratic sweep. The control program can count to \(n\), or use marked ends and a moving head. This takes \(O(n^2)\) local interactions and sequential time with \(O(n)\) live working sites aside from retained records. The choice stream and its verification record are separate resources of size \(L\).

For an ordered choice of one endpoint \(u\) of an edge write \(w(u,d)\) for its parity coefficients. Thus \(b=A\cdot w\) for a right answer, with
\[
 w_i=d_i,\qquad w_{ij}=u_i d_j+u_j d_i+d_i d_j .
\]
The coefficients are independent of which endpoint is named first. For every choice of \(u\), multiplication in the binary field gives
\[
 d_i w_{jk}+d_j w_{ik}+d_k w_{ij}=d_i d_j d_k
 \quad(i,j,k\ {\rm distinct}).
 \tag{2}
\]
Every term containing \(u\) appears twice. This cancellation controls a predictor that chooses its preferred edge separately for each setting.

**Rank lemma.** Let \(D\) be a set of shifts whose restriction to some \(h\) coordinates realizes every binary string of length \(h\). Choose any one edge per shift in \(D\). The span of their coefficient vectors has binary dimension at least
\[
 R_2(h)=h+\left\lceil\binom h3/h\right\rceil
 \quad(h\ge1).
 \tag{3}
\]
It suffices that the projection realize every nonzero string. To prove it, restrict columns to the chosen coordinates and take one row per projected string. The linear columns are the \(h\) independent coordinate functions. Let the column rank be \(h+s\) and complete these columns to a basis with \(s\) functions. By (2) every cubic squarefree monomial is in the span of that basis multiplied by coordinate functions. Modulo functions of degree at most two this gives at most \(hs\) dimensions. The cubic monomials remain independent modulo the positive-degree monomials of degrees one and two on the nonzero strings. On a full cube squarefree monomials form a basis by evaluating on subsets in increasing size. Restriction to the punctured cube preserves independence of all positive-degree monomials since they vanish at zero. In the punctured case take the quotient only by the positive-degree monomials of degrees one and two. This proves (3) by equality of column and row rank.

**Exact use.** For almost every posterior \(A\mid Z=z\) at perfect score, every shift has an edge whose parity is fixed under that posterior. Indeed each possible setting must always produce a right answer and there are finitely many settings. Independent linear equations cut support by a factor two each. Hence \(I(A;Z)\ge R_2(n)\), asymptotically at least \(n^2/6\) bits.

A useful exact upper bound splits coordinates into two blocks of sizes \(m=\lfloor n/2\rfloor\) and \(n-m\). Use a shared random translation \(t\) uniform in \(G\). Send the linear and within-block quadratic coefficients of \(x_A(t+u)+x_A(t)\). The shifted linear coefficient is \(x_A(t+e_i)+x_A(t)\), where \(e_i\) is a coordinate vector. The quadratic terms are unchanged. For \(d=d_P+d_Q\) split into the blocks, output the edge \(t+d_P,t+d_Q\). Cross terms vanish at both unshifted block vectors. The transmitted bits determine the parity, the translation makes the edge uniform, and their number is
\[
 n+\binom m2+\binom{n-m}2=n^2/4+O(n).
\]
Without shared coins, transmit the additional \(n\) translation bits. The physical cost of generating, storing and distributing any shared coins must still be counted.

### Robust version

For \(z\) and \(d\), let
\[
 b_z(d)=\max_{u\in G}\left|\mathbb E[(-1)^{A\cdot w(u,d)}\mid z]\right|,
 \qquad D_z=L-H(A\mid Z=z).
\]
Here \(D_z\) is divergence in bits to the uniform label prior. Write \(a_z(d)\) for the probability of a valid answer. Under (1), the conditional expected score is at most \(a_z(d)b_z(d)\). If independent coefficient vectors of rank \(s\) each have bias at least \(b\), then
\[
 D_z\ \ge\ s\,[1-h_2((1+b)/2)]\ \ge\ s b^2/(2\ln2).
 \tag{4}
\]
Complete the \(s\) independent forms to a basis for the label bits and use subadditivity of entropy. The last inequality follows by differentiating the binary entropy expression twice and using its value and slope at zero bias.

Choose \(1\le h\le n\) with \(B_h=\sum_{j=0}^{h-1}\binom nj<M\), and put \(\delta_h=B_h/M\). Any set of more than \(B_h\) shifts realizes all patterns on some \(h\) coordinates. For completeness, split a family on the last coordinate. The projected union has no shattered \(h\)-set if the original has none, and the projected intersection has no shattered \((h-1)\)-set, since the last coordinate would extend it. Their sizes sum to the original size. Induct with the empty-family bound for \(h=0\), the whole cube bound for \(h>n\), and Pascal's identity.

Apply this counting fact to the \(B_h+1\) largest values of \(b_z(d)\), picking an edge attaining each. By (3) and (4), outside at most \(B_h\) settings the bias is at most \(\sqrt{2\ln2\,D_z/R_2(h)}\). Average over \(z,d\), using Cauchy–Schwarz and \(a_z(d)^2\le a_z(d)\). For \(a>0\),
\[
 \boxed{\quad
 L-H(A\mid Z)\ \ge\
 \frac{R_2(h)}{2\ln2}\frac{(\beta-\delta_h)_+^2}{a}.
 \quad} \tag{5}
\]
For uniform labels the left side is \(I(A;Z)\). For a nonuniform source subtract \(L-H(A)\) from the right side to obtain an information lower bound. Prior entropy loss can make this test inconclusive. It would be incorrect to count every source bit as fresh just because each marginal looks fair.

Taking \(h=\lfloor n/3\rfloor\) for sufficiently large \(n\) makes \(\delta_h\) exponentially small by the binomial tail bound. At fixed conditional advantage \(1-2\epsilon>0\) and constant throughput this forces quadratic information. If throughput decreases, (5) retains the measured acceptance. This proof allows context-dependent edge selection, arbitrary classical common causes charged as above, and selective failure based on everything available to the predictor.

### Larger fixed powers

Fix \(r\) a power of two, \(r\ge2\). Use independent bits \(A_S\) on all \(r\)-subsets, with \(x_A(u)=\sum_{|S|=r}A_S u_S\), where \(u_S=\prod_{i\in S}u_i\). Additional lower-degree terms with independent coefficients are harmless. The edge coefficient is \(w_S=u_S+(u+d)_S\). For \(|I|=2r-1\),
\[
 \sum_{\substack{S\subset I\\|S|=r}} w_S d_{I\setminus S}=d_I .
 \tag{6}
\]
Indeed, after expanding \(w_S\), a fixed \(u_T d_{I\setminus T}\), \(T\subsetneq S\), has multiplicity \(\binom{2r-1-|T|}{r-1}\). This is odd exactly for \(T=\varnothing\). Over the binary field, expand \((1+X)^m\) as the product of \(1+X^{2^j}\) over the set bits of \(m\). To contain all low bits of \(r-1\), the relevant integer between \(r\) and \(2r-1\) must equal \(2r-1\).

For \(h\ge 2r-1\), independence of the degree \(2r-1\) monomials and (6) give the rank lower bound
\[
 R_r(h)=\left\lceil\binom h{2r-1}/\binom h{r-1}\right\rceil .
\]
Indeed the span of the selected column functions multiplied by the \(\binom h{r-1}\) complementary monomials must contain all these independent functions. Use the stronger (3) at \(r=2\). Equations (4) and (5) now apply verbatim with this rank and the new label length. For fixed \(r\), this is \(\Omega_r(n^r)\) bits at fixed positive score. Sending the label suffices for an exact classical sampler. Formula (6) can fail at degree three. No extension to all degrees follows from this argument.

A uniform generator enumerates subsets, consumes one bit per subset, computes the selected conjunction with local reversible gates, flips a sign conditional on that bit and uncomputes the conjunction. Adjacent routing with scans costs \(O_r(n)\) time per monomial and \(O_r(n)\) workspace, hence \(O_r(n^{r+1})\) time plus preparation record handling. The instructions are finite for each \(r\). Only a fixed gate repertoire, counters and the fresh choices are required. This is an example where the ratio of classical data required at readout to the number of prepared qubits exceeds any *prescribed* fixed polynomial by selecting \(r\) first. The preparation polynomial changes with that selection.

## 3. How large a preparation is needed for an exponential separation?

This section uses the same settings, readout and score. Let \(\chi_u=(-1)^{x_A(u)}\) be the random signs of the preparation. Write
\[
 v_e(z)=\mathbb E[\chi_i\chi_j\mid z],\quad e=\{i,j\},\qquad
 F_z=\left(\sum_e v_e(z)^2\right)^{1/2}.
\]
For each setting the best bias is bounded by the Euclidean norm of its vector of edge biases. Different matchings partition the pairs. Cauchy–Schwarz over settings gives
\[
 \mathbb E[\mathrm{score}\mid z]\le \sqrt{a_z/M}\,F_z,\qquad
 a_z=M^{-1}\sum_d a_z(d).
 \tag{7}
\]
If a nonuniform independent setting distribution has probabilities \(q_d\), the same argument gives \(\sqrt{a_z\max_d q_d}\,F_z\). A tiny set of accessible settings can be much easier.

### Bounded classical capacity with limited independence

Let \(p\ge2\) be an even integer with \(2p\le N\). Assume any \(2p\) distinct signs are jointly independent fair signs. For a real unit vector \(c\) on unordered pairs, \(g=\sum_{i<j}c_{ij}\chi_i\chi_j\) satisfies
\[
 \|g\|_p\le p-1.
 \tag{8}
\]
The \(p\)-th moment agrees with the full independent case by degree. Here is an elementary proof in that case. For real \(x,y\),
\[
 \tfrac12((x+y)^p+(x-y)^p)\le (x^2+(p-1)y^2)^{p/2}.
\]
Compare coefficients. The ratio \(\binom{p}{2i}/\binom{p/2}i\) grows from one by factors \((p-2i+1)/(2i-1)\le p-1\). For a multilinear polynomial \(f=f_0+\chi_j f_1\) with the last sign removed from \(f_0,f_1\), take the \(2/p\) power after averaging and apply the triangle inequality in \(L^{p/2}\). This gives \(\|f\|_p^2\le\|f_0\|_p^2+(p-1)\|f_1\|_p^2\). Induct over signs. The coefficient of a monomial of degree two contributes at most \((p-1)^2\) times its squared value. This proves (8).

Condition on independent shared coins \(R\). For a message \(z\) of conditional probability \(\pi_z>0\), the posterior density on signs relative to the prior is at most \(1/\pi_z\). Its \(L^{p/(p-1)}\) norm is at most \(\pi_z^{-1/p}\). Apply Hölder to (8) choosing \(c=v(z)/F_z\) if \(F_z>0\). This yields \(F_z\le(p-1)\pi_z^{-1/p}\). With at most \(K_0\) messages, \(\sum_z\pi_z^{1-2/p}\le K_0^{2/p}\), also at \(p=2\) counting positive probabilities. Average (7) by Cauchy–Schwarz over messages and shared coins to obtain
\[
 \boxed{\quad
 \beta\le(p-1)\sqrt{a/M}\,2^{k/p},
 \qquad k\ge p\log_2\frac{\beta\sqrt M}{(p-1)\sqrt a}
 \quad} \tag{9}
\]
for positive score. This is a bound on a fixed alphabet or worst-case bit capacity. Replacing \(k\) in this display by a mean length without further argument would be invalid.

At \(n=64,p=64,\beta\ge1/2\), (9) requires an integer capacity of at least 1602 bits. At \(p=2^{30}\) with the same \(n\) and score it requires more than \(2^{30}\) bits. These two inputs have radically different preparation costs.

### A finite generator without an unpriced random table oracle

Use \(G\) as the additive group of the field with \(2^n\) elements. Take \(2p\) independent uniform elements \(a_j\) and a fixed nonzero binary linear projection \(\ell\). Set
\[
 x_A(u)=\ell\left(\sum_{j=0}^{2p-1}a_j u^j\right).
\]
Any \(2p\) evaluations are independent uniform field elements by invertibility of the Vandermonde matrix, hence the required signs are independent. The seed has \(2pn\) bits, even if the induced sign string has lower entropy.

It suffices to take the unbounded subsequence \(n=1,2,4,8,\ldots\). For an explicit uniform field construction begin with the binary field and \(t_1=1\). From dimension \(m\) to \(2m\), adjoin \(s\) with \(s^2+s=t_m\), and take \(t_{2m}=t_m s\). Inductively \(t_m\) has absolute trace one. Every \(z^2+z\) has trace zero by telescoping the powers of two. Thus the quadratic is irreducible, its conjugate root is \(s+1\), and the relative trace of \(t_m s\) is \(t_m\). Summing the conjugates in two groups proves the induction for the absolute trace. The recursive product in pairs of base-field coordinates takes a fixed number of half-size products and linear operations, hence polynomial cost. No growing table of externally specified irreducible polynomials is needed.

For term \(j\) compute \(u^j\) by binary powering with \(O(n)\) field operations, multiply by the current coefficient, apply a sign on the projected bit, and reverse the arithmetic. Store intermediate values for just this term. Boolean AND and XOR with fresh targets can be implemented with Toffoli and controlled additions. An adjacent tape simulation costs a polynomial in \(n\) per term since the whole term uses polynomial space and time. Subsequent coefficients can arrive in a stream. The live computation uses \(\mathrm{poly}(n)\) cells plus retained records. The preparation and a later independent parity check each require \(O(p\,\mathrm{poly}(n))\) operations. A classical evaluator supplied the seed needs no amplitude table either.

For \(p\) polynomial in \(n\), the lower bound scales as \(\Omega(pn)\) at fixed positive score and the seed itself is sufficient. For \(p=\sqrt N/4\) on sufficiently large members of the subsequence, already \(\beta\ge1/2\) forces \(k>\sqrt N/4\). The seed cost is \(n\sqrt N/2\) bits. This is efficient as a function of the seed size. It is exponential as a function of the number of transmitted qubits.

### All sign strings, exact optimum and a general upper bound

For independent uniform \(N\) bits an exact answer has a sharp combinatorial cost. Define \(\Delta(G)\) as the least size of a set \(B\subseteq G\) whose pairwise sums include every nonzero element. Then the minimum possible \(I(X;Z)\) for \(X=(x(u))_{u\in G}\) in (1) at perfect score is exactly \(\Delta(G)-1\) bits. With shared independent randomness the minimum worst-case bit length is the same.

For the lower bound, at almost every \(z\) place \(i,j\) in the same class when \(x(i)+x(j)\) is fixed on the posterior. This is an equivalence relation, including isolated singletons. If there are \(c\) classes, the support size is at most \(2^c\). Each shift must occur between two members of some common class. Translate each class separately so it contains zero. Their union is a difference cover of size at most \(1+N-c\). Therefore \(N-H(X\mid z)\ge N-c\ge\Delta(G)-1\). This argument uses exactness. Near-certainty requires a different bound.

For the upper bound fix one witnessing pair in \(B\) per displacement. Translate all of \(B\) by one independent uniform \(t\). Send the bits on \(t+B\) relative to one reference bit there. For each requested shift, read the parity from the two relative bits and output the translated witnessing edge. The edge distribution is uniform. For independent uniform signs the transmitted relative bits are uniform given \(t\), so the information bound is attained. If the translation itself is sent, add \(n\) physical bits and no label information. A stored table of witnessing pairs might be large. A simple efficient alternative is
\[
 B=(\mathbb F_2^{\lfloor n/2\rfloor}\times\{0\})
 \ \cup\ (\{0\}\times\mathbb F_2^{\lceil n/2\rceil}).
\]
Split the displacement into its two blocks. Pair counting and this construction give
\[
 \binom{\Delta(G)}2\ge M,\qquad
 \Delta(G)\le 2^{\lfloor n/2\rfloor}+2^{\lceil n/2\rceil}-1.
\]
This sampler works for *any* sign preparation here. Random access to the relative bits is an extra implementation cost. A sequential scan gives a finite algorithm and may violate a short readout deadline. The upper bounds on information are not upper bounds on every resource simultaneously.

For the full sign preparation choose bits once per leaf of a depth-\(n\) binary tree in depth-first order. Interleave address bits with ancillas representing equality to the current path prefix. Start with a root flag one. Descend with a Toffoli testing the parent and the next address bit, using a temporary complement for a zero branch. At a leaf apply the sign chosen by the incoming classical bit to the leaf flag. Reverse the flag computation when ascending. Each edge is traversed twice. A classical head and stack marks alongside the path suffice. The logical circuit uses \(O(N)\) elementary local interactions with \(O(n)\) live quantum and control sites in addition to the stream and archive. The program is short but the source supplies \(N\) fresh choices. A sequential stream to one leaf port avoids a query to a prebuilt arbitrary phase oracle.

### Independent information bound for full signs

Here is a route that also handles unbounded message alphabets at positive score. With natural-log divergence \(J_z\) from the uniform sign law, the posterior satisfies for \(0<t<1\)
\[
 J_z\ge t F_z/\sqrt{2}-c_t,\qquad
 c_t=\tfrac12[-\ln(1-t)-t].
\]
To see this take \(g\) as in (8) in the direction of \(v(z)\), now with independent signs. Write \(g=\chi^T B\chi\) with \(B_{ij}=B_{ji}=c_{ij}/2\) off the diagonal and diagonal zero. Replacing one sign at a time by a standard real Gaussian only increases the exponential moment at \(\lambda=t/\sqrt2\), since the exponent is affine in each variable conditional on the others and \(\cosh x\le e^{x^2/2}\). The final integral is finite. Indeed if \(b_i\) are the eigenvalues of \(\sqrt2 B\), then \(\sum b_i=0,\ \sum b_i^2=1\). The log moment after orthogonal diagonalization is
\[
 -\tfrac12\sum_i\ln(1-t b_i)
 \le \tfrac12\sum_{j\ge2}t^j/j=c_t,
\]
by \(\sum_i |b_i|^j\le1\). Subtracting the divergence to the exponentially tilted prior proves the inequality for \(J_z\). Average, use (7) with \(a_z\le1\), and maximize over \(t\). For \(\beta\ge0\), write \(w=\beta\sqrt{2M}\). Then
\[
 I(X;Z)\ge \frac{w-\ln(1+w)}{2\ln2}.
 \tag{10}
\]
The optimum is \(t=w/(1+w)\), interpreted by a limit at zero. For fixed positive score this is order \(\sqrt N\) and the preceding construction matches its scale. At low acceptance (9) gives a different, often stronger, constraint for bounded alphabets. Neither argument requires a finite total world.

## 4. Separating the resource questions

### What can actually be reached?

Fix an experimental budget before counting states. Let \(\mathcal P\) index the preparations a finite local controller can perform under that budget, including any recorded random choices relevant to scoring. Let \(\mathcal D\) index the accessible later measurements. Use \(P_{A,d}(Y)\) for the one-shot table, with whatever noise and failure flags actually occur. If histories, calibration or other records enter scoring, they too belong to this definition. A microscopic state unreachable by these procedures contributes no row. If a measurement is unaffordable, it contributes no column. Two preparations indistinguishable on all accessible columns need not be distinguished by a one-shot simulator of that table.

For a finite table there is an exact test of the unlimited-computation classical *communication* question under (1) with free independent shared coins. With \(K_0\) possible messages, the table must lie in the convex hull of deterministic tables having at most \(K_0\) distinct rows. Each row of a deterministic table is a full string of answers over the settings. To prove necessity, sample in advance a random encoder choice for each possible label and a response for each message and setting. Condition on all these coins and the shared randomness. This gives one of the stated tables. Conversely choose a table by a shared coin, send the row index and return the requested entry. This is a finite convex feasibility problem, also with an allowed weighted total variation error by adding absolute-value constraints. The enumeration can be enormous. It measures neither the size of the table hardware nor the time to sample it. Without free shared randomness the criterion instead asks for \(K_0\) common stochastic response rows whose convex hull contains the required preparation rows.

Two useful upper bounds follow for a single later request and unrestricted computation. One can send a preparation index with \(\lceil\log_2|\mathcal P|\rceil\) bits, or pre-sample one outcome for each possible setting and send the response string. The latter costs at most \(\sum_{d\in\mathcal D}\lceil\log_2|\mathcal Y_d|\rceil\) bits. These are formal existence bounds assuming the relevant table is available. They do not promise feasible prediction, compilation or an efficient lookup device. An approximate cover of the preparation rows in the actual operational metric similarly suffices by sending a representative index. For repeated adaptive interrogations one must include compatible conditional histories and updates. A table for a single query does not give a reusable state.

Consequently a polynomial *number* of preparations alone cannot force large one-shot message length. A polynomial-length classical program including all instance choices gives at most polynomial communication. For an alphabet of size \(s\) and \(g\) commanded steps there are at most \(\sum_{i=0}^g s^i\) command strings. This count assumes addresses, timings and precision are encoded or otherwise accounted for. A short loop consuming fresh bits can have a huge reachable family. If a supposed cheap generator receives an unknown continuous control, an oracle, preconfigured materials, or a private random branch used later in scoring, pricing just the loop misses a source of distinguishability. No lower bound on a classical *running time* follows directly from these counts.

### Real prediction rank, carrier dimension and bits

For four-wise independent signs the pair functions \(S_e(A)=\chi_i\chi_j\) are orthonormal under the preparation prior and orthogonal to constants. The target probability columns are \((1+(-1)^bS_e)/N\). Hence their real rank is \(1+\binom N2\). This applies already to the field example with \(p=2\), whose seed has \(4n\) bits. It also applies to the graph example, even though \(x_A(0)=0\) there, since the pair functions alone have the needed orthogonality. To check the latter assertion, the linear coefficient of an edge gives its shift \(d\). For two equal coefficient vectors of the same shift, the difference \(z\) of the two origins obeys \(z_i d_j+z_j d_i=0\) for every pair. A pivot with \(d_j=1\) gives \(z=0\) or \(z=d\). Thus different unordered edges are different nonconstant binary characters.

A robust rank statement requires care about concentrations. If a predicted stochastic table has \(\widehat P_{e,+}+\widehat P_{e,-}\le 2C/N\) at every valid edge and label, set \(T_e=(N/2)(\widehat P_{e,+}-\widehat P_{e,-})\), with \(+\) denoting bit zero. Then \(\mathbb E_{A,e}S_e T_e=\beta\) for uniform edges, \(\mathbb E_{A,e}T_e^2\le C a\). Project the orthonormal functions \(S_e\) onto the span of the \(T_e\). Their summed squared projected norms cannot exceed its dimension. Cauchy–Schwarz gives
\[
 \mathrm{rank}_{\mathbb R}(\widehat P)\ \ge\ \binom N2\,\beta^2/(C a)
\]
for positive score. High score by itself need not supply a good bound on \(C\). This rank taxes the dimension of a linear representation. It is compatible with very short programs for generating the entries.

Within the usual quantum model a different, sharp diagnostic is available. Suppose an isolated carrier of Hilbert dimension \(D\) supplies a density matrix \(\rho_A\) and arbitrary measurement effects realize a score \(\beta\). Include in \(D\) any interacting correlated quantum side system at the cut. An independent classical shared coin can be conditioned upon. For the orthonormal pair functions above let \(C_e=\mathbb E_A S_e\rho_A\). Projection of the matrix entries onto the constant and pair functions gives
\[
 \sum_e\mathrm{Tr}\,C_e^2\le \mathbb E_A\mathrm{Tr}\,\rho_A^2-\mathrm{Tr}(\mathbb E_A\rho_A)^2\le 1-1/D .
\]
Write \(B_e\) for the difference of the two positive effects at edge \(e\). For each setting \(\sum_{e\text{ in matching}}\mathrm{Tr}\,B_e^2\le D\). Indeed its eigenvalues have magnitude at most one, and its trace norm is at most the sum of the traces of the two effects. Matchings partition the pairs. Thus for nonnegative score
\[
 M\beta=\sum_e\mathrm{Tr}\,B_eC_e\le\sqrt{MD(1-1/D)},\qquad D\ge 1+M\beta^2 .
\]
At perfect score \(D=N\) is attained. The dimension estimate assumes quantum states and effects and has no force on arbitrary underlying dynamics by itself. Neither \(D\) nor the real prediction rank counts physically readable classical bits. For example the field case with four-wise independence has exponentially large rank, an exact \(O(n)\)-bit classical seed sampler, and an exact \(n\)-qubit sampler.

### Counterexamples to overly broad inferences

* With linear signs \(x_A(u)=A\cdot u\) a full set of late shifts still needs just the \(n\)-bit label. Every edge of shift \(d\) has parity \(A\cdot d\). Random global sign can even make the individual signs fair and pairwise independent while leaving this property intact.
* Having checked any fixed order of source correlations is insufficient to infer the fully random table bound. Fixing \(p\) in the field generator passes all tests on at most \(2p\) distinct entries, with only \(O_p(n)\) seed bits. Equation (9) explicitly tracks the needed order as the target bound grows.
* If the setting is leaked before compression, the source can answer with one parity bit for edge \(\{t,t+d\}\), using an independent shared translate \(t\). For fully independent signs the bit alone is fair for every setting. Even pairwise independence between setting and label, and between setting and transmitted bit, does not establish (1). A query from the reader to a distant archive followed by a short reply is a physical implementation if latency allows.
* If only a few shifts can be implemented, pre-sampling their edges and storing one parity each, with shared coins for the edges, gives an exact small communication protocol. The preparation class alone cannot mandate the large bound. In the other direction, a measurement that measures a single fixed basis can have a huge output alphabet without testing the relevant correlations.

## 5. From information to a physical test

### A late readout with no assumed narrow transport channel

Suppose a candidate dynamics has local classical states on a graph, causal speed \(v\), and a complete classical Markov description including any memory of its noise. On the time slice just before independent setting intervention, take the entire backward causal region of all answer and validity events up to their deadline. Include all preparation-dependent influences capable of entering those events. Independent future innovations may be assigned to \(K\). Conditional on this complete slice the answer is independent of the earlier label except through the slice and the setting. This is the reason for (1). It is not automatic for a non-Markovian projected description. If the innovations themselves retain preparation information, they too have to be charged.

If all relevant events are inside radius \(R_0\) and occur within \(T\) after the cut, the initial region has radius at most \(R_0+vT\). Suppose balls of radius \(s\) contain at most \(C_0(1+s)^\nu\) sites with at most \(b_0\) bits per site including positions, timing state and apparatus. If the measured score requires information \(B\), then
\[
 B\le b_0 C_0(1+R_0+vT)^\nu,\qquad
 T\ge v^{-1}\left[(B/(b_0 C_0))^{1/\nu}-1-R_0\right]_+
\]
for \(v>0\), absent other correlated resources. Counting the whole region handles early leakage during a very long preparation, even with no isolating wall. If it was used to cache useful data, the cache still has to fit. If bounds instead apply to a communication cut before the setting with \(J\) crossing events from an alphabet of size \(s\), their contribution is at most \(J\log_2 s\) bits for a fixed schedule. Add the logarithm of the number of distinguishable schedules and the capacity of any already correlated reader memory. A two-way setting query to a preparation archive is outside this latter one-way premise.

For instance, with \(R_0,T=O(n)\) and a fixed finite spatial growth exponent \(\nu\), choose a fixed power of two \(r>\nu\). At fixed positive score the degree-\(r\) experiment would contradict that conjunction of classical assumptions for sufficiently large \(n\). More generally if both scales grow at most as \(n^q\), choose \(r>q\nu\). This comparison requires a readout exponent established independently of \(r\). It cannot silently assume that controls, latency, layout, storage lifetime, correction or verification remain unchanged as preparation complexity increases. It neither forces a superluminal mechanism nor selects a unique physical alternative. Changing capacity, causal structure, freedom of intervention, memory model, or the observed scaling could each remove the contradiction.

For continuum variables the bare number of coordinates is insufficient. One real code of unrestricted precision can encode every finite bit string. As a testable extra hypothesis, suppose \(s_0\) coordinates are in \([-B_0,B_0]\) and changing them by \(\Delta\) in maximum norm changes each answer law in total variation by at most \(L_0\Delta\). A grid of cells of side \(\Delta\) with an attainable representative in each occupied cell yields at most \(\lceil 2B_0/\Delta\rceil^{s_0}\) messages for \(B_0>0\), losing at most \(2L_0\Delta\) in score. Apply the bit bounds to that grid. Singular amplification, unstable coordinates, unpriced timing precision or unbounded hidden ranges invalidate the premise. No microscopic digitization follows from finite detector resolution alone.

### Accounting per attempted experiment

| Resource | Quantities that enter a comparison |
|---|---|
| Program and supply | Charge the controller, instance-dependent bits, seed delivery, spatial addressing, timing and preparation-dependent calibration. A uniform finite program is compatible with a growing tape and a growing source of free choices. |
| Working representation | Count the carrier, correlations with unused degrees of freedom, registers, routing, external memory and retained side information at the chosen cut. A diffuse correlation can contribute even if every local marginal is fixed. |
| Prediction and readout | Record the later setting space, decoder construction cost, gate count, time, signal paths, number of interactions, spatial extent of answer events and accuracy. A finite algorithm can miss a deadline. A probability calculation and a single sample have different output requirements. |
| Space and time | Log peak active sites, elapsed time, occupied volume integrated over time, and initialization before each trial. An \(S\)-site live circuit held for \(T\) steps occupies up to \(ST\) site-steps before counting idle archives. Nothing in the information bounds alone fixes an energy cost per site-step. |
| Records and waste | An independent checker must access the choice stream or an adequate seed after release of the output. With \(L\) retained bits held for \(T\) steps an archive alone can take \(O(LT)\) site-steps. Include tape motion, detector records, rejected shots, entropy sinks, clearing of used cells and refresh of consumables. Uncomputation of a flag does not erase a random record. |
| Reliability | Include storage lifetime, synchronization, error correction, cooling, calibration drift, setting generation, losses and reset. For \(g\) gates an error per operation small compared with \(1/g\) is one sufficient worst-case route by a union or telescoping bound. It is no claim of necessity or demonstrated fault tolerance. |

For example, a fully serial implementation can route each of \(L\) choices over \(O(n)\) live sites and on to a length-\(L\) archive in \(O(L(n+L))\) additional nearest-neighbor operations, allowing blank cells and separate tracks. A stream with fixed ports may economize on active interactions while moving many tape cells. These are deliberately conservative accounting options. The quoted logical preparation costs exclude transporting and keeping that archive. If the archive remains accessible within the readout cone then it supplies a legitimate classical resource. If parity verification after the fact is included in the answer deadline, the checker may make the causal region large. The scored event must be the sealed answer, with auditing later.

Reset can be physical reuse, fresh stock, or exported waste. Specify which sites are restored and which remain correlated between trials. If a model also assumes an isothermal equilibrium bath, degenerate memory and irreversible reset without retained side information, the usual ideal erase-work scale for one unbiased bit is \(k_{\rm B}T_{\rm bath}\ln 2\). The score bound alone supplies none of those assumptions and does not convert an information requirement into unavoidable dissipation. Even globally reversible dynamics can retain an increasingly large history in ancillary degrees of freedom. Irreversible coarse transitions can be realized by reversible transitions with extra history for any finite experiment. Reversible computation can likewise be embedded in a dissipative device with extra unused variables. This limits selection by operational fit.

### Failures, side channels and inference

Use the unconditional signed score and acceptance on every attempted shot. If conditional answers are perfect but the device waits for a guessed setting to be right, it can answer one shift out of \(M\) with one parity bit. Counting only kept shots would mask this. If a verifier is permitted to discard wrong answers using the label after release, even blind guesses look perfect. If independent trials of fixed cost are repeated until success at rate \(a\), the mean attempts are \(1/a\). Adaptive repetition, reuse of a label, or waiting for a herald after a setting query requires the full transcript, time and causal paths of the whole protocol. A fresh-trial factorization cannot simply be multiplied across a correlated run.

If the actual law is within total variation \(\lambda\) of a law satisfying (1) and the stipulated source conditions, transfer bounds to that latter law using score at least \(\beta-2\lambda\) and acceptance at most \(\min(1,a+\lambda)\). For (5) and (9) use the positive part when necessary. An independently justified leakage estimate is needed. Observed low-order independence or a procedure described as random cannot by itself certify microscopic independence.

One finite test uses the graph or higher monomial choices, independently generated late settings, irrevocably timestamped outcomes and delayed audit. Before looking at data, state the candidate bound on the whole classical causal region, any leakage allowance and a lower acceptable throughput. Equation (5) gives an upper score under that hypothesis. With uniform fresh choices and \(I(A;Z)\le k\) one may use \(\beta_0=\delta_h+\sqrt{2\ln2\,k/R_r(h)}\) even without conditioning on the observed acceptance. If this conditional expectation bound holds on every trial given its complete past, the probability of exceeding \(\beta_0+\xi\) in mean over \(m\) prescribed attempts is at most \(\exp(-m\xi^2/2)\). Apply the bounded-variable exponential moment bound on \([-1,1]\) conditionally and iterate. An assumption of identical, memoryless apparatus between trials is unnecessary. Unmodeled setting correlations, stopping after attractive data, unidentified missing trials or an incorrect hidden-capacity estimate undermine this interpretation.

Other controls are to vary the number of independently driven phase terms, restrict or enlarge the set of late settings, delay the setting, vary the readout deadline and size of the allowed region, and deliberately open a classical archive channel as a positive control. Test edge uniformity and errors separately from score. Independent transport experiments can constrain accessible propagation, bandwidth, reset and memory. They do not rule out all hidden channels by fiat. Test the proposed local state bound and the free-setting assumption as distinct hypotheses. The inequality is a classical prediction about observed frequencies once those hypotheses are made. One need not infer quantum states from the experiment to score it.

A different control probes spatial causal independence alone. In two separated binary stations with independent uniform settings \(i,j\), require bits with XOR \(ij\). For a common-past variable and no communication, average success is at most \(3/4\) since XOR of the four deterministic left sides vanishes and XOR of the right sides is one. Randomized responses mix deterministic ones. This inexpensive test targets a different assumption from (1), which permits ordinary causal transmission from preparation to reader. It gives no growing one-way capacity bound. Neither test singles out a unique microscopic law.

### Simultaneous preparations and reuse

There is also a direct check against hiding the cost in correlations across simultaneous preparations. For \(m\) independent uniform graph-phase labels prepared before a common cut, take all settings fresh after it, jointly independent of the labels and complete cut variable \(Z\). Permit a single joint decoder with arbitrary correlations among the answers. Marginalizing its other settings and outputs gives (1) for each label with the same \(Z\). Independence of the labels and conditional subadditivity give
\[
 I(A_1,\ldots,A_m;Z)\ge\sum_{i=1}^m I(A_i;Z)
 \ge \frac{m R_2(h)}{2\ln2}\frac{(\bar\beta-\delta_h)_+^2}{\bar a}.
\]
Here bars denote arithmetic means across positions, \(\bar a>0\), and the last step uses (5) and weighted Cauchy–Schwarz, omitting zero-acceptance terms. The corresponding higher-degree statement uses \(R_r(h)\). A common hidden memory cannot amortize away this information for independent simultaneous instances. The result does not charge simultaneous peak memory to sequential experiments where the same sites can be reset and reused, or to repeated tests of a common label.

## 6. Verification, unsuccessful routes and scope

The finite controls were predicted in PREDICT.md and PREDICT-2.md before their respective runs. The first executable uses integer counts, rational row reduction, binary linear algebra and character identities. It enumerated all sign strings and nonzero shifts for \(N=2,4,8\), checking exact target laws, translated covers, ranks \(2,7,29\) and saturation of the state-side squared norm. The minimum cover sizes through \(N=16\) were \(2,3,5,6\). At \(N=4\) all 256 deterministic one-bit partitions after quotienting by the irrelevant global sign gave maximum score \(1/2\) and maximum error-free acceptance \(1/3\). The apparent success after discarding mistakes and the setting leak were checked separately. These are controls against interpreting conditional accuracy or pairwise independence too strongly.

For the dimension-four binary field construction, raw seed-to-sign bit ranks \(5,9,15\) occurred at independence parameters \(2,4,8\). All nonempty subsets up to each stated order had nonzero XOR of their seed functionals, which is equivalent to joint independence here since the source is linear in fair seed bits. The weighted fourth moment at order eight equaled the independent calculation, \(26\,261\,121\). The large bit thresholds used integer arithmetic only.

The supplementary executable checked all \(4^7\) choices of one edge per shift on three coordinates in the graph family. The minimum rank was four, attained 448 times. On four coordinates all 245760 combinations of coefficients, translations and shifts passed the six-bit split formula. The complementary-monomial identity held on all tested inputs at degrees two and four. Degree three gave 132 counterexamples in 1024 inputs, as predicted. RESULTS-2.txt retains a failed isolated interpreter launch which excluded the sibling module search path. The unchanged file succeeded with the ordinary local module path in RESULTS-2b.txt. Neither script verifies asymptotics, hardware realizability, thermodynamics, calibration, geometric independence or microscopic resources.

Several tempting shortcuts fail. Counting all formal states ignores actual reachability. Counting independent probability columns as bits would give a false exponential conclusion even for a four-wise independent short seed. Replacing the full signs by arbitrary low-order pseudorandom ones in the moment bound loses exactly the high moments needed. Extending (6) indiscriminately fails at the all-ones shift and zero origin for degree three. A bound obtained while ignoring the choice of edge would test a different game. A trajectory using unrestricted advice, precomputation or an analog parameter may be cheap under a different cost convention. I have not proved a separation in total work, a necessity of microscopic linearity, a universal minimum spatial dimension, a general impossibility of nonlocal mechanisms, or experimental achievability for the asymptotic families.

**Exposure and precedents to verify later.** The only supplied research text was the screened brief. I used prior mathematical knowledge, with no literature, solution search, outside repository, network, or other investigator's work. Recalled connections include Bar-Yossef, Jayram and Kerenidis on Hidden Matching and one-way communication, Bonami and Beckner on hypercontractivity, the Sauer–Shelah counting lemma, polynomial limited-independence spaces, difference bases in finite groups, graph states and the Gottesman–Knill theorem, prepare-and-measure dimension witnesses, random access coding, the Holevo information bound, Bell and CHSH, and Landauer and Bennett on computation and erasure. The problem here uses the displacement matchings, and the graph-phase argument uses a rank over the binary field. The recalled connections do not establish attribution or novelty of any particular variant. Titles, scope and overlap remain to be checked in a later authorized phase.

**Confidence.** High in the conditional finite-information results, with explicit proofs and small controls. Moderate in the implementation cost estimates as upper bounds in the stated local gate model. Low in any extrapolation to hidden physical constants without additional experiments or a specified dynamics. Exact general graph-phase cost between (3) and the split protocol remains unresolved here. The most useful next question is whether independently calibrated bounds can be given for the *whole* readout causal region, including leakage and preparation-dependent correction records, while increasing the degree of the phase controls with a fixed readout design.
