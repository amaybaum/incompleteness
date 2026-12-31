# Which finite contacts expose hidden dependence?

## Finding

For the supplied family, a single setting-independent ensemble of deterministic response tables must have remote dependence somewhere on a set of measure one if it supports **all** the finite circuits with unbounded fresh partners. This follows using finite menus of finite circuits only. Under the additional operational requirement that the record and each wing's output jointly obey no-signalling, a free record's sharp mean absolute bias for a given implemented test is **1−r** where r is the implemented visibility, for the full family with both high-visibility closures in section 6. A finite cap can allow greater predictability. Simultaneous attainment for every input is possible. Thus the two free x reads are completely unpredictable to such records. Most finite rotated tests retain a predictable part.

For n contacts allowed per test per wing, take the infimum over permitted menus of the maximal local weight ℓ, and separately the infimum over menus of the sharp upper bound on common-record bias at a free pole. With enough settings the two optima are both

    K/√n + O(1/n),     K = π²(2 + √2 asinh 1)/16 ≈ 2.002574.

There is a tight joint constant when the number m of settings per wing is comparable to √n. A trimmed distribution of shared local thresholds proves necessity against arbitrary Bell witnesses and arbitrary menus in this family. A nonuniform alternating menu attains the bound. I also get tight powers for total pulse counts, trial counts with fixed independent sampling, a duration grid, and adversarial timing errors. These conclusions are conditional predictions. No novelty claim.

## 1. Hypotheses, operational targets and quantifiers

Use L=π/2. Write t=α on A and t=β−L on B, so the supplied product mean becomes r_A r_B cos(t_A−t_B). Represent signs by lifts of the angle on the circle of length 2π. Adding π at a vertex negates that same output. Physical setting directions modulo reversal lie on the projective circle of length π. Distinct implementations can have distinct r at the same direction. Use

    u(t) = dist(t,πZ),    v(t)=L−u(t),    w(t) = √(u(t)²+v(t)²).

The least absolute commanded rotation is u on A, v on B, by free reversal. With up to n equal pulses as in the contact construction the maximum visibilities are

    r_A(t) = cos^n(u(t)/n),    r_B(t) = cos^n(v(t)/n).

For necessity I assume the only ways to turn the test are the given rotations and attenuations, or their product compositions. This includes an extension to unequal pulses if each multiplies complex equatorial response by cos(x) exp(ix) for signed dimensionless angle x. Reduce each x modulo π to [−L,L], since the two sign changes cancel. With k≤n pulses pad to n with zeros. The sum of reduced absolute angles is at least the least commanded rotation. Concavity of log cos on [0,L), and its monotone decrease, give the claimed caps even in this extension. A zero factor is immediate. Equal pulses attain them. The total interaction time of such a setting is ≤L/κ at every n. I charge no time for partner preparation or switching. All upper certificates below require only equal-pulse settings, including the free x read, except where a changed control model is explicitly considered.

Each run produces two binary outputs. The target has unbiased marginals, hence is fully determined by C=E[AB]. All chosen circuits are independent local implementations in the sense needed for the stated product attenuation. I assume every required setting pair can be freely selected with the same ensemble of response-relevant variables. Shared randomness and response seeds can be included in that ensemble if independent of choices. A complete prestate containing seeds determining the choices lacks this independence. For changing menus a uniform hidden statement across menus requires a common ensemble and common interpretation of shared inputs. Context dependence within a wing may be incorporated by labelling the full local implementation. A fresh model for every menu gets finite bounds for each menu. Reversal is postprocessing of the same reading. For continuous controls specify the law at each intervention. Agreement almost everywhere under a single sampling law could leave exceptional controls unspecified.

Let ℓ(P) be the supremal weight of a local table in a decomposition of the full table P into a local and an arbitrary nonnegative normalized residual. The residual automatically has operational no-signalling if P does. Local randomness can be sampled in advance. The least fraction of deterministic response tables that need some remote dependence is 1−ℓ in the infimum sense, since any residual can be realized with independent seeds and unrestricted joint responses to both choices. This p counts a property of an entire table. The claim p=1 remains silent on the fraction of trials on which the observed pair differs from some chosen local simulation.

