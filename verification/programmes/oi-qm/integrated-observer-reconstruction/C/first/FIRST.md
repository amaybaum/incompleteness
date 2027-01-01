# C · Testing a qubit in the same world as records

Independent account under #2170. I fixed [PLAN](PLAN.md) after reading the initial sources and before the decisive tests. The assertions below are paper arguments and small exact controls for review. There is no claim of priority or adoption.

## Decision from this start

A single rational experiment links the three questions about a qubit, an extended pair, and improved access. The answer depends sharply on which launch and control laws a physical world supplies.

* A rounded lattice with supplied stock gives the two calibrated qubit scores **17/20** at one physical port. Even changing the central request through the full alphabet there fails to reveal the parity of the two encoded bits in the specified mixtures. A different request using four extra sites gives parity with accuracy **7/10 at the same place and time**. The three scores together exclude every unassisted single qubit encoding of the four preparations. The test requires control of those sites.
* With independent setting changes confined to opposite laboratories outside each other's output cones, **no deterministic local rule** gives the rational two-party table, even approximately below a fixed error. Computation, remote shared preparation and reuse between trials can be unrestricted under the stated cut. This is an application of the Bell / CHSH obstruction. I derive additional bounds including the cost of relaxing independence when more local records become readable.
* With correlated launches, the same rounded installations reproduce the ordinary rational two-party table exactly. On the efficient frontier, inspecting both local replies increases the cost of keeping the local records statistically independent of the distant setting. Even when this independence holds, comparing the **joint** records across changes of context can expose a discrepancy.
* These are comparisons of installed experiments. I have no autonomous builder of this stock, physical guarantee of independent choices, universal restriction on access, or derivation of a complete qubit in either candidate. A protected deterministic simulator illustrates logical coexistence if the quantum operations are encoded into its law. It does not explain their origin.

### What would count

Fix a specimen cut, admissible preparations, controllers, reusable resources and histories. A qubit representation of that cut has to preserve every constructible joint record law through each allowed continuation, including timing, failures, retained answers, spectators, adaptive cooperation and possible reuse of waste. For an **unassisted** encoding here the decoder receives only one specimen plus a fixed, independent auxiliary state and control. A common cause available to the decoder and correlated with the encoding, a leaked label held by the controller, or an accessible old source changes this hypothesis. A qubit inside a larger, preparation-dependent accessible state does not bound the performance of the whole input by the single-qubit bound. An assertion of completeness also needs access in the reverse direction to the claimed quantum preparations, effects and instruments. A specified menu being representable only gives one inclusion.

## 1. One target experiment

Use bits with addition denoted by XOR. Pick independent uniform bits u,v. Set x = u XOR v and a = u. For request y = 0 or 1 the desired bit is a XOR xy. The following matrices define a **comparison target**. Put Z = diag(1,−1), X the off-diagonal exchange, and

    E[x,a] = (I + (−1)^a (7/10) (Z + (−1)^x X))/2.

Each has trace one and determinant 1/200. For each x they sum over a to I. They can serve both as states and two-outcome effects. As states, measurement of Z or X returns the desired bit with probability 17/20. Averaging over a gives I/2 for each x, so every experiment restricted to this state with fresh independent auxiliaries has exactly zero x information. The effects also follow by a fair mix of two sharp axes with Z and signed X coefficients (4/5,3/5) or (3/5,4/5).

On the pair (|00⟩+|11⟩)/√2, Alice uses effects E[x,a], Bob the projectors for Z or X according to y. Expanding the four real entries gives P(a,b|x,y) = tr(E[x,a]ᵀ B[y,b])/2. Each winning pair a XOR b = xy has mass 17/40, each loss 3/40. Both local outcomes are uniform, and Bob's conditional state given x,a is E[x,a]ᵀ. Equivalently this is one possible remote preparation of the same ensemble. Nothing in the wave rules supplied the trace law. This witness uses a real plane alone. Passing it would not establish the third axis, complex phases or universal quantum theory.

### A single-specimen obstruction

Suppose a physical experiment on one prepared carrier can deliver two bits b0,b1 with target accuracies w0,w1 on the same launches. Failures score zero, and one may fill missed replies arbitrarily for a lower bound. By the union bound,

    P(b0 XOR b1 = x) ≥ w0+w1−1.
    TV(law(pair|x=0),law(pair|x=1)) ≥ 2(w0+w1)−3.

The second line uses equiprobable x. At 17/20 per reply this is at least 2/5 in total variation. Mean marginal shortfall ε reduces this bound by at most 4ε. Thus even an approximate joint read, undo retaining a second record, or learned prediction of both replies can violate the proposed I/2 equivalence. A response function on paper suffices only when the experiment can actually access its predictions with those accuracies. Inverting a bijection while erasing every copy gives no such experiment.

A stronger, representation-independent check uses three tests predicting u, v and x. For any four single-qubit states ρᵤᵥ and any three binary measurements, write bⱼ = 2 P(correct j)−1. Then

    b₀²+b₁²+b₂² ≤ 1.                                            (1)

