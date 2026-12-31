# A conditional law of measuring while preserving

**Question.** Can a calibration on individual contacts, made without knowing how large a machine will be built, settle whether the machine can read one ordinary fact and preserve its source? The answer below concerns a specified class. No logical conflict is built into the two desired outcomes.

## The experiment and what is assumed

One specimen has an initially fair stable sign X. Its sign, the apparatus's initial data and any fresh private random supply are mutually independent. This includes all earlier correlation accessible to the team. If the apparatus has a hint, one must model it as a contact and check the hypothesis there too. A record is graded for agreement with X. A separate custody test grades return of the original specimen with that sign and its original intact seal. The mark is on the specimen. This is an external task of preservation, not merely making observers believe a repair succeeded. A terminal verifier can inspect the seal and sign after the guess is locked. A destructive test can read the sign perfectly, while leaving the specimen alone returns it intact. A and B are **unconditional** probabilities of a correct record and successful preservation, respectively, on the same experiment. Both can happen together. Write E = 1−A and D = 1−B. We lower bound E+D, allowing the machine a perfect guess on every damage event and a free answer instead of an abstention. Both relaxations favor the machine.

The extra physics is a one-way change in the specimen: once damaged, restoration of this item is impossible. Equipment can be reused, including all the discarded material it can reach. Every possible path from the specimen to every collaborator must be covered by the contact law. Observers can choose any finite apparatus and any finite adaptive decision tree. Internal clocks, settings, absence, arrival times, private coins, side channels, hidden variables that later become readable and retained waste need inclusion or a proof of sufficiency of the transcript. In the abstract statement we require only that this enlarged process admit the conditional description below. Fix the machine's initially independent randomness or include it as a free independent step. Any dependence on the sign in initial materials must itself be accounted for.

All outputs at a contact before damage, including changes usable by future controllers, are represented by a finite label i on survival. At an intact history and selected action, let a_i² and b_i² be the probabilities of survival **and** label i given the two signs. They are subprobabilities. Take the nonnegative roots. Write h₊ and h₋ for the two failure probabilities. Use a terminal action for physical release. A controller can have an arbitrary number of steps. A random finite stopping time is addressed below. The conditional laws at zero-probability histories for one sign may be extended, or the corresponding pure node may terminate with a perfect answer, which can only help.

## The local quantity

Define

$$
r=1-\sum_i a_i b_i,\qquad h_*=\max(h_+,h_-).
$$

r is the lost affinity when damaged outcomes are separated perfectly. It is computed from the two distributions of **one** instrument at the current history. It is not a bound on a controller's eventual scores. It counts information in survival and record together. A passive informative read with zero hazard violates every finite ratio. A hypothesis r ≤ t h_* has to hold on every reachable intact history, including after reusing the same material and conditioning on the strongest available records. Marginal calibration on fresh machines alone is insufficient.


## Sharp bound for equal hazards

Assume h₊ = h₋ = h at each node and r ≤ t h for a common t ≥ 1. Then

$$
\boxed{A+B\le 2-\frac1{t+1}}.
$$

No common value of h, independence of successive readings or fixed decision schedule is needed. At an intact node write x² and y² for its path probabilities conditional on the two signs. At a leaf x²+y² is twice its trial mass. The geometric mean xy starts at one. On branching, its sum over intact children drops by xy r, at most t h(x²+y²)/2. Summing the drops and using disjoint first damage events gives

$$
\sum_{\rm intact\ leaves} xy\ge 1-tD .
$$

For an intact leaf declaring the first sign,

$$
2txy\le x^2+t^2y^2=(x^2+y^2)+(t^2-1)y^2
$$

by a square. Interchange signs for the other declaration and sum. The intact mass totals 1−D, and intact errors are at most E. Consequently

$$
t(1-tD)\le 1-D+(t^2-1)E.
$$

Rearranging gives the bound when t > 1. A law with t = 1 also satisfies every larger t, so take a limit. For almost surely finite stopping truncate and give a guess at the cut. The probability of the changed subtrees tends to zero. If perpetual nonrelease loses both scores, an optimistic guess and return at truncation can only improve such paths. Finite prefixes still need well-defined contact laws. A separate output at infinite time is outside the model.

