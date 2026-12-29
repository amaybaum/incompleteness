# Which finite observations would force a resource?

Independent first pass E, QR-WP2-20261229-01, 29 December 2026

This is a synthetic theory and design study. Each numerical tolerance below is a proposed operating condition. No device, data set or law of nature has been tested. The brief supplies no definitions of M1 through M5 beyond the overall goal. I keep the conclusions in terms of observable tasks and stated costs.

## Main finding

A physical cutoff becomes testable when imposed at a specified interface, conditional on everything allowed to coordinate the experiment. The same numerical cutoff on one component with an unmetered path around it usually has no implication. A finite observation can demand capacity somewhere in the allowed causal domain. It seldom identifies the material carrier. No finite list here forces microscopic linearity, microscopic reversibility, fresh fundamental randomness, exact real parameters, or a finite size for the world.

I rank the following tests by how much of their exclusion survives arbitrary hidden complexity, by how well the challenge and cut can be isolated, and then by the separation at moderate sample size. This ordering concerns evidential value for the stated task. A different ordering would be appropriate for engineering convenience.

|Rank|Task and finite null|Ideal null ceiling|Ordinary quantum benchmark|Most important escape|
|---|---|---|---|---|
|1|Eight-site parity game with at least two independent groups per trial|3/4|0.853553…|A hidden setting path across the partition|
|2|Uniform address through a single bounded memory, 128 classical values for 256 labels|1/2|1|An uncounted clock, record or correlated decoder|
|3|Return through a designated recoverable environment, 15 bare quantum levels or 14 per classical flag, for a 16-level message|225/256 or 14/16|1|The outgoing message, a coherent link or the reference bypasses the cut|
|4|Coherent composition of two equal branch channels, with the branch channels the only inputs to a fixed higher operation|1/2|1|The apparatus also sees the implementation or relative phase|
|5|Phase control with at most eight selectable responses per complete interrogation of sixteen labels|1/2|1|A sequence of coarse commands carries a finer label|
|6|Renewal with 64 autonomous states and three interventions|A forced near repeat apart from faults|Near repeat extremely unlikely|An advancing clock, an external tape, or ordinary thermal noise|

The renewal result is a combinatorial obstruction with an especially fragile physical boundary. I include a second, separate reset experiment for a finite entropy sink. The memory test by itself is a communication benchmark. The return test is the one that distinguishes a classical record of unlimited size from a quantum record **within the stated quantum interface model**. The first, second, fifth and autonomous repetition bounds need no quantum model of the hidden dynamics.

### A criterion before designing an apparatus

Fix one finite challenge policy including all branches, aborts and scoring conventions. Let Ω contain its possible transcripts. Work with two sets of laws on Ω, Q for ordinary predictions within specified nuisances and H for a proposed restriction. For a randomized test f in [0,1] on Ω, uniform rejection probability under Q minus worst false rejection under H is at least g precisely when

    inf over q in Q of q·f  −  sup over h in H of h·f  ≥ g.

Closing and convexifying each set leaves the two extrema unchanged. The best g equals the minimum total variation distance between these two closed convex hulls. For fixed q,h the maximizing f is the indicator of positive coordinates of q−h. Interchanging the minimum on the compact convex product and maximum on the cube is the finite dimensional bilinear minimax theorem. Equivalently one can separate the convex differences from each open total variation ball of smaller radius. In particular, overlapping hulls preclude a uniform gap. For any pair of laws the sum of type I and type II errors is at least one minus their total variation distance.

Take the hull of **whole allowed experiments**. A fixed unknown transition rate for a block of trials is a different assumption from arbitrary changes of that rate after every history. Convexifying a single shot and then allowing arbitrary switches can erase a real block discrepancy. Conversely, pooling nominally identical shots without evidence of stability can manufacture one. A positive gap of one shot amplifies by the score argument below when it holds conditional on each permitted history. An aggregate gap with unknown dependencies does not automatically amplify.

### Why unrestricted resources defeat a finite claim

For a finite classical record of controlled experiments, prescribe for each possible accessible past and present request the ordinary conditional distribution of the next output. At histories of zero probability extend it arbitrarily. Sample a table of output choices, one per node, independently of the experimenter's future random requests. The device can be deterministic after obtaining this table. It advances a history pointer at each request. The chain rule reproduces ordinary transcript probabilities for every adaptive policy using the same conditional laws. Joint outputs at a spacelike layer can be sampled jointly if the simulator gets all those requests. That last privilege violates the locality cut of test 1.

For H nodes with at most s possible outputs per node a table uses at most H ceil(log2 s) output bits plus addressing and a pointer. It may cost exponentially much in the trial horizon. If the next-output probabilities have to come from a finite grid of denominator M, round down and redistribute the residual in units of 1/M. Each coordinate moves by at most 1/M. Total variation per step is at most s/(2M). Coupling the two simulators until first disagreement bounds full variation by Ls/(2M) for L steps. A finite seed can hold independent discrete samples for all nodes. A single deterministic tape can reproduce any one record without statistical guarantees on counterfactual settings.

Thus a union over arbitrarily large hidden caps can approach every finite prediction even if each particular small cap fails. A finite menu and finite resolution matter in this argument. An exact continuous oracle, a trusted quantum input hidden from the simulator, a separation requirement, or a hard limit on history storage changes the premises. For a closed loop described finally by finite classical records, simulating the whole accessible loop and simulating one declared open port are different tasks. A successful test of one port says little about the unrestricted loop. A model can also agree to any prescribed horizon and break down on the next step.

## Common design and statistical conventions