Indeed let rᵤᵥ be the Bloch vectors, each of norm at most one. The signed measurement expectation is cⱼ+mⱼ·r with |cⱼ|+‖mⱼ‖ ≤ 1. Against the three balanced signs χ = (−1)^u, (−1)^v, (−1)^(u XOR v), the constant drops out. Each bⱼ² is at most ‖mean χⱼ r‖². The three signs and the constant are orthonormal on four equally likely labels. Parseval gives (1) by summing, even when the mean state is unknown. The bound also survives independent shared randomization over such protocols by convexity. A failed answer can be filled for this upper test when all the lower bounds on accuracy exceed half. An input correlated with a quantum reference already at the receiver can violate the unassisted premise.

If the device can recover the parity of its two replies as a third test, w=(w0+w1)/2 above 5/6 is impossible for any such single qubit. In (1) the first two terms contribute at least 2(2w−1)² and the last at least (4w−3)². This argument needs no prior assignment of identical parity mixtures. For three separate observed accuracies (17/20,17/20,7/10) the squared sum is 57/50. It still exceeds one if all three accuracies fall by at most 1/50, since 2(33/50)²+(9/25)² = 1.0008. Per-test total variation of the joint label and answer law bounds the corresponding loss of accuracy.

The 5/6 threshold for *three separate accuracy tests* is attainable. Use four pure Bloch vectors with components (2χ₀/3,2χ₁/3,χ₂/3) and measure the corresponding three axes. This gives (5/6,5/6,2/3). If both original guesses are available **in one experiment**, an even simpler dimension bound applies. Its outcome POVM M on dimension d has probability of both guesses correct at most (1/4) sum over labels ℓ of tr Mℓ = d/4, since each label state is bounded by I. Hence w0+w1 ≤ 1+d/4. A qubit gives w≤3/4 for a genuine joint read. At 17/20 the read requires d≥3 or a breakdown of the unassisted premise. These thresholds concern different access.

Independent spare systems do not grant a joint read on one input. Two fresh copies with the same hidden label u,v can already yield parity accuracy (17/20)²+(3/20)² by separate quantum measurements. Their joint mixture over a at fixed x is generally not the tensor square of the mixture. Fresh independent a for each carrier at fixed x restores the tensor product I/2 case. With independent repeated launches of the leaky example below at fixed x and fresh a, majority voting on n parity outputs has error at most (2√0.21)^n by the binomial exponential bound. This requires repeated stock, conditional independence and actual aggregation.

## 2. An installed deterministic comparison

### Exact two-step geometry

Use the infinite cubic grid, background 3, two initial slices p = z(−1), c = z(0), six axis neighbours and

    z(t+1,s) = [floor((1+sum over neighbours z(t))/3) − z(t−1,s)] mod 8.

Use levels 0 through 7 before summing. This is the rounded rule of the supplied ObservationCycle. There is no later intervention. Order the directions nᵢ as +X,+Y,+Z,−X,−Y,−Z in spatial coordinates. O denotes the centre. Omit all unspecified entries, which stay at the initial background on each slice. Given a binary response table f=(f0,f1), load the following preparation and ordinary request.

| Locations | Initial slice | i = 1,2,3 | i = 4,5,6 |
|---|---|---|---|
| nᵢ | p | 3−f0 | 3 |
| 2nᵢ | c | 3+f1 | 4−f0 |
| O | c | 3+y | same single site |

The physical answer is z(2,O), level 3 for bit zero, 4 for one, all else failure. At time one each of the first three neighbours has value 3+f0+y f1 and each remaining neighbour 3+y(1−f0). At time two the output is exactly 3+fᵧ. This is a selector of two data digits with no logical processing imposed after the read. The request is a supplied input on the current slice, simultaneous with some data. There is no claim it comes from an autonomous late-choice generator.

Enlarge only the centre setting to c(O)=3+s for −3 ≤ s ≤ 4. Write s=3k+r with 0 ≤ r ≤ 2. The neighbour sums in the first step give a common increment k, plus the gate bit from 2nᵢ if r=1, plus one instead if r=2. No first-step wrap occurs in this range. Therefore

    z(2,O) = [3+f[1 if r=1 else 0]−k] mod 8.

Thus every one of these eight single outputs still depends on one reply only.

Choose a stochastic encoder independently of the request, f0 = u XOR g, f1 = v XOR h. The launch law on (g,h) is 7/10 on 00, 3/20 each on 01 and 10, zero on 11. The random seed is supplied independently of the labels and setting. No separate label or error tape is installed in the grid. This preparation determines all the varied entries. Both calibrated tests match the rational qubit target exactly. Each lone central read above, including its failures, has identical law for the two x mixtures. The joint table recovers x with probability 7/10 and has total variation 2/5 between the mixtures, attaining the lower bound. These are laws of a deliberately prepared classical channel.

### Four more control sites suffice for a third test

Preserve the same encoding and output. For a third request choose c(O)=6 and add offsets to the initial background on four previously unused diagonal sites.

| Site | n₁+n₅ | n₁+n₆ | n₂+n₃ | n₅+n₆ |
|---|---|---|---|---|
| Offset | 3 | 4 | 1 | −1 |

