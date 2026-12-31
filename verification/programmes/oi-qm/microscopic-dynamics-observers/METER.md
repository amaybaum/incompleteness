# Testing what a meter preserves with one reset test

**E · #2096.** This extension combines the [closed-meter argument](E/FIRST.md) with an independent critic's proof by prefix channels. The full dynamics of the specimen and its extensions are **assumed to have a finite quantum instrument description**. No quantum structure is inferred from the lattice examples.

## 1. What must be paid for?

Use n consecutive slots, input and output dimension D, a projective question $\{P_b\}$ with nonzero outcomes, a classical label released with each system, and a private memory. The same fixed causal device acts each time it is tested from the stipulated initial condition. At the start its whole private state is in product with the entire tester, including references and future inputs. The slots may differ and communicate forward through memory. Released outputs are beyond its control unless deliberately reintroduced as new inputs. In this model three tests suffice to force the Lüders update in the stated case.

1. On the stream of independent maximally mixed inputs, the joint released systems (ignoring labels) are maximally mixed and all labels agree with a sharp reread of the respective outputs. One sufficient physical basis is label agreement **plus** closed entropy accounting and full private return **on this one stream** as in E §2. Private return alone does not test the labels. A device can pass the system through and always emit the same label. Alternatively test these joint output properties directly.
2. For each dimensionless Hermitian charge $A_j$ use a fresh stream of n independent $\gamma_j=e^{A_j}/\operatorname{Tr}e^{A_j}$ inputs. Require only that the expectation of the corresponding total system charge does not decrease from input to output. With exact total conservation this means no net apparatus gain on the corresponding stream, including all auxiliary flux. No entropy test, exact private reset, or output calibration is required on these other streams for this implication.
3. Check the algebra of the independently specified physical charges. In the feasible case they all commute with each sector projector. The exact forcing condition is
$$
\{A_j\}'=\mathrm{span}_{\mathbb C}\{P_b\}.
$$
All operators commuting with the charges must therefore be scalar in each sector with no cross-sector intertwining. This is a substantial condition on the physics and the question asked.

**Exact verdict.** Under 1 and 2 the charges are compatible with the question. Among such cases the condition in 3 is necessary and sufficient for these tests to force the entire released process to be the ideal selective measurement on every slot, also against adaptive and reference-assisted operations. Failure gives a commuting unitary outside the projector span followed by ideal recording, exactly as in E §2. If calibration of the effects at the inputs is also guaranteed on all histories, include the projectors themselves among the commuting requirements for the converse test. The exact proofs concern nonempty device classes, and only what the tests force.

**Proof.** Let T be the n-input to n-output quantum channel with memory and labels ignored. Condition 1 means $T(I)=I$. Thus T cannot reduce entropy, by data processing with maximally mixed reference. For $\Gamma_j=\gamma_j^{\otimes n}$ and charge loss $d_j$,
$$
0\le D_{\rm rel}(T\Gamma_j\Vert\Gamma_j)=S(\Gamma_j)-S(T\Gamma_j)+d_j\le0 .
$$
T fixes every such product. Perfect label agreement on full-rank uniform input forces all Kraus operators indexed by a word h to have range in $P_h=\bigotimes_tP_{h_t}$. The fixed products must be block diagonal, hence the required compatibility by taking marginals and logarithms.

Let $T_k$ be the prefix channel on the first k inputs. Causality and tracing out later slots give unitality and the same fixed-product property for every prefix. The identity (3) of E shows that every prefix Kraus operator commutes with $\gamma_j^{\otimes k}$ and thus with the prefix charge $G_{jk}=\sum_{t\le k}A_j^{(t)}$. The sum of squared Hilbert–Schmidt commutator norms divided by input dimension is unchanged if computed instead on the full channel with the prefix charge tensored by the identity on later slots. Indeed expansion depends only on normalized traces of $G^2$, $G^2T(I)$ and $G T(G)$. Causality gives the corresponding prefix trace in all three. This works in any Kraus representation.

Differences of successive prefix charges show that **each global Kraus operator commutes with each local charge separately**. Expand in a matrix basis on the other sites. By 3 it is in the tensor product of the projector spans. Label support now gives $K_{h\alpha}=c_{h\alpha}P_h$ with $\sum_\alpha|c_{h\alpha}|^2=1$. The equality of the channels with classical labels implies equality under adaptive wiring, for example by the postselected linking construction below. This gives an alternative to induction through conditional private states.

