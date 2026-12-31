# Line 1C · Which external distinctions can a team register?

**Scope.** I give a world where every almost surely compatible pair of terminal demands on its public interface has zero infimum deficit. This excludes both a common necessary gap and a necessary gap for some such pair per world. The conclusion concerns one specified observer boundary. It does not cover arbitrary choices of subsystems as targets or irreversible earlier actions. I identify exactly how much observability the terminal result requires and prove a finite record bound even for unrestricted encoding.

## A recurrent law and a physical implementation

* Prepare two persistent arrays $X,R$ indexed from one, with independent fair product measure as an ensemble of initial conditions. $X$ is the specimen. $R$ is sealed through commitment. Programs and initialization are independent of the draw. In each trial a finite apparatus acquires information, commits its private record once, loses specimen contact, receives access to $R$, issues one public command, and undergoes scoring and reset. No replacement, new draw or rerun is available in the trial.
* The other degrees of freedom are initially known blanks, clock and shutter states, installed circuits, private wires, a public relay bank and sealed referee hardware. A response is a finite binary word driving relays. Omission or failure to certify scores zero for the affected test. The word, $X$ and $R$ are the only variable public facts available to terminal grading. The referee has one-way access, with no return signal before submission. Its initial routing may depend on the sealed request but cannot affect the apparatus. In particular no loading, radiation, elapsed time, apparatus inspection or reset debris supplies an extra channel. All physical agents answering the trial form the apparatus.
* A cell gives unchanged bits to any finite number of installed taps. A track to position $i$ takes $i$ delay elements. Separate parallel tracks are allowed without contention. Finite NAND networks, latches, delays and clocks update in unit ticks. Blanks and tracks come from an unbounded supply, with at least one component per cell, contact, delay, gate, relay and clock stage. Before preparation a finite installation program can place one component or connect one wire per instruction. Charge its instructions and clock to construction. Allow arbitrary finite adaptive control and cooperation. Exact logical switching and isolation are laws of this example. The relay bank is the only external actuator. There is no mechanism for moving an unbounded address into a finite device.
* For any finite set of coordinates, install taps before preparation and buffer each arrival up to a fixed phase boundary. Copy needed specimen bits through commitment. A finite truth table is executable with a conjunction of literals per row and a disjunction per output bit, built from binary NAND gates. Use a fixed maximum word length for that table with an explicit length field. Pad paths, budget latches and clock stages, and hold outputs through audit. Size can be exponential. The main comparison fixes the stages without a running-time cap. For each table a finite schedule suffices.
* After audit the law overwrites every variable register, relay, delay and clock to its initial condition. The arrays persist. The finite registering subsystem is proper and coupled. Its cycle recurs on the same arrays, with no fresh samples or retained answers. Installed programs cannot infer every binary history probe. A setup forcing the opposite of its own answer is impossible, and opposed mutual prediction settings have inconsistent answers. Ordinary external bits have neither pathology.

These assumptions make construction and the loss of access explicit. For instance, two arbitrary Boolean functions of finitely many specimen bits and a late request bit can drive two public switches. A finite referee latches the original bits, compares them again, and checks the prescribed switches. Both scores, each requiring preservation and one correct switch, attain one. Preservation is supplied by the tap law. There is no inference from embedding to such a tap.

## Exact observability condition for terminal tests

Allow a more general external preparation. Let $A_S,B_S$ be the two expected scores in $[0,1]$. Let $C$ be the algebra of events decidable by finite tables on available input bits. Assume every such table can be installed, with finite sets of its inputs jointly readable. Conversely all response decisions, conditional on independent seeds, must be measurable in $\sigma(C)$. Count every instrument and side channel when specifying the available bits. For a gradeable external event $E$, put

$$
d(E)=\inf_{F\in C} P(E\mathbin{\triangle}F).
$$

Consider binary tests with countably many common commands $y$. The preparation is exogenous. For each command the event that it passes both must be gradeable, meaning physically decidable by the referee under the fixed trial rules. Include a physical bit switch and allow the referee to use any gradeable event to check it. Require a common passing command for almost every preparation, even if that command depends on the preparation. Then the following statements are equivalent.