These settings carry no label data. The six extra contributions to the neighbour sums including the central shift are (10,4,4,3,5,6). Writing m=f0+f1 as an integer, the six time-one values are

    ((6+m) mod 8, 4+m, 4+m, 4, 5, 5).

Their sums are 28,31,26 as m takes 0,1,2. Rounding and subtracting 6 gives **3,4,3**. This is a literal parity answer in the old code, with no spatial decoding of a latent table. Its accuracy is 7/10. Equation (1) now excludes any one unassisted qubit for these launches under the three requests. No link to arbitrary qubit preparations is required. A first longer working profile at c(O)=4 used nine diagonal changes. Both profiles are retained in the check. I make no minimality claim.

There is also a simultaneous read. Install p(3n₁)=p(3n₄)=1 independently of f on all trials. These sites cannot affect the original port at time two. Under the two ordinary settings the additional time-two outputs at 2n₁ and 2n₄ are 4−f1 and 3+f0. Each such site's outer axial neighbour at time one is 5. Its four transverse neighbours are 3. Its inner neighbour is in [3,5]. The rounded sum is always 7. Subtract the old c at the site to obtain the stated levels. This gives both replies up to a fixed inversion, as ordinary physical records. Some data were already present in c at those sites. Restricting access to O alone was a consequential choice.

Each z(2) level is also the previous slot on the next tick. No durable copied memory, independent clock, recovery circuit or input clearing is claimed. The old input and waste remain in the field. All stock, clean background within the two-step cones, timing and any extra control are charged as supplied conditions. In particular nothing proves an embedded agent can set the four diagonals, read the translated registers or manufacture and reset this apparatus. If those rights hold, the proposed small encoding fails. This is not an exclusion of other encodings in the rounded world.

### Failed readings and two laboratories

To implement any table with entries 0,1 or failure, choose levels v0,v1 in 2 through 5. Encode 0,1 by 3,4. For an abort opposite a valid output choose 2 beside 3 or 5 beside 4. For two aborts choose 2,2. This ensures |v1−v0| ≤ 1. Choose six integers Bᵢ between 2 and 4 with sum 3(v0+3), and six bits δᵢ summing to 3(1+v1−v0). Load p(nᵢ)=6−Bᵢ and c(2nᵢ)=3+δᵢ. Ordinary setting y gives Bᵢ+yδᵢ at tick one and vᵧ at O. Thus every deterministic local response table including failures is literally attained. The binary-output construction above uses a particular arrangement of the δᵢ.

Put two centres 20 edges apart at the same times. The initial supports including any extra sites are disjoint. No opposing setting lies in a record's two-step cone, even with the translated ports. This implements an arbitrary joint launch law on two local tables and two settings. Copying this finite geometry into disjoint fresh regions gives parallel trials with product stock. It says nothing about regenerating the same region or the paths needed to collect the data.

### Matched additive controls

Keep this geometry, detector, time, centre-only two choices and identical integer binary-table preparations. In the unit-coefficient additive rule modulo 8 the time-two output is 81+3(3+f1)+5y modulo 8. Both settings always miss the two designated labels. For any other fixed preparation the output still changes by 5 modulo 8, so at most one setting is valid. With independent uniform choices at two sites this gives at most 1/4 joint completion. Modulo 2 reduce the integer launch and code as well. The same expression decodes to 1 XOR f1 XOR y, with the decoder inverting the raw residue. More generally the centre shift forces every response to be h XOR y for a fixed orientation h. A single changed prior neighbour can select either h.

These comparisons use the same launch support, timing, requested input changes and corresponding code. The binary alphabet collapses levels and has no spare failure symbol here. They are not entropy-matched claims. The earlier qualified work on additive and rounded selectors used a different schedule and geometry.

## 3. Separated partners and the cost of a correlated launch

### Specify independence as a statement about preparations

For each trial i let Sᵢ=(Xᵢ,Yᵢ) be the two setting bits. A fixed seed K includes all correlated fixtures, previous material, preallocated randomness, local controllers, histories that cannot otherwise be recovered, and any hidden variations. Require a common family of embeddings of the scripts into the world. For each h=(K,S₁,…,Sᵢ₋₁), the two current records must be representable as

    Aᵢ(Xᵢ,h),    Bᵢ(Yᵢ,h).

The maps on all four alternatives are fixed before conditioning. Earlier trials may communicate, build new devices, calibrate on prior failures and keep arbitrary waste. No future setting is admitted to either present decision, except through any correlations of K charged below. This is an assumption about causal implementation of the alternatives, stronger than merely naming two bits already in the universe. In particular the hypothesis holds for a local update if the slot changes are confined to the respective cones, neither current change can reach the opposing detector and no future slot can reach the present detectors. In the two-step example K is the pair of loaded tables. Arbitrary local controller response to its own input is allowed.

Free settings in this test means precisely the joint law P_K × U₄ⁿ over that parameterization, where U₄ is uniform on the four setting pairs. It does not mean independence from the full configuration including the settings. A law with fair visible marginals, or independence from one measured source only, need not factor this way. For example, the settings can be independent of every single raw output and remain correlated with the response tables. Under a different factorization, the same observed law can have a different interpretation. I assume finite K below for the entropy accounting. Every fixed finite-cone experiment with finitely many script alternatives can also be summarized by its finite tree of response tables.