For the private memory, treat its basis indices and any discarded purification indices as part of $\alpha$. Restoring them to the dilation shows that the final private state can depend only on h. Mere release tests allow a copy of h. Under the **physical uniform-stream entropy and cycle test**, inequality (2) in E also gives zero final mutual information of systems and memory on the uniform stream. Since all h are then distinguishable on the released systems and occur with positive probability, all conditional final memory states are identical. This proves decoupling even for adaptive use. Intermediate records, coherent label access, reuse outside the tested schedule and ways to manufacture the required charge references are separate questions.

## 2. A bound with fixed error exponent

Approximate data need not spend a square root of accuracy at each successive step. The following sufficient bound can still be exponential in sequence length. It concerns released predictions and assumes the compatible algebra of 3.

Set $N=D^n$. Use half trace distance. Let $\epsilon$ be the probability of any label error on uniform input, and $\beta_0$ an upper bound on the distance of the n released systems on that input from uniform. E §3 gives one such bound using its uniform entropy test. Use numbers $\beta_j$ bounding the distance of $T\Gamma_j$ from $\Gamma_j$. The multi-stream entropy bounds of E suffice. Alternatively take
$$
\beta_j=\min(1,\sqrt{[d_j+\log(1+N\beta_0)]/2}).
$$

Indeed $T(I)\le(1+N\beta_0)I$. By data processing relative to uniform and operator monotonicity of the logarithm on the output support, $S(\Gamma_j)-S(T\Gamma_j)\le \log(1+N\beta_0)$. Apply the relative entropy identity and Pinsker in nats. Negative radicands signal inconsistent estimates.

Write $\ell_j$ and $u_j$ for the smallest and largest eigenvalues of $\gamma_j$, and $\operatorname{osc}$ for spectral range. Define
$$
B_{jk}=\frac{2}{D^k\ell_j^k}\left[k\,\operatorname{osc}(A_j)\beta_j+D^k(u_j^k-\ell_j^k)\beta_0\right],\quad B_{j0}=0.
$$

This bounds the mean squared commutator for $G_{jk}$ in either prefix or full Kraus form. In the eigenbasis of $\gamma_j^{\otimes k}$ with eigenvalues $\lambda_y$, write $M_{xy}$ for the sum of squared entries of the prefix Kraus operators (x output, y input). Its columns sum to one. Sum
$$
M_{xy}\left[\lambda_y(\log\lambda_y-\log\lambda_x)-\lambda_y+\lambda_x\right]
$$
over x,y. The result is the prefix charge loss plus $\operatorname{Tr}\gamma_j^{\otimes k}(T_k(I)-I)$, at most the bracket in $B_{jk}$ by trace distance and causality. The scalar expression in square brackets is at least $\ell_j^k(\log\lambda_x-\log\lambda_y)^2/2$ by Taylor's theorem for the exponential. Divide by $D^k$ and use the prefix identity. This proof does not require unitality in the approximate case.

Let $g_A$ be the smallest positive eigenvalue of $\sum_j[A_j,[A_j,\cdot]]$ on the single-slot operator space. Its kernel is the projector span by 3. If this is the whole space omit the gap term below. Define
$$
U=\epsilon+\frac{2}{g_A}\sum_j\sum_{k=1}^n (B_{jk}+B_{j,k-1}),
$$
where the sum runs over all tested nontrivial charges j and slots $1\le k\le n$. The normalized squared distance of all global Kraus operators to their respective lines $\mathbb C P_h$ is at most U. To see this, bound the commutator with a single slot by taking the difference of the two prefix commutators, squaring at cost two. The sum of local gap operators on the tensor product has the same minimum positive eigenvalue. This bounds the distance to the span of all words. Its remaining wrong-word coefficients have squared norms at most the wrong-output-row mass, which is exactly $N\epsilon$ before normalization.

For each h normalize its vector of projected coefficients to unit length, choosing any unit vector if zero and allowing zero Kraus padding. The pre-normalization vector has norm at most one by trace preservation on the corresponding sector and Cauchy–Schwarz. The sum of rank-weighted deficits of squared vector lengths equals the squared projection error. Normalization thus at most doubles that squared error. The resulting isometry implements the ideal labeled process, with an orthogonal copy of the classical flag in the environment. The original and ideal isometries now differ by at most $\sqrt{2NU}$ in operator norm, using the unnormalized Hilbert–Schmidt bound.

**Adaptive accuracy.** Any n-slot tester, counting all outcomes including failures, has unconditional final half trace distance at most
$$\min(1,D^{n-1}\sqrt{2NU}).$$
Feed its first input normally and the remaining slots halves of independent maximally entangled pairs. Simulate the tester in sequence on the released systems and flags. Project each of the last $n-1$ intended inputs jointly with the spare half of its corresponding pair onto the same maximally entangled vector. Contracting the pair gives the identity link divided by D in amplitude. With purified memories and records, the successful branch is the true closed experiment scaled by $D^{-(n-1)}$ on either process. The linking map is a contraction. The difference of normalized vectors therefore costs at most the displayed factor, which bounds half trace distance after discarding registers. This is a mathematical norm comparison. Physical availability of those Bell projections is unnecessary for the inequality.