**Sharpness over the class.** For any t ≥ 1, take a symmetric contact with the following unconditional chances, conditional on the true sign.

| Event | Probability |
|---|---|
| Intact, correct | t/(t+1) |
| Intact, wrong | 1/[t(t+1)] |
| Broken, correct | (t−1)/[t(t+1)] |

The affinity of intact labels is 2/(t+1), so the one-step hypothesis holds at equality. One use attains the bound. Include release and a destructive assay as separate options. At t=2 a six-way selector gives four intact correct, one intact wrong and one broken correct. The same trial earns both points on four starts out of six. A=B=5/6. Given previous use of any permitted equipment, the same conditional constraint must still hold. The equality table demonstrates the best possible constant for this hypothesis. An individual mechanism may have a larger gap.

### The entire lower boundary for this class

For **every** fixed damage rate D the least possible error over menus satisfying the same constraint is

$$
E_{\min}(D)=\frac{1-D-\sqrt{(1-D)^2-\max(0,1-tD)^2}}{2}.
$$

Indeed, at intact leaves split the conditional masses into the mass on the declared sign and that on the opposite sign. With true intact error e, Cauchy gives a total affinity at most 2√(e(1−D−e)). Compare with max(0,1−tD) and solve the quadratic. Total error is at least e. A single symmetric contact with broken-correct probability D, intact-wrong probability equal to the displayed expression and intact-correct probability the remainder saturates the boundary. Its intact overlap is exactly the required positive part. One may include all such contacts in a mathematical menu, or obtain the frontier as a closure with approximable parameters. This is a statement over the specified class, not an assumption about which contacts an inhabitant can build. The linear form with any weight v≥1 is

$$
v-1\ \le\ (v^2-1)E+(vt-1)D .
$$

It follows by using v in the leaf square in place of t. Lean's potential theorem uses variable s for v. The symmetric gap takes v=t. The curved envelope, square roots, physical implementation and the passage to a limit are distinct from this formal algebra.


## Unequal hazards and a converse

For h₊,h₋ possibly different, r ≤ t h_* with t ≥ 1 still gives

$$
E+2tD\ge 1/4,\qquad E+D\ge 1/(8t).
$$

The constant here is a sufficient estimate. The preceding sharpness claim concerns equal hazards only.

**Proof.** Now use path masses p,q *including* the prior, so the root is (1/2,1/2). Set F = pq/(p+q), zero for a null path. At an intact child set p_i = p a_i², q_i = q b_i², F_i accordingly, w_i = (p_i+q_i)/(p+q) and z_i = a_i b_i. Then F_i w_i = F z_i², whence

$$
F_i + Fw_i\ge 2Fz_i
$$

by the square F(w_i−z_i)² after multiplication by w_i. For w_i=0, Fz_i=0 directly. Summing and using the missing mass gives

$$
F-\sum_i F_i\le 2Fr\le 2tFh_*\le 2t(ph_++qh_-).
$$

At terminal intact histories the actual mass of mistakes is at least min(p,q) ≥ F. Sum over the tree to get the stated inequality.

**Exactly when a positive gap holds in a repeatable contact menu.** Suppose each action is available from the start and can be applied repeatedly to the same sign. While intact its subprobability kernel stays fixed on fresh independent use conditional on that sign, with no additional observations. Assume physically available finite tables and time for decoding, including knowledge of the channel. Additional adaptive strategies must also satisfy the menu description. A positive gap is then equivalent to a finite supremum of r/h_* over the entire menu. Set 0/0 to zero and positive/0 to infinity. Include a destructive assay so the two goals are separately achievable.

If ratios are unbounded, choose repeated actions with n r tending to infinity and n h_* tending to zero. For a positive hazard take n the ceiling of 1/√(r h_*), along a sequence with h_*/r tending to zero. A zero-hazard informative action just needs n tending to infinity. The two subprobabilities on n intact labels have affinity (1−r)^n by multiplication. On those labels a likelihood decision costs at most half that affinity in unconditional errors, since min(u,v) ≤ √(uv). Failure probability is at most n h_*. Even losing both scores then gives

$$
E+D\le \tfrac12(1-r)^n+2n h_*\longrightarrow0.
$$