### The ordinary limit and selection loopholes

For fixed h, the four bit errors A(x) XOR B(y) XOR xy have odd parity. At most three settings win. Under free settings both the mean win probability conditional on each pretrial h and the overall mean are at most 3/4. With n adaptively reused trials the probability of a win fraction at least w>3/4 is at most 2^(−n d(w‖3/4)), where d is binary relative entropy in bits. To see it, for θ>0 each conditional moment of 2^(θ win) is at most (1+3·2^θ)/4. Iterate, apply Markov's inequality and minimize over θ. This requires the independent sequential script, with no independence assumption on devices. The target 17/20 misses the causal bound by **1/10**. Mean per-setting TV strictly below 1/10 from the joint target, counting failures as distinct outcomes, is already impossible. The bound is sharp for this comparison by uniformly mixing one-loss tables and their global complements.

For local aborts let q be the probability both complete, W the unconditional win probability, and w=W/q for q>0. A deterministic table pair completes on 0,1,2 or 4 settings and wins on at most 0,1,2 or 3 respectively. Consequently

    W ≤ min(q, 1/4+q/2).

Conditional w=17/20 requires q≤5/7. This is tight even per setting. Mix uniformly over one-loss tables. With probability 3/7 report both outcomes, otherwise Bob withholds the whole column containing that table's loss. The completed records reproduce the target with completion 5/7, independently of setting in the observed rate. All 81 local ternary strategies are checked. A later joint filter need not delete a rectangle. It can instead delete only losing pairs, so W≤3/4 gives the weaker q≤15/17, attained by rejecting 8/17 of losses and keeping every win. A preselected good installation independent of both settings still has the original 3/4 conditional bound.

If some fraction r of trials has an unconstrained cross path flagged in advance of fresh settings, the overall bound becomes 3/4+r/4. If the flag can depend on the setting pair, comparing to a fixed causal fallback agreeing outside the exceptional trials gives only 3/4+r. In particular a delayed implementation can send X to Bob, choose a shared fair a and give Bob a XOR XY XOR noise with independent error 3/20. This gives the target observable marginals and correlations. Statistical no-signalling does not establish the absence of a causal path. Dense operations on a composite register do not promise simultaneous separated control before the underlying signal cone.

### Exact trade for access to local counterfactual replies

Here all records are binary, without selection, and each setting pair has uniform marginal law on each trial. The overall mean error is e=3/20. Write A=(A(0),A(1)) and B=(B(0),B(1)) for the local response tables at a trial. These are mathematical random variables in the general bound. In the rounded installation both can additionally be read in full at their own sites. Let

    δB = average over trials and y of TV(B | X=0,Y=y  versus  B | X=1,Y=y),
    δA = the analogous quantity for A under changes of Y at fixed X,
    s = (δA+δB)/2.

Thus s concerns the expanded local records. These distances compare trial marginals and impose no tests conditional on an extra observer’s side information. A requirement of independence for larger records including the full local tables implies the marginal version by data processing. It need not equal the signalling statistic for the original one-bit records, which is zero in all examples below. Consider the departure

    D = D_KL(P(K,Sⁿ) ‖ P_K × U₄ⁿ)  in bits.

This is I(K;Sⁿ) when the setting script itself is i.i.d. uniform. Otherwise it also charges departure of the script from i.i.d. uniform. It is neither a price in energy nor an observer-independent measure over unspecified factorizations.

**Bound.** Given an upper limit σ ≥ 0 on s, put z=min(σ,2/15). For arbitrary n and earlier adaptation,

    D/n ≥ 2 − H(3/20, 7/20−z/2, 7/20−z/2, 3/20+z).                (2)

Here H is Shannon entropy in bits. For each σ equality is possible with exactly the rational target at the ordinary ports, even with an i.i.d. uniform script marginal. The two endpoints are **0.118709100769 bits** for zero statistical signalling through the full local tables and **0.042941569671 bits** without that requirement. The latter is d(17/20‖3/4). The extra cost is conditional on the access and independence test.

**Proof.** Fix h. Each binary strategy pair has a unique exceptional coordinate (u,v), either its only loss or its only win. The other row and column have constant win status. Therefore

    B(0) XOR B(1) = 1−u,     A(0) XOR A(1) = 1−v.

Let U=X XOR u, V=Y XOR v, M=U+V as an integer, and L the loss indicator. Under fresh uniform settings the offsets are uniform. Under the actual law U=1 exactly when Bob's table parity correctly predicts X. Thus the mean of U is ≤(1+δB)/2 by binary testing, and similarly for V. The overall mean of M is ≤1+s.

For 0<t,r≤1 the sum of the weights t^L r^M over the four settings is

    Z₊ = t+2r+r²   for one loss,
    Z₋ = 1+t(2r+r²)   for one win.

