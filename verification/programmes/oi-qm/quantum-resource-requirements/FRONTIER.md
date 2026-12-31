# Exactly what a finite menu costs

This note compares three distinct resources on the same finite matching experiment. The count of classical records, their information about the input and the dimension of a quantum carrier have different optima. The information calculation is a finite rate-distortion problem.

## Domain and symmetry

Take the full shift menu on $d=2^n$ points. Each input x specifies the vector of all binary edge parities. Use a uniform finite binary linear space C of these patterns. A query s is independent and uniform. Its available edge answers are linear bits $f_e(x)$, and the target pair is uniform. Global phase is immaterial. Assume a finite group of permutations preserving the code acts transitively on (query, edge) incidences. This holds for full sign tables and for the polynomial programs in [PROGRAM](PROGRAM.md). For the latter, identify points with the field and use affine maps $i\mapsto a i+b$ for $a\ne0$. Translation and scaling of a polynomial leave degree at most $2p-1$. The constant drops out. A functional of an even power is a functional of its odd part by binary linearity of Frobenius. Nondegeneracy of the field pairing represents that functional with the same fixed l. Uniform programs give uniform image, even with a kernel.

A classical record T is made before the choice. A deterministic strategy t for the recipient selects one edge and a sign $z_e$ for each s. Let
$$
Q_t(x)=m^{-1}\sum_{s} z_{e_s}(-1)^{f_{e_s}(x)},\qquad m=d-1.
$$
Free private sampling of an independent random sign can fill invalid answers with zero expected score. Thus when optimizing signed score, keep complete strategies. Condition final private randomness independently when it is needed. This section uses one-way positive probability models, unrestricted response tables and no bound on local computation.

**Why a score determines the best achievable distance here.** Public randomness independent of the input can add a uniform codeword and apply a uniform group element before running a given protocol. Undo the edge relabeling and known parity shift. At every fixed input and query the transformed input and query are uniform and independent. The stabilizer of a query is transitive on its edges, so the decoded edge is uniform even conditional on correctness whenever that event is possible. A mean score v therefore gives TV $(1-v)/2$ at each input and query for the symmetrized protocol. Conversely TV bounds the mean score as in CUT. This is a statement about the optimum. The coins and relabeling are real resources if they must be built. If the code or menu has less symmetry only the average-score argument below is automatic.

## 1. Fixed record count

With at most N possible messages at each setting of the independent public coins, the best average signed score is
$$
V_N=\max_{t_1,\ldots,t_N} E_{x\sim C}\max_{j\le N} Q_{t_j}(x).
$$
Fix all coins to upper-bound by deterministic strategies. Sending a maximizing index attains it. The symmetry above makes this a worst-case statement about achievable TV using shared randomness. Even if a receiver has many alternative operations for each message, only its best answer per query matters for this linear score.

## 2. Information about the preparation

Charge the full record, including shared coins, by $I(X;T)$ in nats for uniform input. For $0\le v\le1$ the minimum information for mean signed score at least v equals
$$
R(v)=\sup_{z\ge0}\{zv-\ln\max_t E_{x\sim C}\exp(zQ_t(x))\}.
$$
This is not an upper bound on one-shot message length. It permits a record with many labels and a stochastic encoder.

To prove the formula, for any posterior μ on C paired with strategy t form the point $(E_\mu Q_t,D(\mu\Vert U_C))$. Every protocol gives a convex combination of such points by conditioning on its record and the independently sampled response strategy. Conversely **all** finite combinations are feasible. Select the pair with the desired weights, sample $x'\sim\mu$ and place $x+x'$ in the record with the pair index. The recipient uses t and corrects signs by this mask. At uniform x the mask is uniform conditional on the index, the posterior is μ translated by the mask, and the resulting average is exactly the specified point. This also explains why the construction does not give free samples of x. Independent group relabeling can equalize the errors.

The convex hull is compact and the least cost for a score threshold is convex and nondecreasing. A supporting slope $z\ge0$ at each interior v gives the formula because $\sup_\mu(z E_\mu Q_t-D(\mu\Vert U_C))=\ln E_{U_C} e^{zQ_t}$ by exponential tilting. The endpoints follow by the zero-cost uniform choice for v = 0 and compactness as v increases to 1. Equivalently take supporting lines and their limits. A constant correct parity on a restricted code can give a positive score even at zero cost.

For the maximum exponential moment one may take **all signs positive**. Expand each factor as $\cosh(z/m)(1+z_e(-1)^{f_e(x)}\tanh(z/m))$. Surviving products have zero sum of linear forms and changing signs cannot increase their sum. For full signs this is the even-subgraph expansion of an Ising partition sum with one edge of each difference. For restricted preparations the surviving relations can differ. This is an exact finite formula, with no claim of an efficient optimizer.

## 3. Erasures without wrong answers

Permit a recorded failure but require no wrong accepted answers. Consider every partial selection of edges, at most one for each s, possibly empty. Let j be the number selected and r the binary rank of their linear forms on C. The attainable **minimum information in bits** for mean acceptance at least u is the least ordinate of the convex hull of
$$
(j/m,\ r)
$$
at abscissa at least u. Indeed, a consistent nonempty answer fixes r bits of the posterior, including the zero-rank case. A complete randomized response can be sampled for all queries conditional on the early record without adding input information. The rank lower bound then applies to each branch. Conversely send a basis of the selected evaluations, use linear recombination and erase on all other queries. Uniform inputs have exactly r bits in that record. Randomization between these protocols and the group action equalizes success and the conditional output law. The erasure bit may have to be recorded. This result does not grant free reset or repeated attempts.

At u = 1 the minimum rank is also the exact fixed-width bit count. A perfect message class has fraction at most $2^{-r_{\min}}$, where $r_{\min}$ is the least full-selection rank. Sending that many basis bits attains equality. For full tables this recovers [CUT §2](CUT.md#2-exact-cost-with-free-independent-public-coins). For nonempty proper choice menus without incidence symmetry the rank result still gives the zero-error relation cost. Uniform edge randomization additionally needs an available symmetry such as translation.

## 4. The two-qubit case

With d = 4 there are eight global-sign classes and 64 deterministic full strategies. The exact codebook optima for N from one through four are $0,1/2,2/3,1$. See [frontier.py](frontier.py) for enumeration. Full strategies have either a tree or a triangle on the four labels, since there are three edges of distinct differences. With positive signs the triangle maximizes the exponential moment for all $z\ge0$ by its extra even subgraph. It gives score 1 on a quarter of the inputs and $-1/3$ otherwise. Therefore
$$
R(v)=D_{\rm bin}((1+3v)/4\ \Vert\ 1/4)
$$
in nats. The erasure-only frontier costs $2u$ bits, by the possible (j,r) pairs $(0,0),(1,1),(2,2),(3,2),(3,3)$.

The [optimal early quantum measurement](ACCESS.md#2-an-exact-classical-output-optimum) giving classical notes has $v=2/3$. Its signed triangle effects have likelihood ratio 3 on the agreeing quarter of inputs and $1/3$ on the others. Their information is $(\ln 3)/2$ nats. It attains **both** the largest compatible early classical score for one quantum specimen and the smallest possible classical preparation information at that score. This equality at d = 4 does not imply that an arbitrary classical optimizer is physically obtainable from a quantum specimen. The exact classical score 1 requires two bits of information and is incompatible with that early readout.
