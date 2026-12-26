# Independent references and finite binary correlators

Depth report frozen 2026-12-26 17:52:04 UTC after Decision 2. The earlier first attempt and scout are unchanged.

## Verdict

For every finite rectangular matrix of real Bell coefficients there is **one finite reference test** whose sum of conditional event probabilities exceeds one exactly when the corresponding quantum bound on raw sign products is exceeded. This includes unequal budgets, sparse support and nonorthogonal matrices. Passing every such test is equivalent to having a quantum correlator table. The construction uses only a single independently prepared reference with finitely many projective tests per witness.

This is an exact characterization under an extra consistency demand. Independent preparation, ordinary control of the tested ports and the existence of the reference do **not** imply that demand. There is a rigorous obstruction to a uniform implementation by bounded ordinary port access, even if calibration is requested only on quantum sources. Below I give a stronger sufficient physical extension involving actual sequential tests and explain its cost.

Scope is finite settings and binary signs, with no constraint on local means in the definition of a quantum **table**. The only material consulted for this depth pass was my own work and the authorized candidate gate. I use elementary finite-dimensional linear algebra, compactness, second derivatives and a nearest-point argument. No graph characterization, semidefinite duality theorem, external result about wirings, empirical input or numerical optimization is needed.

## 1. The extra test

Let p(a,b|x,y) be a normalized sign-pair law on m by n settings and C_xy its expectation of ab. A source event specifies x,y,a,b. Two events conflict at a local record when one wing has the same setting and opposite signs. This comparison presumes the same local test is identified across the other wing's choices.

Attach a reference state h prepared independently of the source and trial choices. A reference yes is a specified rank-one projection onto a unit ray f_e. For a finite list of source events e and corresponding reference tests, require that any distinct pair either conflicts at a local record or has orthogonal reference rays. In the latter case the two reference outcomes can be included in one projective measurement with a remainder outcome. Their identity must persist when measured in different contexts.

Define the proposed condition by

    Σ_e p(e | its specified inputs) |⟨h,f_e⟩|² ≤ 1.                 (1)

Each summand is the probability of a conjunction in a specified trial context. One can preselect the whole context, including the targeted signs and reference ray, before any response. Neither communication of observed signs to the reference nor rejected trials are needed. The sum is across conditional laws. Averaging them with the setting-selection probabilities would give a different, automatically normalized quantity.

For the exact table characterization it suffices to use the lists constructed in §3, always with two complementary sign choices of equal reference weight per active cell. No prior joint values of unmeasured wing settings are postulated.

## 2. Quantum table geometry and elementary diagonal bounds

A quantum sign-product table is precisely a real matrix C_xy = u_x · v_y with unit vectors. In one direction take the two local observables applied to a purification of the state and use the real part of the inner product. Hermitian contractions suffice for general binary effects. They can be made self-adjoint involutions by local dilation of M to the two-by-two block matrix with diagonal M,−M and both off-diagonals √(I−M²), using the first block initially. The same local enlarged space works for all settings. Alternatively pad short vectors with orthogonal private coordinates.

Conversely in dimension d take k = ⌈d/2⌉ qubits per side. For each slot use Pauli Z before that slot, X or Y at the slot, and identity after it, in tensor products. These 2k Hermitian matrices anticommute pairwise, square to identity, have zero trace, and are orthonormal for the normalized trace inner product. Use the first d as coefficients of a linear map Γ from real vectors to Hermitian matrices. For unit u, Γ(u) is a sign observable. On the normalized maximally entangled state of local dimension 2^k, measuring Γ(u_x) and Γ(v_y) transposed gives normalized trace of Γ(u_x)Γ(v_y), equal to u_x · v_y. This realization has zero means.

Any finite family of m+n vectors spans at most m+n dimensions. The table set Q is therefore compact as the image of a finite product of unit spheres in fixed dimension. It is convex by taking direct sums with square roots of mixture weights.

Fix a real m by n matrix W. Set w_xy = |W_xy|, let S_xy be its sign on the nonzero support, and put

    r_x = Σ_y w_xy,    c_y = Σ_x w_xy,    L = Σ_xy w_xy,
    B = max_{C in Q} ⟨W,C⟩,       ⟨W,C⟩ = Σ_xy W_xy C_xy.

