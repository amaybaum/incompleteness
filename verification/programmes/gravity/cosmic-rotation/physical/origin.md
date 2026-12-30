# Where do the senders get a shared reference?

**The rounded rule can distribute a common choice and apply two independently chosen lookup masks. It cannot extract a common random choice from two strictly spacelike histories at the uniform equilibrium.** This separation holds even when the histories have overlapping past cones. It gives a quantitative preparation requirement for the [earlier one-cell comparison](../interaction/comparison.md).

## Two physical lookups

Use the cubic rule on representatives with $R(n)=\lfloor(n+1)/3\rfloor$,

$$
X_{t+1}=(R(\textstyle\sum_{nn} X_t)-X_{t-1})\bmod q.
$$

Take $q=2$. Prepare both initial slices $t=-1,0$ with $B(y)=(0,0,1,1)$ repeated. The neighbour sum at a zero is 1 and at a one is 5, so this is stationary. At $t=0$ lay three binary strings along $z$ at $y=0$, on lines $x=-2D,0,2D$ for an integer $D\ge1$. At $t=D$ the values on lines $x=-D,D$ are the bitwise ORs of the respective pairs.

**Proof.** A changed bit can reach a stated output only along a shortest path parallel to $x$, at the same $y,z$. Each incoming ray has exactly one possible changed neighbour until the meeting. The old term is unchanged. With $k=0,1,2$ incoming ones at the meeting the new value is $R(1+k)=[k>0]$. This also proves transmission along the incoming paths by induction. The result holds even when the wake behind a ray is disturbed. No subsequent persistence is assumed. On a flat zero background a single incoming one dies at its first step. The construction uses a deliberately chosen rounding threshold.

For a reference with $N$ possible labels, assign four consecutive sites to each label. Put ones on the middle line except for the whole block of the randomly selected label. At left and right, in **every** block write ones except for the one site representing the desired local message for that label. The left string depends only on setting $a$, the right only on setting $b$. At each output there is exactly one zero. Its position modulo four gives the requested local message. The setting preparations do not consult the actual random choice. The output lines are spacelike separated, and each sender's result is unaffected by the other setting.

This distributes a **single prepared selector** and performs the two lookups in parallel. An externally written table, the selector law independent of both settings, $4N$ sites per bank, synchronized sampling and a background covering the necessary cones are real costs. The surviving positions expose the label as well as the messages. Compressing each bank to a four-valued slot, transporting the slots and handing them to the previous Compare device are external steps. There is no joint autonomous implementation of the two stages here.

## What the distribution supplies

