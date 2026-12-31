# Renewable information from correlated matter

Independent first return C · #2096 MD-WP2-20261228-01 · WP-2 · 28 December 2026

**Goal link.** For #1973 M1–M5 I ask when a surviving physical state replaces its detailed history, where the next information comes from, and how to distinguish repeated access to one event from additional preparations. These are classical controls. This note proposes conditional mathematics, without altering a premise, activating earlier work or claiming empirical support. The inputs are the supplied physical sufficiency notes CONE.md, OBSERVERS.md and TWO-SIDED.md under inputs/ps, and the planning extracts of #2092, #2039 and #1838 under inputs/issues. The repository baseline named in the assignment is 3.2.3, f6541a73076f614eb961ff7fe64ded64bddf98e0.

## What the comparison changes

CONE §§2–5,7 gives the minimum-rank mechanism, two tests for independent matter, tests of necessity on rich supports, and eventual maximal discrimination for one biased independent source. It leaves rank-three necessity open. OBSERVERS §§1–4 separates perfect shielding, selective access, and the information cost of incoming traffic. TWO-SIDED gives an acquisition experiment and an independent-selector law for two observation points. The #2039 extract separates retention, reset and reuse. The #1838 extract calls for an actual timing and preparation mechanism and for matched classical alternatives. Those requirements prevent interpreting an ideal predictor as a constructed apparatus.

The changed tests are as follows.

* A spatially stationary, one-dependent source with **no completed letters** gives the exact six-bit cone of CONE. It spends four bits of entropy per spatial site, the least possible for this task. Selection for first formation changes the source distribution. Explicit supported pairs separate acquisition, repeated causal use and permanent loss after the cut.
* On the independent rank-three support, the necessary right test keeps the input component. Requiring equality across components would reject a valid law.
* In an autonomous square model with all letters initially unfinished, binary stationary sources ergodic under each dyadic shift have a zero-or-one law for discrimination between equal-current histories. Except for independent fair phases, worst-case predictive memory grows linearly in the age of the cut, even after conditioning on formation at the first tick. The lower bound is finite-horizon and quantitative for a mixing Markov example. A different mixing source with noisy previews gives an exact squared-tail criterion for uniform control across cut ages. What the material encodes matters.
* A stationary selector field admits an exact waiting law for recovering one hidden event. Positive entropy in the records can coexist with no access to that event or with infinite mean detection time.

Results below are paper proofs with finite arithmetic controls. TV denotes total variation, the supremum over measurable event probability gaps in absolute value. A cut names the site, time and information available at that instant. A history or preparation used for conditioning has positive probability unless a separate comparison of fixed initial data is specified. They use ordinary entropy, the ergodic theorem and, where explicitly named, the finite-alphabet Shannon–McMillan–Breiman theorem. No claim of kernel certification is made.

## 1. A calibrated source and a sharp rate cost

Use the two disjoint squares of CONE. Vertices are $(j,b,x)$ with all coordinates binary. Adjacency means equal component $j$ and opposite side $b$. Each site initially carries an endomorphism $X_i$, and $S_i(t+1)=S_i(t) S_{i-1}(t)$, composition acting on the right argument first. A formed symbol has image one edge $E=(L,s_0,s_1)$ and action
$$
(j,b,x)\longmapsto (L,d,s_d),\qquad d=b\oplus g\oplus rj.
$$
Images of formed left factors survive right multiplication. The kernel of a formed right factor, indexed by $r$, survives left multiplication. These facts follow from inclusion and minimum rank two.

Take as full past at site 0 and time $t$ the initial interval $[-t,0]$ and its determined cone. The observed record contains the complete strict future at sites $0,\ldots,s$ at later age $s\ge1$. No prior outside records or writes are allowed. The demanding calibration target takes the next left $(g,r)$ and right $(E,g)$ jointly uniform and independent of the exposed past, with the old left edge and right kernel retained. Repeat conditional on the accumulated record, with the interior updated deterministically. This is six new bits per row. Equal laws of this record for matched histories is a weaker task than matching this particular calibration.

**A sufficient test under spatial correlation.** For every positive-probability exposed interval, the conditional draws immediately to its left and right may be dependent. For any applicable formed prefix $F$ and suffix $C$ determined by the interval, ask for uniform independent phase pair in $F X_{\rm left}$ and ordered edge in $X_{\rm right} C$ jointly, retaining the prescribed image and kernel. The expansion of one update into initial factors has the two extreme letters once each, at the extremes. At each extension, the left prefix begins with the old formed left boundary and the right suffix contains the old formed right boundary acting first. The conditional test therefore gives the recursion by induction, also after any finite cut whose selection is measurable in that cut's past. Cylinder probabilities fix the infinite law. The first row discloses $(E,r)$, so the reachable values are minimal labels for this passive record. The test on all exposed material can be stronger than necessary for observations of its projection.

For a stationary first-order Markov source this is particularly easy to apply. If $\pi$ is its marginal and $K$ its transition, check the left projections on the reversed row $\pi(x)K(x,a)/\pi(a)$ and the right projections on $K(b,x)$ for each allowed left endpoint $a$ and right endpoint $b$. The two exteriors separate conditionally on the interval. Test only multipliers needed for sufficiency, or all formed maps as a convenient stronger condition. A detector holding a returning tape would require a new joint test conditional on that tape.