For a record Z I require measurement independence and no-signalling of (A,Z) with respect to y and (B,Z) with respect to x. These conditions imply no-signalling conditional on Z, up to null sets for each finite menu. They apply, for example, to a readable common prior record when the no-signalling premise covers experiments sorted by that record. They do not follow from the usual unconditional marginals of A,B alone. I make no assumption of no-signalling conditional on every microstate.

## 2. A sharp record result for any unbiased binary table

A sharp bound at one input optimizes over records for that input. A single record attaining all the separate bounds requires its own construction.

Construct a signed bipartite graph with each implemented input i and its reversal −i. Edge cost

    d(i,j) = Pr[outputs disagree] = (1−C_ij)/2

uses the sign-adjusted product on the two signed inputs. In particular d(i,−j)=1−d(i,j). Let D be shortest-path cost, using infima of finite paths for an infinite family. Reversal is an isometry. D(i,−i)≤1 by going through any opposite input.

* Each deterministic local table has a disagreement somewhere on each path from i to −i. Thus ℓ≤inf_i D(i,−i). The proof works even if the nonlocal complement has arbitrary remote responses. Every term is a probability over all runs for that input pair.
* Put m_i(Z)=E[output at i | Z], with the remote input omitted using record no-signalling. Conditional on Z the triangle bound |m_i−m_j|≤2 Pr[disagreement | Z] holds. Sum along a path, use m_{−i}=−m_i and average over the common record law. This gives E|m_i|≤D(i,−i). The optimal guessing probability from Z for this input is (1+E|m_i|)/2. Total variation of the joint law of the bit and record from a fair bit times the record law is E|m_i|/2. This handles general records and all functions of them, including a jointly readable tuple when the tuple satisfies the premises. A rare deterministic subensemble of mass at most D can remain possible. For any b>0, Pr(|m_i|≥b)≤D/b.
* **Sharpness at any chosen i.** Let f(j)=D(j,−i)−D(j,i). It is odd under reversal, bounded by D(i,−i), with f(i)=D(i,−i). Its edge variation is ≤2d. Take a free fair record z=±1 and set

      P(a,b | x,y,z) = [1+a z f(x)+b z f(y)+ab C_xy]/4.

  The inequalities |f(x)−f(y)|≤1−C_xy and |f(x)+f(y)|≤1+C_xy follow by also using reversed edges. They give positivity of all four cells. Marginals are local conditional on z. Averaging gives precisely the target. Thus no stronger universal single-input bias bound follows from the probabilities and record premises. The construction is a probabilistic extension. Existence as a record in a specific microscopic theory needs further justification.

For finite tables paths are computable by ordinary shortest paths. Replacing measured costs by upper error bounds works edge by edge. A uniform additive uncertainty e on each of N costs adds at most Ne. For approximate record no-signalling one can insert the expected absolute changes of a vertex's conditional mean when switching neighbours into the triangle argument, divided by two. This requires the common record law. Amplification through long paths makes unquantified small errors unsafe.

## 3. Local certificates and exact ideal menu cost

On the projective circle put a nonnegative measure ν of total mass a≤1. For each cut T sampled with this mass take the local signed assignment

    sign_i = R (−1)^floor((t_i−T)/π)

for the same fair R on both wings. On the short lifted arc of length s∈[0,π] between any two signed angles, the mismatch mass is ν(arc), with endpoints treated consistently. One may place point masses strictly between the relevant marked angles. For coincident or reversed directions use respectively the empty or whole circle. If this mass is ≤d for **every signed edge**, the complementary bound follows by reversal. Each pair's two disagreement cells and two agreement cells share their mass equally. Subtract this local subtable from P to obtain a nonnegative residual of mass 1−a, proving ℓ≥a. In particular ℓ is also a lower bound on the allowed bias for any input, by exposing local assignments on that branch and using a separate flag on the residual.

With ideal visibility let d₀(s)=sin²(s/2). It is superadditive for sums ≤π by

    d₀(x+y)−d₀(x)−d₀(y) = 2 sin(x/2) sin(y/2) cos((x+y)/2) ≥ 0.