All main trials use a fixed endpoint of N = 25,000, a binary score, and inclusive rejection thresholds. No run is removed because of a missing, delayed, ambiguous, or unwanted outcome. In the parity test each site substitutes a fixed output for a missing result. In all other scored trials a missing answer loses. Conclusive setup flags can stop a campaign with no claim. They cannot initiate selective resampling.

The following bounds are conditional on the recorded past, including trial number and permitted common causes prior to the new request. Current challenges must also be isolated from any hidden side information specified in the null. Write δ for total variation from the uniform challenge under this conditioning. A bounded score then moves by at most δ. A fraction β of conditionally exceptional trials can replace a clean ceiling c by at most c+β(1−c) before the δ charge. This requires either clean and exceptional laws with those conditional bounds, or a coupling to the ideal challenge followed by an exceptional event selected independently of the current ideal challenge. If exceptional trials can target losing settings or outputs, charge β in full. The same full charge suffices for a hard count of adversarial replacements of a clean record, using concentration on the underlying clean trials. I specify which convention is used below. Device errors expressed as distances are operational bounds on event probabilities, valid with any retained side systems used by the design. They add by replacing one step at a time.

|Score|Upper bound under null|Reject at score total at least|Lower bound under stated working quantum model|
|---|---|---|---|
|G, parity|.760|19,500|.800|
|M, address|.520|18,750|.950|
|B, environmental return|.900|23,125|.950|
|C, composition|.530|18,750|.950|
|P, control|.520|18,750|.950|
|R, reset|.280|15,000|.950|

If X is binary with conditional mean at most p, then for λ positive the conditional mean of exp(λ(X−p)) is at most exp(λ²/8). This follows by taking two derivatives of the log moment generating function, whose second derivative is a tilted Bernoulli variance at most 1/4. Iteration and Markov's inequality at λ=4t give a probability at most exp(−2Nt²) of exceeding p by t in the mean. Complementing the scores gives the lower tail. Independence from trial to trial is unnecessary for these **conditional** bounds. A margin at least .020 gives at most exp(−20) < 2.1×10^−9 per indicated tail. The table describes power conditional on a working apparatus, including the stated error budgets. A low score can come from preparation, control or readout failure. It cannot by itself identify new physics.

## 1. Entanglement scale with an untrusted response rule

Give site i an independent bit x_i immediately before response, and take its answer a_i in {−1,+1}. Put w = sum of the bits. Win when the product of answers equals

    s(w) = (−1)^floor(w/2) = Re[(1−i)i^w].

Use **all** settings. A hidden partition chosen before the fresh settings may vary across trials. Conditioned on the partition and any common seed, distinct groups must respond independently, each using only its own new settings. Within a group allow arbitrary dependence on all its settings, arbitrary alphabet sizes internally and unlimited resources. Randomized responses are allowed.

For group j, let w_j be its count, A_j its answer product, and u_j,v_j the conditional means of A_j times (−1)^floor(w_j/2) for even and odd w_j respectively. Each nonempty group's parity is fair. The bias (twice success minus one) for m groups is

    Re[(1−i) product over j of (u_j+i v_j)/2].

This function is affine in each real variable, so an extremum occurs at signs u_j,v_j. Every factor then has modulus 1/√2 and an odd multiple of π/4 as angle. After the initial factor the best cosine is 1 for odd m and 1/√2 for even m. Choosing angles ±π/4 realizes the maximum. Each sign choice is possible by having one member compute the group product. The exact bias is 2^−floor(m/2). In particular m≥2 gives at most 1/2 bias. A bound of k sites per group forces m≥ceil(n/k). Ties between neighboring values of m are genuine limitations.

For n qubits use the state (|0…0⟩ + exp(iπ/4)|1…1⟩)/√2 and Pauli X or Y according to x_i. The product expectation is cos(π/4−wπ/2)=s(w)/√2. This gives the claimed constant advantage at arbitrary n. Within quantum theory a mixture of states separable across varying bipartitions with local measurements satisfies the grouping bound. A violation in this setting witnesses genuine n-party entanglement. It does not measure the number of nonzero amplitudes or the cost of simulating the preparation. This state has just two terms in the indicated basis. Even a purely classical machine can win every trial if one site learns all settings before answering.

### Concrete eight-site run

* Use eight flying or stored qubits, an ideal logical circuit H then a π/4 phase on the first qubit and seven controlled bit flips to the others, then eight transfer links. Allow independent local basis selection and binary readout. The source emits once per clocked slot. No fair sampling or heralding after settings.
* A proposed layout has a regular octagon of side 30 m, source near the center, radius about 39.2 m. All relevant emission of setting information and irrevocable response registration at each site must fit inside radius 1 m and a 50 ns interval, with pairwise timing uncertainty at most 4 ns. Light travels less than 16.2 m in 54 ns against a minimum 28 m separation. This only checks geometry. Earlier correlated random seeds and unrecognized setting emissions defeat the argument. Any ordinary link from the source must finish before the final local window. The settings require eight fresh bits per slot.
* Charge δ=.005. Allow at most .005 in full for undetected isolation failures selected arbitrarily, or at most .020 under the independent contamination convention, since the clean value is .75. Both give .760. Use the first convention if flagging is correlated with outcomes. Timing records, local default logic, setting-generator isolation, and checks with known inserted delays are necessary. Calibration of the Pauli axes is irrelevant to this ceiling.
* For power charge .005 for the distribution, .005 for other isolation or implementation faults, .010 for delivered state distance, eight local measurement errors of .0025 each and .005 for additional missing or late outputs in total. This subtracts .045, leaving more than .808. The delivered state charge includes the transfer. Small per-link inefficiencies multiply sharply in a large array. If the only imperfection is independent random replacement of lost signs, visibility is η^n at per-site retention η. The ideal advantage over .75 requires η^n>1/√2, or η>0.9576 approximately for eight sites. This last model is illustrative and is not used to correct the data.

