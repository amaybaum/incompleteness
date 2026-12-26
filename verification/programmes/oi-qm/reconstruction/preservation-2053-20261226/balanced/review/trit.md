# Independent check of the trit classification

26 December 2026 UTC. Non-author source and arithmetic review for the coordinator. I read the blinding scope, authorization and plan pages 12–13, the seven new trit files through Normalize, Promote and all three effect files, and traced the relevant inherited definitions and proof interfaces. I used the three authorized historical accounts as the comparison standard. I did no Lean run, kernel replay, literature search, empirical work or external check. The arithmetic program is my own.

**Verdict.** Retain the equivalence, family-wide disjunction, overlap and two maximal families with the stated hypotheses. I found no mathematical counterexample or missing operator or event hypothesis in the assembled implication. Clean build, axiom inventory, kernel checks and owner verification remain separate. The inherited proofs of polynomial necessity and of polynomial sufficiency for Gram matrices deserve explicit attribution.

    pass(S) ↔ raw(S) ↔ (S ⊆ O or S ⊆ Q).

Here O is the unit-mass entrywise nonnegative class. Q is the unit-mass Gram class, equivalently unit mass with 3S₂ ≤ 1 and S₃ ≤ 3L. S₂ and S₃ sum the second and third powers of the nine entries. L sums the twelve line products.

## What is quantified

The wire field is Fin 3. The table field R is linearly ordered, with the indicated Lean.Grind field and ordered-ring structure. The final theorems use Distill.Arch (positive multiples by natural numbers exceed any prescribed bound), square roots of nonnegative scalars and a fixed r with r² = 3. These assumptions have the usual real interpretation. The source is parametric and uses pairs over R as complex scalars. It does not instantiate a particular Lean real or complex library. The numerical tests below are exact calculations within the real interpretation.

Both pass and allPass include unit mass for each member. The family is an arbitrary predicate on tables, with equality of tables deciding whether the two roles are distinct. Empty families and singleton families cause no problem. Supply enumerates **nonempty** finite input lists by binary trees. Each occurrence contributes a new factor in the joint weight, even for equal labels. An empty product would have its sole event of weight one by convention. It is outside Supply.

I compared invited, Finish.code, the node actions, the masks and the mixed expansion. A homogeneous tree starts from a two-copy difference with one skip or a three-copy difference with x and y sums zero on different wires. An X step fixes right minus left x and retains left x and the sum of y. Y exchanges the roles. Readout seals a retained coordinate or compares to a fresh last copy. The earlier masks remain in the tails through extend and merge. The mixed tree uses 3nm copies before the last probe, n-way X then m-way Y at zero differences, identity at width one, n,m positive. The last two marks are probe minus retained x and probe plus retained y, with all offsets. The reverse order is a separate test. Fixing both coordinates of an open marginal is algebraic. It does not authorize a double mark, erased history or normalization by prefix mass.

## Operator and event reconstruction

With h = 1/2 and ω = (−1 + ir)/2, the atom at (x,y) has entry ω^((i−j)y) when i+j=2x, zero otherwise. Each diagonal selects x=i. For example (1,2) uses row 0 and exponents 0,2,1. The imaginary part of twice this mixed entry is r(w₀₂−w₀₁). Thus ProductState.twice has the required convention ρ = B/2 for B = Wigner.matrix. Reversing r conjugates the entire construction. The explicit reversed entries show Hermiticity. The trace, trace of the square and determinant of B are respectively 2, 12S₂ and 8(3L−S₃) at mass one. Join.lines counts the three lines of each of the four directions exactly once.

For t = tr B, E = t²−tr(B²), d = det B and P = B²−tB, the inherited Factor identity reads

    (tE+2d)B = 2PP* + E BB* + 2td I.

The two polynomial tests give E,d ≥ 0. If the coefficient is positive, divide the finite Gram sum by it, using scalar square roots. Otherwise E=d=0 since t=2, and every row of P has squared norm zero. Hence tB=BB* handles the singular case. Op.promote invokes exactly Factor.positive. No spectral premises from Wigner.criterion are needed.

In the usual complex interpretation Gram gives a sum of squared moduli on every vector. Conversely a positive semidefinite Hermitian matrix with positive diagonal entry a has a column c there. Subtract cc*/a. The remainder has that row and column zero and stays positive semidefinite, as seen by testing the original quadratic form with the pivot coordinate chosen to cancel the pivot component. Recurse in smaller dimension. If all diagonal entries vanish, testing pairs of basis vectors with coefficients ±1 and ±i forces every off-diagonal entry to vanish. This supplies the written Gram correspondence, including zero. Scaling by 2 or 1/2 preserves it.

The layout tensor atom has support i+j=2x and exponent (i−j)·y. Transport.trans obtains additivity from duality and inverse actions on basis vectors. Permuting ket indices by G pulls matrix entries back by G⁻¹ on both indices. Duality then gives y ↦ G⁻ᵀy. Arrays.adj, back and asSplit recover the inverses Hᵀ and Gᵀ from the two array identities. Split.valid gives the return direction. Thus the proof covers every allowed array, with no extra realizability premise.