**Necessary supply.** Assume stationarity in space, almost sure finite formation at the fixed site, and exact calibration at every formed cut. At fixed $t$ and given the full past, the next $m$ successive rightmost outputs are functions of only $X_1,\ldots,X_m$ and that past. On a formed past their entropy is $4m$. In bits,
$$
H(X_1,\ldots,X_m)\ \ge\ H(X_1,\ldots,X_m\mid X_{-t},\ldots,X_0)
\ \ge\ 4m\,\Pr(T\le t).
$$
Sending $t$ and then $m$ to infinity gives entropy rate $h\ge4$. The left trace alone analogously costs two bits. The costs use distinct tracts of matter on opposite sides. A finite closed deterministic system with $B$ bits still uncertain at the cut cannot supply this six-bit record longer than $B/6$ ticks. A fixed-site trace at two bits per tick costs $2m$ bits in $m$ ticks. These are information bounds, without energy units.

For a stationary ergodic source with $h<4$, the distance to the ideal right trace tends to one on **each** fixed positive-probability formed history. By Shannon–McMillan–Breiman, arbitrarily high probability lies on at most $2^{m(h+\eta)}$ source words for fixed $0<\eta<4-h$ and all sufficiently large $m$. Conditioning on a fixed positive event preserves probability tending to one. The image of this set has vanishing ideal mass. This argument compares actual and calibrated laws. It gives no such conclusion about two histories under the actual law.

### A stationary construction attaining the bound

Give each initial position four independent fair bits $U_i=(l_i,z_i,a_i,c_i)$, independent between positions. The letter refers also to the preceding pair $(k_i,r_i)=(a_{i-1},c_{i-1})$. Put $s_{i,0}=a_i$, $s_{i,1}=c_i$ and use
$$
X_i(j,b,x)=(l_i\oplus k_i j,\ d,\ s_{i,d}\oplus dx),\qquad
d=b\oplus z_i\oplus r_i j .
$$
The expression is an initial distribution on the ordinary alphabet. Subsequent updates use composition alone. The letter has rank three for $k_i=0$ and six for $k_i=1$. Its table determines all six parameters. Thus blocks of length $m$ have entropy $4m+2$. The law is stationary and ergodic in space, with independent sets at separation greater than one. Neighboring letters share exactly two bits.

At the new right position the slopes $k_i,r_i$ are known from the preceding letter. On any ordered edge the fresh offsets $l_i,z_i$ choose component and orientation, then $a_i,c_i$ choose the indices on the two output sides. This is uniform over 16 results. At the new left position $a_i,c_i$ may both be known from the old interval. In $F X_i$ the phase pair is
$$
(g_F\oplus z_i\oplus r_F l_i,\ r_i\oplus r_F k_i).
$$
The bits $l_i,z_i,k_i,r_i$ remain independent and fair. The two tests use disjoint fresh bits even after earlier exposures. The displayed construction therefore supplies the full calibrated law and attains the lower bound.

**Formation and selection.** The pair $X_i X_{i-1}$ forms if $a_{i-2}=0$ and $z_i\oplus c_{i-1}l_{i-1}=1$. The second condition sends the doubled side of the preceding image to side zero where indices collapse. These sufficient events are mutually independent across $i$, since each uses only the specified disjoint bit coordinates, and each costs probability $1/4$. Each success makes its site formed at tick one and forces every site to its right at speed one. Consequently $\Pr(T>t)\le(3/4)^t$. All fixed sites finish almost surely.

If $k_{i-1}=1$ the preceding image doubles side one in both components. Formation of the pair then requires and suffices that $k_i=0,r_i=0,z_i=1$. This adds probability $1/16$. Thus $\Pr(T=1)=5/16$ and
$$
\Pr(k_{i-1}=1\mid T=1)=1/5
$$
against an unconditioned half. Treating selected configurations as typical initial neighbors would miscalibrate an experiment. Conditioning on the past that caused formation leaves the exterior tests intact. Selection using unseen material can spoil them. For example choosing a cut by the sign of its next phase makes that phase certain.

### Two legal comparisons with this same law

First take the following event of probability $2^{-10}$. Only listed bits are constrained. The unknown $h=l_{-1}$ stays fair.
$$
(a_{-2},c_{-2})=(0,0),\quad
U_{-1}=(h,1,1,0),\quad U_0=(0,1,0,0),\quad z_1=1.
$$
At tick one site zero forms on $(h,0,1)$ with $g=r=0$ and site one forms on $(l_1,a_1,c_1)$ with $G=R=0$. Conditional on the specified event, the initial site zero had no copy of $h$. Its permanent component is acquired. All positions from site one rightwards agree between alternatives at that time. The neighboring site $-1$ also retains $h$, so the comparison does not isolate the bit everywhere else. The chosen event can be read from the relevant initial maps. Independent disjoint seed blocks on the infinite line give occurrences almost surely. The law contains no process choosing such a block for an experiment.