The size can be increased with the same mathematical margin only if the total error remains small. A leak of one setting bit, a common control signal correlated with the settings, premature selection, or a postselected coincidence window are ordinary alternatives that require separate exclusion.

## 2. Memory as a physical channel cut

Pick J uniformly among K labels after all shared coordination. An encoder can send the decoder one of at most D values across the cut. After conditioning on any prior shared seed independent of J, let p(m|j) be the encoding probabilities and q(j|m) the guessing probabilities. Then

    Pr(correct) = (1/K) sum_m sum_j p(m|j) q(j|m)
                ≤ (1/K) sum_m sum_j q(j|m) ≤ D/K.

The bound capped at one is sharp by assigning distinct codes to min(D,K) labels and arbitrarily mapping the rest. A quantum carrier with Hilbert dimension D and no prior entanglement has the same bound because each normalized code state is bounded by the identity and the decoding effects sum to the identity. A classical message of D possible values remains limited to D/K even with a quantum shared state and steering. Each unnormalized remote state for a particular message value is bounded by the same pre-message remote marginal for every J. Sum the decoder effects separately for each value.

A quantum carrier assisted by prior entanglement is different. With M the carrier and B the original decoder share, each transmitted state obeys

    ρ_MB(j) ≤ D I_M ⊗ ρ_B.

For any test vector sum_i |i⟩|v_i⟩, apply the squared norm inequality for the sum of D vectors after applying √ρ_MB. Each diagonal block is bounded by ρ_B. The preceding trace argument now gives D²/K. A maximally entangled pair and D² orthogonal unitary labels attain it when K=D². Even a 16-dimensional quantum transmission can carry 256 labels this way. A count of classical values and a count of coherent levels are distinct physical assertions.

### M run and a variant

Choose K=256 and D=128. Eight fresh uniform inputs are written into eight basis qubits or classical cells, held for 1 μs, and read once in a fixed basis by a decoder isolated from the encoder's record. Erase or sequester the source copy until the guess has been irreversibly logged. All times, address wires, carrier counts, branches, pulses and any persistent shared state able to reveal the new address count towards the cut. A previous-trial message may be known to both devices. A controller recording this trial's J and available afterwards would invalidate the test.

The clean upper bound is .5. Charge .005 challenge variation and .015 arbitrary leaks in full. Check for direct transmission with the carrier blocked and the same timing pattern. A blocked carrier should give at most 1/256 plus the applicable leakage charges. This diagnostic can detect gross paths but an adaptive device can behave differently when blocked. No blocked trial contributes to the primary score. A working model allows .005 challenge variation, .001 per cell at each of write, hold and read, and .020 aggregate other errors, yielding at least .951.

An optional stronger comparison for one classical bit uses two uniform input bits and a fresh independent late question asking for one of them. A deterministic decoder offers at most two candidate two-bit strings. At least two of the four inputs have distance at least one from their closest candidate, so average success is at most 3/4, attained by sending the first bit. One qubit with Bloch components ((−1)^x₀,0,(−1)^x₁)/√2 and an X or Z measurement achieves (1+1/√2)/2. This extra question tests the response to incompatible readings. Hidden entanglement shared with the decoder or access to the late question before encoding changes the null. This variant is outside the counted campaign.

## 3. Retrieving coherence from a specified environment

Let d=16. R is a sealed four-qubit reference, S a four-qubit working register, and E four individually addressable environmental modes. Prepare a maximally entangled pair of registers

    |Φ⟩ = sum from i=0 to d−1 of |i⟩_R |i⟩_S / √d.

Couple S to E, completely randomize the outgoing S with an independently keyed uniform Pauli product, withhold the key forever from the apparatus, then permit recovery into S. Test the projector Φ on R,S. The randomization acts as

    ρ_SE → (I_S/d) ⊗ Tr_S ρ_SE

also in the presence of any untouched reference. Averaging the Z masks kills off-diagonal matrix units and averaging X shifts makes each diagonal one uniform. A physical replacement by an independent maximally mixed register with disposal inaccessible to the decoder suffices as well. A coherent or classical copy of the Pauli key available for correction invalidates this cut.

The imagined ideal dynamics simply swap all four S,E pairs out and back. The ideal success is one for an arbitrary initial E independent of the message. This is a test of a recoverable path via the environment, conditional on isolating every other path. Ordinary information stored on an uncontrolled mode is a conventional explanation of a surprising return.

### Four sharp cut restrictions

