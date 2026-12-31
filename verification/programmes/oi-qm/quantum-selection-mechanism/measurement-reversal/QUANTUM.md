# An observer who keeps the result

## Question and boundary

In finite-dimensional quantum theory, even a controller with the entire measurement apparatus cannot perfectly restore every unknown input on every trial while keeping an informative result. There are two important qualifications. The observer can sometimes **keep the actual outcome and perfectly undo the measurement on selected trials**. A continuous family of possible inputs can also admit informative records without any change in the tested states. The boundary depends on what has to be restored.

Take a lab L with a specified input space, including any degrees of the observer required back in their initial state. Identify a fixed ideal output embedding with this space. Restoring a larger world would in particular have to pass the lab tests. An inaccessible reference R may purify every input density. Give R at least the dimension of L for the worst-case optimization. Other resources start independently of LR, may be mutually correlated, and obey the same quantum dynamics. Allow unitary interactions, ancillas and physical flags without complexity restrictions. Compare the returned lab with the input, allowing a separate surviving memory. If the inverse must reset *every* degree including a blank memory and all correlations, keeping a new readable result already contradicts that specification.

A finite classical result x means disjoint readable alternatives. Informative means that some two allowed preparations give different distributions. One operational guarantee of actuality is that a protected witness of the original outcome agrees with the retained copy on every trial. Equivalently for the bounds, one can keep orthogonal outcome sectors through the recovery. Reading them and forgetting the readout does not affect the returned lab marginal. No independent redraw of a random result establishes agreement. For quantum memory one can take any final reader, including a joint reader of correlated registers outside LR. For such a reader alone, the bounds concern its output, with no assertion of agreement with an earlier event.

Write the complete process on L as an instrument, with Kraus matrices indexed by result, success or failure, and any discarded degrees. The effect for x is the sum of K†K over that result, denoted E_x. It gives probability tr(E_x ρ), and ∑ E_x = I. The successful part has effect A_x ≤ E_x. Retain failure records as well. Fair success means ∑ A_x = pI for 0 < p ≤ 1. The successful channel T has Kraus matrices K/√p. The all-trial case has p = 1.

## Exact optimum for a prescribed record

Measure error δ by the largest trace distance (half trace norm) between the input and the successful output including a reference, over pure inputs on LR. This is half the diamond distance from identity. For fixed successful effects the **least possible error** is

    δ*(A) = 1 − (1/p) min_{ρ ≥ 0, tr ρ = 1} ∑_x ‖√A_x ρ‖₁².                  (1)

For prescribed E and p, minimize (1) over feasible A. The formula gives a lower bound with restricted control. It is sharp if each original branch is a single linear map V_x with V_x†V_x = E_x into all accessible apparatus and lab degrees, while x remains readable. Indeed for any desired success and failure Kraus list K in that branch with ∑ K†K = E_x, apply K V_x⁺ on its image, where ⁺ denotes the inverse on the support. These operators are complete on the image and compose to K. Extend arbitrarily on the unused complement. A physical implementation stores Kraus indices in additional orthogonal flags and extends an isometry to a unitary. Without that access even a single result of effect I could hide complete loss of the input.

### Proof of (1)

Write C_j for the normalized successful Kraus list, and put

    q(T,X) = |tr X|² − ∑_j |tr(C_j X)|².

For a pure input u the difference of the ideal and actual densities is traceless with at most one positive eigenvalue. Its trace distance equals its largest expectation on a unit vector v, giving q with X = tr_R |u⟩⟨v|. This X has trace norm at most one by trace norm duality. Every density ρ occurs by taking v = u a purification. Enlarge the test set to the entire trace norm unit ball for an upper bound.

Minimize the maximum q. Feasible lists, viewed as one positive Choi matrix per branch with fixed effect, form a compact convex set. The payoff is affine there and linear in the outer product of the vectorized X with itself. Allow convex mixtures of tests, which do not change a maximum. We can exchange minimum and maximum by finite-dimensional bilinear minimax. Briefly, for any level strictly below the minimum maximum, each channel admits a test beating that level on an open neighborhood. Compactness gives a finite cover. The convex compact set of their payoff vectors is disjoint from the closed box with all coordinates at most that level. Strict separation gives nonnegative weights by unboundedness of the box below. Normalizing gives a mixture guaranteeing the level.