1. For every such test pair with separate suprema one, $\inf_S[(1-A_S)+(1-B_S)]=0$, using the same strategy $S$ for both scores.
2. Every gradeable event has $d(E)=0$.

**Sufficiency.** The sets at distance zero form a sigma algebra up to null sets. Complementation preserves error, finite unions add at most the component errors, and finite partial unions approximate countable unions in probability. Enumerate the commands. The first passing command defines a countable partition up to null sets. Keep enough parts to cover all but an arbitrarily small probability and approximate them by members of $C$. Use the first matching part, with a fixed fallback. The command is correct except on the omitted tail and approximation errors. Deficit is at most twice this failure probability.

**Necessity and size of the obstruction.** Set $b=1_E$ and let a single bit $y$ pass the first check when $b=1$ or $y=0$, and the second when $b=0$ or $y=1$. Constant zero and one respectively win separately. The sum of losses is exactly $[y\ne b]$. Its infimum is $d(E)$ by the same approximation argument for $\sigma(C)$. Independent mixtures cannot lower it. Omitting an answer cannot help. To make both checks restrictive on every trial, use one trit and acceptance sets $\{0,1\}$ and $\{b,2\}$. Replacing 2 by 0 never increases total loss, giving the same value. These are chosen audits with a compatible physical command on every input.

In the stated world every Borel event of the arrays is approximable, since finite cylinders generate the Borel sets. Physical grading is a separate condition. If every input has a joint success certified on a finite input cylinder, compactness gives a finite subcover and exact attainment. Given enumerable sound certificates one can search finite lists for such coverage by testing their union on the finitely many mentioned coordinates. For almost sure coverage with fair bits one can instead search up to any fixed probability tolerance using dyadic weights. Bare measurability gives existence without an algorithm for discovering the tables.

This equivalence locates a minimal failure in this test class. Hide one independent fair specimen coordinate from every instrument but allow a referee to check it. For $b$ equal to this bit XOR an independent public request, $d(E)=1/2$. All other coordinates, repeated sampling, precision and collaboration are useless. This gap requires an additional physical asymmetry. The equivalence presumes joint acquisition of finite observation sets. Destructive probes may violate that premise. Access to a noisy sensor that permits arbitrarily accurate recovery restores zero distance. If the admissible audits cannot use such switch tests, necessity need not hold.

## Earlier actions and independent readouts

Return to full access to the two arrays in their respective phases. For a variant with an externally frozen word $e$ at commitment that cannot influence $R$, let $L(x,r,e,y)$ be the sum of the two losses in $[0,2]$. With countable word alphabets and Borel sections the exact infimum is

$$
\mathbb E_X \inf_e \mathbb E_R \inf_y L(X,R,e,y).
$$

The early action has no information about $R$. Conditioning on independent seeds proves the lower bound. For sharpness restrict $e,y$ to increasing finite lists. For each fixed early action, bounded convergence gives the limiting integrated final loss. The finite-list minimum over early actions decreases to the stated infimum since every fixed action eventually appears. Apply bounded convergence again over $X$. For finite lists take first minimizing final decisions for each $e$ and first minimizing early decisions using the integrated losses. Approximate their finite partitions by input cylinders, using only $X$ for the early decision. Copy all relevant $X$ coordinates before closure. Excess expected loss is at most twice the probability of any decision error. This proves the formula with no running-time cap. With a singleton early alphabet the infimum vanishes whenever $\inf_y L=0$ almost surely. An implementation missing the prescribed commands with probability at most $p$ costs at most another $2p$ under unchanged inputs and scoring.

Lock the trit before the fair request bit $b$ is released. The three early settings give expected score sums $3/2,3/2,1$. Even perfect copying leaves deficit $1/2$. Late selection attains both. Filtering for successes with early zero gives conditional joint success one and yield one half. These actions are consistent on each path but have no joint causal solution before release. A second switch or a rewrite changes the experiment.