Hold the rest of the seeds equal in the two alternatives. At $-1$ the component is always $h$ and the phase actions match. At sites zero and one the selectors match. Write $D_t,F_t$ for the differences of sender and receiver phases, and $r_t,R_t$ for the selectors. For $t\ge1$ direct composition gives
$$
D_{t+1}=D_t\oplus r_t,\qquad
F_{t+1}=F_t\oplus D_t\oplus R_t,\qquad R_{t+1}=r_t .
$$
The four entries at tick one are zero. From tick two the sender pairs are fresh independent fair pairs by the left test, even conditional on the specified right material. Hence $D_t$ from tick three is independent fair by triangular inversion. For $t\ge2$, $F_{t+1}=F_t\oplus D_{t-1}$. For $t\ge5$, $F_t=0,D_{t-1}=1,D_t=0$ costs exactly $1/8$ conditional on $D$ through $t-3$, since the first equality sets $D_{t-2}$. Disjoint triples give infinitely many such uses almost surely. At these times the receiver states agree, the sender states differ only in the component, and the next receiver states differ. This extends the coupled calculation of CONE §4 to the correlated supply. For a passive observer strictly to the right, the drive $(r_t,g_t\oplus R_t h)$ after the first fixed update has the same law for either $h$, by the same triangular freshness. The right record alone has TV zero.

For a permanent loss comparison impose
$$
a_{-2}=0,\quad U_{-1}=(l,z,0,0),\quad
U_0=(0,1,A,c),\quad U_1=(0,1,0,1\oplus A),\quad z_2=1.
$$
Both choices of $A$ have positive probability. Match every other free bit. At tick one the only differences could be at sites 0, 1 and 2. Their respective $(E,g,r)$ are
$$
((0,A,c),1\oplus z,c_{-2}),\quad
((0,0,1),0,0),\quad
((l_2,a_2,c_2),0,c).
$$
So the two entire worlds now differ only by the permanent endpoint at site zero. At a formed site composition ignores input indices. Site one is already formed, and all later phase and component projections agree everywhere. Both exteriors remain identical forever although the owner still physically carries $A$. Preexisting logs from tick zero are expressly excluded. A proposed shortcut varying $a_0$ alone fails because the other maps can then change their component or transmit the index before protection. The correlated choice of $c_1$ and the fixed $z_2$ above remove those return paths at the stated cut.

**Wider support.** Independently at each position replace the displayed initial table with a uniform unfinished map with probability $\lambda\in(0,1)$. Keep the underlying seeds in the construction. At a left extension the known seeds need include at most $a_i,c_i$ from that new site. At a right extension the previous seeds may fix both slopes. Even given such revelations and the new replacement flag, both alternatives satisfy the two tests, the uniform unfinished case by independent input side swaps and output automorphisms. Thus mixtures retain calibration, with full unfinished support and formation from independent prescribed disjoint pairs. The entropy rate is between 4 and $4+H_2(\lambda)+\lambda\log_2 4064$, where $H_2$ is binary entropy. Support includes the four-letter isolated acquisition of TWO-SIDED. Its special paired histories can be selected on four replacement flags with the same independent exterior seeds, at a correspondingly smaller cost in probability. This support statement does not identify a built-in intervention port.

**Limit on emergence.** The construction is spatially stationary at preparation. A distribution invariant also under passage of one tick cannot give positive probability of a new formation at a specified site. The formed indicator is nondecreasing with constant expectation. Under spatial stationarity, propagation then makes neighboring indicators equal almost surely. A spatially ergodic such state has either every site formed or none. Continued renewal in an already formed stationary world is possible as in §4. A physical account of the initial spatial law or a process continually creating new observers is still needed.

## 2. The precise iid rank-three test

Here every letter is rank three and the iid marginal is positive on all 448 such maps. Write $(L_X,g_X,r_X)$ for its constant component and side parameters. The following conditions are equivalent.

1. At first formation at tick one, equal **full** present maps give equal next-row laws conditional on their full pasts.
2. Both of the following single-letter properties hold.
   * For each $u\in\{0,1\}$, $g_X\oplus uL_X$ is fair conditional on $r_X$.
   * For each component $J$, the distribution of the image under $X$ of an ordered edge in $J$ is the same for all ordered edges **in that component**.
3. At all formed cuts of positive probability the strict future law depends on the full past only through $(E,r)$, with distinct values having disjoint laws.

For 1 to imply 2, set $AB=F$ formed. The children are $F B X$ and $Y A F$ for independent fresh letters. In $FB$ the edge is that of $F$ and the selector is $r_B=r_F$. Both phases of $FB$ are attainable. Choose a component $J$, choose the phase offset $\theta$ of $A$ there, and let $B$ land in $J$ with phase $g_F\oplus\theta$ and selector $r_F$. A rank-three $B$ with this action exists by doubling one output side. Map that component by $A$ to the given edge with offset $\theta$, and arrange one more output vertex on the other component for rank three. The phase of $FB$ is $\theta\oplus r_F J$. Equality of the two left laws forces the first test for $u=r_F$, and every $r_F$ occurs.

For the right law put $J=L_F$. Choose $B$ rank three landing in $1-J$ with the side action of $F$. Let $A$ compress $1-J$ onto $E_F$ preserving sides. On the two endpoints of $E_F$ prescribe an ordered image in $J$ whose underlying edge agrees with $E_F$ on at least one side. Either orientation is possible. It uses at most one additional vertex beyond $E_F$. Fill the remaining two inputs of $J$ respecting this orientation so the total rank is three, adding one vertex when necessary. This realizes $AF$ at fixed kernel and with the indicated ordered image. The right law agrees across those choices. Single-endpoint changes connect all four edges in $J$, and reversal is available at each. This is exactly the second test because a formed symbol evaluates both endpoints and remembers their order.