Every protocol used is finite. No favorable stopping or postselection is required. The converse can fail for a single cheap read that cannot be repeated. For example, allow one harmless noisy guess with accuracy 3/4, after which the only way to gain anything further is a destructive read. A policy with minimal loss would keep the guess, because consuming the specimen costs 1 conditionally. The gap is 1/4 despite the initial infinite ratio. Replaying the same noisy guess does nothing. Conditioning matters even when every individual observation has the same marginal law.


## A concrete microscopic way to get both outcomes

This example specifies extra physical laws. It is a family of classical sensors, not a deduction of sensor construction, irreversible events, equilibrium or protected access from embedding. The contact is specified by comparisons and latch dynamics, without imposing a global tradeoff or a capacity rank. The order of the local failure mechanism is varied independently. The supply, X and all external initial data are independent factors in this example.

**State and update.** Use a single specimen with sign X in {−1,+1}, an initially untripped fuse, a one-way supply of independent fair bits, a serial command line, one reply line and an audit latch. One command is processed atomically from the team's perspective. There are arbitrary finite external deterministic circuits, copies, resettable memories and buffers. No external intervention selects a random draw. The apparatus can generate an entire program from clocks, counters, latches and truth tables. The following rules specify an interface implementation.

1. While idle, accept a destructive assay, a release with a locked guess, or a probe drive s = l/m in (0,1], m = 2 to a finite nonnegative integer power. Encode the exponent in unary and the numerator in one more bit than the exponent. A malformed or incomplete command gets no specimen information. Hardware can serialize overlapping requests by a fixed, sign-independent arbitration order. Every command applies to this same specimen. It has no earlier copy. A replacement never passes custody.
2. On a probe consume a private uniform grid value U with 2m equally likely midpoints on (−1,1), and independently k fresh uniform thresholds on the m midpoints of (0,1). These draws need one plus the exponent and k times the exponent fair digits respectively. Form Y = sign(U+sX). If **all k** thresholds are below s on this pulse, the fuse trips. A failed response reveals X perfectly in the constructive schedules below. Damage is permanent. The lower bounds still apply with less information on failure. Otherwise reset the threshold elements and emit just Y. The sign does not change. Omit zero-probability labels. The parallel contacts that all have to close describe the joint trigger condition, not k separate opportunities for damage.
3. A destructive assay trips the fuse and reports X. A release locks the guess before returning the actual sign and previous status publicly for grading. It ends the trial. An auditor can simply compare two bits. A return without a valid answer cannot improve either score by comparison with a returned guess. Damage refers to the pre-audit condition. There is no auxiliary status channel changing the sign. An intact run permits full use of any comparator records explicitly released in the variant below.
4. The random tape is an initial condition. The world evolves deterministically thereafter. Fixed-length integer comparisons, sign tests and the AND of the k flags use only finite logic per probe. Fixed-time loops padded to the public command length prevent duration leaks. A finite alphabet implementation can move a head along a tape of scratch cells, with digitwise comparisons, AND accumulation, carry, a terminator and a finite program. Clearing the privately consumed digits and workspace is an irreversible part of the specified law. Alternatively they can be returned **after** irreversible scoring or breakage only, on internal tracks with no earlier return path. This grants eventual access even to the consumed noise. It gives no right to replay the trial on the original intact item. Data-dependent timing or recoverable waste before commitment requires a fresh calculation.
5. All external timing, records, random seeds, delay, material recovery and reuse are permitted. Any external circuit sees a sequence of these contacts. Serial processing, exclusive specimen access during a command, hidden independent fresh supply, irreversible fuse, no access to the verification register before locking the output and final grading are substantive conditions of this model. They are stronger than finiteness of any observer. Allowing a second sensing path, a relockable fuse, tampering with the grade, free copying of initial X, or access to future draws changes those conditions. There is no claim that OI makes the interface inaccessible from the side, or that the device self-assembles. Precision costs increasing command length, material and time. No energy law was specified.

**Local calculation.** For any history still intact, the hazard is h=s^k. For s<1, conditional on survival, Y=X with probability (1+s)/2. At s=1 this is the law of a counterfactual comparator. The actual intact mass is zero. The affinity is c=√(1−s²). Thus

