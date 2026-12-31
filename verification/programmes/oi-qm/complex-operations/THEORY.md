# From two repeatable transformations to a qubit

Research argument for #2116. This is a sufficient condition and a set of controls, not a necessity claim for every reconstruction. It uses ordinary real probabilities until the last change of coordinates. The new arguments are paper proofs. No claim of priority or Lean certification is made.

## 1. What needs to be tested

On a real space, a complex structure is a real linear map J with J² = −I. On a two-dimensional plane a quarter turn A has this property. Its real commutant consists of aI + bA, and the only square roots of −I in that commutant are ±A. But even a classical four-position clock has such a plane. For a uniformly distributed initial position s modulo four use the two contrasts f(s), f(s+1), where f has successive values +1,+1,−1,−1. Advancing s gives the quarter turn. The visible history has a fair next bit given the current one and a determined bit two ticks later, with opposite sign. Thus ordinary memory and an invariant phase plane can coexist in a deterministic finite cycle.

Conversely, the observable probability differences of a quantum bit form a real space of dimension three. No real matrix on it squares to −I, by determinants. The real four-dimensional amplitude space is a different object. Multiplying the amplitude by i is invisible on its own density matrix. Requiring an invariant J on **all observable differences** would exclude the target itself.

A record supplies a second diagnostic. If a binary read followed by preparation of one of two different fixed output states is available, the unconditional output is p(s)r₁ + (1−p(s))r₀. On state differences its linear part K has rank one provided the reading is nonconstant. If J commuted with K it would preserve its real one-dimensional image, which is impossible. This also holds for an ordinary qubit measured and prepared on one axis. The map describes a reduced operation with an available pointer and disposal. Its reversible dilation on system plus pointer is a different map. The argument presumes that K acts on the same space as J.

## 2. An operational sufficient condition

Each of X,Y,Z denotes the mean of a binary ±1 reading on identically prepared copies. Joint readout of the three on one specimen is unnecessary. Let K be the closure of the convex hull of achievable triples. This is a prediction about operational closure. Physical convex mixing and approximation to limits must be justified to interpret every point as attainable.

Assume two repeatable controls A and B. Write XA for X read after A. The following identities must hold on **every** permitted preparation and every reachable continuation with the same calibration, including different histories with the same triple. They are affine relations between experimental means. A fit on a few input states is insufficient.

- X and Z each have supremum 1. All three contrasts lie in [−1,1].
- XA = Y, YA = −X, ZA = Z.
- YB = U, UB = −Y, WB = W, where U = aX + bZ and W = cX + dZ, for fixed real coefficients with ab ≠ 0 and ad − bc ≠ 0.

Here UB means aXB + bZB, and WB is interpreted in the same way. The last pair U,W only specifies linear combinations. No Euclidean angle, complex amplitude, spherical state set, continuous control or probability formula is assumed. However these are **strong exact closure and control hypotheses**. They already demand a shared three-coordinate response to arbitrary repetitions. For a full single-cell inference also require that the three readings determine all operational distinctions of that cell.

**Claim.** K is the Euclidean unit ball in the stated coordinates. Necessarily a² + b² = 1 and ac + bd = 0. The closure of the two controls on K is the full rotation group. Rotating a sharp binary reading yields the qubit projective probabilities. Extra variables accessible by other tests remain possible without the completeness assumption.

### Proof