Condition on h. Nonnegative KL divergence relative to the normalized weights bounds the conditional divergence to uniform below by 2 + E[L|h] log₂ t + E[M|h] log₂ r − log₂ max(Z₊,Z₋). The chain rule for D sums this over true histories, with no constraint on how tables change between trials. In particular the general inequality for arbitrary mean loss e is

    D/n ≥ 2 + e log₂ t + (1+s) log₂ r − log₂ max(Z₊,Z₋).        (3)

For e=3/20 let p=(e,b,b,c) denote the four masses in (2). Use r=c/b and t=e c/b². In the specified z interval, 3/7 ≤ r ≤ 1, t ≤ 9/17 and Z₊−Z₋=(1−t)(2r+r²−1)≥0. The normalized one-loss weights are p. If σ≤2/15 use s≤σ in (3), and otherwise log₂ r=0. The expectation of M under p is 1+z. Substitution gives (2). Formula (3) also handles perturbations. If per-setting mean TV is at most ε from the displayed target, use e≤3/20+ε, filling failures by fixed bits if necessary and bounding s for the filled tables. If the table law at a side is recoverable with mean TV error η over settings, its true δ at that side is at most the observed δ plus 2η by the triangle inequality.

**Sharpness.** Draw uniform X,Y. Given them draw offsets U,V with law p, take (u,v)=(X XOR U,Y XOR V), select the one-loss strategy at (u,v), and flip both sides together by a fair bit. A one-loss table exists at every coordinate. For example its entries must satisfy A(x) XOR B(y)=xy XOR 1[(x,y)=(u,v)]. The four right sides XOR to zero, so choosing A(0) determines the other three entries consistently. K is just the two tables. This conditional description defines one joint launch law, with no subsequent adjustment of a distant setting. The visible errors have probability e in each cell and both outcomes are uniform. At each side the sole information in its full table beyond a uniform mask is its parity. Since P(U=1)=P(V=1)=(1+z)/2, both δ values equal z. The defect position is uniform overall and the common mask adds no information, so the cost is exactly 2−H(p). Use independent copies for n trials. The rounded field of section 2 implements this entire finite table family at separated ordinary and translated ports with supplied correlated initial data.

When z=0 the whole local installation is a deterministic function of a table and its own setting. The local launch data and every record formed only from them are then statistically independent of the remote setting at fixed own setting. The joint launch remains dependent. When z>0 the extra ports reveal a remote-setting correlation even though ordinary outcomes are uniform. This statistical dependence under conditioning would not by itself permit transmitting a chosen message. Changing a setting slot with the hidden stock held fixed obeys the actual local cones and changes the comparison law.

### A context test even at zero local signalling

At a trial define cB as the TV between the two laws of (X,A(X),B) at Y=0 and Y=1, then average these distances over trials. Define cA by interchanging parties. This asks whether a putative fork really represents the *same* conditional preparation under either choice. For W the ordinary mean winning probability,

    2 cB + δB ≥ 4W−3,     2 cA + δA ≥ 4W−3.                     (4)

Indeed condition on Y=0. The nominal Y=1 win event can be evaluated from the same triple, losing at most cB relative to its Y=1 probability. Simultaneous success on the actual and this alternative event predicts X by B's parity. Repeat at Y=1 and average. Equation (4) is the same union bound as in section 1. For the sharp construction cB=cA=1/5−z/2. To verify this, B's parity and X reveal U. At fixed U=0 the two Y laws exchange the two masses e and b for the two possible values of A(X) XOR B(0). At U=1 the row is perfect, so these laws agree after summing over V. The masks are uniform. The TV is b−e. Thus even at z=0 the conditional context discrepancy is **1/5**. This is a discrepancy for a claimed context-invariant joint read. Distinct disturbing instruments in ordinary quantum theory need not satisfy cB=0.

### More restrictive binary geometry

For the matched binary rule each table has the form h XOR setting. Let C be the XOR of the two orientations. Winning is equivalent to C=X OR Y. To match the full target, P(C=1|00)=3/20 and P(C=1|other)=17/20. Hence P(C=1)=27/40. For one trial the data-processing lower bound on script dependence is

    I(K;X,Y) ≥ H₂(27/40)−H₂(3/20) = 0.299895817815 bits.

Here H₂ denotes binary entropy. For many trials the same per-trial bound on D/n follows for exact per-trial target tables by the chain rule and Cᵢ being a function of (K, past settings). Choose C by the displayed conditional law, one orientation independently fair, the other its XOR with C, to attain equality. Both complete local orientation records remain uniform. This additional cost comes from the fixed binary geometry. It is not a bound on every possible binary installation.

### A crossover exactly at the quantum CHSH maximum

This was an unplanned consequence of the trade proof. Retain the binary hypotheses and require **zero TV through the full local tables**. Vary the desired isotropic error e from 0 to 1/4. The exact minimum of D/n is

    2 + log₂(√2−1) − H₂(e)    if 0 ≤ e ≤ e*,
    1 − H₂(2e)               if e* ≤ e ≤ 1/4,
    e* = (1−1/√2)/2.                                                (5)