For 2 to imply 3 a formed left prefix $P$ is followed by an independent $X$. The new selector is $r_X$ and the phase is $g_P\oplus g_X\oplus r_P L_X$, fair conditional on that selector. At the advancing right edge the fresh first factor is followed by a formed suffix with the original kernel. Its **first** factor is the old rightmost initial letter, because the first two indices of any word at positive time are the site and its immediate left neighbor. This follows by the composition recursion. That letter has constant component, exactly the old right boundary's output component. The right test thus prescribes the ordered image by that observable component. Repeating gives the entire joint law. The first row reveals $E$ on the left and $r$ on the right, proving minimality. Finally 3 implies 1 directly. These equivalences use all the indicated alternatives for necessity. They make no such necessity claim for arbitrary restricted supports or correlated starts.

**Why the qualification by component is real.** Start from uniform rank three. In coordinates indexed by output side $d$ let $w_{j,d,x}$ be the output index for input component $j$ and input index $x$ on the unique side giving $d$. Uniformly choose $L,g,r$, the doubled output side, the singleton index on the other side, and one of 14 nonconstant four-bit arrays on the doubled side, independently. Tilt probabilities by the factor
$$
1+\epsilon(Z_{0,0}+Z_{0,1})/2,\qquad Z_{j,x}=(-1)^{w_{j,0,x}},\qquad 0<\epsilon<1 .
$$
The factor averages one. The independent side offsets and exchangeability of the input indices for each component and side imply both tests. In particular an ordered edge samples one index on each output side, and the orientation is fair independent of these arrays. But the expected sign on output side zero differs by $2\epsilon/7$ between components. On the doubled side the product expectation of two distinct signs is $-1/7$ by removing the two constant arrays. Thus the tilt contributions in units of $\epsilon$ are $3/7$ and $-1/7$ when zero is doubled, and both one otherwise. The stronger all-components test would incorrectly exclude this law. This resolves the specific restricted-support question raised at the end of CONE §7 under strict positivity on that support.

## 3. Accumulation, predictability and the cost of a past

Use one square with binary side $b$ and index $x$. At spatial positions $-j$ let the initial maps be
$$
(b,x)\longmapsto(d,dx),\qquad d=b\oplus X_j .
$$
All are rank three. If the first letter has $X_0=1$, then the first pair forms the fixed edge with both indices zero. In general each factor presents its doubled side at output side one, and an internal pair collapses if its left factor in the composition has phase one. The word at time $t$ contains every initial index $j<t$ in a nonfinal position and has index $t$ only once, last. This follows by concatenating the previous word with its index-shifted copy. Therefore $\Pr(T>t)=\Pr(X_0=\cdots=X_{t-1}=0)$. The phase read at the site is
$$
Y_s=\bigoplus_{j=0}^s {s\choose j} X_j \pmod 2.
$$
This is the side update of OBSERVERS §2. Work throughout the main comparison on $X_0=1$, i.e. $T=1$. Hence the site is already formed, every later record is just its phases and a fixed edge, and all alternatives have exactly the same formation time. The complete **local** trace through $n$ determines $X_0,\ldots,X_n$ because the transform is lower triangular with unit diagonal.

### Exact classification for shifts ergodic at dyadic spacings

Let $X$ be stationary, full support on binary words, and ergodic under every shift of length $2^k$. Strong mixing suffices. Fix any age $n\ge1$ and the current phase $Y_n$. There are $2^{n-1}$ allowed histories indexed by $u=(X_0,\ldots,X_{n-1})$ with $u_0=1$, since $X_n$ is determined by $u,Y_n$. Write $S$ for the shift $(Sx)_i=x_{i+1}$ and $N$ for the least power of two at least $n$. For two histories $u,v$, let $d$ be the unique extension of $u\oplus v$ satisfying $(I+S)^n d=0$. The leading coefficient of this recurrence is one. Its first new symbol $d_n$ is exactly the difference of the two values of $X_n$ by equality of $Y_n$. Further,
$$
(I+S)^N d=(I+S)^{N-n}(I+S)^n d=0,\qquad (I+S)^N=I+S^N.
$$
Thus $d$ is periodic with period dividing $N$. For dyadic $n$ this simply repeats $u\oplus v$. Write $\tau_d$ for bitwise addition of this mask on the one-sided initial sequence of law $\mu$.

**Theorem.** The TV of the two complete future traces is zero if $\tau_d\mu=\mu$, and one otherwise.

Indeed the phase update at time $n$ on the whole half-line is $(I+S)^n$. It kills $d$, so $\tau_d$ sends the first history cylinder to the second, preserving all outputs from $n$ onward. On the second cylinder the future trace determines the whole input recursively. Consequently the desired TV equals that of the two *conditional* measures after transforming the first onto the second cylinder. If the full measures coincide so do the conditionals. Otherwise they are distinct ergodic laws for the $N$-shift, since $\tau_d$ commutes with it. They are mutually singular by applying the ergodic theorem to a distinguishing cylinder frequency. Positive conditioning preserves singularity.

**Worst-case memory.** If $\mu$ differs from the independent fair law, some finite nonempty set $A$ has nonzero parity expectation
$$
c_A=E(-1)^{\sum_{j\in A}X_j}\ne0 .
$$
Otherwise inversion of the binary characters makes every finite word uniform. Translate $A$ to have minimum zero and write $D=\max A$. Symmetry of $\mu$ under a mask requires $\bigoplus_{j\in A} d_{i+j}=0$ for every $i$ by stationarity. This recurrence determines the mask from at most $D$ bits. For $D=0$ it forces the zero mask. There are at most $2^D$ histories per identical-law class. Thus even a free clock and present map require at least $2^{n-1-D}$ additional deterministic labels for worst-case future TV error strictly below $1/2$, by the triangle inequality. The linear number of extra **bits** is tight in order by storing the history. A fixed number of bits for all ages under this access criterion and tolerance is possible precisely for independent fair phases within this class. A prescribed observation horizon, a restricted decoder or an approximation to a single marginal changes the task.

