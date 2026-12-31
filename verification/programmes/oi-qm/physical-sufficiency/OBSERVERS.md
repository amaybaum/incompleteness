# Receiving new information while excluding old information

**B × A · #2092 · #1973.** Study a fixed physical site or interval, with synchronous deterministic updates on the infinite line. Include all finite local memory in the alphabet. Novelty here means information about additional parts of the random initial condition, measured in bits of trace entropy. A causal comparison keeps the remaining world fixed. Whether another subsystem can implement such a comparison is a further question. No thermodynamic or cognitive definition of a sustainable observer follows from these models.

## 1. When perfect protection blocks novelty

The [#2028 comparison](https://github.com/amaybaum/incompleteness/issues/2028#issuecomment-8149282770) is correct for iid full support. A whole word is protected if two configurations with that word always agree on that interval at every later time, whatever the surroundings. Take a homogeneous deterministic time-independent local rule with finite radius r. For r positive concatenate copies until the width is at least r. Every copy still has its prescribed trajectory. Radius zero needs no construction.

Search disjoint candidate intervals to either side of a fixed finite region. Counts to the first occurrences are geometric since the concatenation has positive probability. Influence cannot cross either strip. Induction gives equality forever inside for any two exteriors matching the finite segment through both strips. Periodically repeat the initial segment in space. This allowed exterior gives the same local trace and evolves on finitely many period blocks, hence eventually cycles. Take a countable intersection over fixed finite regions. No common eventual period or mixing-time bound is asserted.

The two counts and initial segment have finite entropy, by the geometric tails and finite alphabet. They determine the entire local trace. Thus **all prefix entropies are bounded by one constant**, and the sum of successive conditional entropies is finite. This applies also to a deterministic finite device there. Almost-sure bracketing alone suffices for eventual periodicity and zero entropy rate. Restrict to segments of length at most L, encode that finite description or flag its absence and then give the whole prefix on failure. Divide by time and send L to infinity. This includes stationary ergodic full support, without requiring finite mean waiting distance. The proof only needs a forced strip, including one formed after a common finite delay with suitable initial padding.

### Boundaries of the obstruction

* Independent positive site probabilities alone are insufficient. Let walls persist and every nonwall copy a nonwall left bit, defaulting to zero at a wall. Give walls positive summable probabilities and otherwise use fair bits. With positive probability no wall exists and the trace is an iid stream. A mixture of an iid full-support law and this wall-free bit process is a stationary full-support correlated counterexample.
* A moving reader or expanding observation window samples new sites even under identity dynamics. A temporary shield can disappear, for instance a special symbol that becomes an ordinary bit in one tick and is never produced. One protected track next to a free shift track is insufficient. The product of identity and shift is reversible.
* In two dimensions a protected cell need not separate. Use dead and two live bit symbols. Dead stays dead. A live cell copies the first live north or east neighbor in fixed priority order, dying if neither is live. Start iid with live probability p strictly between the oriented site-percolation threshold and one, fair bits on live sites. Survival through t is existence of an initially live directed path of length t. The standard supercritical survival theorem gives positive probability of indefinite survival (see Durrett, *Oriented percolation in two dimensions*, 1984). Given the entire occupancy pattern on survival, each new bit comes from a different Manhattan layer, with its source index independent of the bits. Hence positive entropy rate in the lower-limit sense and positive probability of nonperiodicity. One dead cell is permanently protected. This uses an external mathematical percolation input.
* The line proof applies to reversible and irreversible laws. On a protected cycle with an injective update for each fixed boundary, a second entry into a cycle vertex is impossible. A uniform finite delay on the first protection does not let one infer a waiting-time law without a specified preparation distribution.

## 2. Formation by ordinary composition on a square

Here is a positive construction selected for this investigation. It uses a familiar algebraic operation with no recognition test, extra initialized register, intervention schedule or inserted boundary. We chose the algebra knowing the task. It gives no estimate of typicality among microscopic laws.

Use **all endomorphisms of the simple square graph** as site symbols. Number vertices by a side of the bipartition and one binary index inside the side. Adjacency means different sides. An endomorphism either preserves or interchanges the two sides and chooses each of four image indices arbitrarily. There are 32 symbols. Give sites iid uniform initial maps. Run the single rule

$$
S_i(t+1)=S_i(t)\circ S_{i-1}(t)
$$

with the right map acting first. Write b for the side-interchange bit. This physical coordinate obeys $b_i'=b_i\oplus b_{i-1}$. The other coordinates have their own dynamics. The rank is the number of vertices in the image.

**Formation.** Images can only shrink. Every map has rank at least two, and a rank-two map selects one vertex on each side, an edge. The composed word at time t contains every initial site from $i-t$ through i by induction. If any has rank two the product has rank two. Thus failure probability is at most $(3/4)^{t+1}$. A sharper bound is $2^{-t}$. Conditional on the initial side bits, for even one input side to have two distinct images every site in the word has to act injectively on at least one prescribed side. Choose one occurrence per site, with that side determined just by intervening interchanges. Each required restriction is injective with independent probability one half. Take a union over the two input sides. Almost surely every fixed site forms after finite time. Among the 32 maps just eight already have rank two. With probability $1/16$ the initial site is bijective and its immediate upstream neighbor has rank two. Given such a fixed bijection the first step stores an upstream-selected uniform edge, two bits of information that persist forever.

**Renewal.** At the instant of formation the edge becomes permanent, even against arbitrary future upstream maps in this alphabet. Thereafter the site has exactly two possible maps on that image, distinguished by b. Its next state stores the incoming side bit XOR its old bit. Earlier and later states give the intervening input, and relative parity between two states summarizes all intervening inputs. A flip with future drives fixed persists and affects the next neighbor. In fact two updates give $b_{i+1}(t+2)=b_{i+1}(t)\oplus b_{i-1}(t)$. A fixed neighbor initially zero on this coordinate receives the original input at two ticks. This is a transmitted physical effect even without a separate measuring device. It does not grant an internal agent arbitrary read or write control.

The next upstream bit at tick t contains the fair leftmost ancestor $b_{i-1-t}(0)$ with coefficient one. The entire space-time history at sites $j\ge i$ through t has no such ancestor. Condition even on every other initial map. Thus each new drive is independent and fair given that past. This remains true after a finite formation stopping time determined there. At a formed site the full current map alone gives a two-state transition with fresh fair drive. It predicts the entire future site trace. On a formed left boundary, retaining the whole present block suffices for its joint trace by the same argument, even with a downstream policy acting from retained data that respects this incoming interface. Preserve the rank-two receiver at the cut. Any explicit controller, transcript and ancillary state that can return to it must be matched or included. This conclusion uses the initial law. It does not apply to arbitrary correlated preparations of the upstream material.

**Protection.** While the boundary has rank two, all upstream changes with identical current side bits leave the entire subsequent right-hand region identical for identical current right-hand states. Side bits evolve autonomously and the boundary map erases every within-side input difference. Some omitted records can remain permanently present next door in the upstream edge. Every autonomous continuation of the rule on that side of the cut respects this exclusion, including waiting and any apparatus evolving there. A distinct mechanism would need a way to reach the upstream site, transport its unprojected state or replace the collapsed map with a higher-rank one. None can be generated through this cut by composition. The proof also covers external controls that preserve this cut and receive only its projected signal. A pre-existing correlation carrying an omitted difference around the cut, or one upstream preview of the next side bit when predicting from b alone, breaks the corresponding probabilistic assertion. Information already copied downstream before formation is not erased by the formation theorem.

This is **localized functional formation in a limited sense**. The edge is a physically retained choice of output representatives, the phase is active, new drives reach the site, and causal exclusion is exact. After a neighboring site also collapses, it responds to phase alone. It does not read the preceding edge identity. Every site eventually has this same kind of function. There is no demonstrated self-selected observer boundary, interpreter, autonomous experimental choice or restoration after damage. In particular a one-time change in a site image cannot be undone by renewal. The supply is an infinite initial line. The examples in [Relays](RELAYS.md) use different success tests.

## 3. Changing the causal cut by one bit

The side-bit dynamics alone are elementary Rule 60. No distinct assembly step is needed. With iid fair bits, a present m-site block is sufficient for its local future given its own past. Fresh incoming bits make the block uniform and independent of that past after m passive steps. From identical starts, different m-step drive words give different final blocks. The earliest differing input has a rightmost changed descendant advancing one site per step, which no later change can reach by the deadline. Equal cardinality gives bijection. Yet with the **same** drives a changed leftmost register bit persists. The two claims compare different experiments.

Place a detector just upstream with advance knowledge of d adjacent bits at the present cut. Its information about the next d incoming bits is exact by the triangular leftmost-ancestor relation. Successive block changes recover these inputs. The $2^d$ upstream words therefore require at least $2^d$ deterministic predictive labels given the same block. The d bits suffice with a fresh independent tail and no further return paths. Even a single previously obtained preview breaks the smaller summary when omitted. This is a change to the available records. It cannot be implemented by sending a message to the left under this law.

The same distinction survives **reversibility**. On two layers take $x_i(t+1)=x_{i-1}(t)\oplus x_i(t-1)$, the reversible extension of f=240. Given current and previous layers the older layer is recovered locally. Both initial layers are iid fair. The unseen leftmost current ancestor again supplies each fresh driving bit. Retain both layers at sites 1 through m. After $2m$ ticks their joint state is uniform conditional on the initial block. To see injectivity suppose the first different drive is $x_0(k)$ for $0\le k<2m$. If $k>m$ its front is still in the block at the deadline. If $k\le m$ it makes $x_m(k+m)$ different. Equal final layers would imply equality at site m back to time m. Indeed $x_j(s-1)=x_j(s+1)\oplus x_{j-1}(s)$ extends agreement one tick backward while losing one leftmost site at each step, starting from two equal layers. This contradicts the front. Invertibility of the full world has supplied no physically usable backward channel.

## 4. A short-range stream with unbounded predictive memory

Extend the seven-piece [settling control](RELAYS.md) to the infinite iid line. Condition on a stable reader, start with the upstream side unconditioned and scan to the left as traffic arrives from the one launch pass. Disjoint triples farther upstream give independent samples every third site. For triples wholly in the unconditioned region a launch has probability $9/49$ and conditional class probabilities $(3/7,4/7)$. The immediate neighbor of a certified A site can launch only as A. The disjoint upstream sample gives a positive lower bound on trace entropy per tick. A programmed one-bit register can XOR in one for each reported B and zero otherwise. Feed its new value to a separate one-step right-going output track, with no feedback into motion, flags or resting material. This stores parity, can change a later event and restores readiness on each tick. The extra rule and resources are explicit. The resting selector recognizes a prescribed test. A real scout with access to unsettled material, replacement or a return wire would change the problem.

What if a predictor is restricted to arrivals and blanks? Start the following experiment just after **one observed launch** of known class in the iid portion. This reset also works after waiting for such a launch. Use full time resolution. Let $E_i=1$ if the edge from scanned piece i to i+1 misses, and $X_i$ be its class. Each newly exposed edge misses with probability $q=3/7$ independent of all exposed pieces. A launch at i means $E_{i-1}=E_i=1$. Its class is $X_i=X_{i+1}$. Thus a physical frontier $(E_i,X_{i+1})$ of four values predicts the entire marked future, with subsequent material iid. The next class stays on a miss. Conditional on a hit it follows

$$
T=\begin{pmatrix}0&1\\3/4&1/4\end{pmatrix}.
$$

The actual frontier lies upstream. The **posterior** over this frontier, given observations only, takes infinitely many values.

### Exact information in blanks

Let n count blanks since the latest launch. Conditional probability of its trailing edge currently being a miss, meaning the latest inspected edge, starts at 1 and iterates $p\mapsto q(1-p)/(1-qp)$ after each blank. The next launch probability is $h_n=q p_n$. Write $r=4/7$, $e=(0,1)$, $z_n=(-1/3)^n$. Unnormalized edge masses after n blanks are $eH^n$ in order hit, miss, with

$$
H=\begin{pmatrix}r&q\\r&0\end{pmatrix},\qquad
S_n=eH^n\mathbf1=(6/7)^n(3+z_n)/4.
$$

So $h_n=1-S_{n+1}/S_n$ alternates about $1/7$ with absolute deviations of order $3^{-n}$, shrinking by at least a factor two each step. All ages are distinguishable. The total variation distance between two entire occupancy futures is **exactly** the difference in next-launch probabilities in absolute value. The next tick witnesses it. Couple the current edge variables maximally and all future edges identically. Only a current disagreement and a fresh miss can affect the stream.

For marks write $\pi=(3/7,4/7)$ and $b_A=4/7$, $b_B=-3/7$. The posterior vector of edge masses is $w_n=eH^n/S_n$. Its A part after last mark c is exactly

$$
\pi_A w_n+b_c(q^n/S_n)eD^n,\qquad
D=\begin{pmatrix}-1&1\\-1&0\end{pmatrix}.
$$

Indeed T fixes $\pi$ and multiplies a zero-sum class difference by $-3/4$. Weighting the hit column accordingly gives $qD$. The three rows $eD^n$ repeat as $(0,1),(-1,0),(1,-1)$. The B part is the remainder. These relations derive the predictions without fitting any data.

### How many retained labels?

For $t\ge0$ further ticks, occupancy has exactly $t+1$ predictive classes. With marks the number is $t+1+\max(0,t-2)$. Every age occurs. Only the starting class can reply at steps 0, 1 and 2, whereas a launch at step 3 or later uses a disjoint triple and both marks are possible. Each can be followed by any finite blank run. Classification by age and last mark suffices by reset.

For necessity with marks, the probabilities of the first return at tick 1 by class give q times the frontier row at miss, and those at tick 2 give $q^2$ times the row at hit. The latter requires two new misses after a hit. Hence these two times recover the entire frontier law. This proves distinctness. It also proves comparability of future TV and frontier TV up to fixed constants, with the other direction by data processing. Four component laws are minimal for mixtures at any fixed time $t\ge4$. The two mark differences at ages 0 and 1 span two independent class directions and the age difference changes the miss probability, giving affine dimension three. A finite hidden-state generator does not imply a finite range of exact deterministic forecasts.

**Sharp orders for approximate prediction.** Give the observer M deterministic memory labels, a free clock and arbitrary decoding to a probability law on the whole future. Uniform error is the supremum TV over all times and positive-probability histories. The optimal orders are

| Observations | Worst conditional TV | Expected TV, worst time |
|---|---:|---:|
| Occupancy | $\Theta(3^{-M})$ | $\Theta((2/7)^M)$ |
| Marks and occupancy | $\Theta(2^{-M/2})$ | $\Theta((3/7)^{M/2})$ |

For occupancy the distance of distinct ages $n\le m$ is of order $3^{-n}$. For marks any different labels $(n,c),(m,c')$ with $n\le m$ have distance of order $2^{-n}$. In the displayed A deviation, $q^n/S_n$ is between $2^{-n}$ and $1.5\cdot2^{-n}$. Different residues mod 3 give nonparallel rows with determinant of magnitude one. Opposite signs separate further for the same residue. For the same sign and residue the larger age has at most $3/16$ of the smaller age's deviation. This gives the lower bound, and convergence to the common frontier $((2/3,1/3),\pi)$ in product form gives the upper bound.

Use $(d,a)=(1,1/3)$ or $(2,1/2)$. Store ages below $\lfloor(M-1)/d\rfloor$ and their required marks, otherwise one overflow label with the limiting prediction. This updates online. Error at age n in overflow is $O(a^n)$. Each age has probability $O((6/7)^n)$ uniformly by the blank survival law. Conversely at time $t\ge\lfloor M/d\rfloor+3$, ages through $j=\lfloor M/d\rfloor$ give more than M forecasts separated by at least a constant times $a^j$. One has no decoder closer than half that bound. Its probability is at least a constant times $(6/7)^j$ by the disjoint-triple argument. This proves both orders. M counts states. The bit requirement for worst TV at most $\epsilon$ is $\log_2\log(1/\epsilon)+O(1)$ in both cases.

Any common causal postprocessing at the receiver with matched initial memory contracts TV. It may include selective tests, waiting and adaptive choices if the **whole record** counts and choices cannot change the launch process. A pre-positioned scout, a new source of correlated matter or a device that can reset the upstream region invalidates that argument. If prior transcripts may be replayed as future answers they are themselves retained records. No summary of just the incoming stream replaces such a device.

## 5. Scientific scope

The cap on autonomous protected relays, the entropy obstruction, the collapse construction and the four-state filter use different quantifiers. Enduring fresh access is possible in completely classical deterministic worlds, including bounded localized operation. Even an exact present-state prediction for a site under one causal cut can fail after a one-bit enlargement. Positive findings require a physical reason for the supply law, the cut and the operations. These examples furnish no route from novelty alone to quantum states or quantum updates. [observer_check.py](observer_check.py) gives finite controls for the proofs above.