For e≥e* use p=(e,1/2−e,1/2−e,e), r=e/(1/2−e) and t=r² in (3). The one-loss normalizer dominates just when 2r+r²≥1 or t=1. This holds here. The one-loss construction attains the result, with each full local table uniform at each setting pair.

For e≤e* let r=√2−1 and t=e/(1−e). Then 2r+r²=1 and both normalizers are 1+t. Equation (3) gives the first line. Take the conditional law of offsets proportional to t^L r^M for each of the two strategy types. A one-win table is obtained from a one-loss table by complementing Alice alone. In either type the error is e. The means of M are respectively A/(1+t) and tA/(1+t), where A=2r+2r²=1+r². Choose type independently of settings with one-loss probability

    (1+t−At)/(A(1−t)).

It lies in [0,1] since t≤r². The resulting mean M is one. Symmetry gives both offset bits fair, so masking leaves each side's whole table uniform at each setting pair. As before the conditional defect location law is the translated offset law, its marginal uniform given the type. Thus the cost is 2−H(U,V|type), equal to the lower bound. At e=0 use the t→0 limit on the support of winning settings. All formulas at the crossover agree. The exact controls in [crossover.py](crossover.py) use arithmetic in the rational field with √2.

For e<e* **only one-loss stock cannot attain this minimum**. Equality in (3) would require the normalized tilted offsets at almost every history by equality in KL. Their one-loss mean A/(1+t) exceeds one, contradicting the zero-TV condition. The same support argument handles e=0. Equivalently the optimum subject to one-loss stock alone is 1−H₂(2e) all the way to zero. Restrict the normalizer in (3) to Z₊ to obtain that bound and use the symmetric one-loss construction for equality. At zero take t=r² with r tending to zero.

For comparison, any quantum dichotomic contractions in separated laboratories on a vector state have CHSH sum at most 2√2. Apply Cauchy–Schwarz to the two pairs of vectors (A₀ψ,A₁ψ) and ((B₀+B₁)ψ,(B₀−B₁)ψ) with the factors acting on their respective systems. Their summed squared norms are ≤2 and ≤4. Mixtures preserve the bound. The isotropic sum equals 4(1−2e). The maximally entangled pair with Alice's directions (Z±X)/√2 attains equality. Mixing with independent fair outputs gives every e from e* to 1/4.

Thus on this **one isotropic line**, being able to minimize the setting departure with only one-loss strategies and no complete-table side signal picks out exactly the quantum-achievable interval under study. There is a simple classical reason for the same number, namely the crossing of the two four-term normalizers. This is not a physical derivation of the Tsirelson bound. The optimization and stock restriction are extra choices. The low-error construction includes a perfectly winning stronger-than-quantum box at e=0 using the same deterministic local hardware and correlated settings. There is no physical reason here to minimize D, ban the worse strategy type, or generalize the interval to arbitrary probabilities, marginal biases, instruments or tensor powers as an operational theory. No novelty check beyond the pinned material was attempted.

## 4. What could select a qubit

### Read the supplied conditional results at their own level

The following are dependencies visible in the pinned sources. I did not recompile their imports. Full definitions imported from files outside the packet still need an audit before application.

* In CellsTwo, lines 123,169,173, the common exact setting with its linked undo and sharp-question requirements and a StrongLink gives a blank recording contact for every sharp question and dimension two or three for V0. ThreeEven then gives dimension three. Lines 202–237 add NoCovert or CountAlike for AreBits and the corresponding notes results. AreBits specifies injective linear state maps onto all density matrices of the chains, bounded single-cell effects, the trace formula for the indicated joint readings, and agreement of sharp states with their questions. I have no physical witnesses of these Common, StrongLink, ThreeEven and additional conditions. The conclusion as defined does not itself enumerate realizable Kraus updates, actual control costs or arbitrary physical side ports.
* PairFlowEquivalence, lines 48,190–218, gives an equivalence between exact finite endomorphic operations and DerivedOI plus PairFlowSourced on the two-valued carrier. The latter grants availability of a transported real pair flow at **every** level and real time. The supplied countercontrols include the polarized theory and a countability obstruction. A countable program set with each program fixing a channel and with no additional real control source cannot supply this exact flow. No countability claim follows for an arbitrary deterministic world or arbitrary admissible launch laws.
* DenseInstrumentBridge, lines 165 and 437–526, gets branchwise Kraus density from the closure and dense unitary control, with a separate soundness premise for DenseFiniteQM. The fixed irrational-angle route also requires its sourced gate and closure. The branch estimate uses the operator norm with constant 2(r+1) for an ancilla of size r+1. This does not grant arbitrary precision at fixed stock, exact continuum access, or the absence of extra physical tests.
* In the auxiliary pinned headers and declarations, CoherentExtension classifies CPTP extensions of a classical permutation via correlation matrices and identifies classical experiments blind to those correlations. CoherentLiftGauge warns that anchored marginal data need not determine a channel. AncillaInterference gives a specific way to expose an unwanted extension by preparing, mixing and recombining a two-level ancilla. Its example would yield a negative branch. These warnings are relevant to the direction from fitted data to a sound full theory.
* The SM extract §4.1.1 expressly qualifies the grid-exponent exclusion. A real spatial lift or microscopic additive rule does not warrant complex amplitude linearity, a power readout or selection of exponent two. The earlier decision and corrections justify distinguishing installed selection and feedback from general internal manufacture, return paths and arbitrary control.