The maximum exists. Choose maximizing unit vectors u_x,v_y and define

    α_x = Σ_y W_xy u_x · v_y,       β_y = Σ_x W_xy u_x · v_y.

Both lists sum to B. They are nonnegative since each vector maximizes its own linear term with the others fixed. In fact the following matrix is positive semidefinite,

    M = [ diag(α)    −W      ]
        [ −Wᵀ         diag(β) ] .                                  (2)

To prove this, take a new unit direction z orthogonal to all the vectors. For arbitrary real p_x,q_y perturb the vectors to

    (u_x + t p_x z)/√(1+t² p_x²),     (v_y + t q_y z)/√(1+t² q_y²).

One unused dimension is allowed because the vector description has no dimension restriction. The objective has a maximum at zero. Its second derivative there is

    2 Σ_xy W_xy p_x q_y − Σ_x α_x p_x² − Σ_y β_y q_y² ≤ 0,

proving (2). Conversely any diagonal lists satisfying (2) give the upper bound (Σα + Σβ)/2 on every quantum score by applying the quadratic inequality separately to each vector coordinate and adding. This proves equality of the primal and diagonal bounds without a duality assumption.

If W has a nonzero cell, (2) implies α_x β_y ≥ w_xy² in that cell, so both incident budgets are strictly positive. Empty rows and columns have zero maximizing budget and may be deleted from the construction. For nonzero W, max w_xy ≤ B ≤ L. The first inequality follows from the budget sums and (2), and the second from |C_xy| ≤ 1. Zero W gives the tautological score 0 ≤ 0 and the empty test. If a side has no settings there are no products to constrain. In what follows W is nonzero, all indices used are active, and zero cells are omitted, so no sign or denominator must be chosen there.

## 3. A finite independent reference for any rectangular score

Write N for the number of nonzero cells, m' and n' for the active row and column counts. Put

    D_x = r_x + α_x,       E_y = c_y + β_y,
    Z = Σ_x D_x + Σ_y E_y = 2(L+B).

Use orthonormal row and column axes R_x,C_y in an auxiliary real coordinate space. Here C_y denotes a column axis, separate from the table C_xy. For each active cell i = (x,y) define

    t_i = √w_i (R_x/√D_x + S_i C_y/√E_y),
    v_i = √w_i (R_x/√D_x +     C_y/√E_y).

Let T have columns t_i and let F be the diagonal matrix with entries D_x,E_y. Direct multiplication gives

    I − T Tᵀ = F^(−1/2) M F^(−1/2) ≥ 0.

Thus I − Tᵀ T ≥ 0 as well. For example ‖Tᵀz‖ ≤ ‖z‖ implies ‖Ta‖ ≤ ‖a‖ by taking the supremum of z · Ta over unit z. Choose vectors g_i with Gram matrix I − Tᵀ T, using a positive square root in a separate space of dimension at most N. This remains valid for a singular Gram matrix.

For each active cell take both events e = (x,y,a,b = S_i a), a = ±1. Use reference state and rays

    h = (Σ_x √D_x R_x + Σ_y √E_y C_y)/√Z  ⊕ 0,
    f_(i,a) = v_i ⊕ a g_i.

The total reference dimension is at most m'+n'+N and the list has 2N entries. The coefficients are real and can be used in an ordinary complex Hilbert space. The state is unit. Since ‖t_i‖ = ‖v_i‖, each f is unit even if g_i vanishes. For distinct cells i = (x,y), j = (x',y') the ray inner product equals

    √(w_i w_j) [ δ_xx' (1−aa')/D_x + δ_yy' (1−aa'S_i S_j)/E_y ].

It vanishes unless the wing events conflict locally. The two events of one cell conflict on both wings, so their rays need not be orthogonal and may coincide. The yes probability is

    q_(i,a) = |⟨h,f_(i,a)⟩|² = 4w_i/Z = 2w_i/(L+B).

In particular it is at most one, with no extra normalization. The two sign choices have the same q. Their source probabilities sum to (1+S_i C_xy)/2, including biased and deterministic replies. Consequently the left side of (1) is exactly

    P_W(C) = (L + ⟨W,C⟩)/(L+B).                                  (3)

