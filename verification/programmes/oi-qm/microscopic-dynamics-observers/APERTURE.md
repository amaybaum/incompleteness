# Reading an infinite history through a fixed spatial region

**A × B × C × D · #2096.** Can an incoming supply be so fresh that observers lose the ability to keep a record? Here a physical rule forces an exact answer for a specified preparation. All readouts on the indicated variables are covered. The theorem does not equip the observer to read them.

## 1. When space can play the role of time

Take an infinite line of planes indexed by $x\in\mathbb Z$, with q letters per transverse site. Let $u_t$ be the current configuration. Each next letter is a function of its own previous letter, the current letters at the two axial neighbors and a fixed finite set of current letters in its own plane. Require a permutation of each of the first three arguments separately with the others fixed. The dependence within the plane can be nonlinear. Both temporal and both axial neighbors are then individually determined by the other arguments of the equation.

This includes the selected nearest-neighbor sum times a unit modulo q with subtraction of the lag. It also includes arbitrary nonlinear additions from the central plane. Rounding and nonunits require a separate check. A finite transverse section works. An axial ring changes the problem.

Use the reference law $U$ of two consecutive independent, uniformly distributed time slices, independent at every site. It is invariant. With the current fixed, each lag letter maps bijectively to an independent uniform new one. The same observation in reverse gives a stationary two-sided history.

**Two central planes.** Write $A_t=u_t(0,\cdot)$ and $B_t=u_t(1,\cdot)$. Over all integer times these are two independent streams of independent uniform rows. Start at any two consecutive times. Each step beyond this pair brings in the two outermost previously unused planes of the more recent initial slice. Each of their letters has a unique straight path at maximum axial speed to its central output. No other letter of those two outermost planes can enter that output. Fix all inner material and the older slice. Each new central letter is a permutation of its private fresh input. This proves the assertion on finite cylinders, hence for the full arrays. Conversely any two central streams extend uniquely to a solution by solving one layer outward at a time. The randomness was in the initial condition.

### The exact observation horizon

Take the slab $-a\le x\le1+b$ with nonnegative integers $a,b$ differing by at most one. Include all transverse sites. Use complete **current-letter** histories of this slab, with $h\ge1$.

| Record | Exactly equivalent central data |
|---|---|
| Past through time zero | $A_t,\ t\le a$ and $B_t,\ t\le b$ |
| Future from time h | $A_t,\ t\ge h-a$ and $B_t,\ t\ge h-b$ |

From the past, run the time equation one step inward, losing a layer from each edge. Repetition gives the stated extensions. Conversely solve the spatial equation to generate each next layer at all times one farther from the cutoff. Width balance ensures the inner neighbor is known. Induction recovers the whole past. Reverse time for the future. This equivalence is deterministic.

Any two allowed half histories can be joined exactly when their indicated data agree on the overlap. Under $U$ this overlap is their entire common information up to null events. Conditional on it the remaining inputs to the records are independent, so a further event determined by both has conditional probability zero or one. With M transverse sites their mutual information in bits is exactly

$$
M\log_2 q\ \big[(2a+1-h)_+ + (2b+1-h)_+\big],\qquad r_+=\max(0,r).
$$

For an infinite section these counts describe common letters per transverse column of the complete records. A restricted patch can have less access. Independence holds precisely at $h>2\max(a,b)$ for $q>1$. A single plane alone is iid. If the physical state at t includes time $t-1$, start the future's current history one tick earlier. A width-three slab has an overlap even two ticks later. Width two has none from tick one for current-only records. The full two-slot states still share time zero.

[Slab.lean](Slab.lean) proves extension, uniqueness, both information directions as equalities of records and the exact joining criterion, for abstract row equations. The coding of the microscopic stencil into the hypotheses and the probability statements are paper arguments.

## 2. Equipment, intervention and motion

For an observation at $(x,t)$ the central data needed lie within times $t\pm \operatorname{dist}(x,\{0,1\})$. Hence even the entire record in a region with

$$t-\operatorname{dist}(x,\{0,1\})>L$$