For fixed charges, dimension and n the bound has fixed square-root dependence on the trace errors, or fourth-root dependence on small entropy budgets up to the label term. With only the one uniform entropy estimate and the indirect estimate via $\beta_0$ a further square root can enter. There is no useful assurance for unbounded n at fixed tolerance. The conditioned prefix example from #2089 still distinguishes an average test from an adversarially chosen sequence.

## 3. Tighter estimates suggested by criticism

**Status.** Supplementary paper bounds proposed by the independent reader of §2 and checked by the coordinator by the following derivation. These are later than that reader's acceptance of the §2 bound. Neither is needed for the exact theorem.

**Use actual charge loss.** Set $H_j=d_j+N(u_j^n-\ell_j^n)\beta_0$ with the same conventions as §2. The scalar bracket at the full length gives nonnegativity of $H_j$ and mean squared total commutator at most $2H_j/(N\ell_j^n)$. Use uniform inputs y in the product eigenbasis of the charge and measure x in the same basis at output. The squared commutator mean of a prefix is just the expectation of $\Delta_k^2$, where $\Delta_k$ is input minus output charge through that slot. Conditional on this prefix of x and y, the unused input string is still uniform by causality. If $\Delta_k\ge0$, choose a suffix of maximal-charge inputs. If negative choose minimal. The selected event costs probability $D^{-(n-k)}$ and implies $\Delta_n^2\ge\Delta_k^2$. Hence one may take
$$
B_{jk}'=\frac{2H_j}{D^k\ell_j^n}\quad(1\le k\le n)
$$
or the minimum with §2. This improves the power of small errors if only total loss and the uniform test are available. The suffix cost by itself is attainable for a nonunital causal binary process. At k send 1 to 0. If this occurred, raise the first subsequent 0 to 1. Only an all-ones suffix then keeps the discrepancy. This is a stress test of the inequality alone.

**Use the real order of the device.** For $D\ge2$ the unconditional adaptive bound improves to
$$
\min(1,\sqrt{3NU}).
$$
Here is why projecting a *whole* channel also controls the corresponding intermediate errors. Purify the private start to a unit vector $m_\varnothing$ and all steps to branch maps $V_{tb}$ with complete private outputs and permanent hidden orthogonal label copies. Carry unused environments forward without acting on them. Set
$$
L_{tb}=\frac{1}{d_b}\sum_{i\in b}\langle i|V_{tb}|i\rangle,\qquad
W_{tb}=P_b\otimes L_{tb},\qquad m_{hb}=L_{tb}m_h,
$$
where $d_b$ is sector dimension and $|h|=t-1$. Each L is a contraction. Use W as a comparison without normalizing. Local input-output contraction with the sector identity gives exactly these averages in chronological order. Thus the projected coefficient vector on each complete word h is $m_h$. With $d_h$ the product of sector dimensions along a word and $d_\varnothing=1$, define
$$
e_t(h)=D\|m_h\|^2-\sum_b d_b\|m_{hb}\|^2,\qquad
E_t=D^{n-t}\sum_{|h|=t-1}d_h e_t(h).
$$
The first is a squared Hilbert–Schmidt error by orthogonal projection of the branches with private input $m_h$ onto $P_b$ times an arbitrary vector. Trace preservation supplies the first term. Summing the second over t telescopes to $E=N-\sum_{|h|=n}d_h\|m_h\|^2$, the original unnormalized projection error, at most $NU$.

Replace slots from the start one by one. Before t each history has private vector $m_h$ times the ideal tester and input vector for that prefix, of squared norm $p_h$. Copied flags make the histories orthogonal. The squared change in this step is at most $\sum_h p_h e_t(h)\le E_t/D^{n-t}$ by operator norm bounded by Hilbert–Schmidt norm and isometric later steps. Cauchy–Schwarz bounds the squared distance from the true state vector to the fully replaced vector by $E\sum_{i=0}^{n-1}D^{-i}$. The latter vector gives the ideal subnormalized tester branches weighted by $\|m_h\|^2$. Their missing positive mass is at most $\sum_{|h|=n}d_h(1-\|m_h\|^2)=E$. Add a purification of the missing operator in an orthogonal environment sector. This costs at most E **in squared distance**, supplies an ideal normalized purification, and proves the bound by contractivity. No intermediate division by a rare probability is valid. Even the improved estimate can be exponentially weak at large n.