**Average cost.** Continue to exclude independent fair phases, for which zero extra bits suffice even though $h=1$. With entropy rate $h$, condition only on $T=1$ and supply the current phase to the decoder. The rate threshold for vanishing average TV at these cuts is $h$ bits per elapsed tick. For any fixed $\eta>0$, by Shannon–McMillan–Breiman all but vanishing conditional mass has word probabilities between $2^{-n(h+\eta)}$ and $2^{-n(h-\eta)}$ under the unconditional law, using the length $n+1$ word and absorbing a vanishing endpoint term into $\eta$. Keep all typical words and one overflow label to get the upper bound, with a prefix tree at a known deadline if online encoding is desired. For the lower bound the distinct future classes for each current phase have pairwise disjoint measurable supports of full mass, since there are finitely many mutually singular laws. For any decoder distribution $Q$, success overlap $1-\mathrm{TV}(P,Q)$ for class $P$ is at most $Q$'s mass on its support. A typical class carries at most $2^D 2^{-n(h-\eta)}/\Pr(T=1)$ typical conditional mass. Summing over supports, the two current phases and $M$ labels bounds average overlap by the atypical mass plus
$$
2 M\,2^{D-n(h-\eta)}/\Pr(T=1).
$$
For any label rate below $h$ the average error therefore tends to one. This uses hypothetical decoders of entire probability laws, without asserting that the microscopic rule constructs them.

### Removing ergodicity at dyadic spacings

For ordinary shift ergodicity alone a useful weaker conclusion survives. At any age $n$ the number of extra labels required for worst error below $1/2$ is at least
$$
2^{n-1-H(X_0,\ldots,X_{n-1})}/N^2 .
$$
This is still exponential for every non-fair-iid full-support ergodic source, since any strict finite block entropy deficit gives a rate below one by subadditivity.

Here is the argument. For a typical sequence take empirical cylinder frequencies along the $N$-shift for each of the $N$ starting offsets. The ergodic theorem gives them simultaneously, and they specify probability laws $\nu_i$ on the one-sided sequence by consistency. A unit shift rotates the tuple, so ordinary ergodicity makes the tuple constant up to cyclic rotation almost surely. One can order the finitely many rotations lexicographically by a fixed list of cylinder frequencies to see the invariant tuple. The average of these laws is $\mu$, and ordinary shift sends $\nu_i$ to $\nu_{i+1}$. Let $K_i$ be the masks in $\ker((I+S)^n)$ preserving $\nu_i$. Rotation injects $K_i$ into $K_{i+1}$ because shifts commute and the masks are periodic, so all have a common size $K$. The first $n$ bits distinguish these masks by the recurrence. Each $n$-block marginal of $\nu_i$ is invariant under the resulting group of $K$ distinct translations and has entropy at least $\log_2 K$. Concavity gives $\log_2 K\le H(X_0,\ldots,X_{n-1})$.

If two transformed conditional laws are not singular, some typical sequence from the first maps to a typical sequence from the second. Hence the mask must send one $\nu_i$ to one $\nu_j$ by the frequency calculation. Each ordered pair admits at most $K$ such masks, since differences stabilize $\nu_i$. Thus at most $N^2 K$ histories per fixed history can have TV strictly below one, counting itself. A single label with error strictly below a half must lie within this restriction. Counting proves the bound.

Partial overlap is possible here. Take an independent binary noise of flip probability $p\in(0,1/2)$ around a periodic pattern consisting of one 1 per four sites with uniform random phase. This process has full support and is shift ergodic, as the fourth shift is ergodic on each phase and a unit shift cycles them. At $n=4$ toggle positions 1 and 2 modulo four, keeping position 0 unchanged. This exchanges two single-one patterns and turns the other two into three-one patterns. Positive prefix conditioning gives all phases positive weight. By residue-class frequencies, only the exchanged patterns overlap, and their conditional tail distributions match. TV is strictly between zero and one. This falsifies a zero-or-one extension to ordinary shift ergodicity.

### A quantitative mixing example

Start $X_0$ fair and take independent increments $B_j=X_j\oplus X_{j+1}$ with probability $p\in(0,1)$ of one. This stationary symmetric Markov source is mixing. For the next $m$ observations the same triangular inversion works on finite prefixes. Define $k$ as the count of transitions $d_j\ne d_{j+1}$ for $n\le j<n+m$. Conditional on the history, the remaining increments are independent with common law. Translation by $d$ flips exactly those $k$ increments, giving
$$
1-\mathrm{TV}_m=
\sum_{i=0}^k {k\choose i}
\min\{p^i(1-p)^{k-i},p^{k-i}(1-p)^i\}
\ \le\ (2\sqrt{p(1-p)})^k .
$$
All distinct alternatives in our $T=1$ comparison have nonconstant difference masks, hence $k\ge 2\lfloor m/N\rfloor$. Even with fair one-site marginals and arbitrarily small nonzero $|p-1/2|$, every distinct pair is asymptotically distinguishable. At fixed $p\ne1/2$ and fixed tolerance below a half, already a sufficiently large constant times $n$ future ticks separates every pair by more than twice that tolerance. No exponential lookahead is needed by an ideal full-trace test in this example. The decoder needs time resolution, knowledge of the alternatives and access to their correlations.