is independent of all central data through L under $U$. Those data can include an unbounded earlier history in a slab. The later region may have unlimited transverse extent, a growing population and incoming apparatus. In particular selecting observer formation by any positive-probability criterion on the earlier data cannot select different statistics here. The same holds for any reweighting of just the earlier data.

For any two laws absolutely continuous with respect to $U$, their restrictions to the displayed region approach one another in total variation as $L\to\infty$. Approximate each density in $L^1(U)$ by its conditional average on central letters through L. The averaged laws give exactly $U$ on the later region. The total variation errors are at most half the respective $L^1$ errors, which tend to zero by exhaustion. This applies to finite local changes of the reference preparation, including deterministic replacement of a fixed finite block, and to selection on positive-probability observer formation. A finite net gives uniformity over TV-compact families. Singular preparations or families with growing preparation extent can escape.

**Cost of retaining a bit.** Under a proposed joint law take a balanced label J and disjoint sets of central letters supporting binary reports $Y_i$ with errors $e_i\le1/2$. Relative to independent J and the uniform reference the cost in bits satisfies

$$
D_{\rm KL}(P_{J,\text{world}}\Vert P_J U)
\ \ge\ \sum_i I_P(J;Y_i)\ \ge\ \sum_i [1-H_2(e_i)] .
$$

Project onto the reports. They are independent under the reference law. Condition on J and use entropy subadditivity against the product reference, then binary decoding. For J determined by the world the left side is $1+D_{\rm KL}(P_{\rm world}\Vert U)$. Conditioning on formation of reference probability p costs $\log_2(1/p)$ in this last term. Spaced reports at a fixed local site cannot retain a fixed advantage at bounded cost as their count grows. A current slab needs a central window of radius $\max(a,b)$, with one additional earlier tick if lag is read. This bound measures information. It supplies no work or heat law. It is tight in the joint-law class for disjoint fair binary letters independently biased towards J conditional on J. Preparing such coordinates need not be a local operation on the original slices.

**Scope.** A closed apparatus obeying the same law is part of the world, including clocks and waste. A reference supplied across the cut is extra data. A sampling decision or position can itself encode J. An external operation setting a site after examining it changes the history law. Preparations changing the current and lag in a finite block with the rest independently uniform are covered. An observer's retained log spanning the gap can carry information lost by the late region alone. Comparing worlds under identical noise tests causal influence. It need not demonstrate discrimination against unknown noise.


## 3. When even an unknown destination cannot help

Now assume graph nearest-neighbor propagation on the infinite cubic lattice and the permutation conditions along at least two axes. One observation is an arbitrary function of the two slices at $0,-1$ in a graph ball of radius R. The other uses $t,t-1$ in a ball of radius S at any displacement z. Under $U$ these **whole blocks** are independent whenever

$$t>3(R+S)+2.$$

Indeed put $l=R+S$. At $\|z\|_1>t+l$ the initial dependency regions are disjoint. Otherwise one of the two axial displacements has magnitude at most $(t+l)/2$. Use central planes at coordinates 0 and 1 along that axis, centered on the earlier observation's first coordinate. The earlier block uses data only through R. The later block uses times at least $t-1-S-(t+l)/2>R$. This proves the assertion including nonlinear dynamics. In one spatial dimension there is a counterexample. With the ordinary modular sum-minus-past the field $u_i(t)-u_{i+1}(t-1)$ shifts one step without spreading.

**Location and renewal.** Suppose preparations differ only by tilting the earlier block and a physical output will announce an answer at an unknown later site. Each potential announcement, including its local eligibility, is a function of its later block alone. If such events are mutually exclusive under both preparations then every countable union of them has equal probability, by addition. This covers even random locations and times satisfying the bound, including no report. It does not cover a choice made by an older tracker, nor joint processing of several reports without a bounded final output. A later assembly that finishes inside one bounded physical output is covered, under unchanged autonomous dynamics. Any number of parts can enter its past. If the device or its output address tag grows, its support must be counted.