For eight settings use $a,b$ at multiples of $\pi/4$ in doubled-angle space. Choose ordered vectors $R,S$ independently and uniformly from the eight signed permutations of $(2,1)$. For each block the first mask designates the pair of signs of the projections on $a$. The second designates the index and sign of the larger absolute projection on $b$, favoring the first index in a tie. Use the row and column order of [Compare](../interaction/comparison.md#the-physical-table). These designations are made before launch. Scalar normalizations of the settings and the common vector length can be omitted.

The [replay](origin.py) evolves the full binary grid. At each of $D=2,5$ it checks 1,024 output strings. For each of the 64 labels it pairs each of eight left settings with a different right setting in cyclic order, covering all local choices on both sides. A flat background, missing central line and missing masks each have 128 further output checks at $D=3$. The periodic dimensions are $4D+1,4,256$. The opposite mask is at least $D+1$ steps away even around the period. The fastest-path proof covers all other pairings. The following probabilities use a separate exact enumeration of the two masks followed by the known raw Compare table.

| Law for the label | 0° | 22.5° | 45° | 67.5° | 90° |
|---|---:|---:|---:|---:|---:|
| 64 equally likely ordered pairs | 1 | 7/8 | 1/2 | 1/8 | 0 |
| Eight diagonal labels with $R=S$ equally likely | 1 | 3/4 | 1/2 | 1/4 | 0 |
| Separate independent draws of the 64 labels at the two ends | 1/2 | 1/2 | 1/2 | 1/2 | 1/2 |

Angles shown are differences of the physical linear polarization angles. The rest follow by reflection and periodicity. Uniform pairs miss the target by at most 2.145 percentage points. Mix the first two rows with first-row weight $2\sqrt2-2$. The resulting probabilities are exactly the squared cosine at all eight settings, by substitution. The weight is supplied. Unbiased finite bits alone cannot produce this irrational probability by any deterministic fixed finite protocol. The selector is itself an ordered preparation. If each middle block were instead filled independently with either four zeros or four ones with equal probability, exactly one zero block would occur with probability $N/2^N$. Keeping only such runs would impose selection. With a uniformly supplied valid selector the full strings share $\log_2 N$ bits for fixed settings, since either reveals the label and both are then determined.

For arbitrary settings, partition each uniform unit sphere into $m$ equal intervals of height and $m$ equal intervals of azimuth. These are equal-area cells. Replacing a point by a representative in the cell moves it by at most $2/m+2/\sqrt m+2\pi/m$, bounding the change of cylindrical radius by the square root of the change of its square. The $N=m^4$ ordered pairs of cells therefore give uniform convergence by the [projection and tie bound](../interaction/comparison.md#shared-preparation). This is a family of prepared banks of growing size. It supplies no reason for the specific weights, geometry or masks to arise spontaneously.

## Why uniform equilibrium cannot supply the same references

Consider two finite sets of spacetime events $A,B$ on the infinite cubic lattice. Impose **strict spacelike separation** across the sets,

$$
|t_a-t_b|<\|x_a-x_b\|_1\quad(a\in A, b\in B).
$$

No restriction applies within either set. Start with independent uniform values on the entire initial pair. Then **the complete histories on $A$ and $B$ are independent**. The proof only needs the parity structure and the permutation of the older value at fixed neighbours. In particular it covers every alphabet size of this rounded rule.

1. Work on one parity of $x_1+x_2+x_3+t$, since the two sectors evolve separately from independent initial variables. A time graph $h(x)$ with this parity and neighbouring heights differing by one carries independent uniform values if its heights are bounded. To see this, start with the zigzag graph on a pair of adjacent slices below it. Adjacent pairs retain their product law forward and backward because, given a middle slice, each remaining value is independently permuted. Raise a graph minimum by two ticks. Its six neighbours are exactly at intermediate time, so this too permutes one independent uniform value conditionally on the others. To reach $h$, for each successive height $k$ starting from the lowest current one, raise all sites at $k$ still below target. Each such site has neighbours targeted at least $k+1$, so none could have remained at $k-1$ in the preceding round. These simultaneous minima are nonadjacent and the argument applies to every finite marginal.
2. Values off the graph are determined by recursion toward it. From above, the six preceding neighbours and the older value at the same site are on or above the graph, since the gap to the graph is even and at least two. The reverse recursion works below it. Bounded heights ensure termination. Dependencies stay inside the corresponding ordinary past or future cone.
3. Restrict $A,B$ to the chosen parity, omitting an empty case. Take $h(x)=\min_{a\in A}(t_a+\|x-x_a\|_1)$, capped by taking its minimum with a parity-compatible zigzag graph strictly above every time in $A$. This is a bounded graph of the required kind. Every event of $A$ is on or above it. Each graph site used in computing $A$ lies at or before some $A$ event in causal order and therefore below the cap. By the minimum formula it is also at or after some $A$ event in causal order. Such a graph site cannot have a causal relation in either direction to any $B$ event, by transitivity. Thus the two histories use disjoint graph variables. Combining parities proves the assertion.

Consequently local processing, including stopping decisions within the two specified regions, cannot give a shared nonconstant random variable there. This assumes observation of the unmodified equilibrium. Selecting histories together, changing the preparation, communication, and supplying correlated devices can invalidate it.

## A lower bound on the cost of preparation

Let the histories feed separate encoders with local settings and optionally independent private coins. The same histories are sampled for all choices in the sense that their joint law is setting independent. Let $d$ be the total variation distance from their joint law to the product of its marginals. Replacing them by independent histories changes each click probability by at most $d$.

For independent encoders, the mean signed result $2P-1$ of Compare is $m(a)^T n(b)$ with $m$ in the unit square and $n$ in the unit $\ell^1$ diamond as in the [independent calculation](../interaction/comparison.md#independent-encoders). On three orthogonal axes the target matrix is $I_3$, whereas this product has rank at most two. The operator norm error is at least one by testing a unit null vector. It is at most three times the largest absolute entry error by the Frobenius bound. Thus any protocol with worst probability error $e$ for these settings has $e+d\ge1/6$.

For **all planar settings**, even with arbitrary errors in the curve shape, put $\delta=2(e+d)$. Let $M$ have rows $m(e_i)^T$ and $N$ columns $n(e_i)$ for the two coordinate directions. Then $\|MN-I\|_2\le2\delta$ in operator norm. It suffices to consider $\delta<1/2$ so both matrices are invertible. The image of the diamond under $M$ comes within $\sqrt2\delta$ of every unit vector, by varying $b$ against the two fixed settings. It contains the disk of radius $p=1-\sqrt2\delta$, since its support in every unit direction is at least $p$. Likewise $N^T$ maps the square onto a set containing this disk.

Hence $p\|M^{-T}z\|_2\le1$ for every sign pair $z$ by diamond duality. Averaging squares gives $p^2\|M^{-1}\|_F^2\le1$. Applying the square constraint to each row of $N^{-T}$ gives $p^2\|N^{-1}\|_F^2\le2$. Since $M=(MN)N^{-1}$, the two singular values of $M$ give

$$
4p^2\le\|M\|_F^2\le (1+2\delta)^2\,2/p^2.
$$

Solving $\sqrt2(1-\sqrt2\delta)^2\le1+2\delta$ yields $e+d\ge0.03572$ (rounded down). This bound need not be sharp. It allows distortions excluded from the earlier sharp pure-cosine result.

Finally let $D$ be the relative entropy in bits of the initial law in the union of the required cones against uniform product data. Partitioning by the two histories and applying the log-sum inequality gives $D$ at least their mutual information, because the equilibrium histories factor and the two marginal relative entropies are nonnegative. This mutual information is at least $2d^2/\ln 2$. Indeed group outcomes by whether joint mass exceeds product mass, then use the binary relative entropy in natural units, whose second derivative in the first probability is at least four and whose minimum is zero at equality. Thus in either case, writing $c$ for the corresponding lower bound,

$$
D\ge 2\max(0,c-e)^2/\ln 2.
$$

The bound prices departure from equilibrium, without asserting that any particular expenditure suffices. It applies to the specified encoder architecture. An interacting detector with richer inputs, a setting-dependent history law or a shared physical reference supplied outside the two histories requires separate analysis.