1. If the decoder's whole accessible domain is independent of R at the cut and the reference is untouched, the product I_R/d ⊗ σ has overlap 1/d². For d=16 this is 1/256.
2. If it can carry an arbitrarily large classical record only, the final state is separable across R and the output. The largest possible overlap is 1/d, attained by measuring the message in the computational basis and preparing that value. The hypothesis includes no quantum side channel or prior entangled pair straddling the encoder and decoder. A classical message with such an additional pair can enable teleportation.
3. If any flag can accompany at most D coherent levels, and each conditioned branch has Schmidt number at most D across R versus the recovery side, the limit is D/d. A pure vector of Schmidt rank r has coefficient matrix A of Frobenius norm one and rank r. Its overlap squared is |Tr A|²/d ≤ r/d by the singular value bound and Cauchy–Schwarz. Mixtures preserve the ceiling, and local processing cannot increase Schmidt number since each Kraus branch multiplies A by a matrix. This also proves item 2. For tightness, measure all D-subsets T of the d labels with Kraus operators P_T/√c where P_T projects onto T and c is the number of subsets containing one fixed label. Send T and the compressed state in its D-dimensional space. The decoder embeds it in the original coordinates. The normalization follows by counting c appearances per label. The final fidelity is binom(d,D)D²/(cd²)=D/d.
4. A **bare** quantum memory of dimension D≤d means precisely a channel factoring into two trace-preserving quantum operations with a single D-dimensional interface. No accompanying flag derived from the message, shared entanglement, unused bath, environment accessible at both ends or shared coherent memory can cross. Prior common classical randomness independent of the message may select such a factorization. Write A_i for the encoder's D by d Kraus operators and B_j for the decoder's d by D operators. Return success obeys

       d² p = sum_ij |Tr(B_j A_i)|²
            = sum_ij |Tr(A_i B_j)|²
            ≤ D sum_ij Tr(B_j† A_i† A_i B_j) = D².

   The first equality follows by sandwiching each product with Φ. The inequality is the matrix Cauchy–Schwarz bound against the D-dimensional identity, and the last step uses both trace-preserving conditions. Keep the first D coordinates coherently and transfer each discarded basis state by its own Kraus operator to coordinate zero. The decoder embeds the retained space. Only the retained projection has nonzero trace, attaining D²/d².

At D=15 the bare limit is .87890625. At D=14 the hybrid limit is .875. A return above .900 with the following charges excludes both specified small cuts, including the strictly classical and no-record cases. The test does **not** exclude 15 levels plus a flag, which can score .9375 ideally. Neither bound applies to a general hidden rule supplied with a classical description of the preparation and joint access to the reference readout. The proof in items 2–4 assumes quantum interface states and the stated local or channel laws at this level of description.

### B run, diagnostics and calibration

Use twelve qubits, four Bell preparations, four outbound swaps, the S randomization, a 1 μs waiting interval, four return swaps, and four pairwise Bell analyzers accepting the all-target syndrome. A Bell preparation uses H and a controlled bit flip. A Bell analyzer uses the inverse pair and two binary readouts. Each swap can be decomposed into three controlled bit flips. Initial and final bilateral randomization below use eight fresh bits each and the middle randomization uses eight more. Keys have fixed-length insulated paths. No keyed records enter recovery or the scorer before irrevocable outcomes. A separate trusted controller supplies these masks.

Use the following additive budget under the null. Charge .005 for residual bypass events or coupling to other memory, .003 for reference isolation and drift, .004 for the initial state including correlations, .004 for the implemented Bell effect, and .004 for deviation of the middle intervention from replacement with inaccessible key. The total .020 covers arbitrary sign errors within those event distances. Either null then gives less than .900. Under the working model charge the same .020, plus .003 per swap and .005 for the wait and recovery environment. This gives at least .951. A wrong coupling or poorly controlled bath can cause failure even if a coherent path exists.

For three additional fixed 25,000-trial arms, keep the final readout and timing padded to match. The ideal scores are as follows.

|Arm|Intervention|Ideal score|
|---|---|---|
|Omission|Write, randomize S, withhold the return|1/256|
|Dephasing|Write, randomize S, uniformly Z-mask E with four extra private bits, return|1/16|
|Bypass|Leave both swaps and the middle randomization off|1|

Require each mean within .070 of its ideal as a broad diagnostic when the corresponding implementation error is bounded by .050, including at most .001 extra dephasing error. Each outside tail costs at most exp(−20) under that model. The broad intervals overlap for the first two arms. They are checks for gross failures and cannot resolve those two mechanisms at this tolerance. Bypass demonstrates why a disabled erasure can fake the desired observation. More severely, the write and return may act on an unintended coherent cable. Inserting random physical erasures of the named E modes can help localize that path, conditional on the erasures reaching them and no other components.

For a finite way to calibrate the two .004 charges, use the following explicit trust chain.

* Ideal bilateral Pauli averaging uses P* on R and P on S with a uniform four-qubit Pauli P. The d² Bell basis vectors (I ⊗ Q)|Φ⟩ receive their commutation signs with P. For any unequal pair of Q the sign ratio is a nonconstant binary character and averages to zero. Thus the ideal channel pinches in the Bell basis, even against pre-existing side information.
* Apply this averaging just after preparation. If the wrong Bell population is at most .003, the pinched joint input is within trace distance .003 of the desired pure pair times its original side marginal. This follows by summing the positive subnormalized blocks on the wrong components and the missing block on the target. A trusted independent target test on 12,000 calibration inputs must see no failures.
* Apply fresh averaging immediately before the analyzer. Its effective effect is Bell diagonal in the ideal twirl. On each of the 256 trusted Bell inputs test the bare analyzer for 12,000 trials with no wrong accept or reject. Every diagonal deviation is then bounded by .003 at the stated confidence. This is enough for any incoming state including off-diagonal coherences. The analyzer must act only on its declared input and have no access to the masks, prior message or side memory.
* For either averaging operation allow .001 total deviation from an ideal independent uniform implementation, including leakage and reference uncertainty charged to that operation. The calibration assumes ideal independent comparison standards, stable error laws between calibration and science runs, and no context-dependent substitution. Under these assumptions any individual error probability above .003 would pass a zero-error test with probability below exp(−36). The union charge for all 257 checks is at most 257 exp(−36), about 5.97×10^−14 or less. The stringent zero-error gate may reject many physically useful devices. The power calculation for the science runs is conditional on passing setup. For instance, if all calibration errors were as large as .001, zero observations over millions of tests would be extremely unlikely.