A useful **conditional** conversion of branch bounds is as follows. If each outcome map on dimension d differs by at most ε in induced operator-to-operator norm, on a joint density with reference dimension h each of its h² blocks has operator norm ≤1. Each output error block then has trace norm ≤dε. Triangle inequality on the embedded blocks gives trace norm ≤h²dε per branch, hence total variation at most mh²dε/2 on m outcomes followed by any common quantum continuation. This uses common reference extension, valid completely positive instruments and trace-norm contraction on Hermitian differences for the recorded continuation. For finite adaptive trees hybridize one operation at a time, summing the worst bound per depth. Keep failure flags and subnormalized branches. Conditional postselection probabilities require a separate success lower bound. Even dense quantum control therefore conflicts with the separated independent-setting test **if** it realizes this joint experiment inside the required cones, with errors small enough, including references and all branches. The dense theorem itself does not supply that scheduling hypothesis.

### Separate geometry, updates and control

Three coordinates alone allow the whole classical cube. For example take three independent stored signs with specified means, and permit only one named sign to be read destructively. These means range independently and give the restricted predictive state. General correlated preparations require joint moments once two reads are allowed. Even the smaller three-dimensional tetrahedron of distributions over the four binary tables f admits the literal parity test here. To obtain a ball by a different route, suppose the normalized convex compact state body in three coordinates has full rotational invariance about its centre. A farthest point sweeps a sphere, so convexity fills its ball and maximality bounds it. Normalize its radius to one. An affine probability for an axis with opposite certainties must be (1+n·r)/2 by the norm bound on its linear part. Expressing (I+r·σ)/2 in the Pauli basis gives the trace formula. Sharp repeatability then fixes the conditional state at the unique certain point, hence the projective update on that isolated system. These assumptions already supply the dimension, full rotations as a symmetry, extremal tests and probabilistic mixture rule. They neither build the rotations as operations nor fix the action on partners.

For example a projective measurement and the same outcome followed by preparing a different fixed state have the same first reading. Repetition separates them. A transposition on a register is positive on every isolated state but on one factor of the maximally entangled state gives half the swap with eigenvalue −1/2 on the antisymmetric vector. A physical extension that acts as the tensor identity on independent spectators, linearly on the joint span, must exclude that map. Likewise the two gates I and −I have the same isolated channel. A coherent control that applies the representative on the |1⟩ branch and identity on the other maps a |+⟩ control to |+⟩ or |−⟩ respectively, distinguishable in one X test. The physical controlled implementation needs relative phase information not fixed by the ordinary channel. These are proposed discrimination tests conditional on preparation, access and coherent control. No such resources have been found in the two-tick gadget.

### Conditional consistency and a competing stronger theory

A single deterministic program machine can be defined with an exposed classical memory, classical copy and universal logic on fresh blank tape, and a protected joint register. Take a fixed initial classical program in a ready machine. It can write future instructions and branch on its own retained outcomes. Failed commands return a fixed error flag without probing the private state. Specify its initial joint density, private sequence of i.i.d. uniform reals independent of initial data and exogenous program inputs, private cursor and public clock. At each fixed-duration command, the machine takes the **supplied** Kraus instrument, computes all branch masses by trace, selects a positive-mass outcome by the next private uniform real in [0,1) and half-open cumulative intervals, updates the entire protected joint state by the normalized branch, and appends the public outcome. Choose a fixed convention on null endpoints. Discard, joint operations, control of subsequent commands and fresh registers follow the programmed instrument rules. Internally preserving predecessor data on an inaccessible growing history tape allows injective steps. This description needs no claim of surjectivity. Growing tapes and the command interpreter are supplied, with private timing and garbage unreachable from any public instruction. If a hidden index, old state, consumed random number or implementation-dependent waiting time could be read, the claim would require another proof.

Given that exact interface as a law, induction on finite adaptive command trees gives the quantum joint output law. At each node the unused tape remains independent conditional on that history, and branch masses and joint updates are exactly the stipulated ones. Independent classical computations, new programs, cooperative controllers and records are included through arbitrary histories and commands. Equal joint states with matched accessible classical memory suffice for all such trees. Conversely the complete effect menu separates unequal states by some spectral projector of their difference. This gives coverage **within the stipulated world** if all physical interactions factor through these instructions and supplied controls. Exact all-real specification requires unbounded real parameter rights. With finite programs and a fixed countable gate repertoire one needs a separate approximation proof and should only claim the resulting repertoire. The machine is a central command device. Simultaneous local operations on a separated entangled pair need either delayed routing or an intrinsically nonlocal update. The quantum engine, protected access, randomness law and supplies are imposed, so this consistency check cannot select quantum mechanics from determinism or embedding.

