# The exact joint-record test on a fixed binary interface

Depth T12, linking T4 and T6. A criterion for a *probability table* to exist for a proposed new joint reader. It separates two errors. Assuming the two marginal calibrations on the very same physical joint run is a substantive condition. Exhibiting a table obeying those constraints does not supply the measurement.

## What is fixed

Alice has alternative sign readings X,Y. Bob chooses s in a nonempty finite menu, receiving a finite transcript j. For every s let m_j be its mass, independent of Alice's choice. Write x_j=P(X=+,j|s), y_j=P(Y=+,j|s). These come from separate experiments. Require 0≤x_j,y_j≤m_j, Σm_j=1, and Σx_j=x, Σy_j=y independent of s. Include all trials, failures by a specified fallback if necessary. No joint value of X,Y is required. If addressing gains, first replace the two submasses by the targeted noisy read submasses as below. Here x,y then mean those targets.

Demand a joint output with exactly those two marginal tables on **every** remote branch. In addition require the joint local distribution to be independent of s, or quantify the least possible worst pairwise total variation distance between those local distributions. This tests reading the full pair, not just the two coordinates separately.

## Exact solution

For one transcript, the four masses must be

    z,  x_j−z,  y_j−z,  m_j−x_j−y_j+z.

Exactly the interval [max(0,x_j+y_j−m_j), min(x_j,y_j)] is possible. This remains true on null rows. Adding intervals gives exactly [L_s,U_s] for the setting's total ++ probability. Every intermediate sum is possible by allocating one term at a time, without divisibility constraints on counts. For two settings the TV distance of the two local laws is twice the absolute difference of their ++ probabilities, since both one-coordinate marginals are fixed. The least possible worst distance, **attained**, is

    2 max(0, max_s L_s − min_t U_t)
      = max(0, max_s A_s + max_t B_t − 1),
    A_s = Σ |x_j + y_j − m_j|,     B_s = Σ |x_j − y_j|.

Indeed any pair bridging the extremal endpoints incurs at least that gap. Assign each setting the smaller of its upper endpoint and the largest lower endpoint. The equalities use A_s=2L_s−x−y+1 and B_s=x+y−2U_s. A common joint no-signalling extension exists exactly when this minimum is zero. A nonzero lower bound is an incompatibility of *all* the stated demands. It is not an available signalling channel unless such a reader, deliberate remote control and local decoding are independently supplied.

## Calibrated gains, remote labels and Bell

On the original alternative tables let X_j=2x_j−m_j and Y_j=2y_j−m_j. Gains u,v∈[0,1] specify the targeted plus submasses (m_j+u X_j)/2 and (m_j+v Y_j)/2 on a joint trial. This is linear calibration **conditional on each transcript**, including correlations. Calibration only of a reported average does not imply it.

Independently choose any signs ε(j) at setting s and η(j) at setting t, including s=t. Write i,j′ for Σ ε X_j and Σ ε Y_j at s, k,l for Σ η X_j and Σ η Y_j at t. For each pair of settings the maximum of

    u(i+k)+v(j′−l)

is 2(A_s+B_t) evaluated at the new submasses, since the signs can align separately with both contrasts. Thus a joint extension with worst TV ≤ δ is possible **iff** every such weighted Bell expression is at most 2+2δ. Taking the two coordinates (i+k)/2 and (j′−l)/2 and absolute values gives the same support tests in the positive quadrant. Exchange s,t to reverse the second coordinate alone and reverse both signs for the other reversal. These are mathematical projected scores. A balanced lottery over the settings and corresponding signs could realise a parity-coded task under appropriate preparation and independence conditions. Assign the first payload sign by the processed result and the second by the same result at s and its opposite at t. To ensure uniform signs when outcomes are biased takes an independent shared flip applied to both payload signs and both read labels, with the retention and hiding of that flip assessed explicitly. No simultaneous remote measurements or such physical lottery are presumed by the theorem.

Consequently at δ=0 the gain region is the intersection of the gain square with the polar of this score set. It need not be the physical M. On this precise interface, positing a table extension with equal gains 1/√2 is **equivalent to the full CHSH ceiling** for all these binary remote processings. It explains no quantum selection by itself. Requiring all disk gains amounts to testing the Euclidean norm of every score pair; this is a separate requirement. The many-setting control in WIRINGS.md passes the primitive-pair disk tests and exposes a global gap.

## A small, sharp retained-record challenge

Use s=±1. Bob records (H,R), where R is fair, H independent and P(H=+)=θ. Alice's alternative submasses are specified by X=R or Y=s H R. Each single sign is fair for each s and even conditionally on H. This is a correlation table and may use a central simulator, without a local microscopic implementation. Keep the full Bob transcript throughout.

* Alice has only the requested two outputs. Given gains u,v, the aligned absolute term at s=+ is [θ(u+v)+(1−θ)|u−v|]/2, and the opposed term swaps the weights. Changing s exchanges the two. Thus the least TV is the positive part of max(u,v)+|2θ−1| min(u,v)−1. A fair mask admits the entire square, a fixed one only the line and intermediate imbalances give a polygon. It is possible to choose joint tables without an extra accessible note.
* Now Alice already has an accurate, unalterable H shared with Bob, written before the choices. The output includes this note, with no changed earlier record. For each positive H stratum one setting aligns and one opposes. In each stratum the same calculation forces the positive part of u+v−1. Total variation adds with the fixed stratum weights for this pair of settings. The optimum is attained by separate feasible tables on the two strata. With θ=1/2 and u=v=1 this is a change from zero to one despite unchanged alternative tables. The setting could now be read from the sign of the product together with the note. The requirement concerns access to the note together with the pair, not merely existence of a historical H somewhere.

This exhibits a particular loss of operational equivalence under enlargement. Losing or irreversibly overwriting H changes the demanded event. Even destructive use that reveals the hidden comparison defeats statistical hiding at that stage. Nothing here derives unavoidable disturbance or gives a distribution-independent theorem about N1. It is a supplied interface control with no new microscopic dynamics.

## Formal coverage

RemoteRows.lean checks cell feasibility and addition of two intervals. JointRange.lean recursively allocates actual four-cell rows, proves the two contrast sums and the TV relation, and proves the exact joint_iff criterion with parameter d=δ/2. List repetitions are allowed. A selecting function of the entire table suffices because identical rows and settings incur identical constraints. Gains.lean proves that the specified calibration preserves validity and common marginals, covers arbitrary sign processing by the inductive relation scores, proves the support inequalities and their attainment, and proves weighted_iff. These use an arbitrary linearly ordered field with the indicated instances and supplied half. The real specialisation, dictionary of measured records, polar and mask readings are written inferences. A table for a larger scenario with additional retained outputs, independently fixed effects, accessible references or future transformations needs separate consistency checks. A mathematical event is not yet a physical action.