$$
\frac r h=1+\frac{(1-s^k)s^{2-k}}{1+\sqrt{1-s^2}}.
$$

For k=2 the added term is u²/(1+u) for u=√(1−s²) in [0,1], hence at most 1/2, approached as s decreases. For k=1 the hazard is larger. The sharp class bound therefore guarantees **E+D ≥ 2/5** in both worlds, even with arbitrary finite cooperating equipment and arbitrarily weak drives. This is a certified lower bound, not a claim of equality for either sensor.

For k ≥ 3 the ratio diverges at weak drive. An explicit strategy with s=1/m uses m² floor(√m) pulses unless the fuse trips. Charge any damage as a loss of preservation, reading X perfectly then. If intact take a majority vote. Conditional on survival, Chebyshev bounds the error by 1/floor(√m). Damage costs at most floor(√m)/m for k ≥ 3. Both go to zero. No finite strategy obtains both with certainty: any positive probability of a first informative action gives positive probability of damage. A strategy without one can only guess. For k=3 at drive 1/8 just 129 attempts already give total loss between 0.282461 and 0.282462. The [exact controls](../../exploration/writer/check.py) use rational arithmetic. This is the same one-specimen task as before.


## An otherwise useless bit that decides the result

Keep the **two-threshold** sensor and the ordinary tasks unchanged. With independently flagged probability α(s), an extra surviving output reports the sign of U, independently corrupted with crossover ν(s) in [0,1/2]. These probabilities can be dyadic with finite samplers. On a missing report there is no trace of its value. The reporting flag and this bit by themselves have **identical distributions under the two signs X**. A readout of the flag on a consumed branch is irrelevant. The fresh-contact converse applies to this menu.

Given a report, the affinity c_ν of the joint labels on survival obeys

$$
1-c_\nu=\frac12\sum_{a\in(\nu,1-\nu)}
     \left(\sqrt{a(1-s)+s}-\sqrt{a(1-s)}\right)^2 .
$$

The sum has two terms even at ν=1/2. For Y positive and each of the two possible reported signs, the label probabilities under X positive and negative are [a(1−s)+s]/2 and a(1−s)/2 respectively. The negative Y terms reverse the roles after relabeling. Substitution into half the sum of squared differences of roots gives the formula. At ν=1/2 this reduces to the no-report affinity. At ν=0 it gives c₀=√(1−s).

For 0<s≤1/2, rationalize each difference. Its squared denominator is between a(1−s)+s and four times that quantity. Keep the a=ν term for the lower bound and bound both terms from above using a≥ν. This yields

$$
\frac{s^2}{8(\nu+s)}\le1-c_\nu\le \frac{2s^2}{\nu+s}.
$$

On survival c=(1−α)c_{1/2}+α c_ν because the flag is explicit. Since h=s², r/h=1+(1−s²)(1−c)/s². Drives above 1/2 have r/h≤4. Thus the existence of a uniform positive sum loss is **equivalent in this menu** to

$$
\boxed{\sup_{s\,\text{allowed},\ 0<s\le1/2}\frac{\alpha(s)}{\nu(s)+s}<\infty.}
$$

This supremum runs over permitted dyadic drives only. In particular any constant positive frequency of a perfectly preserved sign eliminates the gap. A fixed positive lower bound on independent corruption of the **one** emitted copy per pulse keeps a positive gap. Merely duplicating that one noisy record does nothing. If instead independent noisy rereadings of the original sign are freely available with a fixed error below half, take enough to make the majority error at most s. With fixed positive frequency, this destroys the gap. Operationally, the quality of new information obtainable from the residue counts.

**Constructive attack.** A clean sign opposite to Y identifies X with certainty on an intact pulse. This occurs with probability αs/2 given survival, independently of X. At s=1/m, try order m to the power 3/2 times or stop early on damage or an identifying report. Damage probability tends to zero and the chance of no identifying report on the full counterfactual intact sequence is at most exp(−nαs/2). For constant α>0 both failures vanish. The machine needs only a counter, two sign comparisons and a stop flag, beyond command generation and the sensor. No postselection. This experiment would miss the effect entirely if it measured leakage of the added record in isolation.

### How much equipment time is needed?