In fact one test dominates each mixture for **every** channel. Absorb square roots of weights into matrices Y_i and take

    s² = ∑ |tr Y_i|²,       Z = ∑ conjugate(tr Y_i) Y_i / s.

If s vanishes use zero. Otherwise tr Z = s and ‖Z‖₁ ≤ 1 by Cauchy–Schwarz. Applying that inequality to each C_j gives q(T,Z) ≥ ∑ q(T,Y_i). Thus the exchanged maximum uses a single X.

For fixed X, minimize q by maximizing each branch's squared amplitudes. Write C_j = W_j √A_x /√p within that branch. The W_j stack to an isometry on the support and can vanish on its complement. Any unit Euclidean combination of them is a contraction. Maximizing the squared amplitude of this combination gives the sum of squared amplitudes by Euclidean duality. Trace norm duality then bounds its optimum by ‖√A_x X‖₁²/p, attained with a single polar unitary. Replacing X by √(XX†) preserves those norms and can only increase |tr X|. A positive test can be normalized to trace one by homogeneity since the payoff on densities is nonnegative. Thus the enlarged minimax value is attained on a density test available before enlargement, proving a matching lower bound. This proves (1), including attainability.

Perfect recovery has an especially simple criterion

    p ≤ ∑_x λ_min(E_x).                                                   (2)

Every successful K must send each input ray into itself, including the possibility of zero, since a positive sum returning a pure state cannot have support elsewhere. Superpositions force each K to be scalar. Fairness is therefore automatic for exact restoration of all rays. Conversely take A_x scalar with coefficients bounded by the indicated minima and summing to p. On successful trials the actual x survives but gives no information about the unknown input conditional on success. Even all-trial inversion can retain genuine randomness. A fair coin controlling a known unitary can be kept while a second controlled interaction applies the inverse.

## Sharp curves and a laboratory test

Prepare two orthogonal unit vectors in L, labelled 0 and 1. Let a_i(x) be their outcome distributions, b_i(x) their joint probabilities of success and x, and p the mean success probability. Prepare the equal coherent superposition tagged by orthogonal states of R. Conditioned on success, test return to that same entangled state. Its pass probability obeys

    F ≤ (1 + H/p)/2,       H = ∑_x √(b_0(x)b_1(x)).                       (3)

Indeed each successful Kraus matrix contributes the squared modulus of the sum of its two diagonal entries divided by 4p. The vector of each diagonal across the branch has squared norm at most b_i(x). Apply the triangle inequality. This test works even for unequal success rates.

For fair success δ ≥ 1 − F. If E_x = a_0(x) P_0 + a_1(x) P_1 for two complementary nonzero projections of arbitrary ranks, take vector i in the range of P_i. Then both bounds are equalities at optimum for prescribed b. Use K_x = √b_0(x) P_0 + √b_1(x) P_1. For equal success rates the normalized channel mixes identity with conjugation by P_0 − P_1 of weight (1 − H/p)/2. The entangled test detects every such phase flip. This covers a continuum of inputs, including superpositions inside degenerate sectors.

Here is an explicit optimization over which trials to keep. Set h = ∑ min(a_0,a_1). For p ≤ h use both b_i equal to the pointwise minimum scaled to mass p, achieving the arithmetic mean bound H ≤ p. For p > h take

    b_i = min(a_i, t_i a_{1−i}),      t_i ≥ 1,

choosing each threshold for mass p. If the common support runs out, keep all its available mass and fill the remainder where the other distribution vanishes, interpreting t_i as infinity. For unequal rates with only the mean p prescribed, use a **common** threshold for total mass 2p. Such state-dependent selection has no single normalized linear successful channel in general. These rules maximize H. On common support the derivative in coordinate i of the geometric mean is at least 1/(2√t_i), with equality wherever b_i is below its cap a_i. Consequently its concave tangent bounds the gain from any feasible change by the sum of these constant prices times the changes in mass, which cancels. On one-sided support the gain is zero and a positive price occurs only at zero allocation, preserving the inequality.

For a simpler test set D = ½∑|a_0 − a_1|, so the optimal guessing probability from x is (1+D)/2 with equal priors. Set d = ∑|b_0 − b_1|/(2p). Failures imply D ≤ pd + 1 − p. Factoring differences into sums and differences of square roots and using Cauchy–Schwarz gives H/p ≤ √(1−d²). Hence

    k = max(0, 1 − (1−D)/p),       F ≤ (1 + √(1−k²))/2.                    (4)