**Why the boundary matters.** Under the linear rule the earlier values on a finite patch of both slices are exactly recoverable by a joint measurement of a sufficiently large later region, by the local inverse. Recovering an edit also needs its baseline. Translating a uniform pair by a fixed perturbation leaves its law unchanged. This does not imply any individual site can report it. A return path can transport causal dependence without providing a decoder. For a prepared bit and otherwise uniform background the results are statements about actual joint probabilities.

## 4. Sharp moving-block theorem for the selected linear class

Take $q>1$, $\alpha$ a unit modulo q, $d\ge2$, and

$$u(t+1)=P u(t)-u(t-1),\qquad P=\alpha\sum_i (X_i+X_i^{-1})$$

in shift notation. The same block independence holds at **every displacement** already when

$$\boxed{t>R+S+1.}$$

It even suffices that **one** coordinate width of the two finite supports sums to less than $2(t-1)$. For the radius statement the cutoff cannot be improved uniformly. At the same center and $t=R+S+1$ the current letter at time R is determined from either block, by running forward R steps and backward S steps respectively. This uses a genuine nonconstant common random variable.

**Proof.** A failure of independence for uniform input means a nonzero common linear character of the two blocks. Indeed both marginals are uniform. The joint image of the initial variables is a subgroup. A proper subgroup has a nontrivial annihilator and uniform marginals force both parts to be nonzero. Equivalently some nonzero pair v of finite Laurent polynomials on the later block has $M^t v$ supported on the earlier block, for

$$M(a,b)=(Pa+b,-a).$$

This is the transpose action on labels, as in the published binary [LIFT calculation](../reconstruction/lift-914-20261128/REPORT.md). For composite q take a prime-power factor on which v survives, remove its common highest power of the prime, then reduce modulo that prime. This is legitimate for the equality of labels since all operations are linear. The reduction is nonzero and $M$ remains invertible. Coordinate widths cannot increase.

Over the resulting Laurent domain set $H=a^2+Pab+b^2$. It cannot vanish for a nonzero pair. If both components are nonzero, a zero would give a rational root of $r^2+Pr+1=0$. In lowest terms the denominator divides the squared numerator and must be a unit. The root is itself a unit by the equation. Laurent units are monomials times constants, so $-r-1/r$ has at most two terms. P has at least four. This works in characteristic two.

For $t\ge1$, $\det(v,M^t v)=-H S_{t-1}(P)$ with $S_0=1$, $S_1=P$ and $S_{k+1}=P S_k-S_{k-1}$ by the matrix recurrence. Its width along any axis is at least $2(t-1)$. Widths add under multiplication and $S_{t-1}$ has nonzero extreme terms of degrees $\pm(t-1)$ on that axis. The determinant's support lies in the sum of the two endpoint supports. Their combined widths give the opposite bound. This argument also bounds the spreading of finite perturbations by the same width test, conjugating M by the sign change of its second component. It neither asserts every interior site responds nor excludes spatially extended waves.

No such indefinite independence is asserted for a finite axial ring. On a sufficiently large torus each of the two-block tests above agrees with an infinite-lattice test. If the dependency balls meet, lift a shortest displacement. Periods larger than $4(t+R+S+1)$ suffice to avoid all other identifications. If they miss, use independence of the two input sets. This suffices for the finite-time conservation tests below.


## Evidence boundary

There is substantial prior work. [NoReturn.lean](../../../audits/foundations/bounds-20261225/lean/NoReturn.lean) in release 3.2.3 already proves separation results for a common region in the linear case. The considerations here include the entire half histories with exact overlap, nonlinear permutations, moving destinations, long tails and costs. An independent derivation of the diameter mechanism by the A investigator uses the released separation result. The B investigator obtains a related exact horizon and a cone test for the particular binary comparison. Overlap of arguments is not independent physical evidence.

For the scoped checks run `python3 -I -B aperture_check.py` and `lean -j1 -DwarningAsError=true Slab.lean` with Lean 4.33.0 in this directory. The finite checks are controls, the statistical statements use the paper proof, and the formal part ends with the deterministic joining theorem. This checkpoint awaits independent criticism.