Take constant 0<α≤1, exact sign on disclosure, k=2. Every trial counts, with N the expected number of probes plus destructive assays under the equal prior. Delivering and grading a released specimen is separate. The terminal release command would add at most one call. For a total loss tolerance 0<τ≤1/5, the following bounds hold with the same sensor family and unrestricted dyadic drive. They count contacts, excluding preparation, bit generation, circuit and waiting costs.

$$
\boxed{\quad \frac{1}{36\alpha^2\tau}\le \inf_{E+D\le\tau}N\ <\frac{128}{\alpha^2\tau}.\quad}
$$

The lower bound covers adaptive stopping. The constructive upper bound even caps the number of calls on **each** path. Constants here are not claimed optimal.

*Lower bound.* At strength s the loss of affinity r is at most 3s²/2+αs. Indeed the additional loss is at most α(1−√(1−s))≤αs. At each intact prefix let m be its prior mass. Summing over intact probe nodes gives ∑m s² ≤ D and ∑m ≤ N. Treat an assay as s=1. These are equalities for policies stopping at damage with no nonrelease penalty. Ignore early quit penalties only by allowing an immediate guess. Use the leaf square with multiplier 3/2 and sum the affinity decreases using xy≤m. Then

$$
2\le 5(E+D) +6\alpha\sum m s .
$$

If E+D≤τ≤1/5 then the last term is at least 1. Cauchy gives (∑m s)² ≤ ND. Hence 1 ≤ 36α² N τ. The same argument holds by truncation for almost surely terminating policies of finite mean. Infinite mean cannot lower the infimum. [Exposure.lean](Exposure.lean) instead multiplies the local bound by 12τ and uses (s−6τα)²≥0 to avoid division and real analysis. It certifies this lower bound for arbitrary finite trees satisfying the local inequality. The result counts calls for actual terminals, not an externally selected subset. An irrevocable abandonment can be replaced by a returned guess, never requiring additional probes.

*Upper bound.* Choose a dyadic s₀ in (ατ/16,ατ/8]. Use the least positive integer L with 4 to the power −L at most τ. In stage j from 0 through L−1 use s_j=2^j s₀ and at most the ceiling of 3/(αs_j) contacts, stopping immediately at damage or the first conclusive sign disagreement. On damage read the sign. At the end with no event, guess. The largest drive is at most α√τ/8. Calibration constants for this finite schedule may be supplied at construction. For noncomputable parameters this is a mathematical existence assertion.

The chance of an event on one pulse is s²+(1−s²)αs/2 ≥ αs/2. Thus a stage continues to the next with probability at most exp(−3/2)<1/4. Conditional on reaching a stage the chance it damages the specimen is at most the damage share of this race, at most 2s_j/α. Across all stages the total is at most 4s₀/α≤τ/2. No event has probability at most τ, and sign symmetry means it costs at most τ/2 in guesses. Total calls are bounded by the sum of 4/(αs_j), less than 8/(αs₀)<128/(α²τ). Finite counters and a comparator implement the policy.

**Nonuniformity.** The one-step laws with and without the extra output differ by at most α in total variation, using a common missing-symbol alphabet. For any fixed cap n, coupling on the disclosure switches bounds trial differences by 1−(1−α)^n. Yet at α=0 there is a gap of at least 2/5, and every positive α allows vanishing loss. A fixed finite calibration of drive values also cannot establish the needed uniform contact law without a structural restriction. A second model can agree exactly at each tested drive and disclose below the smallest positive one. These are apparatus comparisons, not predictions about an OI experiment.

## What is checked

[Probe.lean](Probe.lean) proves the equal-hazard tree inequality for t>1 over linearly ordered commutative rings with a rational equality witness. Its run certificates use square-root amplitudes, optimistic perfect revelation at breakage and errors and damage summed over the two signs. [Unequal.lean](Unequal.lean) checks the algebraic potential argument for unequal hazards as specified there. Finite scripts check special cases. Interpreting actual apparatus as these trees, countable stopping, the converse construction and the comparator model are mathematical arguments outside the kernel. The decisive assumption is the law of the complete conditional contact, including later access. The measurement limit here can survive substantial freedom, yet embedding itself supplies none of the detector thresholds or custody rules. No conclusion about a quantum tradeoff follows.