The symmetric binary distributions (1±D,1∓D)/2 attain (4) with b_i given by the same pair at k multiplied by p. In particular D = 0.8 permits exact return on 20% of trials. At 50% success the maximum pass rate is 90%. An experiment should count all attempts, calibrate both distributions and independently test the tagged superposition with the same device. For copy disagreement probabilities e_i, coupling gives D_reader ≥ D_witness − (e_0 + e_1). A protected witness itself imposes the full bound. For quantum memory, (4) also holds with D the trace distance of the two unconditional memory states **after a physical success instrument**. Each unconditional state here is the sum of the subnormalized success and failure states. The reader must be executable in that very experiment without changing the tested successful lab marginal. Including an unmeasured coherent control via a counterfactual incompatible reader can violate (4), as shown in REVIEW.md. Reading the positive spectral subspace of their difference realizes that distance. This includes joint access to a decoding key, even if the recorded register alone is uninformative.

## When only specified states must return

For any family of joint densities σ on LR, even continuous, the possible record and reference statistics under exact all-trial restoration are precisely those obtainable by a commuting family of positive effects B_x summing to I with every B_x ⊗ I commuting with every σ. Reversibility of a particular apparatus additionally depends on the degrees of freedom under control. Sufficiency follows by applying √B_x. Necessity follows as below.

Restrict L to the span of the marginal supports. A finite convex mixture ω of those marginals is faithful there and fixed by T, so all Kraus matrices preserve that space. For each Hermitian H fixed by T†,

    ∑ [H,K]†[H,K] = T†(H²) − H².

Its expectation in ω vanishes. Thus every K commutes with H. Each E_x and every iterate under T† therefore commutes with all such H. Take simultaneous subsequential limits B_x of bounded Cesàro averages of these iterates. They are fixed by telescoping, hence mutually commuting. For any Y fixed by T, [B_x,Y] is fixed and has zero trace pairing with each fixed H. It then pairs to zero with every Hermitian observable, since averaging that observable under T† has a fixed limit along a subsequence without changing the pairing. Thus [B_x,Y] vanishes. Apply this to every reference block of σ. Each block is fixed and has identical pairing with E_x and B_x, proving the claim.

For example σ_t = t |00⟩⟨00| + (1−t) |11⟩⟨11| on LR permits an informative sector copy for every t in [0,1], perfectly correlated with R. The same marginals from the coherent pure states with amplitudes √t and √(1−t) forbid that copy. Testing only the marginal would miss that difference. There is no uniform approximate analogue from trivial commutant alone. For ρ_t = (I + tZ + εX)/2 with Pauli matrices and |t| ≤ √(1−ε²), 0 < ε < 1, the common commutant is scalar. Reading Z changes each state by trace distance ε/2 yet distinguishes endpoints with D = √(1−ε²).

## Objection and adversarial checks

A coherent inverse can erase every measurement trace and restore interference. With a surviving orthogonal copy the lab marginal is already a sum over alternatives, even if nobody opens the memory. Erasing only some copies cannot evade (3). If no readable record survives, the premise of the test is gone. Pre-existing side information about the preparation, access to the protected reference, and dynamics outside the quantum instrument model also require separate analysis.

Prediction before running the check. For all ordered pairs of three-outcome histograms of six counts and each positive integer mean kept count through six, no integer thinning beats the threshold rule, with or without fairness. For counts (5,1,0) and (1,2,3) at four, the optimal unnormalized affinities in count units are √3+√2 and 2+√2 respectively. For three qubit branches K_j = √0.3 I + √(1/30) n_j·σ at equally spaced equatorial angles, (1) gives 0.1. The channel has total Pauli conjugation weight 0.1 and the maximally entangled test catches it all. Unitary corrections cannot lower that witness error. Combining adversarial complex tests should never beat the single dominating test.

The run matched all predictions. No violations occurred among 4,704 histogram and rate choices or 512 independent branch rotation lists. The asymmetric example also defeats treating the simpler variation bound as the optimum for every histogram. Its bound on affinity is √12 in count units, strictly above both optima. Grid search compares feasible integer alternatives against continuous caps. The trine check probes selected complex matrices, including non-Hermitian ones. Neither finite test establishes the general optimum. There were no failed runs.

Inspection was confined to the supplied brief and my own work in this directory. No external sources, inherited results or other investigations were used.