Let the smaller wing have m distinct directions. Sort them and consider successive cyclic gaps g. Allocate local mass 2d₀(g/2) in each gap, with a fair overall sign. For each opposite input in a gap, at distances a,b from its two endpoints, the mass there can be split into left and right mismatch amounts bounded respectively by d₀(a),d₀(b). Indeed d₀(a)+d₀(b)≥2d₀(g/2) by the cosine addition identity since g≤π. The split can take left amount min{d₀(a),2d₀(g/2)}. This increases with a and can be implemented by a shared cut, with any residual mass placed just before the gap ends on a finite menu. For an infinite opposite menu one may assign its bit directly from this split and a uniform latent variable in the gap. Endpoint coincidences just copy the endpoint sign. All other crossed gaps cost at most d₀(g) each. Superadditivity bounds each full arc, including the complementary one. Total mass is ≤d₀(π)=1.

The function 2d₀(g/2)=1−cos(g/2) is convex on [0,π]. Jensen's inequality gives

    ℓ ≥ 2m sin²(π/(4m)) = π²/(8m) + O(m^−3).

This lower bound survives arbitrary product attenuation by applying independent local output flips of mean r_i to the ideal decomposition. It decreases with m. Equality in the ideal problem is attained by an alternating path of 2m equal steps around the projective circle, ending at the first input reversed. The resulting path cost also attains the least possible bias bound for its starting input. This ideal regular arrangement is a comparison and an infimum via finite implementations. The given finite contact law does not make all its rotated tests sharp.

### A finite, exactly certified example

Use three physical controls on each wing, the free x read and turns ±π/3. For each turn use 32 fresh partners with signed pulses of magnitude π/96 and contact duration π/(96κ). In the following ordered list a leading minus reverses the recorded output, and the argument is the actual signed turn from x.

    A(0), −B(−π/3), A(π/3), −B(0), −A(−π/3), −B(π/3), −A(0).

These lifts have centered angles jπ/6. Put r=cos^32(π/96). Four adjacent products equal r cos(π/6) and two equal r² cos(π/6). Thus

    I=3−cos(π/6)(2r+r²) ≈ 0.460534976.

The strict I<1/2 follows even from r≥1−π²/576 by the quadratic cosine and Bernoulli bounds. The complementary local weight is exactly determined. Put mass equal to each adjacent cost in its gap, totalling I. Every signed cross-wing arc has one, three or five gaps. One gap fits by construction. Three have mass ≤I<1/2 and exact cost 1/2. Five have mass I minus the omitted cost and fit by reversal. Thus ℓ=I. Starting anywhere around the path gives D≤I at every one of the six inputs. Exposing the local assignments while keeping only a flag on the unbiased residual attains E|m|=I simultaneously at all six, within this menu. Consequently p≥0.539465 approximately and the guessing probability is at most about 0.730268. The supplied CHSH target alone gives p≥1/16. This example uses a different menu and a specified partner budget. This value is exact for the particular angles, without claiming they optimize all three-control designs. Adding further settings can destroy the equality construction on the smaller table. The finite equatorial controls alone do not provide the other experiment’s perfectly anticorrelated cell.

## 4. The joint menu and contact limit

Take at most m inputs per side and at most n fresh contacts per input per wing. Write h=n^(-1/2), q=2mh, and define

    U_μ(t)=√(w(t)²+4μ),     S(μ)=∫₀^π dt/U_μ(t)
           =2√2 asinh[L/√(L²+8μ)],
    F(q)=max_{μ≥0} { (1/2) ∫₀^π U_μ(t) dt − μ q }.

For q below q*=S(0)=2√2 asinh 1, take the unique μ>0 with S(μ)=q. For q≥q* take μ=0. This follows by differentiation. For q tending to any fixed positive value, the infimum of ℓ over menus equals h F(q)+O(h²), evaluating F at the actual q. The same holds for the infimum of the record bias bound D at the free A pole, or at the free B pole by symmetry. The universal local lower bound needs only one wing limited to m. Arbitrarily large menus give the same formula with μ=0. The proof also covers any fixed starting direction implemented with maximal visibility.

### Lower bound valid against every witness

Put s equal to the signed arc length in [0,π]. For s≤L, log cos x≤−x²/2 gives

    d ≥ [1−exp(−(s²+h²[u(t_A)²+v(t_B)²])/2)]/2.

For s≥L the simple d≥1/2 suffices. For fixed bounded μ there is a constant c such that the base measure with density

    f_μ(t)=(1−c h) h U_μ(t)/2