The trusted twirls and independent reference instruments are real costs. The campaign cannot certify its own complete isolation. A perfect ordinary calibration record in an exposed test mode may coexist with a hidden recorder on each main trial. In particular, physically keeping a coherent purification of the old S where the recovery can access it is a bypass.

## 4. Higher-level composition

A finite way to probe the information lost by a proposed rule for combining operations is to construct two hidden challenges with identical allowed branch descriptions and different coherent predictions.

Let b be fair. Choose (P,Q)=(I,XZ) for b=0 and (X,Z) for b=1. Use the real Pauli representatives. For a target, the two possible branch products QP and PQ both give the same density-operator channel as XZ, for both values of b. For b=1 their signs differ. Supply the higher apparatus with these branches and a control in |+⟩. The null states that only the pair of separate branch channels and common preparation are available for any subsequent transformation. A fixed transformation of identical inputs has identical output laws. The best guess of b therefore scores 1/2. This does not presume a linear microscopic transformation. It presumes the proposed rule has forgotten all information except that pair of channels.

A coherent circuit has a different interface. Two controlled layers apply P then Q to the zero branch and Q then P to the one branch. The output is

    (|0⟩ QP|ψ⟩ + |1⟩ PQ|ψ⟩)/√2.

A control X readout guesses b perfectly for any target. Overall phase choices of each gate cancel if the same two implementations occur once on each branch. A branch-dependent phase added by the apparatus need not cancel. Completely dephasing the path before recombination also gives 1/2 when subsequent controlled gates preserve that path and the readout is an isolated X measurement. These are two precise ways a branch-only rule can fail.

For C, use one control, one fixed target, one fresh bit, two controlled layers of the displayed form, H before and after and one binary readout. Charge .005 for challenge bias, .010 total for unintended paths and .015 for residual distinguishability as a direct increase in guessing probability under the null. The last requires a bound on **whole permitted downstream observations**, for example via a contractive transformation and bounds on the distinguishability of its inputs. Merely observing approximate equality in a few probes is insufficient for an arbitrary discontinuous transformation. For power allow .005 bias, .005 preparation, .005 per controlled layer, .010 loss or drift, .010 readout and .010 for other paths. A control dephaser, an unused-path monitor and a comparison of the separate branch outputs can diagnose obvious differences. They cannot establish transformation equivalence without a further process model.

The two individual gate choices themselves are distinguishable. The experiment excludes replacing this interface by the pair of branch channels alone. It cannot rule out a fixed ordering of physical laboratory events, a conventional controlled circuit, or a relay of the label b. Indeed the two-layer implementation is a fixed circuit. Claims about indefinite causal order or query complexity would require additional hypotheses.

## 5. Precision with explicit control assumptions

### P. Number of physically distinct responses available to one command

In each train hide a uniform four-bit j from the reader. A controller may select at most D=8 distinguishable programs for the **whole** train, conditional on prior shared information independent of j. Once that program is chosen, the complete downstream transcript is independent of j. Allow the program arbitrary noisy, history-dependent behavior, including response to the probe states, within this restriction. By the address inequality the chance of decoding j is at most 8/16. This includes any command rounded once to one of eight fixed values with stochastic rounding. A single hidden continuous pulse parameter that still depends on j after rounding would violate the premise.

The ordinary reference program is U_j=diag(1, exp(2πi j/16)). Four |+⟩ probes receive respectively 1,2,4,8 calls, all to the same program. Their product, in the corresponding binary order, is

    (1/4) sum over t=0,…,15 of exp(2πi t j/16)|t⟩.

A fixed inverse Fourier transformation followed by four computational basis readouts gives j exactly by the geometric sum. This uses 15 elementary calls. A decoding table matching eight labels and ignoring the rest attains the eight-program ceiling. The general test with 2^b labels costs b qubits, 2^b−1 calls and a calibrated inverse transform. The duration and accumulated phase errors become serious at large b.

Use four preparation gates, 15 calls, four decoder Hadamards, six controlled phase rotations, classical reversal of bit order, and four readouts. Count the decoder's phase reference, coherent timing and control of the small angles as outside resources, held fixed independently of j. The challenge distribution costs .005 and arbitrary hidden leakage .015, giving .520. For power budget .004 preparation, .001 per call, .001 per decoder gate, .004 readout, .005 challenge variation and .010 other drift or path errors. The sum is .048. One way to meet the per-call allowance for a coherent angle offset is absolute error at most .002 rad, since the largest state trace distance is bounded by the sine of half the offset for this gate. Calibration also needs to bound non-phase errors. Control duration, intensity, frequency and number of calls must not transmit j independently. Blocking the phase action while preserving those features tests an obvious bypass.

A controller can violate the single-code premise using only binary symbols on four successive calls to send the four bits, or by varying coarse rotations to synthesize a fine total angle. The result bounds distinguishable programs per train. It does not measure a fundamental number of bits carried by an individual amplitude. The reader's ancillas and phase standard could contain much finer control than the program under test.

### A narrower direct probability test

Suppose one fixed repeated setting has a stationary binary probability among multiples of 1/16. Prepare the ordinary state with probability 17/32 for outcome one, for instance by rotating a qubit by 2 arcsin √(17/32) about Y. At 100,000 trials reject the grid when the mean lies within 1/64 of 17/32. The nearest grid point differs by 1/32. Allow mean errors of .003 under either model with one fixed grid point per block and corresponding conditional concentration. Each tail is then bounded by exp(−2·100000·(.015625−.003)²), less than 1.5×10^−14. Two tails suffice for the ordinary miss probability. This is an optional exercise outside the campaign.