### A mixing countercontrol with bounded error

A different rank-three preparation at position $i$ uses $(b,x)\mapsto(d,a_i\oplus dx)$, $d=b\oplus z_i$, where $z_i$ are iid fair and $a_i=z_{i-1}\oplus \xi_i$ with independent iid noise satisfying $\Pr(\xi_i=0)=(1+\rho)/2$, $0<\rho<1$. This is spatially one-dependent. Conditioning on the whole past through tick $t$ conveys one noisy preview of $z_{-t-1}$ via $a_{-t}$. Every still farther phase remains fresh. At an already formed site the next phase has TV defect $\rho/2$ from fair, then every later phase is conditionally fair by triangular inversion. The entire future defect at this cut is exactly $\rho/2$. Two real histories can differ by $\rho$ and no more at matched formed states. Attainment occurs at tick two with $z_0=1$, all exposed bits held fixed except $a_{-2}$. The edge already formed at tick one independently of $a_{-2}$. The same preview at tick one can instead be recorded in the formed edge, so the later comparison matters. Conditioning anew on the complete expanding initial interval is a stronger access operation than seeing the future site trace.

### Quantitative criterion for small errors

For successive draws on $q$ symbols, compare the actual observable conditional kernels along record prefixes to uniform. Let their TV distances be at most $\delta_j$ for every relevant prefix. The one-step affinity $a=\sum\sqrt{P_i Q_i}$ obeys
$$
1-a=\tfrac12\sum(\sqrt{P_i}-\sqrt{Q_i})^2
\le\tfrac q2\sum(P_i-Q_i)^2\le q\delta_j^2.
$$
The last bound uses equal total positive and negative deviations. Summing over the last observation first gives whole-record affinity at least $\prod_{j\le m}\max(0,1-q\delta_j^2)$. TV is bounded above by the square root of one minus the squared affinity by Cauchy–Schwarz. In particular a small sum of squared defects gives uniform control even for a nonsummable sum of defects. Conversely if every common prefix at step $j$ has TV at least $\alpha_j$, its affinity is at most $\sqrt{1-\alpha_j^2}$. A divergent sum of squared lower bounds forces affinity to zero and TV to one. The same statements pass to infinite records by convergence of finite-prefix TV, equivalently approximation by cylinder events. For independent biased coins with varying biases bounded away from certainty these bounds give the exact square-summability boundary between TV strictly below one and TV one. A lower bound on hidden microscopic deviations need not be a lower bound on an observable conditional discrepancy. The constructions above show why testing marginal bias or spatial mixing alone fails.

### A sharp boundary for decaying defects in a stationary source

The preview construction admits a stronger test. Let each index reach independently a random distance $J_i\ge1$ upstream, with probabilities $w_j$, and put $a_i=z_{i-J_i}\oplus \xi_i$ with the same independent noise, $0<\rho<1$. The lags and noise are unobserved. This law is stationary with full support on the four rank-three letters of this example. It is mixing in the ergodic-theory sense as a factor of the independent shift. No uniform mixing coefficient for two entire half-lines is assumed. Write $W_j=\Pr(J_i\ge j)$.

**Claim.** For each fixed full past the defects of future conditional phases are summable and the entire future is equivalent as a measure to the fair trace. Nevertheless the supremum TV over cut ages and matched positive histories is **one exactly when** $\sum_{j\ge1} W_j^2=\infty$. The same threshold holds for the supremum against the fair generator. In the convergent case the errors are uniformly small as $\rho$ goes to zero. These are worst-case statements, including rare pasts.

To prove it fix a cut of age $t$ after formation and set $u_j=z_{-t-j}$, $j\ge1$. Given all exposed phases and indices the conditional density of $u$ relative to independent fair bits is proportional to
$$
\prod_{r=0}^{t}
\left[1+\rho(-1)^{a_{-t+r}}\sum_{\ell\ge1}w_\ell(-1)^{z_{-t+r-\ell}}\right].
$$
Indeed the independent lag and noise at each site can be integrated separately. Every factor lies between $1-\rho$ and $1+\rho$, giving equivalence for fixed $t$. The map between $u$ and observed future phases is triangular and takes fair product to fair product.

Use natural logarithms for odds and set $A=2\rho/(1+\rho)$, $B=2\rho/(1-\rho)$. Flipping $u_j$ from one to zero changes the log of factor $r$ by sign $(-1)^{a_{-t+r}}$ times a magnitude between $A w_{j+r}$ and $B w_{j+r}$, by the derivative of the logarithm. The resulting bounds on odds hold also after integrating unobserved later phases because they hold pointwise. Therefore conditional log odds given any earlier future prefix have magnitude at most
$$
B\sum_{r=0}^t w_{j+r}\le B W_j.
$$
For fixed $t$ the inner sum summed in $j$ is at most $t+1$. The TV defect of each next phase from fair is at most one quarter the log-odds bound by the derivative of the logistic function. Thus these defects are summable for each fixed past.

For two pasts with the same current state, each conditional binary law has both probabilities at least $b=1/(1+e^B)$, even when the triangular translations differ. Their affinity is at least $2b$. It is also at least $1-B^2 W_j^2/2$ by the triangle inequality for Euclidean distances between square-root probability vectors, comparing each to fair by the preceding general bound. If the tails are square summable the product of the larger of these bounds at every step is strictly positive, independently of $t$. The affinity bound gives uniform TV strictly below one and $O(\rho\sqrt{\sum W_j^2})$ for small $\rho$. Fair comparison is included.