The X contraction takes a diagonal block. Skip sums all three diagonal blocks. The Y contraction uses the row ω^(−ju)/r on the left and its conjugate on the right. The three pairs u+v=2x have u−v running once over the field. The resulting sum is 3/r² for y=j and zero otherwise. Each map takes a pure outer product to an outer product or sum of them, with arbitrary remaining tensor indices. Reassociation and composition handle every mask. Measure.detect takes the real diagonal on the final unit index. ProductState.evaluate distributes this real-linear functional after transport over the fresh product, identifying its value on the density with the signed fibre. The equality is used inside Assembly.quantum. The formal interface is a positive linear functional evaluated on atoms, with the computational, Fourier and identity interpretations given by its construction.

RecordDistribution.mass keeps each mark kind fixed, counts a skip once and ranges over three values on each read wire. fixed proves the pointwise partition, exchange commutes the finite sums and Supply.total_one gives normalized. This holds even for signed inputs. Nonnegativity from the appropriate family supplies the probability interpretation and the upper bound one. There is no normalization over incompatible choices of read axes or over unrelated invited experiments.

## Checking the logic

FibreTest.necessary goes through pure_iff and cross_iff. The homogeneous argument expands generated expressions into nonnegative sums of finite tree records and absorbs internal rolls into offsets. No preparation of a formal sum is required. Suppose a member v has a negative cell. By the singleton result any member w outside the polynomial class must be ordinary. Then the nonnegative residual identity forces S₃>3L for w. Its triple centre S₃ exceeds one third of its mass S₃+6L. The inherited growth and comparison bounds give finite positive agreement widths at which an offset exposing a negative cell of v fails. These two members are distinct. This confirms the role of the ordered mixed test and the family-wide quantifier. I used the inherited growth results at their stated interfaces.

Ordinary products pass termwise. Gram products pass by the effect proof above. Restriction follows by inspecting labels, including the final probe. The converse Gram-to-polynomial step in polyEq is sound. Apply polynomial necessity to the entire passing Gram family. It contains the signed polynomial witness by promotion, so the ordinary alternative is impossible. This argument does not use the desired converse as an input. Decision discharges the auxiliary effects assumption with Measure.detect. It never assumes Tests.formulas or an event compiler as a new premise.

A uniform x=0 row lies in both classes. A point belongs only to the ordinary class. The table (1−3δ₀₀)/6 belongs only to the Gram class. Consequently an accepted family lies inside one of two accepted, incomparable families. This proves maximality by inclusion for any predicate between allPass and pass in the directions stated in maximal_families. The hypotheses are inhabited by pass and allPass themselves and by raw via raw_iff. Equality of passing families does not imply that every arbitrary record has a tree of the same width.

## Independent adversarial checks

I ran `python3 meter.py other tcritic python3 check/trit_critic.py`. Launch 175045740366-tcritic exited 0, consuming 0.14992 other CPU seconds. The program uses Eisenstein integers and fractions. It constructs tables by inverse Fourier transform of the kets (1,2,ω) and (1,0,1+ω), each normalized by its own norm. The signed numerators in row order are (−1,5,−1,3,3,6,5,−1,−1) over 18 and (1,1,1,1,−2,1,1,1,1) over 6. It checks the forward matrices against the outer products and evaluates the determinant by permutations against the twelve unordered zero-sum triples. The two pure cases, origin point, uniform line and signed full-rank table (twice the first numerator plus one in every cell, divided by 45) have determinants 0, 0, −1, 0 and 13/3375.

All 48 invertible two-wire arrays times all 49 masks agreed exactly with ket permutation followed by partial Fourier amplitudes and summing squared moduli over skipped positions. The 2,352 cases included 528 zeros. Every fixed-axis distribution summed to one. Reversing only the Fourier bra sign changed 960 results. Using G⁻¹ in place of G⁻ᵀ changed 748. No two-wire mask on any such array had the same set of assignments as the prohibited reuse x₂−x₁=0 and y₂=0.

For the point and the shifted signed table, enumerating all 6,561 four-pair words in each order with n=m=1 gave −1/3 and zero respectively for the two earlier sums zero and comparison offsets (1,1). The reverse zero prefix contributes zero at every final offset.

A separate written control tests freshness. Let C be the equal mixture of the point at (1,0) and (1−3δ₀₀)/6. Its numerator over 12 is (−2,1,1,7,1,1,1,1,1). For the unrestricted two-wire comparison x₂−x₁=1 and y₂+y₁=0, independent copies give (−12+9+0)/144 = −1/48. A shared fair coin choosing two points or two signed copies gives (0+3/36)/2 = 1/24 with the same individual marginals. This particular comparison is a raw split. It illustrates why stationary marginals cannot replace the stipulated fresh products.

No physical source, simultaneous hidden-cell readout, feasible detection cost, selection of the quantum family, originality or owner acceptance follows from these checks.
