# Can one microscopic world sustain an observer?

**Decision record · WP-2 · [#2096](https://github.com/amaybaum/incompleteness/issues/2096) · [draft #2097](https://github.com/amaybaum/incompleteness/pull/2097) · [#1973](https://github.com/amaybaum/incompleteness/issues/1973) M1–M5**

## Answer for the owner

**We found a classical world that uses a traveling wave to run a measurement, and a reason to doubt that the reference rule alone supplies the world we need.** In the constructed world an apparatus forms from raw tokens, compares messages, writes the bit it received, reads it back and clears its register. One law runs the whole process. Its initial material already contains a plane of equipment, synchronized motion, blank storage and the wave. The discarded information travels away. The outgoing gas still carries the bit. Building and timing a second detector to intercept it remains open.

In the published binary model, a prepared signal can be copied to every point along six rays. Yet on the infinite lattice with two independent slices of independent uniform letters, **two fixed bounded windows become exactly independent after a calculable delay**, even at arbitrary relative displacement. Both statements are true. The first fixes the surroundings. The second asks whether a reader ignorant of them can tell which bit was sent. An experiment that changes a bit and replays the same background answers a third question about causal influence.

There is a stronger obstacle, even for correlated stationary material. In the infinite reference lattice in two or more dimensions, apply the same translated reading of both microscopic slices at every site and tick. Under space-time stationarity, every exact normalized wave reading with finite mean square is determined almost surely by both slices beyond any distant coordinate plane, on either side. This requires the whole corresponding half-space. If those distant regions contain no shared information of this kind, there is no varying exact wave to measure. Changing the preparation can evade this restriction. A finite observation period or a merely approximate wave is another question.

**No example here derives quantum measurement from sustained observation.** When quantum subsystems and channels are supplied, explicit charge and entropy tests can make the least disturbing measurement compulsory in a well-defined case. The same tests fail to decide the important two-bit parity example with ordinary additive one-body charges.

**Recommendation.** Test a minimal generalization with a physical store of internal or binding energy. Keep the published law and a separately chosen transport law as controls. Require the material, incoming signals, detector and waste paths to be parts of the world being tested. This recommends a comparison. Decisions on adoption and integration remain open.

## How to read the evidence

The [starting points](README.md) are conditional. The [comparison log](PROCESS.md) distinguishes the five independent attempts from the later combined work. The [review ledger](REVIEW.md) and [corrections](CORRECTIONS.md) control any difference in scope. Mathematical tests that range over *all* readers give upper bounds on physical access. A positive answer for such a test still needs an implementation.

| Result | Strongest supported classification | Evidence |
|---|---|---|
| Exact normalized waves, remote prediction, cutoff | General mathematical obstructions under different explicit hypotheses | Independently examined proofs, finite controls, partial Lean |
| Axial broadcast, crossing train readouts | Level 2 existence, with a sharp preparation cost for the broadcast | Independent proofs and computations. Physical construction of crossing reader open |
| One wave supplying a comparator | Level 3 autonomous operation on a designed preparation | Local table, trajectories, paper argument and Lean components |
| Fresh supply from correlated material | Level 3 for the native process. Level 7 for the entropy minimum **within that calibrated task** | Independent proofs and discrete controls |
| Expansion of scalar pulses and collision deadline | Conditional impossibility in specified families | Independent proofs, kinetic invariant and inequalities in Lean |
| Small contact material | Level 3 for a memory with continuing arrivals and return effects | Independent algebra and finite checks. Supplied substrate |
| Cycling quantum meter | Level 7 conditional forcing among compatible finite quantum processes. Level 2 examples within that framework | Independent proofs and controls. No microscopic derivation or Lean proof |
| Full conjunction from the surviving foundations | Unresolved | No level 4 natural origin, level 5 robustness, level 6 universality or level 7 necessity established for the conjunction |

## A. Speed, waves and memory

Write A for the sum over the $2d$ spatial neighbors and T for one tick. [A](A/FIRST.md) and [D](D/FIRST.md) audit Main §§3.2 and 4.5, SM §§4.1–4.2 and the relevant verification records. Fixed iteration and a finite visible part of a larger world leave the following choices open.

| Description | Mathematical content | What it licenses |
|---|---|---|
| Second-order local model | $x_{t+1}=F(\text{neighbors})-x_{t-1}$ | A replayable inverse on pairs. This is a property of the model |
| Scalar modular specialization | $F=\alpha A\bmod q$, especially $q=2,\alpha=1$ | A straight edge perturbation travels one step per tick for unit coupling |
| Real lattice observable | $d(T+T^{-1})Y=AY$ | $\cos\omega=d^{-1}\sum_j\cos k_j$. Low-frequency speed $1/\sqrt d$ for equal meshes |
| Rounded representative dynamics in three dimensions | Replace F by $\lfloor(s+1)/3\rfloor$ at integer neighbor sum s, reduce after subtracting lag | A different, nonlinear finite update with a built-in normalization |
| Continuum comparison | $u_{tt}=\Delta u/d$ | A scaling claim requiring a family, convergence and calibration |

The common light cone of local dependencies does not calibrate a physical clock. A real lift of the unnormalized unit sum even has a growing uniform mode for $d>1$. With rounding, unrestricted centered input slices of magnitude at most 304 stay inside the signed range through 14 ticks at $q=65{,}536$. The bound is $2848477975/177147<32768$. The continuum construction in A §4 needs increasing precision and prepared data. Modular inversion of three does not implement division of arbitrary real representatives.

### Three separate restrictions

**1. Geometry of exact readings.** On all integer space and time, suppose the real or complex scalar has a finite range and satisfies the real stencil exactly. Independently of what generates it, [RIGIDITY](RIGIDITY.md) gives
$$
Y(t,x)=B(t,x)+\sum_{\sigma\in\{-1,1\}^d} f_\sigma(t+\sigma\cdot x),
\quad T^{12}B=B.
$$
The terms can be bounded. Twelve is optimal as a common period. A uniform low-frequency family cannot have arbitrary directions. Integerize the finitely generated additive group of values, dilate the annihilating equation by large primes, group equal powers using a Vandermonde matrix, and average the remaining roots of unity. Outside the signed diagonals only temporal orders 3, 4 and 6 can remain. Polynomial ideal membership, boundedness and shift averages then give the decomposition. The proof does not demand finitely many values **per summand**.

The separate spatial identity in A §1 fixes a slice from eight consecutive complete coordinate planes for $d\ge2$. Even for a changing finite alphabet at each mesh, a distributional limit of globally exact fields obeys $u_{tt}=u_{x_jx_j}$ for **each** j. Small defects involve an extra hypothesis on alphabet size and the strength of convergence. A weak averaged test can miss rapid oscillation. A finite cube has a different, fully proved integer criterion in [WaveRigidity.lean](WaveRigidity.lean). Its converse allows unrestricted letters at the other times.

**2. Information at infinity.** [REMOTE](REMOTE.md) assumes a space-time stationary law on an infinite finite-alphabet lattice, $d\ge2$, reversible through the lag and separately bijective in both neighbors on the tested axis. No independent-site hypothesis is needed. Apply the same translated measurement rule across space and time. Let H be both slices beyond an arbitrary coordinate plane on the permutive axis and $P_H$ conditional expectation. With $W_\pm=X_e^tT^{\pm t}$,
$$
\|(1-P_H)f\|_2^2\le\sum_\pm\|(1-P_H)W_\pm f\|_2^2 .
$$
A boundary letter remains a permutation of itself given the interior on the oblique ray. Entropy equality makes the two additional pieces of information orthogonal after conditioning. Exact normalized waves travel spectrally at group speed at most $1/\sqrt d<1$. The two translated queries therefore become predictable inside H by approximation, including the endpoint frequencies. The inequality leaves zero error for the original wave. The whole coordinate-generated wave information is in each such half-space modulo null sets and has zero spatial entropy density. A trivial remote tail forces constants. Infinite prediction is an information statement. It does not place a device at infinity.

**3. Uniform material.** Start with two fully independent uniform slices. On the infinite nearest-neighbor lattice assume a homogeneous rule separately bijective in the lag and both neighbors on each of two axes. For graph balls of radii R and S, the full two-slice observations are independent at *every* relative displacement for
$$
t\ge R+S+2.
$$
This is sharp. [APERTURE](APERTURE.md) uses spatial reconstruction and [NONLINEAR](NONLINEAR.md) follows every surviving product character through a nonlinear update. Extreme inputs cannot all cancel. Joint logs over a large space-time region are outside this two-snapshot claim.

**Cost to a renewing reader.** The exact slab calculation in [APERTURE §2](APERTURE.md#2-equipment-intervention-and-motion) goes beyond two snapshots. Even an arbitrarily long earlier history becomes independent of the whole sufficiently late record in a fixed slab under the reference law. For a balanced historical bit J and reports supported on disjoint central input sets, with errors $e_i\le 1/2$, any proposed preparation P pays
$$
\sum_i[1-H_2(e_i)]\le D_{\rm KL}(P_{J,\mathrm{world}}\Vert P_J U)
$$
in bits relative to the independent uniform reference U. Reports are independent under the reference. Condition on J and apply entropy subadditivity and the binary decoding bound. Selecting formation by conditioning on a reference event of probability p costs $\log_2(1/p)$ in the world term. If J is determined by the world, the joint cost is one bit more. Thus fixed positive-probability selection cannot supply infinitely many such reports of fixed advantage. Overlapping records, supplied reference paths and singular preparations require separate tests. This is an information bound without a work or heat conversion.

By summing covariances, a real finite-range density conserved in total for every input on all sufficiently large tori has constant total. Uniform counting here tests a universal identity, regardless of the intended physical ensemble. For a centered radius-R stationary reading Z of nonzero variance, [COSTS](COSTS.md) gives the sharp relative drift floor $2\sin[\pi/(2(2R+3))]$. The optimal order of the normalized wave defect is $(R+1)^{-2}$. Smoothing can make a local residual small while the signal loses temporal correlation. Modular charges, sector-specific energy and nonlocal laws remain distinct possibilities.

### Positive controls inside the original rule

[BEAMS](BEAMS.md) superposes eight independent, full-support Bernoulli bit trains by XOR in the three-dimensional binary rule. A radius-three ball on two slices is necessary and sufficient for a nonconstant exact scalar wave statistic. The filter isolates a direction through the parity of indices $s,s+2,s+4,s+6$. Even one fair profile hides the raw parity from all finite such statistics. With access to the entire field an exact wave with perfect parity recovery exists precisely for at most one fair profile. The ensemble needs only order L bits for a cube of side L. Feeding an actual wave reader or constructing the correlations is additional physics.

For isolated source slots $(p,c)$ on a quiet binary background the current at distance $k>0$ along a signed axis alternates $c,p$ from arrival. Reflection cancels transverse terms. For m distinct axial holders at that distance to decode the whole pair at each tick from $k+1$ through T, the largest common fraction of uniform rest data with holders initially blank is $2^{-m(T-k+1)}$. Distinct fresh extreme inputs control each required sample by a triangular permutation. Each two-slot holder must separate four possible pairs with four outputs. Fixing the zero-target history then attains the bound with a clock. Indefinite copying and its negligible prevalence are compatible.

## B. Who can recover the past?

In the native lagged lattice, give the analyst the entire initial pair-ball feeding an apex. Assume independent uniform current letters independent of all lags, with the force separately bijective in every neighbor. The apex pair suffices for the joint strict expanding future of both slots. Each new shell has independent extreme pivots, triangular in a suitable order even after earlier inside writes. For binary data this gives two predictive bits when both slots have full independent support. Bias p in the current gives a witness gap $|1-2p|^{2d-1}$ at one neighbor. These are statements about an ensemble. The stronger observer with a correlated exterior log was never covered.

The earlier [four-bit question](B/FIRST.md) concerns a different, directed two-square world. At formation the three image bits and the kernel selector fix the law of the passive **strict future** under the calibrated input law. A device assembled afterward solely from those records and fresh independent resources has the same conditional law for two matching preparations. This follows by composing a common stochastic operation with equal laws. Future interventions need the corresponding conditional supply and closure hypotheses.

| Reader | What changes |
|---|---|
| Analyst of the present | Can already see a fifth phase. This changes the time of the cut |
| Pre-positioned detector | A single exterior phase preview separates a pair even matching the fifth bit. Its correlation with the later record is decisive |
| Later apparatus built inside the passive record | Cannot improve on access to the whole record. A new exterior connection or write is an additional resource |
| Repeated two-flank comparison | Uses a reference path and synchronization. The component it recovers belongs to the original four bits. It was hidden from one flank |
| Indefinitely renewing reader | Needs the future supply and a route for displaced records. Longer operation does not create another preparation of one past event |

**There is no same-premise counterexample to the four-bit theorem here.** Nor is there a native demonstration of the full comparator being manufactured from the two squares alone.

### A single working world

[JOINT](JOINT.md) and [B §4](B/FIRST.md) combine a cubic local collision and displacement permutation P with the two-slot update $X_{t+1}=PX_t\oplus P^{-1}X_t\oplus X_{t-1}$. On the prepared graph $X_{-1}=P^{-1}X_0$ this evolves as P. A shuttle supplies the clock. Roles form by a local handshake with probability $1/32$ per candidate center on the prepared plane. A gas bit $b(t-x+y-z)$ is a genuine normalized real wave. A separate bit of disagreement between slices streams exactly, giving a conserved integer count even outside that prepared graph. This charge measures only the carrier.

At a selector change the physical receiver compares two masked packets with a delayed reference. In binary arithmetic it obtains
$$
v_i+v_{i-1}+a_{i-1}=(R_i+R_{i-1})H=H .
$$
It sends $H+c$ to write the passing wave bit c into memory. A second exchange recovers c and clears it. First change N has $\Pr(N>n)=2^{-n}$, so each read takes $2(N+6)$ ticks. A complete cycle averages 32 ticks and uses an average of 24 passing carrier slots **per read**, excluding idle slots. On an infinite prepared supply these cycles recur almost surely. Finite tori test short paths and eventually return expelled material. Two finite command paths checked 511,488 updates but disclosed the later bit early by wraparound. In the longer [paired test](JOINT.md#5-review-correction-and-stronger-paired-test), the two runs agree on the whole 12,936 site-times of R's cone through tick 13 and differ at R only by c at tick 14. The initial edit changes 1,800 sites per slice, 3,600 distinct sites in the pair.

The correlated wave needed for this result also puts H at R a clock action earlier and sends copies of c past other sites. The mask calculation still works. The independent-background secrecy calculation does not transfer. Even on the infinite preparation, selecting another formed triple nearby can raise the first command-bit probability from one half to three quarters. Fairness is conditional on a fixed candidate and its own formation. In both preparations an expelled gas bit and discarded working data offer separate routes to the command. Local clearing is established on the sector. No permanent protection against arbitrarily placed readers, energy budget for the whole device, fault tolerance or origin of the sector is established.

## C. What makes a supply fresh?

[The correlated source](C/FIRST.md) uses four independent seed bits per site and two shared with the preceding site. No letter is initially formed. Composition produces a formed site with probability $5/16$ at tick one and eventually with probability one. Selection biases the surrounding history. A law already stationary **in time** cannot support positive new formation probability for an absorbing indicator. Spatial stationarity is compatible with it.

Six independent bits enter the calibrated cone per tick, two from one side and four from the other. For a stationary source at a fixed site with formation time T, the next m right outputs after formation are determined by the old interval and m fresh sites. Thus $H(X_{1:m})\ge4m\Pr(T\le t)$ at each cut t. Let t grow. Four bits per spatial site are necessary and the one-dependent source attains this, because its m-site entropy is $4m+2$. A deterministic closed reservoir of B uncertain bits cannot supply that joint record beyond $B/6$ ticks. This counts randomness available to the experiment. A supply of blank writable slots is a separate resource.

Three results show why neither a small correlation nor a large entropy rate settles historical accessibility.

* In the one-square phase model, conditional on first-tick formation, fully supported stationary phases ergodic under all dyadic shifts give equal or mutually singular strict site futures at equal current. The recurrence aligns prefixes by a periodic XOR mask. A disagreement between the aligned ergodic laws can be resolved by long-run frequencies. Except for fair independent phases, worst-case predictive descriptions require at least $n-O(1)$ extra bits at age n. Ordinary ergodicity alone permits intermediate errors. This is a property of whole records, with no claim that a finite observer computes every distinguishing test.
* An arbitrarily small nonzero symmetric Markov bias can lead to perfect long-run separation. One noisy preview can instead have a bounded, non-growing effect. In the hidden lag model with fixed positive noise and signal, square summability of the lag tails separates uniform nonperfect discrimination from a supremum of one over increasing cut ages. At any one fixed cut the noisy laws still overlap.
* At two flanks the complete m-packet variation for the specified component pair is $1-\Pr(R_0=\cdots=R_{m-1})$. With fair independent selectors it is $1-2^{1-m}$. A frozen selector defeats recovery despite fresh phases. Heavy-tailed stationary runs can give almost sure recovery and infinite mean waiting time.

The missing resource in a reconstruction can therefore be one preview, a continuing correlation, a clock or a return path. They are experimentally different. The negative control corrected in [CORRECTIONS](CORRECTIONS.md) shows why an arbitrary intervention on a mathematical multiplier is stronger than intervention at a physically reachable cut.

## D. What selects a microscopic law?

[D's choices](D/CHOICES.md) precede its scoring. The ternary and apparatus designs are subsequent constructions. A symmetry argument selects an equal neighbor coefficient only after stipulating the scalar group, linearity, geometry and time form. The origin and representation of the initial resource remain extra conditions.

**Expansion versus confinement.** In $d\ge2$ on a quiet infinite lattice, suppose a singleton nonzero input to any one neighbor of F always produces a nonzero output. For every finite nonzero pair the convex hull of occupied sites, divided by t, tends to the unit graph ball. Along generic directions an extremum eventually travels outward at the fastest step or recedes at that speed. Continuity and connectedness of the sphere force the outward sign. Positive upper Banach density of times with bounded count would then give a moving-frame invariant distribution charging a countable family of finite anchored states, hence a repeating finite state. The growing width forbids this. Thus no conserved finite energy bounding that count exists. If every singleton instead gives zero, the original box confines the pair. These alternatives exhaust binary isotropic forces with quiet vacuum. They do not exclude records in an expanding disturbance or structures on an active background.

**What escapes.** A ternary isotropic rule has a mixed singleton response. One nonzero input value activates the force and the other does not. This permits an isolated moving cross and interactions in the constructed example. Its impulse can still grow. One dimension admits a binary OR example and directional laws can evade the binary dichotomy. In the separately chosen single-occupancy signed-axis gas, number, momentum and cubic symmetry allow only two three-dimensional scatterers, including identity. The other computes a conditional conjunction.

For a finite packet in open space, point collisions conserving number, momentum and squared speeds followed by free flight preserve $K_t=\sum|x-tv|^2$. At one location the expansion contains only those three conserved totals. For velocities u,v meeting at tick t,
$$
t^2|u-v|^2\le 2K_0.
$$
Distinct cubic unit directions give $t^2\le K_0$. Hence repeated active scattering from a finite packet eventually ends. A reservoir, external forces, binding, boundaries or more internal degrees of freedom can invalidate that argument. [Kinetic.lean](Kinetic.lean) certifies the invariant and the two inequalities.

**A simpler autonomous material.** [BINDING](BINDING.md) uses two moving colors and an initially unbound substrate. With independent lane occupancies the double-contact rate is $\lambda=p_+p_-$. For $\lambda>0$ a fixed site binds almost surely. A first encounter records parity, later ones toggle memory on disagreement, and outgoing colors carry an effect back. Particle count propagates exactly as a one-dimensional wave. Given the encounter clock the established memory receives $\lambda$ fresh bits per tick under the fair color law. The variation in the memory alone after h new ticks is $(1-\lambda)^h$. Observing outgoing colors as well can recover the old bit perfectly. A first irreversible capture can discard information, although previously copied bits can survive. This construction supplies the color coupling and substrate and does not explain their origin.


## E. Does reuse select the measurement?

[E](E/FIRST.md) distinguishes positive linearity on a state cone, positivity on physical extensions, complete positivity (CP), the preserving probes, and actual reach of gates. If forgotten mixtures can be substituted in all relevant tests, unnormalized branch predictions are affine. Positivity extends to the covered cone. An available full-Schmidt-rank pure link with the right tensor slices and positive joint output is already a CP-equivalent test for a fixed map. The existence of that link and the substitution rule need physical justification. Even a CP repeatable instrument leaves latitude within a degenerate sector.

Take the plus Bell state $\Phi^+=(|00\rangle+|11\rangle)/\sqrt2$, as obtained in the even branch from $|++\rangle$ by direct parity measurement. All three mechanisms report parity sharply and can repeat it. A subsequent $X\otimes X$ test separates them.

| Mechanism | Probability of positive product | Extra resource or change |
|---|---:|---|
| Shared parity pointer | 1 | Coherence within the answer retained |
| Resolve both bits then forget which string | 1/2 | Another record can distinguish the strings |
| Parity followed by a phase flip on one bit | 0 | Reversible within-sector action. No extra string record needed |

The relative phase matters. For the minus Bell state the first and last probabilities exchange places. Here absence of additional accessible distinctions and reusable reversible gates do not exclude a phase. Mere symmetry of the reduced law can even allow replacement by a maximally mixed sector. Renewing a private marginal need not remove its correlations with the next wire.

### A conditional necessity result

Fix the same finite causal CP device for n slots, initially in product with the entire tester, with classical labels and released outputs. The [meter argument](METER.md) allows private memory. In one experiment pass independent maximally mixed inputs, require the released systems **jointly** maximally mixed and require all labels to agree with sharp rereads. On separate runs for each dimensionless charge $A_j$, pass product inputs proportional to $(e^{A_j})^{\otimes n}$. Require no decrease of the corresponding total system charge. This last inequality needs an actual flux account if inferred physically. A closed entropy account and private return can support the uniformity test with label agreement.

For compatible charges and feasible tests the condition forcing the whole selective Lüders process is precisely
$$
\{A_j\}'=\operatorname{span}_{\mathbb C}\{P_b\}.
$$
Here the prime means all matrices commuting with every tested charge. With additional exact calibration of all input effects the converse uses the commutant of the charges **and** the sector projectors.

Uniformity makes the released channel unital. Entropy monotonicity and the charge inequalities then force every tested product equilibrium state to be fixed. Causality transfers these identities to every prefix. The corresponding Kraus operators commute with each prefix total. Subtraction between prefixes enforces each separate slot's charges. The displayed condition reduces the operators to scalar weights on sector words, with the correct word required by the labels. A commuting unitary outside the specified span followed by recording defeats the test when the condition fails. Without causality even a delayed swap can pass common-input tests. Finite-error bounds concern unconditional adaptive predictions. An arbitrarily long sequence of rare discrepancies is not certified by fixed tolerance.

Two nonparallel components of total spin have the required commutant for singlet versus triplet. In contrast, a one-body sum commuting with two-bit parity has both local terms diagonal by partial trace. All string phases survive. More powerful encoded charges could remove this latitude, at the cost of assuming the relevant physical structure. The charges and physical instruments here are **independent inputs**, with no derivation from the lattice results above.

## Dependency map

| Link | Standing in this investigation | What would close the gap |
|---|---|---|
| Iteration and a proper finite visible part → unique rule | Underdetermined. Locality, homogeneity, lattice, alphabet, force, initialization and time convention are added | An independently supported selection argument or a discriminating experiment |
| Selected scalar update → exact real waves | Conditional on special readings and ensembles. Generic direction freedom contradicted for finite exact readings | A physically built approximation at several scales and measured error and speed |
| Formation → sustained renewal | Established in specific models with incoming supplies. Formation can bias the prior | Derive the supply and its conditional law from the same dynamics and prehistory |
| Renewal → continuing evidence about a chosen event | False in the selector model | Specify the channel and a way to keep or reconstruct a usable reference |
| Finite description → sufficiency under enlargement | True at named causal cuts with conditional input guarantees. False under an added preview | Prove the cut survives every apparatus constructible from the same preparation |
| Local dynamics → positive energy controlling particles | Excluded for the expanding class under the stated bounds. Exact carrier counts exist elsewhere | Account for interactions, binding energy, entropy flux and nontrivial steady states |
| Preserved information → quantum update | Proved under stated quantum wires, causal tests and charge algebra only | Derive physical composites, probe manufacture, charge action, reachability and reuse |
| All capabilities together | Open | No existing construction passes every row on one preparation |

**The common lesson is operational.** A laboratory boundary predicts the future when the law of all new arrivals, conditional on the records already available, and the response to them can be computed from the retained description. Repeating this step supplies predictions for every allowed finite adaptive protocol and hence its generated record law. This suffices under closure including the apparatus. It is not an explanation of why that closure holds. The investigations above exhibit mechanisms enforcing parts of it and small resources defeating others. Agreement between two ways of expressing closure supplies no independent evidence of physical necessity.

## Strategic decision and ranked next tests

| Same criterion | Retain the published rule | Generalize the rule | Reselect from physical requirements |
|---|---|---|---|
| Propagation and speed | Exact causal edge, prepared rays and signed planes. No general acoustic readout | Working wave port, directional and supplied. Ternary motion | Ballistic transport possible. Need an emergent wave and common measured speed |
| Energy and bounded structures | Strong unrestricted obstructions, sector charges open | Identify a small interaction storing and releasing energy. Wall count is partial | Number and momentum natural for a gas. Finite point packets disperse |
| Formation and renewal | Prepared records. Generic local memory fails under uniform material | Complete engineered cycle, with supplied phase and blanks | Simple contact activation possible. Sustainable repair and finite-resource closure open |
| Access and stability | Sharp shields under declared ensembles. Biased and preview attacks | Waste and wave previews expose information. Sensitivity off the invariant graph | Conditional losses possible. Need matched construction and return tests |
| Measurement | No quantum selection | No quantum selection | No quantum selection from conservation alone |
| Additional burden | Explain persistent correlations, effective field, energy and reader | Justify added couplings, preparations and repair independently | Justify selection criteria before scoring, avoid tuning to a desired observer |

1. **Generalize experimentally first.** Preselect a small local family with one binding or internal energy variable and an independently stated conservation law. Compare a localized carrier, finite impact, bound interaction and repeated repair on the same background. Track every escaping copy and every change in energy. Insist that a detector formed later actually use a crossing signal. Include the unmodified law and a separately selected gas as controls.
2. **Try to retain the scalar law under a stronger physical test.** Generate structured inputs from earlier dynamics rather than supplying infinite planes. Measure the joint scaling of aperture, preparation cost, lag correlation, energy and residual. Try to preserve a direction away from the signed diagonals. The exact theorems specify which approximation must change.
3. **Reselect independently in parallel if resources allow.** Fix families by local symmetry, flux and a measurable stability requirement before looking for readers. Compare reversible and dissipative couplings under identical material budgets, clocks, removal of waste, construction delays, defects and renewal. A failure of one selected rule cannot retire a foundation.
4. **Require a real bridge to quantum preservation.** Exhibit charge exchange, independent equilibrium preparations, noncommuting probes, classical records and an identified composite in the same world. Test parity phases, delayed exchanges and retained copies. Until this is done the meter theorem remains a conditional target.

No option meets the whole objective today. This is bounded model research for owner review. It supplies neither an empirical law nor grounds for changing a posit.