An independent fair switch between 8/16 and 9/16 every trial realizes the target law exactly. Unknown deterministic schedules can match the frequency. More generally every binary output can be generated with conditional probabilities zero or one given a sufficiently rich seed. Grid tests require a hypothesis about the **observable conditional law** or the stability of the latent response, plus control of the intended setting. The cost of resolving a grid spacing h by single-setting sampling grows as h^−2 for fixed margins in units of h.

## 6. Renewal under bounded autonomous dynamics

### A repetition test with no fresh external settings

Consider one fixed repeated cycle, including the preparation, elapsed time, reset and measurement. Under the proposed restriction, outside at most r exceptional ticks the complete relevant state takes B values and the next state and output are fixed functions of that state. The functions are unknown and fixed throughout the run. At exceptional ticks both the output and next state can be arbitrary. An external schedule that switches the functions is either in the state or counted as intervention. A reporting error can flip a bit but must have no feedback on the machine.

Set B=64, r=3, L=128, K=4 and N=(r+1)(B+L)+r=771. For every pair of distinct start indices among the N−L+1 windows compare the length-L binary strings, **including overlapping windows**. Reject the restricted model if every such distance is greater than 2K=8. There are 644 windows and 207,046 comparisons.

At least one uninterrupted segment has length at least B+L, by dividing the nonexceptional ticks among at most r+1 segments. Two of the first B+1 states in that segment are equal. Both have L outputs left including the current one. Determinism gives identical windows. At most K reporting flips can affect at most 2K comparisons within that matched pair even if the windows overlap. This is a deterministic guarantee for each initial state and machine, so an unlimited prior distribution over these machines does not weaken it.

With a conditional chance of a reporting flip at most 10^−5 per tick, the probability of more than K flips is bounded by

    binom(771,5) (10^−5)^5 = 2.241025410624 × 10^−13.

Use a union over subsets of five and condition in time order. This allows errors correlated through the past. An error that modifies the future hidden trajectory is a different intervention.

For comparison a qubit freshly prepared in |+⟩, measured along Z and reset at every tick predicts independent fair bits in the ideal operational model. For power it suffices that no next **reported** bit has probability above .55 conditional on the reported past. For a given pair of windows and a set of eight positions allowed to disagree, each of the other 120 later bits must match a specified earlier bit. In chronological order that earlier bit is already known even if the windows overlap. The probability of all such matches is at most .55^120. Thus the chance of missing rejection is at most

    binom(644,2) binom(128,8) .55^120 < 2.07 × 10^−14.

One qubit, one preparation rotation, one binary read, one reset per 20 μs tick, a detached 771-bit recorder and at most 26,501,888 bit comparisons suffice. There is no fresh setting. For each bit value use 3,200,000 known-input trials of the reporting layer, for a total of 6,400,000. Require zero discrepancies. A stable per-value error probability above 10^−5 passes its calibration with probability at most exp(−32). Charge 2 exp(−32) in total, assuming independent calibration draws and that the same per-value conditional error bounds apply in the run. The test must address the reporting layer only. Measurement fluctuations upstream can themselves be fresh interventions under the restriction.

The result is a disjunction about the size of autonomous state, intervention count and recording assumptions. An ordinary schedule counter with a 771-cell tape of preassigned answers can pass any specified record. A large deterministic microscopic bath, an unnoticed clock phase, stochastic reset noise and feedback to the machine are conventional alternatives. The proof does not estimate the fundamental rate of entropy production. A bound only on initial seed entropy with an unspecified generator is particularly weak for one sequence. Even a zero-entropy generator can have any one prescribed record hardwired.

### R. Finite blank sink for repeated disposal

A separate restricted model assumes an isolated unitary reset with an initially independent pure sink of dimension D and no outside record or additional ancilla available to that operation. Feed m independent uniform basis bits as a 2^m-dimensional mixed state and demand that **all** m output bits be zero. A sequential sequence of reset operations fits this model only if the retained registers, sink and all information-bearing controls have been included. The global input has largest eigenvalue 2^−m. The success projector has rank D. Unitary evolution preserves this eigenvalue bound, hence success at most min(1,D/2^m). A permutation of basis vectors saturates it, for example swapping six of eight input bits with six blank bits for m=8,D=64. More generally a sink with maximum eigenvalue λ gives at most Dλ/2^m.

Use eight fresh input bits in eight qubits and an independently isolated sink. Read all eight output bits. For R charge .005 for challenge variation, .005 preparation or side correlation, .010 readout and .010 leakage. This gives .280 for a six-qubit pure blank sink. A working ordinary model with eight pure blank qubits instead uses eight swaps at .002 each on top of those charges, leaving .954. If a complete record of the inputs can reach the controller it can uncompute the message. A supply of cold ancillas, radiation, a discarded scratch register, a cooling bath, or a failure of the unitary assumption also removes the small-sink bound.

Ordinary quantum mechanics with the very same closed small sink obeys the bound too. This test compares resource inventories. It cannot discriminate against quantum mechanics run under identical restrictions or establish microscopic reversibility. No universal heat or power conclusion follows from a logical count of levels.

## Physical accounting for a synthetic serial campaign

The following is a specification to make the scale of the tests auditable. It includes external standards, masks, resets, diagnostics and logs. It is conditional on operations attaining the stated bounds. I have no evidence that any laboratory attains them jointly. Unknown engineering costs should remain explicit parameters.