Conversely fix any finite horizon $m$. Choose $t$ large, take the same exposed phases in both pasts with $z_0=1$, keep $a_0,a_{-1}$ equal across pasts, and set all other exposed indices to zero in the first and one in the second. These are supported pasts with matching current maps since formation happened on the first tick. The last two terms $r=t-1,t$ contribute at most $B(w_{j+t-1}+w_{j+t})$. The aligned earlier terms contribute opposite signs of magnitude at least $A\sum_{r=0}^{t-2}w_{j+r}$. For sufficiently large $t$ the two log odds thus have opposite signs and magnitude at least $A W_j/2$ simultaneously for all $j\le m$ with $W_j>0$. This holds after every common future prefix. The phase translation is the same in the two pasts because their exposed $z$ agree. Next-phase TV is at least $\tanh(AW_j/4)\ge W_j\tanh(A/4)$ by concavity, and either distance to fair is at least half this. If the squared tails diverge, increasing $m$ and using the affinity upper bound proves the claim. For example a tail proportional to $j^{-\gamma}$ with $\gamma>0$ has the threshold at $\gamma=1/2$. This does not produce singularity for a single fixed history. The cut age must grow with the desired discrimination.

## 4. A stationary observer and independent evidence about one event

Start with all two-square sites formed. Let $E_i$ have a stationary law, let $r_i$ be **any** stationary binary field independent of that edge field, and let the phases $g_i$ be independent fair bits independent of both. The entire distribution is invariant under the autonomous update. The edges stay fixed, selectors shift, and conditional on edges and selectors the phase update is a known translation of successive differences of independent fair bits. Any finite string of differences is uniform, by choosing the initial bit then solving successively. The claim follows on cylinders. There is renewal even if the entire selector field carries only a single bit of entropy.

For the discrimination experiment fix the other edge data and compare $L_0=h$ for $h=0,1$ with the same law of $g,r$ in either preparation. A balanced prior is used for information and success probabilities. Keep site zero hidden. In the notation of TWO-SIDED write $A=L_{-1}$, $a_t=g_{-1}(t)$, $R_t=r_1(t)$, $G_t=g_1(t)$. At the owner the phases from time zero onward are independent fair, even conditional on the selector field, edge field and initial material strictly to the right. Indeed each new phase has the next unused upstream initial phase as a term with coefficient one. The right region sees a drive with phase $g_0(t)\oplus R_t h$, an invertible translation for either $h$. The whole right record has TV zero.

If both neighboring sites are observed from time zero through $m$ updates, for $0\le t\le m-2$ eliminate the hidden phase to obtain
$$
G_{t+2}\oplus G_t\oplus a_t\oplus A R_{t+1}
=h(R_t\oplus R_{t+1}).
$$
A change among $R_0,\ldots,R_{m-1}$ therefore gives exact recovery. On no change, flipping $h$ and adding $R_0$ to the initial hidden phase preserves both exterior records and their probabilities. The phase difference remains constant and cancels the changed component in every right update. This works conditionally on the **entire** selector field. Hence for $m\ge1$ and $q_m=\Pr(R_0=\cdots=R_{m-1})$,
$$
\mathrm{TV}_m=1-q_m,\qquad
P_{\rm optimal\ error}=q_m/2,\qquad
I(h;\mathrm{record})=1-q_m\ \text{bits}.
$$
The prior on the no-change event remains fair, which gives the information identity. The two-flank argument in TWO-SIDED is thus independent of the selector law apart from its run probabilities. This exact conclusion needs the stated hidden-phase symmetry and matched auxiliary records. A prepositioned copy of the hidden phase can invalidate the pairing.

* For independent fair selectors $q_m=2^{1-m}$. For symmetric Markov selectors changing with probability $p$ it is $(1-p)^{m-1}$, including $q_m=1$ for a fair global constant selector. Fair marginal gates and a continual phase entropy supply can coexist with complete failure to learn $h$.
* In any stationary selector process $q_m$ decreases to the probability of a globally constant configuration. Indeed being constant on the sampled infinite ray but changing somewhere beyond it would give a last or first change at a finite location, a null event by translation invariance. A spatially ergodic nonconstant process therefore gives eventual detection almost surely.
* A stationary alternating run construction can still have infinite mean detection time. Take iid positive run lengths $L$ with mass proportional to $k^{-3}$. Use the length-biased law at the origin, place it uniformly inside that run, choose a fair initial color and extend by independent alternating runs in either direction. Stationarity follows since each possible position in a length-$k$ central run has mass $\Pr(L=k)/E L$ and a boundary crossing samples an ordinary independent next run. Then $q_m=E[(L-m+1)_+]/E L$ is of order $1/m$ by summing the tail. The mean waiting time diverges by the tail sum. There are almost surely infinitely many changes.
* For fresh independent preparations of **selector windows conditional on the same** $h$ and independent fresh phases in each window, all $b$ windows of length $m$ fail to reveal it with probability $q_m^b$. Contiguous windows of one native run with uninterrupted observations instead give $q_{bm}$. Shared persistent nuisance variables invalidate the product law. The entropy of the one event gives a ceiling of one bit on all those informative returns. Independent estimates of distinct new events require additional loading, readiness and resets. The equation uses a bounded delay, two synchronized observations and a place to compare them. The directed rule provides no demonstrated way to send the left record past the owner unfiltered.