**Composition under deadlines.** For distinct outputs and scores ignoring the other output, run any two actual controllers simultaneously on private tracks with their own completion flags. In the stated world the marginal transcripts persist at common fixed deadlines if both fit separately. This directly gives joint supremal sum equal to the sum of separate suprema. More generally, suppose that for each separate controller pair and every positive tolerance there is one joint strategy matching both marginal transcript distributions to that tolerance in total variation. The same supremum equality follows. Each bounded score changes by at most its marginal distance. This requires no unknown specimen simulation.

A weaker condition is exact for finite public transcripts. Let $P,Q$ be closures of separately reachable transcript laws, and $M$ the closure of pairs of marginals reachable jointly. Retain omission symbols. Let $P_0,Q_0$ consist of laws with no omission and suppose both are nonempty. For all normalized scores on the respective finite transcripts with separate suprema one and omissions scoring zero, the largest possible infimum deficit is

$$
\max_{p\in P_0, q\in Q_0}\ \min_{(u,v)\in M}
\big[u(\operatorname{supp}(p)^c)+v(\operatorname{supp}(q)^c)\big].
$$

Compactness gives separate maximizing laws. Each score must equal one on the corresponding support, bounding its loss by the outside mass. Conversely support indicators achieve that bound as a pair of score functions. Only finitely many supports occur. The worst deficit is zero exactly when each $p,q$ above admits some $(u,v)\in M$ with both supports contained in the respective target supports. Matching probabilities is unnecessary. This equality requires all such support tests to be gradeable and admissible. For two disjoint reports about the same finite public facts, each support has a legal report at every fact of positive probability. If command conflicts invalidate a pair of tests, the unrestricted expression still gives an upper bound.

To see why the support condition is weaker, consider a different finite interface where the visible transcript on each channel is a freely set report bit and a random tag. After submission the two tags are drawn with a common bias chosen by the apparatus, either one quarter or three quarters. The bias setting is private. Every used report occurs with both tags. Any pair of target supports therefore permits choosing one constant report per channel with either bias. Yet separate tag means one quarter and three quarters cannot be approached simultaneously, since the two means always agree.

## Arbitrary finite records on the geometrically weighted tape

Take $J$ as the first one of $R$, so $P(J=j)=2^{-j}$ from one. Count the null all-zero sequence as failure. Require two relays showing $X_1$ and $X_J$, scored separately. A referee can prepare a sealed station at $J$ by drawing the equivalent geometric mixture, setting $J-1$ zeros then one in $R$, and supplying its independent fair tail. This costs order $J$ links for comparison at the selected address, finite almost surely without a uniform bound. No station information reaches the apparatus before release, and no score returns before submission. This charges a separate referee at the selected address. I do not assume that one fixed finite set of referee taps could grade every index.

Let $K$ count every distinguishable source record crossing closure, including cooperation, timing and residual paths. The decoder sees only this record and independent late data. Grant it the full index for lower bounds. The construction only needs a finite prefix of $R$. Condition first on independent shared seeds. For $M=2^m\le K\le2M$, the optimal second error is

$$
H(K)=\frac{3M-K}{4M^2}.
$$

**Finite theorem.** For $n\ge1$ and $1\le K\le 2^n$, choose the bracket with $m<n$. For a deterministic encoder into $K$ messages and decoder from messages to $n$ predicted bits, let $C$ sum integer XOR distances over all $2^n$ source words. Bit $j$ contributes $2^{n-j}$ for an error. The minimum satisfies

$$
2\cdot4^m(2C+2^n)=(3\cdot2^m-K)4^n.
$$

Use a binary tree of prediction prefixes. Each source takes its nearest leaf. At a branch with both bits available the matching branch wins because its remaining distances are below the leading penalty. Let $D=2C+2^n$. A leaf at remaining depth zero has $D=1$. At remaining depth $n+1$ a single child gives $2D_{child}+2\cdot4^n$, since half the words miss the first bit. Two children give the sum of their $D$ values.