Use a common 20 μs slot for scored spins, calibration of quantum devices and reporting calibration. Permit 100 ns per local elementary gate and 300 ns per swap composed of three such gates. Reserve up to 10 μs for reset, isolation changes and logging, leaving 10 μs for the listed operations, including the 1 μs waits. Parallel gates on disjoint pairs are allowed. In G reserve 1 μs for the source circuit, up to 5 μs for delivery and storage, and the special final 50 ns local choice and response window. No claim is made that a particular 100 ns technology can perform that final step. It requires its own faster detector and setting hardware. Storage and transfer errors must already be within the state budgets. In the Bell arm, 24 elementary controlled flips for swaps, eight H or controlled gates for preparation and eight for analysis, mask gates and readouts fit by operating in parallel on the four pairs. In P the 33 listed gates or reads fit even serially at 100 ns per item.

Use one source and eight setting and readout sites for G. A central rig for the other arms can reuse its hardware sequentially. The largest declared live logical register on that rig is sixteen qubits in the working R comparison. B uses twelve, or sixteen if the middle intervention uses a separate four-qubit replacement supply. M uses eight, P four, C two and the autonomous run one. Separate external controllers, generators, protected reference standards, diagnostic inserts, clocks, supports for cooling and discards, and a write-only scorer are required. These do not count as hidden allowances across the specified cuts. A physical connection from them that carries the challenged information across a cut invalidates that inventory.

### Auxiliary controls and counts

In addition to the six primary series and the three B checks, include 25,000 slots each of blocked M, masked-action P (same request traffic but no j-dependent phase), and path-dephased C. These diagnostic variants use the same setting and readout counts as their primaries. Have the first two decoders return a fixed label in the absence of a signal unless their actual electronics produce another guess. Keep the challenge hidden. Gate a clean campaign on means no higher than 1/256+.040, 1/16+.040 and .550 respectively. Under the restricted diagnostic models an arbitrary .020 excess above the first two chance means and .030 above .500 for the third leave at least .020 for sampling error. These controls find gross label transmission or interference with the readout. A device that identifies the diagnostic can defeat them. Preserve every control failure. There is no repeated lottery for passing setup.

|Series|Slots|New challenge or mask bits per slot|Binary readout positions per slot|
|---|---|---|---|
|G|25,000|8|8|
|M and blocked M|50,000|8|8|
|B main and omission|50,000|24|8|
|B dephasing|25,000|28|8|
|B bypass|25,000|16|8|
|C and dephased C|50,000|1|1|
|P and masked P|50,000|4|4|
|R|25,000|8|8|
|Autonomous sequence|771|0|1|
|B calibration|3,084,000|0, fixed reference schedule|8|
|Reporting calibration|6,400,000|0, fixed reference schedule|1|
|Setting generator calibration|20,000,000|8|Recorded as challenges|

The twelve science and diagnostic series consume 300,000 slots, 3,350,000 setting or mask bits and 1,850,000 binary outcome positions. The separate B reference calibration tests the bare preparation and analyzer. Masks for B trials are drawn from the separately trusted masking source. The setup uses a fixed campaign order registered in advance. A known schedule is not a defense against context-sensitive devices. The conditional bounds explicitly have to hold for those slots.

Use an eight-bit generator array also for the shorter ordinary challenges, taking the requisite marginal and not storing unused outputs. With 20,000,000 independent stationary eight-bit calibration samples require empirical total variation at most .0025 from uniform. If the true deviation exceeds .005 then some subset of the 256 labels differs from its true probability by at least .0025. A union over all subsets with the positive deviation sign gives a false pass at most

    2^256 exp(−2·20000000·.0025²) = 2^256 exp(−250).

This also covers all fixed marginals of that one source under unchanged operation. The sample does not prove unpredictability, conditional independence from the device, or no initial common cause. These are separate assumptions. A deterministic published sequence with precisely uniform counts would pass this calibration. The array can be run at one calibration sample per μs. In G use fresh bits locally at each site even though the calibration frequencies were evaluated jointly. The independent trusted Pauli masking source has stricter requirements than this .005 test and is accounted for separately in the .001 or .004 intervention bounds.

Gross totals are 29,784,771 records, 163,350,000 used setting or mask bits including setup, and 32,922,771 other binary readout positions including setup. A 64-byte fixed record per slot, enough for compact settings, outcomes, event flags, relative time tags and trial number, takes 1,906,225,344 bytes. Keep private masks in isolated storage inaccessible until completion if logged. Diagnostic waveforms or independent audit copies cost extra. The schedule at continuous duty takes 215.69542 s, excluding commissioning or reconfiguration downtime. At duty fraction f divide active time by f and add independent setup overhead. Energy needs a power model. For an illustrative aggregate 9 kW service envelope during active operation the allowance would be about 1.94 MJ, plus any idle or refrigeration costs outside that envelope. This is an assumed facility allowance and conveys no lower bound on heat, work or microscopic state capacity. More generally the active supply charge is the time integral of actual source, station, laboratory and support power. Count generators, storage, environmental service, control and reset equipment when measuring that integral.

### What the quoted probabilities cover

Under the stated assumptions, six primary null tails, six B diagnostic tails and three additional diagnostic upper tails cost at most 15 exp(−20). Add the autonomous false rejection bound, 257 exp(−36), 2 exp(−32) and the array false pass bound. The resulting conservative family bound is below 3.16×10^−8. It pertains to treating a violated diagnostic *also* as a discrepancy against its own working model. Gating the main claims on passing diagnostics can only remove false rejections. Analogous operating power for the science runs uses the miss tails, with the much smaller near-repeat probability for the autonomous run. This is not unconditional campaign power, which depends especially on passing the strict reference calibration.