## 5. Scope, robustness and verification

**Physical interpretation.** The exact law follows from the exposed projections and a concrete preparation. The preparation uses independent hidden seeds and a local overlap between neighboring maps. No argument manufactures those seeds inside the subsequent closed system. The lower bound explains why some extensive initial uncertainty is indispensable to this calibrated trace. The independent-neighbor assumption is dispensable. The origin of the special unbiased projected supply, the status of this graph and homogeneous composition as a microscopic law of nature, and the installation of a synchronized reader remain unresolved. No new empirical evidence is supplied. The examples make no claim that general observational incompleteness yields specifically quantum structure.

**Separate dispositions.**

| Question | Result under the stated model assumptions |
|---|---|
| Existence and operation | Exact formation and a continuing passive physical trace are derived for the displayed preparation by the one unchanged update. |
| Spontaneous formation | Every fixed site forms almost surely without completed initial symbols. Selected neighborhoods giving acquisition occur almost surely somewhere. The law does not choose an observer, assemble a comparator, or allocate preparation resources. |
| Physical hypotheses | Spatial overlap, seed independence, the causal cut and the access for each experiment are additional model hypotheses. Local generation of overlapping data is a possible preparation mechanism. Its actual occurrence and empirical support are unresolved. |
| Selective loss | The supported endpoint pair proves exact permanent exclusion to both exteriors after a particular cut. The component comparison shows use under a common drive even with no statistical access from the right. |
| Robustness | Mixtures obeying both projection tests preserve calibration. Small conditional errors have the squared-defect bounds. Arbitrarily weak stationary phase correlations can instead require growing memory. |
| Necessity and incompatibility | Rate below four is incompatible with exact six-bit calibration under §1. First formation with positive probability at a fixed tick is incompatible with a time-invariant law. These are restricted obstructions. The necessity result uses iid full rank-three support to guarantee the indicated multiplier reachability. This support condition can be weakened. |
| Generality | The stationary entropy bound uses only directed finite-speed access and calibrated output. The dyadic theorem uses a specific additive factor and access to its entire trace. The event recovery law uses the two-square phase symmetry. There is no claimed general derivation from the existing OI foundations or conflict with them. |

**Failed tests and corrections.** The tempting full right test on every component fails as a necessity claim under rank-three support, by the tilted law. Changing just one seed in the protected comparison can expose it through neighboring initial parameters, which is why §1 varies a matched pair and checks all affected outputs. The dyadic singularity assertion fails under mere ergodicity, as the four-phase example demonstrates. Finite-range source dependence alone does not imply conditional freshness, as the preview model shows. A fair one-site gate probability does not imply independent readout opportunities. These are analytic countertests. There were no failed executions of the finite checker.

**Reproduction.** The control criteria are in CHECKS.md, set down before the local check. Run

    python3 -B check.py
    # In the sealed private directory only
    sha256sum -c FIRST.sha256

in this directory. Python standard library only, with assertions enabled. The initial output is first-run.out. The second run adds the non-dyadic case in second-run.out. The final output including the lag test is check.out. Each earlier output is a prefix of the final output. Exact table enumeration found 32 symbols of each rank three and six in §1, with first formation in 320 of 1024 equally weighted neighbor cases and 64 of the successful cases having an older two-component image. It checked the active pattern and all 128 free local contexts of the paired loss comparison. The altered-slope control with equal slopes breaks an auxiliary test on arbitrary multipliers while still producing the correct law at all reachable formed cones. See the review correction. The rank-three test includes all 448 maps and all pairs, obtaining two reachable left and six right multipliers for each formed map. At tilt $1/2$ the two sign means were $5/14$ and $3/14$. A direct binary update for $n=4,m=7$ checked 128 comparisons including the fair null. Maximum biased gap was $1759/2048$. The extension to all ages was checked at $n=3,m=8$ on 8192 continuations. Simply repeating the three-symbol difference fails for 12 of 16 prefix pairs. The noisy preview at $\rho=1/2$ gave a real-to-real gap of $1/2$. At four updates the direct two-flank gaps for selector change probabilities $0,1/4,1/2$ were $0,37/64,7/8$. Uniform hidden lags one through three at age four, with noise probability $1/4$, gave TV $9765/20294$ by explicit lag enumeration and by integrating the likelihood. The conditional odds bounds are checked for every prefix of the four-bit continuation. The general lag theorem is a paper calculation. These small controls check arithmetic and indexing. They supply no numerical extrapolation to the infinite statements.

**Confidence and next theorem.** High confidence in the finite algebra and the entropy counting bound. The general conditional-law and ergodic arguments are proposed paper proofs for independent review, especially the use of conditional cylinders and the weaker ergodic counting bound. No proof assistant or heavy build was run in this bounded investigation. A substantive next Lean target is a finite-prefix theorem for the binary update. At arbitrary age $n$ prove that extending the difference of two prefixes by the order-$n$ recurrence gives the unique tail correspondence preserving the next $m$ outputs for all $m$. Establish periodicity by exponentiation at the next power of two. Deduce the exact TV equality for arbitrary conditional word weights by permutation of finite sums. This would connect the physical update directly to the quantitative Markov bound and expose any mistaken use of an omitted preview. Reuse the existing deterministic cone definitions where applicable and first check the published verification inventory for an equivalent lemma. No formalization or priority claim is being made here.