Thus (1) is sharp for W, with excess (⟨W,C⟩−B)/(L+B). No square-matrix or row-regularity hypothesis appears. In the degenerate case B = L the inequality is automatic for sign products. Equality B = L holds precisely when the support signs factor as a row sign times a column sign. Indeed a maximizer must have u_x = S_xy v_y on every active edge. Along a connected component all vectors are therefore one common direction up to signs. The converse uses deterministic signs. In this case one can even sample the fixed-state probabilities p_e q_e by choosing a cell with probability w_i/L and returning its sign event if it wins, otherwise a remainder. This does not assert an instrument implementing the same effects on arbitrary reference states.

## 4. Exact separation and finite precision

Every quantum table satisfies (3) ≤ 1. If C is outside Q, take a closest C₀ in Q for Euclidean distance of entries. Convexity gives ⟨C−C₀,D−C₀⟩ ≤ 0 for all D in Q by the one-sided derivative along the segment to D. Hence W = C−C₀ satisfies

    ⟨W,C⟩ − max_{D in Q} ⟨W,D⟩ = ‖C−C₀‖² > 0.

One member of the finite reference family per witness therefore detects every nonquantum table. Testing only a prechosen finite menu of witnesses gives only those inequalities. This argument does not claim one fixed finite menu characterizes Q.

A strict separation can use rational coefficients. Approximating W by W' changes the raw score and its quantum maximum each by at most Σ|W−W'|. For rational W' one may round optimal diagonal budgets upward to rational values with arbitrarily small overpayment. The matrix (2) remains positive semidefinite. In §3 replace B by half the total paid budget in (3) and Z, so the excess stays positive for sufficiently small overpayment. The finite reference then admits exact algebraic coordinates, using for instance a Gram factorization by successive square roots. This removes any need for an exact real-valued optimizing oracle in the existence statement. It does not supply physical apparatus. Slight independent perturbations of rays can destroy exact orthogonality, so tolerance to error in the probabilities alone is not a justification for identifying approximately exclusive events.

The paired tests make a statement solely about C. For unbiased output signs the law is (1+ab C_xy)/4, so every quantum table realization above also gives the entire law. With biases the other terms are a⟨A_x⟩ and b⟨B_y⟩ inside the numerator. The paired tests never see these terms. They impose neither correct marginal means nor, by themselves, no-signalling. A genuine quantum full law passes even unpaired tests of the form (1), as shown below. The converse for arbitrary biased laws is not claimed.

## 5. Transfer tests and costs

For the five matrix W = 2J/5 − I and the eight Walsh matrix W = S/√8, orthogonality gives B ≤ m by Cauchy–Schwarz on the two lists of vectors. The table W itself is quantum by taking one list to be coordinate axes and the other the columns of W, giving equality. The budgets α,β can all be one. If every row has absolute sum l, equation (3) on C = t S becomes l(1+t)/(1+l). This recovers the five threshold 5/11 with P_W = 33/32 at t = 1/2, and the eight threshold 1/√8 with P_W = 3√8/[2(1+√8)] there. The lists need respectively 50 and 128 entries and dimension at most 35 and 80. These are the gate's supplied instruments.

### A nonsquare test away from a uniform sign ray

Use H with four columns (1,s,t)ᵀ for s,t independently ±1. Set

    W = diag(2,2,1) H,       C(z) = diag(2/3,2/3,z) H,    0 ≤ z ≤ 1.

Here L = 20 and B = 12. For unit row vectors the sum over the four columns of ‖2u₁+2s u₂+t u₃‖² is 36. Cauchy–Schwarz bounds the sum of norms by 12. Orthogonal row axes and column vectors (2,2s,t)/3 attain it. Budgets are α = (16/3,16/3,4/3), β = (3,3,3,3). Reference probabilities are 1/8 in each of the first two rows and 1/16 in the last. The reference uses at most 19 dimensions and 24 entries.

The raw score is 32/3 + 4z. Thus z > 1/3 fails (1), and z ≤ 1/3 is quantum by using orthogonal row axes, padding each column to unit length. In particular at z = 2/5 the sum is **121/120**. These are legitimate nonsignalling laws with unbiased signs via (1+ab C_xy)/4.

At this violating point every proper rectangular subtable is quantum. With at most two rows the column squared norms are at most 8/9. With one column deleted, row and column sign changes and permutations bring the three remaining columns to

    (−u,u,z), (u,−u,z), (u,u,−z),       u = 2/3, z = 2/5.