satisfies ∫_arc f_μ ≤ d+μ h² on every signed edge for sufficiently small h. To see this, for s≤M h use the Lipschitz bounds on u,v,w,U_μ. The preceding exponential bound gives d+μ h² ≥ (s²+h² U_μ(t_A)²)/4 − O_M(h³). The unscaled integral h∫_arc U_μ/2 is h s U_μ(t_A)/2 + O_M(h³). The square (s−h U_μ(t_A))² is nonnegative. Since w≥L/√2, the cost plus μ h² is bounded below by a positive multiple of h². A relative reduction O_M(h) therefore suffices. For M h≤s≤L use d≥d₀(s)≥s²/π² and take M larger than π² max U_μ/2. For s≥L the whole base mass is O(h).

Trim from this measure the first μ h² of mass in each direction starting at every input of the smaller wing. Trim the union of these portions, with overlaps counted once. Each signed arc starts from such an input in one of its two orientations. Its remaining mass is ≤max(0,∫_arc f_μ−μ h²)≤d. The threshold construction now gives

    ℓ ≥ (h/2) ∫₀^π U_μ dt − 2m μ h² − O(h²).

This trimming step explains why the bound still holds for uneven menus, arbitrary extra inputs on the larger wing, and all Bell tests at once.

### Matching attainable upper bound

Choose N even by rounding S(μ)/h down to an even integer, so N≤2m. Starting at t₀=0 mark t_j in increasing order by equal increments of ∫dt/U_μ from 0 to π, ending at t_N=π. Alternate A and B. The endpoint is a relabelled first input. Each intermediate point uses its own least signed physical turn, divided into n equal contacts with fresh partners. Reverse its output if required by the lift. Then s_j=t_{j+1}−t_j=h U_μ(t_j)+O(h²). Expansion of the actual maximum product visibilities gives

    d_j = (s_j²+h² w(t_j)²)/4 + O(h³)
        = (h/2) ∫_{t_j}^{t_{j+1}} U_μ dt − μ h² + O(h³).

Indeed log cos(x/n) times n is −x²/(2n)+O(n^−3) uniformly for |x|≤L. The variation of the squared turn angles across a step costs O(h³) and the spacing error contributes a squared difference. Summing N=O(1/h) terms gives the upper bound hF(q)+O(h²). With μ=0,

    F(q*) = (1/2) ∫₀^π w dt = K.

The step count there is about 2.493√n. Equal spacing gives the right power but loses the opportunity to compensate for the angle-dependent visibility.

When q→0 the ideal gap bound and the regular alternating menu with n equal pulses per rotated setting sandwich the optimum between 2m d₀(π/(2m)) and that value plus O(m/n). This also treats fixed m. Together these bounds give the tight order max{1/m,1/√n}. For a desired obstruction ℓ≤ε, a free-pole guessing excess O(ε), or both, the orders m≈1/ε and n≈1/ε² are sufficient and separately necessary in this resource model. The pulse cap is per implemented setting in a run, with two independent circuits per pair. A common cap on worst-case combined pulses has the same power, possibly a different constant.

## 5. Exact finite access, ideal closure and records

Take the joint family of every finite supplied circuit. For any ε>0 a finite path from A's x read to its reversal costs <ε. Thus ℓ=0 even though **every finite menu has positive local weight**. No ideal rotated input has been silently inserted. A countable nested union of the requisite menus suffices. A decreasing intersection or countable-path argument avoids demanding a common null set over all possible continuous inputs.

For any actual setting i of visibility r, include a finite path through opposite settings close to its direction and to the reversed direction, and nearly ideal alternating settings in between. For example start a regular path at that direction on the opposite wing, with its endpoint reversed, then attach i to the first point and −i to the last. Make the two connecting costs as close to (1−r)/2 each as desired using fresh partners. The interior total tends to zero by the same finite constructions. Hence D(i,−i)≤1−r. Conversely expose independent erasure flags with success probabilities r_A(x),r_B(y), and fair independent fallback bits on each wing. They can be generated by one uniform threshold per wing compared with its local r, plus one fair fallback bit per wing. Conditional on the record use the ideal cosine behaviour when both succeed, a local fair bit for a sole successful wing, and the recorded fallback bit whenever a wing fails. The successful marginal is always fair no matter what happens opposite. This is a common free record with conditional no-signalling and the precise product attenuation on averaging. It attains

    E|m_i| = 1−r,     p_guess(i | Z) = 1−r/2