1. X,Y are linearly independent as functions on preparations. Otherwise A would act on their nonzero span as a real scalar squaring to −1. Z is nonzero and fixed by A, hence independent of that plane. Thus the triples span three dimensions. Both induced matrices have fourth power identity, so their positive words include their inverses on triples and preserve K in both directions.
2. The group is bounded since it sends three independent triples into a bounded cube. Its inverses have the same property. Its closure is a compact group. Average any positive inner product over this group on the dual space of linear readings. The quarter turns imply X and Y are perpendicular of equal length, Z is perpendicular to both, U and Y have equal length, and W is perpendicular to both U and Y.
3. In this metric both controls are proper quarter turns. Their fixed axes Z and W are distinct since b is nonzero and U is perpendicular to W. They are nonperpendicular since a is nonzero, U has a nonzero X component and W is in the X,Z plane. The closed subgroup classification in [Olive, §3](https://msp.org/memocs/2019/7-3/memocs-v7-n3-p01-p.pdf) now forces SO(3). An axis-preserving subgroup has only one possible fourfold axis. Tetrahedral and icosahedral rotations have no elements of order four. The cube has only mutually perpendicular fourfold axes. This exhausts the proper closed possibilities.
4. In the dual metric on triples, K contains the full orbit of a point of maximum radius, hence the sphere at that radius. Convexity fills the ball and maximality excludes anything outside. The maximum of a linear reading is the radius times its dual length. X and Z both reach 1 in the closure, so their dual lengths coincide. Y has that length too. In the given coordinates K is exactly the unit ball, and the norm and orthogonality equations for U,W give the claimed coefficients.

For a direct check at a = 3/5, b = 4/5, W = −bX+aZ, two successive half turns A² then B² rotate the X,Z plane with cosine 2a²−1 = −7/25. Its angle cannot be a rational multiple of π. Otherwise twice the cosine would be a rational algebraic integer and hence integral. Powers are dense around the Y axis. Conjugating by A gives rotations around another perpendicular axis, which generate SO(3).

### Operational meaning

For r = (x,y,z), put

$$
\rho(r)=\frac12\begin{pmatrix}1+z&x-iy\\x+iy&1-z\end{pmatrix}.
$$

The eigenvalues are (1 ± ‖r‖)/2. This identifies K exactly with the complex two-level density matrices. For a unit vector n, the rotated binary yes probability is (1+n·r)/2 = tr[ρ(n)ρ(r)]. This follows from the contrast calibration and rotations. General affine effects bounded between zero and one on the ball are represented by qubit effects. All binary ones can be obtained in the closure with classical random postprocessing of projective readings. No instrument or returned state follows from the effect alone. Complex coordinates are a faithful representation, not evidence that microscopic variables are complex. Opposite orientation conventions remain possible.

### Controls that prevent overstatement

- **Perpendicular axes.** Take U = Z, W = X. The six classical labels ±e₁, ±e₂, ±e₃ are permuted by both rotations. Their mixtures give the octahedron. A Z observation writes the sign on the Z vertices and a fair coin otherwise into a blank bit by XOR. Retaining the coin makes the operation reversible. The triple predicts the specified rotated single readings. A longer diary could distinguish mixtures. Already the single-reading shape misses the sphere. This is a concrete failure when a = 0.
- **Only finitely many tests.** For any fixed depth, precompute a table of the allowed preparation and setting histories and sample the appropriate conditional probabilities using a random seed or a distribution over finite response trees. Keeping the path allows reversible extensions on the finite horizon. This costs growing resources and may require specially prepared weights, as in Main §3.4. No finite collection of tests establishes the all-history identities.
- **Other degrees of freedom.** Appending a readable label untouched by A and B preserves these three statistics and defeats a claim of complete single-system tomography. Even a complete single ball permits composites restricted to convex mixtures of products with local controls only. In that case the reversible two-cell interaction used below is absent.

## 3. A reversible record as the link to composition

Here is a separate **conditional corollary**. The local conclusion alone does not determine how systems combine.

Assume a consistent family of finite composites of identical cells. Product preparations, independent local rotations, product readings, relabelling, adjoining blank cells and discarding are allowed. Probabilities are affine and no-signalling for separated local tests. Joint states are determined by product readings (local tomography). Operations extend consistently with idle spectators, including on arbitrary pairs, and the finite-dimensional state sets and reversible action are taken in operational closure. The local triples must now be complete. Local rotations act by their usual tensor extensions, with a common choice of coordinates for identical cells. On the probabilities of all joint tests a reversible two-cell contact T and its inverse are available.

**Record test.** Hold the second input fixed. Two first-cell inputs related by a local rotation give outputs that differ in *both* marginal states. Retaining a readable distinction on the first cell while writing some distinction to the second suffices. No perfect copy, particular entangled output or continuous tuning of T is required.

**Why this produces a continuous interaction in the closure.** Let L be the local rotation group SO(3) × SO(3). It acts faithfully on two-cell product data. The conjugate T L T⁻¹ is connected and contains the identity, so is inside the identity component of the closed reversible group. If it were contained in L it would equal L, by dimension and connectedness. Conjugation would act by an automorphism of L. The two simple ideals of its Lie algebra must be permuted, so a rotation of the first input becomes a rotation of just one output. Such a rotation cannot change both marginals. This contradicts the record test. Thus the identity component contains a nonlocal continuous action even if the given T is a discrete gate. This argument needs the inverse on the **joint operational state**, not merely a formally reversible microscopic law. A reduced pointer reset is insufficient.

**Published step.** Apply [de la Torre, Masanes, Short and Müller, Theorems 1 and 2](https://arxiv.org/pdf/1110.5482). Local tomography identifies the real span with Hermitian coordinates using product readings, without assuming positivity on entangled projectors. The identity component acts linearly on the unnormalised span, contains all local rotations and gives legitimate probabilities on product preparations and product tests. These are the group inputs to Theorem 1. For two cells its alternatives include a partially transposed entangling action. The argument of Theorem 2 uses identical extension to arbitrary pairs and a third cell to rule out that alternative. Entangling actions and local rotations then generate all unitary conjugations in closure. With convex preparation, ancillas, measurements and discard, their construction gives quantum states, measurements and channels. Consistency with spectators excludes non-completely-positive extensions.

The contribution of this argument is the proposed operational route to those inputs. The classification step belongs to the cited authors. No independent reproof of their classification is claimed. If arbitrarily accurate limits cost unbounded time, only the closure statement follows. A single isolated pair does not supply the three-cell consistency step.

**Relation to Main §3.2.** This route spends strong assumptions on rotation control, tomography and spectator consistency. Main derives a form of tomography from other premises. Neither set is shown weaker overall. This argument does not derive R1–R6, a Bell mechanism or the required preparation and control resources from OI.