Indeed the four sign patterns represent all sign triples up to overall sign. Make the omitted triple all positive by row flips, then choose the sign of each remaining column. Use row vectors with Gram matrix

    G = [  1     −1/10   −1/5 ]
        [ −1/10   1      −1/5 ]
        [ −1/5   −1/5     1   ].

The antisymmetric first-two direction has eigenvalue 11/10. The other two directions form a positive block with diagonal 9/10,1 and determinant 41/50. For a target column c the squared norm of the vector in the row span with these dot products is cᵀG⁻¹c, by solving for the coefficients G⁻¹c. This equals 80/99 + 36/205 < 1 for either of the first two columns and 1844/1845 < 1 for the third. Padding completes the realization. Deleting more settings preserves it. This check uses no embedded violation on a proper rectangle.

### Calibration scales

If all reference yes probabilities are multiplied by an independent efficiency η with misses assigned to no, the sum is multiplied by η. Strict excess requires η > 32/33 for five at half visibility, η > 2(1+√8)/(3√8) for eight there and η > 120/121 for the nonsquare point. For a list of K entries and excess Δ, additive calibrated errors of size at most ε per conjunction can cost up to Kε. For five this gives ε < 1/1600 to retain positive margin. Such budgets control the numerical score, conditional on justified event identities and exclusions.

## 6. Controls and a possible physical extension

**Quantum control.** For a quantum full law let the evaluated events have local projectors A_x^a and B_y^b, dilating binary effects if necessary as in §2. Use the tensor product with the separately prepared reference. The event projectors

    Π_e = A_x^a ⊗ B_y^b ⊗ |f_e⟩⟨f_e|

are pairwise orthogonal because at least one factor gives zero product. Their sum is bounded by identity. This proves (1) for every state of the composite system when using its actual event probabilities, and independence gives the product formula on fresh product states. A joint measurement with a remainder is available in the unrestricted quantum measurement model. Restricted devices exposing only classical ports need not realize it.

**Classical reference control.** With classical flags carrying consistent preassigned answers to the reference tests, fix the flag. The active events must all conflict pairwise at the wings. In a bipartite array any pairwise intersecting set of cells lies in one row or one column. If two cells share a row and have different columns, any third cell must lie in that row, and the column case is symmetric. Within a fixed row and Alice sign, all active events must use one Bob setting, so their sum is bounded by that Alice marginal. Add over the two signs using no-signalling. The column argument is identical and the one-cell case is immediate. Averaging over independent flags gives (1) for every bipartite nonsignalling law. This explains the need for more than classical flags if one wants discrimination from this construction.

**A stronger physical input that would suffice.** Allow access to the composite systems before their individual readings are irreversibly recorded. Suppose there are yes/no instruments for the conjunctions e, correctly calibrated on fresh products. Let E_e(ω) denote the probability weight of yes on a possibly subnormalized branch ω, and N_e ω the branch after no. Demand that for each later exclusive f,

    E_f(N_e ω) = E_f(ω)                                           (4)

on every reachable no-prefix branch, including the initial state. Weights here are unconditional, so the experiment need not reject or renormalize any run. Query the instruments in a fixed order, stopping at the first yes. By repeated application of (4), the probability of first yes at j equals E_j on the initial state. These are outcomes of one experiment, so (1) follows. For a given finite list it suffices to test the required equalities along the prefixes of that list. An absolute error at most δ in each such equality costs at most K(K−1)δ/2 in the sum by telescoping. For five at half visibility this alone requires δ < 1/39200 to resolve the excess in the worst case.

The unrestricted quantum control realizes (4) using the yes/no projectors Π_e and I−Π_e with the associated projection update. For f distinct from e the identity (I−Π_e)Π_f(I−Π_e) = Π_f proves (4). Measuring the individual factors destructively and merely combining classical bits does not generally give this update. The extension can require a genuine collective operation, or bringing the unmeasured systems together. Access to a single port per wing, even with a quantum reference prepared separately, does not provide it. The equality (4) is an additional physical requirement about transformations and retained systems, stronger than separate probabilistic calibration. Its merit is that it can be stated without assuming quantum operators for the tested systems.