simultaneously at every actual input. Here the ideal behaviour is a probability kernel in a logical extension, with no extra laboratory setting required. This countermodel only addresses the stipulated measurements and table-level constraints. A further physical theory of intermediate contacts could exclude it.

At finite cap n and unrestricted menus, for fixed r>0 a given input obeys the sharper expansion D(i,−i)=1−r+K h+O_r(h²) in the full capped family as h→0. The attachment argument gives the upper estimate. For the lower use the untrimmed μ=0 measure of section 4. A path from i to −i covers the projective circle with multiplicity at least one by concatenating its shortest lifted arcs, since the net displacement is an odd multiple of π. Interior edges dominate the measure of their arcs. Each terminal edge costs at least (1−r)/2 plus r s²/π² for s≤L, and at least 1/2 for s≥L. Relative to (1−r)/2 plus its arc mass the shortfall is O(h²/r) by maximizing O(h)s−r s²/π² on the short side. The long side has no shortfall for fixed r and small h. This proves the estimate, also for r bounded away from zero along a sequence. At r=0 the exact bound is 1. A measured or physically added ideal rotation is a new input. A claim about ideal limit tests as random variables needs an operational realization or an extension assumption. Bounds for finite tests and limits of their guessing advantages require neither.

### The record hypotheses matter

1. Under bare no-signalling of the two displayed outcomes a fair free seed R can set A=R for all inputs, with B=R times a sign of conditional mean C_xy generated by another independent seed. This deterministic completion with both seeds predicts A completely. Knowing R on A alone is compatible with no-signalling of (A,R) and of B separately. Access also on B would reveal remote dependence in (B,R). The published starting premises alone do not establish the stronger record theorem.
2. Even a common free record preserving both joint no-signalling requirements can predict every parity. Draw one uniform U and choose the parity + iff U≤(1+C_xy)/2. A fresh fair bit and that bit times the parity supply the outputs. Conditional on U each marginal is fair. No inference of joint randomness, independent trials, ontology or Hilbert-space structure follows.
3. Even when p=1 globally, per-context corrections to a local model can be small. For ideal directions the uniform threshold model has disagreement s/π. Use an independent shared uniform seed and let B, knowing both inputs and the threshold, flip only the overrepresented agreement or disagreement class with the probability needed to reach d₀(s). The exact correction probability is |d₀(s)−s/π|, at most about 0.106 by differentiation. The fair overall sign keeps marginals uniform. Apply the same local attenuation flips to both models for the real circuits. This distinguishes a set of globally nonlocal response tables from a frequency of overt communication or correction events.
4. A small per-edge bias in the ensemble cannot be discarded for arbitrarily large menus. For instance if each context law on response tables differs from a reference by total variation ≤η, the reference local weight is at most the observed path sum plus Nη. This follows by bounding each disagreement probability separately. Without a common distribution, input-labelled local preassignments can reproduce the desired pair on each chosen context.

## 6. Which controls are necessary?

There is a criterion independent of pulse details, valid for arbitrary subsets of the planar product-visibility family. For each wing let H consist of projective directions approached by actual settings with r→1, allowing constant sequences. These sets are closed. Then

    ℓ=0  ⇔  H_A = H_B = the full projective circle.

Sufficiency follows by approximating any finite regular alternating menu to arbitrary accuracy, always choosing the relabelled endpoint consistently. For necessity, if one H is incomplete, take a closed arc J of positive length inside a missing open arc, leaving a buffer of width b>0 with b<L. On that wing all settings in the buffered arc have r≤1−η for some η>0, by compactness. Any signed edge meeting J with s≤b has cost at least η/2. For s>b cost is at least min(d₀(b),1/2)>0. A threshold law supported on J with sufficiently small positive total mass satisfies every capacity, so ℓ>0. The proof needs only the product form, bounded visibilities, and the angular geometry.

Moreover, for any input with r>0, equality D(i,−i)=1−r holds iff the two H sets are full. For the converse, adjoin an ideal copy of i. A missing open arc still contains a smaller missing open arc. In any original path replace only its endpoints by this ideal copy and its reversal. The two terminal costs become related by d_old=(1−r)/2+r d_new, and other costs satisfy d_old≥r d_new. Thus D_old≥1−r+r ℓ_enlarged >1−r. This shows exactly when the residual predictability floor is tight.