The ceilings depend on postulated budgets for hidden paths and errors. They are not confidence limits on undocumented apparatus. In particular no amount of timing precision, random frequency calibration or successful blind trials certifies absence of an arbitrary unmonitored common cause. If the residual leakage cannot be independently bounded, quote the required leakage **as the conclusion**. For example a lower confidence limit p_L for parity success implies an arbitrary replacement fraction at least max(0,p_L−.75−δ) for a grouped explanation. Under independent contamination divide that positive difference by .25. For an address task with total allowance e the analogous bound is D ≥ ceil(K max(0,p_L−e)). For the bare return cut use D ≥ ceil(d √max(0,p_L−e)), and for the flagged model use D ≥ ceil(d max(0,p_L−e)). One can take p_L equal to the observed mean minus .020 for a fixed score, interpreted as a bound on its average conditional mean. A separate search over cuts, scores or sizes requires a simultaneous confidence adjustment or fresh confirmation.

## Scaling and useful residual claims

Some weaker but explicit alternatives to certifying complete isolation are available.

* Let Λ be prior classical information, and let g be the average over Λ of max_j Pr(J=j | Λ). Repeating the address inequality before pulling out the largest conditional mass gives success ≤Dg. A side path with at most L distinct extra labels gives ≤DLg. A fresh switch that independently chooses a different program on each of t calls can have D^t distinct histories. The control claim is strongest when the apparatus physically latches one command.
* For the parity game, condition on all hidden information used to choose the partition and response strategy. Every deterministic grouped strategy can win on at most 3/4 of the uniform setting strings. Thus success is at most the average conditional mass of the most likely 3/4 of all strings, plus any charged exceptions. If every conditional string mass is bounded by 2^s/2^n, success is at most min(1,.75 times 2^s) before those charges. A marginal frequency test alone provides no such conditional upper bound.
* If a coherent side channel of dimension L crosses the bare return cut, the bare bound becomes min(1,(DL/d)²) when the combined channel still factors through their joint space. With classical flags the Schmidt-number argument gives min(1,DL/d). Hidden prior entanglement can invalidate the factorization premise.
* Counting accessible modes does not bound their information content without a distinguishability, noise, bandwidth, energy or other physical assumption. A local deadline helps enforce a causal partition only under a propagation law and a trusted origin for each setting.

A proposed maximum group size k can be probed at k+1 sites. A proposed memory size m bits can be probed with a single uniformly chosen (m+1)-bit address at once. The latter uses O(m) controlled cells and has a constant ideal gap. A quantum dimension target d=2^m can be probed by m Bell pairs, with quantitative return loss set by D/d. The particular independent readout calibration above costs order d² distinct basis settings. The autonomous test length is order (r+1)(B+L), exponential in the number of state bits log2 B when r and L are fixed. Larger lengths require the fault budget and window length to be re-evaluated. These costs are for the displayed constructions. They do not establish optimal experimental complexity.

## Verification record, exposure and open issue

PREDICT.md preceded all finite controls. The executable check.py and its captured RESULTS.txt cover direct enumeration of small unrestricted group response tables, parity-reduced vertices through eight groups, a small exhaustive label channel, exact sixteenth-root Fourier amplitudes, Pauli action on matrix units and Bell-label differences, code normalizations and attainable scores, an isolated reset permutation, and Pauli order signs. There are 1,408 two-state machine cases before twelve reporting patterns each, overlap checks for length six, and exact rational checks of the main numerical margins. The small enumerations do not substitute for the general algebra. Some controls, such as the communicated last answer, are deliberate sanity checks. Decimal displays are for readability. Decisions in these scripts use integers and fractions.

An additional arithmetic audit checked campaign totals, the combined statistical bound, the small random-access example, the fixed composition pair and the optional grid calculation. The first audit failed at an auxiliary inequality. It rounded the positive exponent 31.878125 down to 31.8 to bound the negative exponential, which was too coarse for the claimed 1.5×10^−14. The original code and partial stdout are audit_initial.py and AUDIT.txt. A repeat with its traceback is AUDIT_initial.txt. The corrected audit.py rounds down to 31.875 and passes, recorded in AUDIT_final.txt. The design, threshold and target bound were unchanged. The main check had no failed attempts. No empirical sample, equipment simulation, reference search or validation of laboratory tolerances was performed.

Exposure was confined to the supplied brief, this investigator's own mathematical knowledge, local generation of these files and standard-library arithmetic. There was no access to other investigators' material, external sources or repository history. Names recalled for later checking include GHZ correlations, Mermin and Svetlichny inequalities, multipartite extensions, random access codes and dense coding, quantum teleportation, Pauli averaging, Schmidt-number witnesses, Schumacher entanglement fidelity, Fourier phase estimation, quantum control of gate order, finite-state pumping arguments, minimax separation and Hoeffding or martingale tail bounds. These are leads for verification, with no bibliographic or priority claims.

Confidence is high in the elementary conditional inequalities and small controls. It is lower in any claim that laboratory boundaries, phase standards and renewal assumptions can be certified together. The ranking is a judgment about those vulnerabilities. The most useful next question is whether an independent bound on information carried by every non-designated path through the memory cut, including timing and shared side systems, can be obtained at a cost growing only polynomially in the number of logical qubits. Without that step the tradeoff bounds are better supported than an attribution to one microscopic mechanism.
