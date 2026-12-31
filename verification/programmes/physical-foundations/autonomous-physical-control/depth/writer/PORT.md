# What an instrument reveals and what it changes

#2153, #1973 M1 and M4. Coordinating analysis after comparison. See Forecast.md, B's independent broader kernel analysis and GEOMETRY.md for a local realization. All vector additions are mod two. This is a test on the dynamics of one type of interface, with a converse for sufficiently equipped laboratories.

## Task and bound

A named physical specimen starts with (a,h), a supplied and h independently fair. In addition to returning that same specimen with both bits intact, deliver a separate persistent readable bit b=h. Any joint win predicts the complete current pair as (a,b). The reverse need not hold. Score the mass of actual successes W and of declared deliveries A. Protection means 2W ≤ A. The statement applies to any retained subdivision of a declaration, however rare. It does not apply to the analyst filtering on the unobserved target, future data or a sequence of erased events. It does not prevent an exact destructive prediction of h.

Take finite working slots with initial specified visible vector x, independent fair hidden bits p on **all** of them, and independent choices of apparatus. Mixtures of such preparations are allowed with the target condition preserved. Include idle slots, retained waste and apparatus in the description. Define

    B((x,p),(z,t)) = x·t + p·z.

H and reciprocal C of the protocol, fixed slot permutations and translations preserve this pairing on differences by direct substitution. This is a classical algebraic fact about the chosen update. No quantum rule is invoked.

Here is a proof valid for arbitrary finite adaptive equipment in an enlarged comparison class. For an unnormalised mass m let D be all shifts preserving it. Call it thick if the B-orthogonal of D is contained in D. Include mixtures of such masses, testing each component separately. The initial mass is thick by the arbitrary p shifts. Invertible affine motions preserving B transport the shift group and its orthogonal together. Grant also an observation of B(k,u) on the current vector u followed by an unreported, independent fair kick along k. On either specified result the new shifts include k and D intersected with k-orthogonal. A vector w orthogonal to these shifts is orthogonal to k and agrees on D with either the zero functional or B(k,·). Indeed its functional vanishes on the kernel of the latter on D. Thus w or w+k belongs to the old orthogonal, hence to D intersected with k-orthogonal. So w is a new shift. This holds branch by branch, without dividing by rare probabilities.

For any two forms paired to one, some shift must flip at least one value. Otherwise both directions would belong to the orthogonal, which is isotropic. Pairing by the shift bounds the probability of each joint value by half. Exterior visible marks at delivery can all be read this way as the final kicks affect only their own hidden coordinates. A classical decoder of those marks, labels and permitted schedules only makes the observer stronger. Apply the result to each terminal branch, including an address selected by public evidence, then add. No free readings at intermediate times other than the specified operations. The proof covers each finite resource size and finite stopping tree. For countable first releases require physically identifiable, disjoint certificates, or stable cumulative release at finite horizons. Take monotone limits. A computation with no declared output cannot be scored as a release.

## An exact crossing criterion

At a clean boundary let an additional fixed physical rule, on participating slots, be

    (x,p) ↦ (x,p+E), with external response y = g(x).

Here E is determined by fresh independent finite stock, its conditional law given x,p and history being μ_y. All accessible side effects beyond the updated slots must be contained in y or simulable from it with independent resources. No unresolved part of the stock can act again. In a deterministic universe the probabilities are over specified initial stock. Motion, arrival or path bits may be part of g. This factorisation is substantive. It fails in general for returning media. Define for each nonempty fibre

    F_y = {x : g(x)=y},     K_y = {d : F_y+d=F_y},
    β_y(d) = E_{e∼μ_y} (−1)^(d·e).

The following test is sufficient for closure under any finite use, including adaptive composition with other passing ports. It is necessary to protect the half ceiling if we can freely install this port, use H,C on connected working slots, supply specified visible blanks and a unit donor, and read at least one discriminating response bit for any pair of different replies. These converse privileges require separate physical justification.

    For every y and d outside K_y, β_y(d)=0.                       (1)

Equivalently, μ_y is invariant under addition of K_y's dot-product annihilator L. Indeed a shift w multiplies the coefficient at d by (−1)^(d·w). For each d outside K_y some w in L flips it by finite binary linear algebra. Conversely (1) gives identical coefficients before and after every such shift. The coefficients determine the mass since the indicator of e=z is the product over coordinates i of (1+(−1)^(e_i+z_i))/2. Thus μ_y is a mixture of uniform cosets of L.

**Sufficiency.** For the one specified response y, virtually observe all x parities from a basis of L using the comparison rule above. These commute in their visible values and kick p uniformly over L. The readings determine x+K_y, hence membership in F_y. Retain exactly the components in this fibre and add the independent offset for the coset mixture. Summing the resulting masses gives exactly the unnormalised output for y. A different virtual experiment can be used for a different y. No device is allowed to predict the branch in advance. This is a proof of an inequality by positive decomposition, without claiming a single physically implementable simulator. Refine the continuation separately on each component. The same argument applies to a conservative grant of more labels for proving safety.

**Converse.** If d is outside K_y choose x in F_y with x+d outside (equal finite cardinalities), giving label y′ there. Put the target in a slot with d_j=1. H on it, a C fanout to visible zeros at the other ones, and fixed visible offsets from the unit donor prepare x+hd. Use the port. Undo offsets and fanout in reverse order and apply H. Added errors propagate to the original hidden lane after fanout reversal as d·E, since the reverse hidden transformation is the transpose of the forward visible one. The initial auxiliary bits therefore cancel. The target now has (a+d·E,h). The two labels separate h. Its mark is a differing output bit, complemented if necessary. To guess the error parity use the more frequent value for each label. On two inputs this correction is affine in h, physically available by C from the mark and/or unit donor into the target. Those contacts can change source p but leave the mark readable. We obtain

    P(win | y) = (1+|β_y(d)|)/2,     P(y) = 1/2,
    P(win) = 1/2 + (|β_y(d)|+|β_y′(d)|)/4.

The mark also flags either half if a recipient is available. This is an attainable score under the specified access, without an optimality claim for multiple faulty uses. No free conditional gate is needed. If g(x)=Mx and E=Ns for uniform s, (1) says row M ⊆ image N. A violation gives a direction killed by the transpose of N but seen by M, hence perfect restoration with a record for every input. Static offset donors can be dispensed with in this linear case.

**Evidence.** Observation.lean checks thick initial products, closure, the point bound and adaptive games for abstract finite-experiment masses. Parity.lean checks shift signs and reconstruction by parity cuts. Identifying the physical laws, binary annihilators, branch decomposition, geometry, converse and limits above are paper arguments. In fibres.py there are 16 Boolean replies on two bits and two independent tables of 256 maps from four equiprobable seeds to four errors. All 1,048,576 combinations, including unused replies, give 143,456 passing and 905,120 failing. The separate circuit tests exercise 6,144 direction cases. This finite check does not enumerate arbitrary contacts or controllers.