For the given controls a total interaction time cap T per test still permits zero local fraction with unlimited partners iff κT≥L on both wings. Smaller budgets miss an open set by the triangle inequality for turns. With arbitrary lossless angular controls a dense subset already suffices, even without fresh partners. With just one high-visibility wing and poor coverage on the other, or with fixed positive losses on an open interval on one wing, access to many angles alone fails. These conclusions depend on the available controls.

## 7. Resource variations

### Total pulses across distinct setting implementations

Suppose the sum of the pulse counts of the menu entries on just one wing is ≤T, allowing completely uneven counts and unrestricted opposite resources. The local fraction is Ω(T^(-1/3)) for large T. This counts each full implementation once and gives no credit for sharing preparation of a prefix. It is a different accounting from per-run cost.

Set b=T^(-1/3). Choose a fixed central arc J about π/4 separated by a fixed positive margin from both free poles. Use base density c b on J. For an edge intersecting J with length below a fixed small s₀ both endpoints are away from their free poles. A budgeted input using ≤b^(-2) pulses then has loss at least c₀ b² by the visibility cap, for a fixed c₀>0. Thus d≥c₁(s²+b²) there. Larger s have a fixed positive cost floor. Small enough c makes the base mass fit all such edges. There are at most b^(-1) more expensive settings. Near each, trim the first π² c² b²/4 of base mass in both directions. This suffices because d≥s²/π² on short arcs and max_s(c b s−s²/π²)=π² c² b²/4. The surviving mass is at least (c |J|−π² c²/2)b, positive for suitable c. The regular construction m of order 1/ε and n of order 1/ε² matches this budget power on both wings. Bounds apply even if all extra opposite settings are free.

### Grid precision

Let Δ be a dimensionless duration step, so a time step τ corresponds to Δ=κτ. First suppose π/Δ is integral, available pulses include multiples of Δ, and the only allowed reduced nonzero pulse magnitudes are ≥Δ. The same lower bound holds with just that reduced minimum. For exact settings on this grid, uniform caps m,n give the tight order

    max{1/m, n^(-1/2), √Δ}.

Indeed ∑ x_j² ≥ Δ∑ |x_j| on reduced pulses. Thus r_A r_B≤exp[−Δ(u_A+v_B)/2] with u_A+v_B≥L−s. For s≤L/2 the disagreement cost is at least a constant times s²+Δ. For s≥L/2 it is bounded below by a fixed constant. Uniform threshold density c√Δ fits all edges. For the upper bound, to implement a target unsigned turn z≤L choose pulse size p=Δ max(1,ceil(z/(nΔ))) and k nearest integer to z/p, allowing zero. Then k≤n, p≤L/n+Δ, net angular error ≤p/2, and loss ≤k p²/2=O(1/n+Δ). Use the signed equal-pulse rule and an alternating menu of order min{m,(1/n+Δ)^(-1/2)} settings per wing. For nominal step s each cost is O(s²+1/n+Δ), including a crossing of an angle representative boundary with suitable relabelling. This gives the stated order. Trivial constant bounds handle large errors.

With unbounded pulse and menu counts the sharp leading constant is π√L/2 in units √Δ. The density argument of section 4 with h=√Δ, μ=0, w replaced by √L uses u_A+v_B≥L−s and yields this lower constant with O(Δ) error. Snap target turns to the nearest multiple of Δ and use only pulses of size Δ. Take N nearest even to π/√(LΔ) alternating steps. The actual signed spacing is √(LΔ)+O(Δ) and each near-neighbour sum of absolute implemented turns is L+O(√Δ). Expansion of cos^k Δ gives cost LΔ/2+O(Δ^(3/2)) per edge. This attains the claimed constant. Raw grid size alone can mislead. If arbitrarily long integer multiples of Δ are legal and Δ/π is irrational, reduced rotations are dense modulo π. This follows, for example, by pigeonholing multiples to obtain arbitrarily small nonzero residues, then using their multiples and signs. Approximating each tiny equal turn with such a long contact restores the full high-visibility closures if the product law holds for all those durations. A reduced-angle floor or a duration restriction matters.

