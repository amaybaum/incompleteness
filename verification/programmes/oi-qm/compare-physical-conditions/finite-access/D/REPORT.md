# D · A fixed witness suffices, and convex hulls can be used directly

#2177 · #1973 M2–M4. Source pins in [SCOPE](../SCOPE.md). **The native theorem from Common alone is unfinished.** The new verified reduction removes two of the earlier translation problems. The adapter is a proposed Lean source, excluded from the theorem totals.

## 1. What was verified

[Pivot.lean](Pivot.lean) uses the earlier Four definitions. Write p for the recorded question, j for a joint yes probability after one fixed recording with its fixed start and output readings, and l for another direct reading. Take four preparations and difference each response against the first. Rank three means that no nonzero real linear combination of the rows vanishes on all three differences.

**Stronger reverse implication.** Take *any* qualifying contact and input s giving a strong link. The earlier endpoint theorem implies that some j violates the interpolation between the pole a and its opposite b. The same contact, start and this violating response can be used in a square test with probes b,a,s,d. Only the fourth probe d and direct l remain to be found. This construction needs no ball classification. It works also for an input s that is not sharp if it has no matching mixture. It does not claim that every choice of readings works.

Indeed for a response f subtract its endpoint line, writing

    Df(x) = f(x) − f(b) − p(x)(f(a)−f(b)).

Since Dj(s) is nonzero, a failed square on b,a,s,d means Dl(d)Dj(s) = Dl(s)Dj(d). If all d fail, l is affine in p,j. If all l fail, the three balanced readings are also affine in those two numbers. This contradicts the strict dominance rank proof on the three balanced poles and center. Pivot.fixed retains any specified off-line response. Pivot.extend takes the contact and failed match as inputs and chooses a response, the extra probe and the direct reading. Anchored is existential. Only the direct-rank consequence of R5 is needed here. An additional cross-check is that a mixed off-line witness gives some sharp off-line witness by the common chord decomposition. No selected probe needs to be presumed sharp in the forward implication.

**Forward implication.** Rank three implies independent p,j. In the absence of a strong link the endpoint line at every sharp input extends along chords to every probe, a contradiction. Thus only worlds with a strong link require a shape theorem. If failure of R5 in such a world puts all these responses in a common affine plane, rank three contradicts it. Pivot.reduction proves the equivalence and the anchored version. The earlier Four.certificate still provides the simultaneous two-table construction. Its rotated axes need not be built in the new proof.

**Convex hull.** [Hull.lean](Hull.lean) uses a carrier P of pair states with all joint responses, products and binary mixtures. Its predicate sep contains products, is closed under mixtures, and is contained in any such closed predicate. Here closure means algebraic convexity, with no topological limiting step. The mismatch is the sum of two joint events using complementary readings. On each product, nonnegative mismatch vanishes only at the two possible definite endpoint pairs by uniqueness. Thus every product satisfies the convex predicate

    mismatch ≥ 0 and (mismatch = 0 implies every joint event is on its endpoint line).

A nonnegative weighted sum of mismatches can vanish only on the positive-weight zero terms. ResponseHull.onMix includes the zero-weight cases. This proves the predicate on the entire convex hull. The reverse uses one explicit convex mixture of the two products. ResponseHull.transport therefore proves equivalence to Four.Match, a **common** finite list for all readings, without converting individual hull proofs into enumerations. ResponseHull.bridge transfers the result using only the plane alternative and center identities. It does not assume two pair states with equal joint readings are equal.

## 2. Exact native obligations

The file [Native.lean](Native.lean) is an **uncompiled integration candidate**, with an explicit outstanding Data argument. The native types there are the normalized input subtype, the cell reading and the dependent pair of a sharp pole with a World.Rec for that pole. It expresses the contact, its actual ready state, output, joint measurements, difference rank and existing StrongLink and ThreeEven propositions. The body attempts the last transport, using two_or_three after a link, then the standard coordinate unit directions, not a rotated basis. Compilation, including instance inference, is unconfirmed. No claim is based solely on this file.

| Obligation from the pinned native project | Analytical reduction and remaining Lean work |
|---|---|
| Common.X, cell body, questions and contacts | Instantiate Four.Model with every eligible Rec, pole and opposite, ready partner, pointer, marginals and mismatch. Use Exact.yes, no, opp_sharp and World.val_le_one. Fill the pointwise identification fields of Data. |
| Extreme faces and endpoints | Use Exact.zero_unique for the pointer and complement, with a nonzero center value from opposite pointer answers. Preservation in Plain.keeps pins the first marginal. Common.unlinked.left factors the endpoint pair. No assumption about mixed outputs. |
| Midpoints and chords | Exact.opp_mem gives the opposite for each normalized input. As in CellsCell use exists_frontier_ray through each noncentral point, then the opposite boundary point. For x=c+t(a−c) the weights are (1+t)/2 and (1−t)/2. Apply affinity to every j and p on the same chord. The center itself uses any opposing pair. |
| ResponseHull.Test on World.P | Use World.prod, actual weighted sums and convexHull. Prove least via convexHull_min and the ordinary convex binary closure criterion. World.val_joint, condR_prod, val_compl, val_one and Plain.keeps give the response identities. These laws still need native terms. The implication from the laws to list equivalence is checked. |
| Dimension two | Take the two components of Exact.dir in a basis of W.V0. Every composite response is a linear functional of x before normalization since the contact and the ready input are fixed. Expand x=c+dir x. This is Data.shape2, still to be instantiated. |
| Dimension three | CellsTwo.blank_everywhere, two_or_three and CellsCoord.exists_coord use Common and a strong link here. Coord.sharp_pt gives three unit poles and Coord.val_e gives the six exact half probabilities. This step in Native.lean needs actual elaboration. |

No R6, local tomography, CountAlike, NoCovert or downstream qubit representation is used in the argument. Importing CellsTwo also makes later theorems available in the environment. An eventual native proof needs a dependency audit of the *term*, including its Data construction. The standalone proofs import only the indicated Std dependencies. A complete native check would have to construct Data for each Common and close the final statement without extra arguments.

The standard CI Mathlib build targets the existing OIBridge library. It does not build a new module in this separate research directory. No built Mathlib or OIBridge object cache was present in the local project. Full Mathlib builds belong in CI under §A.40. No special launch or change to the existing build target was made. With a built, pinned project the optional command from the finite-access directory is `python3 -IB replay.py --native`. Even if that succeeds it tests only the candidate conditional adapter.

## 3. Discrimination and a channel obstruction

[Witness.lean](Witness.lean) proves the classical bit bound with arbitrary message biases and stochastic decoders, and the single-qubit inequality for real Bloch coordinates. Write the first binary observable as d I + m·σ with length t and |d|+t≤1, and the second as e I + n·σ. The second bias cancels. For the first two states the two vector contributions are bounded in sum by √8 using Cauchy–Schwarz and the parallelogram law. The remaining contribution d−c·m is between −1 and 1. The weighted variant normalizes the first direction, splits off weight 1−t, and proves the stronger first-four signed bound √8+(4−√8)b, with b the third positive probability. This is the inequality behind [A](../A/REPORT.md). The error transfer is checked for five simultaneous probabilities. Bloch representation from positive operators, averaging over shared variables, the six-entry optimization and physical applicability are analytical. This use of qubit kinematics tests a comparison theory. It has no role in proving the reconstruction criterion.

[Channel.lean](Channel.lean) proves the numerical contradiction in the [single-channel argument](CHANNEL.md). Neither a channel distance formula nor the existence of a quantum-compatible microscopic cell is inferred from the scalar inequalities.