For every tree of depth $n$ with $k$ leaves and every $m\ge0$ the supporting bound is
$3\cdot2^m\cdot4^n\le2\cdot4^mD+k\cdot4^n$.
At a leaf use $3\cdot2^m\le2\cdot4^m+1$. At $m=0$ substitute the child bounds at zero and use at least one leaf per child. For $m>0$ substitute bounds at $m-1$. With two children, add and multiply by four. With one child use $4^{m-1}\ge2^{m-1}$ for the extra penalty. Equality follows by taking every $m$-bit prefix, splitting $K-M$ of them once more and padding with zeros. This tree's cost is attainable by naming the matching leaf. Any decoder gives at most $K$ predictions, so no encoder improves the bound.

**Infinite experiment.** Conditional majority for each record and index is optimal even allowing extra late bits. For any initial $n$ coordinates a source-dependent randomized encoder cannot beat the nearest prediction on that prefix. This includes dependence on source bits after $n$. Thus the first $n$ weighted errors sum to at least $C_{min}/4^n=H(K)-2^{-n-1}$ whenever $2^n\ge K$. Let $n$ increase. The indicated split tree reads at most $m+1$ source bits, clears temporary registers on a fixed schedule, retains only a leaf label and guesses zero beyond that leaf. A prefix leaf of length $d$ occurs with probability $2^{-d}$ and leaves conditional error $2^{-d-1}$. With $s=K-M$ there are $M-s$ leaves of length $m$ and $2s$ of length $m+1$. Summing gives $H(K)$. No index counter is needed beyond that finite prefix. This proves equality.

* For $K\ge2$ the first bit is also known exactly. The minimum joint deficit then equals $H(K)$. For one record both minimum errors are one half. With $2^m$ records, prefix copying gives second error $2^{-m-1}$. Answering only covered requests gives conditional accuracy one at yield $1-2^{-m}$ for $m>0$. The first score attains one and the second approaches one without attainment over finite closed records. The joint infimum is zero.
* A menu through $n$ has second error $(H(K)-2^{-n-1})/(1-2^{-n})$ up to $K=2^n$, then zero. This uses the conditional menu distribution. Reopening a fully retained prefix adds no information. Reopening a longer prefix improves the corresponding finite coverage. If the sealed station returns $X_J$ on demand, one extra bit gives exact second success almost surely, charged to the indexed route and unbounded possible delay. Keep the first bit for the other relay. Neither a reset nor reusing captured data adds source information. More precision helps only if it increases distinguishable records or changes access.

## Checks and limits

Run `lean -j1 Tape.lean` with Lean 4.33 and `python3 -I -B verify.py > verify.txt`. The final Lean theorem `GeometricTape.optimal_risk` gives both a minimizing encoder and decoder and the exact integer identity against every deterministic pair in the finite range. The proof covers unrestricted maps through `Fin k`, including duplicate predictions. The code prints the axioms used. Only the standard `propext`, `Classical.choice` and `Quot.sound` occur. Probability, reduction of randomized strategies, the infinite limit, observability, physical realization and transcript claims remain paper arguments.

The independent computations enumerate every nonempty prediction set for four source bits, all binary score pairs with a binary early decision, request and response, selected finite transcript laws across every nonempty relation on three choices per side, and every four-point observation partition with the trit check for all events under weights 1 through 4. No discrepancy appeared.

**Adjustments.** Simple duplication failed on a common output. The event criterion needs finite observation sets to be jointly available and support tests need admissible public transcripts. Pathwise selection failed with an early latch. The finite coding proof now covers arbitrary maps directly. Early Lean checks failed on arithmetic over extensionally identical functions, incorrect library names and dependent list rewrites. Arithmetic normalization, corrected declarations and explicit unfolding fixed those checks. Confidence is high in the conditional bounds. No physical mechanism forcing the assumed channels or their failure follows here.

My only inputs were the supplied briefs, protocol and my first return. This phase ran from 21:39 UTC through the 21:49 UTC checks, with a conservative estimate of 35 local CPU seconds including retries.