### Bounded unknown timing errors

Now fix a different model. For each setting a pulse list is fixed in advance, each signed turn is changed by at most δ in dimensionless units, and each setting can be perturbed independently. Errors may be fixed by setting across runs. There is no recalibration after observing the perturbations. For a robust certificate the minimax order is

    max{1/m, n^(-1/2), δ^(1/3)}.

For the upper choose k of order min{n,δ^(−2/3)}, using equal nominal turns. Net angular error ≤kδ, and visibility loss is O(1/k+kδ²) by summing squared pulse sizes for small δ and sufficiently many pulses. For s the nominal angular spacing, d=O(s²+1/k+k²δ²). Balancing the last terms and choosing the menu size accordingly gives the upper bound uniformly. Reversing the same implemented input is a relabelling. The bound also holds upon averaging setting noise with these pointwise bounds if the target model still applies per realization.

For necessity let b=δ^(1/3) and use the central arc J from the total-budget proof. If a setting has at least b^(-2) actual scheduled pulses, an adversary can shift its angle through a one-sided interval of length at least b/2, by increasing only durations in a majority sign class by up to δ. This assumes headroom to increase each such duration. For supplied equal signed pulses a common change for that list is enough. Take a projective grid spacing a=π/ceil(4π/b), of order b. Snap the sufficiently long A lists to aZ and the B lists in centered coordinates to aZ+a/2. Leave shorter lists unchanged. Long-long signed pairs then have s≥a/2. Any short endpoint of a small arc meeting J has loss Ω(b²) by the contact cap applied to that endpoint. In either case d≥c₀(s²+b²) on small arcs meeting J, and longer arcs have fixed floor. A sufficiently small threshold density proportional to b on J gives local mass Ω(b) for this single admissible perturbation assignment, regardless of menu design.

The quantifiers here are essential. With a single unknown common offset η∈[0,δ] on all positive durations and the ability to compose opposite pulses, a pair of nominal turns +(z/k+δ), −δ produces net z/k exactly. Each magnitude acquires the same offset. The loss over k pairs is O(1/k+kδ²+δ). Choosing k of order 1/δ gives a chain cost O(√δ), beating the preceding adversarial floor in this changed model. A timing specification without its error correlations and permitted controls cannot select a unique law.

## 8. Trial costs under genuinely independent fixed sampling

This section tests against general tables admitting local fraction at least ε. These alternatives need not come from the proposed contact. It adds a statistical model, independently and identically distributed trials with one fixed product law of choices, no missing outcomes and exact binary observations. A constant-confidence test distinguishing the designed targets from all tables with ℓ≥ε has tight sample order ε^(-3). Constants here are for fixed confidence separated from chance and sufficiently small ε. This is separate from the cost of constructing a menu and from a theory of memory in experiments.

For sufficiency choose m of order 1/ε, n of order 1/ε² with constants making the path cost I≤ε/4. Choose uniform independent inputs. Score 1 for a path-edge disagreement, including the prescribed reversal, and 0 for every other run. The path uses 2m distinct pairs for m≥2. The score is Bernoulli of mean I/m². Alternatives with ℓ≥ε have mean ≥ε/m². A threshold halfway between these bounds and the Bernoulli variance bound give constant error probability below 1/3 with O(m²/ε) trials by Chebyshev's inequality, or use standard multiplicative tails. In the same model this gives a one-sided confidence certificate on the chosen pole's bias via the path upper bound. All pairs are sampled from the product law. No extra assumption about detectable subensembles is used.

For necessity, consider **any** fixed product law P_X P_Y on the allowed implemented inputs and their actual centered directions. I construct a competing unbiased no-signalling table Q with ℓ(Q)≥ε and one-trial total variation O(ε³) from the target including choices. It suffices to describe finite menus. Work on the projective circle. Let C=2π. There is a set J of arclength ≥π/2 of centers t satisfying

    P_X{dist(t,t_X)≤2C ε} ≤ (8C/π) ε.