Replace the engine by the four classical tables and expose both replies, or add a joint box b=a XOR xy with a fair common mask and both settings reaching the box. The latter scores one with uniform marginals and exceeds the quantum bound. The section 3 construction also realizes this ordinary table and local statistical independence in separated geometry with setting dependence. The three single-carrier tests, the separated Bell event with audited settings, and the stronger-than-quantum score are distinct discriminators. No single finite pass establishes completeness.

## 5. Exposure, replay, failures and next proof

### Reproducible bounded controls

Run these two commands in this packet. Compare concatenated stdout with [RESULTS.txt](RESULTS.txt). Use a normal Python 3 interpreter with assertions enabled and only the standard library.

    python3 -B check.py
    python3 -B crossover.py

[check.py](check.py) computes the field by two-tick backward recursion on the actual initial levels, including the separated geometry. The local enumeration covers all nine deterministic ternary response functions, their 81 ordered pairs and the four setting pairs, plus all four binary tables with each central request level, both parity profiles and the translated detectors. It checks all 16 rational target entries, launch laws for detection selection and the binary alternative, and 21 points of (2) including both endpoints. The checks use exact integer and rational arithmetic for record laws. Only the logarithmic printouts and one redundant comparison of entropy expressions use floating point. [crossover.py](crossover.py) imports the local-table classifier and tests all four settings and 16 table pairs for e=0,0.01,…,0.25 plus both formulas at e*. It checks nonnegativity, normalization, full local independence and the four joint visible probabilities at each setting, with exact rational coefficients of 1 and √2. These are small examples and algebra checks. They do not prove the continuum inequalities or physical realization beyond the tested family.

### Moves that failed or changed the result

1. A bare dimensional or cardinality objection is too weak for finite operational approximants. I first considered just comparing isolated readouts. I added the parity mixtures, then the unassisted dimension test because identical x mixtures should not be assumed for a freely refitted code. Treating a mathematical table as inherently readable would have skipped the physical question.
2. Sweeping the central level alone failed to expose parity. My first expansion wrongly included an extra −2 when r=2. In eight of 32 cases the actual level was higher by two modulo eight. With f=(0,0) and s=−1 the erroneous prediction was 2 and the field gives 4. The six increments of one add two through rounding and cancel the central residue. I corrected the expression, kept the full range check and constructed first a nine-site, then a four-site diagonal control. I have no lower bound on the required control size.
3. A bare 3/4 win bound ignores where failure decisions are made. Local completion and a later joint rejection give distinct tight thresholds. Likewise a mere observed no-signalling check missed information in the expanded local records. Even protecting those records still allowed the correlated launch at z=0. That led to the context test and the resource trade.
4. A single tilted one-loss class works for the 17/20 case. Continuing that expression below e* would give the wrong minimum over both classes. The one-win normalizer then dominates at the old tilt. Balancing the two normalizers produced (5). This sensitivity is a reason to attack any physical interpretation of the crossover.
5. I did not infer physically independent settings from nominal random selectors or thermal-looking marginal data. Nor did I infer a quantum operation from a program that simulates its reported outcomes with variable running time. Adding a classical universal computer alone neither opens a hidden register nor demonstrates access to a calibrated test on it.

### Source exposure

The common input checksums verified. Before planning I read the C brief and protocol, the pinned main CellsTwo, PairFlowEquivalence and DenseInstrumentBridge files, inspected the SM extract (some terminal truncation), and read the previous qualified decision and correction notice. After planning I inspected the relevant wave and grid portions again, the header and opening definitions of ObservationCycle, the prior selector control, and the headers and declaration listings of AncillaInterference, CoherentExtension and CoherentLiftGauge. The prior controls informed the rule and distinction between observations and construction. I wrote these bounded calculations independently for the geometry above. The packet makes no claims about unexamined imports, the literature's priority, other investigations or reviewer acceptance. No Lean declarations have been checked in this start.

### Priorities for depth and formal verification

1. Prove the local geometry and the dimension witness together. A small Lean target is a theorem over f0,f1 in Fin 2 with the six explicit sums giving the two literal bits and their parity. Show the sums arise by two updates on the two-slice cube, including side ports. Separately prove the four-label vector identity by expansion, the three bias inequalities by Cauchy–Schwarz, and the numerical 57/50 contradiction. The bridge to qubit language requires the actual affine representation of the assumed quantum effects, plus a physical statement that all three terminal tests are constructible on the same encoded inputs.
2. For (2)–(5) first formalize the finite deterministic table identities, allowed completion rectangles, exceptional-coordinate parity and the exact two normalizer formulas. Next prove the finite log-sum bound and sum it over the actual script tree. Test the crossover off the isotropic line and under imperfect fork access, independent internal sources, conditioned history tests and coincident failures. A coincidence on one line cannot establish geometry, probabilities, coherent phases or measurement updates.
3. The most decisive physical step is to source late local requests and the extra diagonal control in the same preparation and record cycle, audit whether any prior exposed label or controller is a free side channel, then let two separated laboratories retain and compare their data. Supply, readiness, construction failures, route lengths, accessible waste, repeated timing and comparison machinery all remain to be proved. With independent separated choices the Bell obstruction survives every internal improvement respecting those cuts. Without the cuts a proof of quantum selection would need a positive account of which controls and which joint launch laws the world actually generates.