Pairwise checks only on the initial state would be inadequate. For instance three distinct tests may each give yes with probability one half initially and, after the first no, every other test gives yes for sure. Every ordered pair i,j then satisfies Pr(no i, yes j) = Pr(yes j) on a fresh start, yet the three standalone yes probabilities sum to 3/2. The missing check is preservation on reachable prefixes. This is an illustration of the logical gap, not a proposed realization of the reference rays.

## 7. Obstructions to deriving the condition from port access

**Countermodel to necessity.** Sample the nonsignalling source at its actual settings and independently sample the quantum reference at its selected projective test or joint test of orthogonal rays. Reference probabilities agree across contexts. Every actual trial has a normalized law. On any of the violating examples (3) still exceeds one. Pairwise record conflicts and reference orthogonalities across these different contexts do not give one disjoint outcome list under ordinary access. The reference alone does not rule out the source.

**Uniform bounded controller obstruction.** Fix W with B < L and the reference just constructed. Consider any proposed source-independent procedure with a finite bound on the number of fresh copies of an unknown source, with access only through classical input and output ports. Allow randomization, arbitrary fixed ancillary systems independent of the source, adaptive settings and even central control wherever the tested ports have a valid sequential use. The procedure must return one member of the list or a remainder, without postselection. Suppose it reproduces the specified probabilities p_e q_e on all quantum sources, even just all unbiased quantum ones.

Take the line of unbiased laws C(t) = t S, setting S = 0 in zero cells. For t sufficiently near zero these are local. Explicitly assign all signs a_x,b_y with probability

    2^(−m−n) [1 + t Σ_xy S_xy a_x b_y].

This is nonnegative for |t| ≤ 1/N and has exactly the required single and pair moments. Each output probability of the procedure is a polynomial in t. In a complete classical history each independent box contributes its sign-pair probability, affine in t, and all fixed ancillary operations conditioned on that history contribute coefficients independent of t. Complete unused ports by dummy readings and sum histories. Bounded copy number bounds the degree even for a mixture of controllers. The same conclusion follows for a fixed quantum ancillary controller interacting solely through classical transcripts by summing its unnormalized branch weights.

Consequently agreement on that local interval forces the total list probability to equal (L+tL)/(L+B) identically. At t = 1 the ports still supply a valid nonsignalling law, while this polynomial is greater than one. This contradicts normalization of the procedure. It suffices that the procedure be well-defined on every such port law, as ordinary controllers are. A device having further access specific to quantum preparations is outside this argument. For a single known source, designing a separate lottery to reproduce already known probabilities whenever their sum permits would not be uniform calibration or an implementation of the conjunctions.

**Two-calibration obstruction.** The examples above admit an even simpler attack. At the quantum boundary take the unbiased saturating law p₀, with every sign-pair probability strictly positive. At white noise p₁ the required total is L/(L+B) < 1. Under p₀ the required remainder has probability zero. Every finite transcript possible at p₁ is supported at p₀ with the same fixed ancillary transition rules. Thus an output remainder impossible at p₀ is impossible at p₁, contradicting calibration on just these two quantum sources. This extends to almost surely terminating procedures by taking the countable union over finite stopping times. It requires a full-support saturating law, which is not promised for an arbitrary W.

More quantitatively, let D be the maximum cellwise sign-pair probability ratio p₁/p₀. With at most k source copies the remainder probability at p₁ is at most D^k times that at p₀, by bounding each complete transcript. If absolute error in the total list probability is at most ε on both calibrations, then

    ε ≥ [B/(L+B)] / (1 + D^k).

For five, D = 11/6, giving ε ≥ 15/136 for a single copy. This concerns implementation of a common readout. It does not limit estimating the separate conditional probabilities by repeated experiments.

## 8. Interpretation

The finite reference and diagonal argument derive a precise equivalence for the product table. Once the paired list is chosen, (1) has exactly the numerical content of that quantum support inequality. Requiring it for every such list restates membership in Q in a different experimental language. Its mathematical sharpness does not itself justify the physical demand. A common readout preserving event weights, or the stronger prefix-preserving instruments in (4), would supply a reason for the sum bound if independently available. Assuming a global quantum operator representation of the unknown wings at the outset would instead assume the conclusion. The needed reference preparations, context identities, and access to instruments on unmeasured systems all require separate support. No claim of their native availability or of a new physical law is made.