Indeed the integral of the left side over t is 4C ε for sufficiently small ε, so the claim follows by Markov's inequality. Put threshold mass ε uniformly on J, with density ≤2ε/π. For any unsigned context choose its sign so the shorter distance s is ≤L. Its threshold subtable mismatch mass a obeys a≤2εs/π. The target cost obeys s²/π²≤d≤1/2. Replace d by max(d,a), keep marginals uniform, and undo the sign choice. Agreement mass ≥1/2 also fits the threshold subtable. Thus Q is valid and contains this local weight simultaneously on all inputs.

A change needs s<C ε and the arc must intersect J. Its size is at most 2C ε²/π, also the conditional total variation for that context. For a fixed y admitting any change, choose a point t of J on one changed arc. Every changed x for this y lies within 2C ε of t. By independence its total conditional choice probability is O(ε). Integrating over y gives O(ε³) total variation. For T independent trials variation is at most T times the one-trial value, by telescoping or coupling. Any test with errors ≤1/3 under both hypotheses needs variation ≥1/3. This proves necessity, even against procedures analysing the full table. Exposing the local branch assignments of Q also gives a common record with bias ≥ε at every input. The lower example is an alternative allowed by the broad no-signalling comparison class. It need not satisfy the contact law, which is precisely the target being tested. Scheduled changing product laws, adaptive sampling, and correlated edge-only choices are outside this lower bound.

## 9. A limitation of the path method beyond the supplied geometry

In unrestricted binary tables there can be essentially no local weight while every individual D stays bounded away from zero. Here is an existence construction, independent of any contact interpretation.

For arbitrarily large g≥4 choose a finite bipartite graph of girth ≥g and many more edges than vertices. For concreteness take N vertices on each side and retain each possible edge independently with probability 200/N. For fixed g and N large the expected number of cycles of length <g is bounded by ∑_{j<g}200^j, by counting ordered vertex lists. The edge count has mean 200N and variance ≤200N. With positive probability there are ≥150N edges and fewer than N short cycles. Delete one edge per short cycle. Give the remaining M≥149N edges independent fair preferred parity signs. A fixed vertex sign assignment violates fewer than M/4 edges with probability ≤exp(−M/8) by the fair-coin tail bound. Union over 2^(2N) assignments yields signs for which every assignment violates at least M/4 edges.

Take an unbiased table with preferred parity probability 1−1/g on those edges and C=0 elsewhere. Summing violations forces ℓ≤4/g. A signed path from an input to its reversal either uses a missing edge of cost 1/2, traverses a nonpreferred signed edge of cost 1−1/g, or follows only preferred signs along a closed walk with negative parity product. Such a walk contains a cycle with negative product and costs at least g/g. Hence D(i,−i)≥1/2 at every input. Disjointly combine these graphs for increasing g, filling cross-block entries with C=0. This gives ℓ=0 and a separate possible predictor of bias ≥1/2 for each chosen input. The exact metric record result survives while the implication from vanishing local weight to vanishing record power for a pole fails without geometry. No assertion of a simultaneous predictor for all vertices in this example is needed.

## 10. Checks, unsuccessful routes and scope

* The executable menus.py uses the Python standard library. Run `python3 -IB menus.py`. It checks record positivity and saturation, unequal-gap splits, several joint-limit constants, sampled density ratios, a grid and one timing perturbation. Finite floating-point checks are diagnostics. The proofs control untested cases.
* Direct evaluation of cos(t/n) close to one lost the tiny visibility deficit in the first convergence test at n=10^8. The stable identity log cos z = log1p(−2 sin²(z/2)) passed the original tolerance. The untrimmed density ratios above one at finite n also show why a relative finite-n allowance belongs in the lower proof.
* Sending the number of settings to infinity at fixed per-setting fidelity accumulates error. An attempt to infer universal zero predictive advantage from p=1 alone fails by the erasure extension. A uniform threshold measure on a nonuniform ideal menu can be useless when an edge has nearly coincident directions. The gap assignment and trimming arguments avoid charging every gap the rate of the shortest one.

The principal missing physical steps are a reason for the stated target response law with signs and unbiasedness, a source of fresh independent partner states, repeatability of contacts with the required precision, choice independence at the relevant level, and an operational reason why a proposed predictive record is jointly subject to no-signalling. This analysis supplies conditional obstructions and exact countermodels at the level of observable probability tables. An unrestricted selection rule can satisfy no-signalling while missing the target law, including by producing stronger correlations. The calculations therefore test what a selection mechanism must reproduce. They do not derive that mechanism.
