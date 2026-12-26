# #2037 / #2049 • One unlike input suffices

26 December 2026 UTC. B2, with B1 as the closure challenge. The quantifiers below concern mathematical records on fresh products. Nothing here physically selects an input, supplies a split device, or chooses between the two state spaces.

## Decision

Take a family S of real, unit-mass tables W on F₃². Its members may be signed. A split operation sends x to Gx and y to G⁻ᵀy for invertible G over F₃. An atomic record fixes x on some outputs and y on disjoint outputs and sums the input product over that fibre. O denotes ordinary entrywise nonnegative tables, Q positive semidefinite qutrit operators in the accepted Wigner convention.

The following fixed, smaller set of inequalities gives exactly the same classification as all split records.

1. **Homogeneous tests.** For each W, take fresh copies of W alone. One may use all homogeneous split records. It already suffices to use the explicit trees described below.
2. **Mixed tests.** For each ordered pair of distinct members W,v and all positive integers n,m, take 3nm independent W inputs and one independent v. In each triple record both sums zero on separate wires, retaining (x₁−x₂, y₂−y₁). In each of m groups of n retained wires record all x differences to the first as zero and retain the first x and sum of y. Join these m outputs by the dual y agreement, retaining the sum of x and first y. For the resulting wire u and the one fresh v, record xᵥ−xᵤ=i and yᵥ+yᵤ=j for every i,j in F₃. Count the whole prescribed record, including its earlier readings. The mixed component ends there.

**Theorem.** All these weights are nonnegative if and only if S is contained in O or S is contained in Q. They remain the two maximal families. In particular, an inconsistency always has a finite witness with a single input species or the displayed 3nm-to-one pattern. The choice of which table to examine in the proof does not make sign an input to the menu.

There is no mixed filter, pair seed, balanced iteration or second probe. One mixed trial has 3nm+1 inputs and as many one-coordinate readings, comprising 2nm in triples, m(n−1) and m−1 in agreements, and two at comparison. It takes nm triple contacts, nm−1 binary agreement contacts and one final binary comparison. Width one for an agreement is the identity. There is no division by a record weight, including zero.

## Proof

For the singleton {W}, the archived signed argument gives W in O or Q. For the small homogeneous menu, the new expansion below supplies every scalar hypothesis of Generated.all_products on that singleton. This step retains the two seeds and the full signed argument. In particular a positive determinant alone would be insufficient here.

Suppose S contains v with v(i,j)<0 and W outside Q. These members are distinct because W must be ordinary. Write Sₖ for the sum of kth powers of the nine entries of W, and L for the sum of the twelve products on affine lines. In the accepted convention Q is characterised by 3S₂≤1 and S₃≤3L. The archived derivation uses trace one, tr(ρ²)=3S₂ and det(ρ)=3L−S₃. In particular det(tI+ρ)>0 for t>0 under both inequalities, excluding any negative eigenvalue.

For any table of mass M the exact identity is

    M³ − 3 M S₂ + 2 S₃ − 6 L = 6 R,

where R sums the products on unordered noncollinear triples of distinct cells. Expanding M³ cancels all terms with repeated indices and leaves each distinct triple six times. Subtracting 6L deletes precisely the lines. For W ordinary, M=1 and R≥0. Thus 1−3S₂ = 2(3L−S₃)+6R. If S₃≤3L, the square inequality follows, contradicting W outside Q. So S₃>3L. This use of ordinariness is essential.

The triple seed U at (x,y) sums W(a,b) W(a+x,b−y) W(a−x,b+y) over a,b. It is ordinary and centrally symmetric. Its centre is S₃ and its mass F₀ is S₃+6L. We have 3U(0,0)>F₀. With central row (p,q,q) and common outer row mass A this is A<p−q.

Apply the **general** archived Join.ready and Distill.distill estimates. No uniformity of the outer rows is required. For every K≥3 there are finite positive n,m such that the agreed table u is ordinary, has mass F>0, and K(F−u(0,0))≤3F. Put d=−v(i,j)>0 and choose V≥max|v|. For K>3(V+d)/d the final record satisfies

    Σₓᵧ u(x,y) v(i+x,j−y) ≤ −dF + (V+d)(F−u(0,0)) < 0.

This contradicts mixed passing. The growth estimate compares error to total mass here. Using a bound for a special smoothed table with flat outer rows would leave a gap. Reduced.detect uses the checked general estimate and SplitCompare.impossible. Hence either all entries are nonnegative or every member lies in Q.

For sufficiency every admitted record is split, as verified below. In O products are nonnegative termwise. In Q use ρᵢⱼ = Σᵧ W((i+j)/2,y) ω^((i−j)y), ω=exp(2πi/3). Products give tensor products. The split change of variables is basis permutation by G, preserving (i−j)·y. Fixing x gives a computational projector, fixing y the projector on (ω^(jy)/√3) indexed by j, by character orthogonality. Other outputs contribute identities. The effect is positive on the positive product. This also gives the converse for every intermediate menu between the stated tests and all split records. The point and signed examples below prove incomparability. The classification then forces any passing enlargement of either whole family to equal it.

## Which homogeneous records are actually required?

In one tree all leaves in this part use the same W. A pair seed D consumes two fresh copies and retains (x₁−x₂,y₂−y₁), discarding the other output. A triple seed T consumes three fresh copies and uses the two recorded sums and retained differences described above. Combine two independently formed open trees by a binary X agreement at any prescribed difference, or its Y dual. Retain one wire. Close the tree by a single x or y reading, or compare it to one fresh W with arbitrary terminal offsets. Trees are finite. Wires that were discarded or measured never feed the next node.

For explicit matrices the following entries give the rows of G and H=G⁻ᵀ. Output order is the row order in each column.

| Node | G | H | Read, retain |
|---|---|---|---|
| D | (1,−1), (−1,−1) | (−1,1), (1,1) | Retain first. Second unread |
| T | (1,1,1), (0,0,1), (1,−1,0) | (−1,−1,0), (1,1,1), (−1,1,0) | Read first x and second y as zero. Retain third |
| X | (1,0), (−1,1) | (1,1), (0,1) | Read second x at s. Retain first |
| Y | (1,1), (0,1) | (1,0), (−1,1) | Read second y at s. Retain first |
| comparison, branch first | (−1,1), (1,0) | (0,1), (1,1) | Read first x at i and second y at j |

Each pair satisfies GHᵀ=I. For D, at retained (x,y) the second input ranges freely over (a,b) and the first equals (a+x,b−y). T has the additional third input (a−x,b+y) from the two zero sums. X gives Σ_z u(x,z) v(x+s,y−z), with the analogous coordinate-reversed formula for Y. Turn in the Lean representation only reindexes a grid to express the dual formula. For comparison the two fibre constraints give exactly the displayed scalar. Unread output coordinates are summed.

Inductively each subtree implements its retained grid by summing the product on earlier prescribed readings with the retained coordinates fixed. Take the direct sum of the child matrices on concatenated lists, then extend the next node by identity on every earlier dropped wire. Invertibility and the inverse-transpose relation persist because (G₂G₁)⁻ᵀ=G₂⁻ᵀG₁⁻ᵀ. The earlier readings remain on distinct dropped positions. Summing the retained pairs subject to the new equations gives the stated convolution or terminal value by finite distributivity. Thus the complete tree is a single allowed split record. This paragraph is a written correspondence for arbitrary lengths. Lean proves up to the explicit tree formulas, without an arbitrary-size global matrix compiler.

For the bridge from the archived algebra, Branches expands every Generated.Output and Generated.Result. A filter contributes five summands with coefficients `nm`, e, f, f and 1 when both middle parameters are present, counting the two shifted versions separately. More precisely the five terms have widths 1,2,2,2,3 and shifts 0,0,+1,−1,0. Here the name `nm` denotes the archived nonnegative norm coefficient, unrelated to the product of the agreement widths. Every tensor occurrence of a sum expands separately, so the same formal grid used twice has independent input occurrences with possibly different widths. A balanced reading is written as the y=1 mass of the X join of three independently occurring copies with cyclic row indices 0,1,2. This identity is used before expansion.

For pull(u,a,b)(x,y)=u(x+a,y+b), an X agreement of two pulled grids with shifts (a,b),(c,d) becomes an X agreement at c−a, followed by pull at (a,b+d). The Y rule exchanges roles. Terminal comparison offsets become (i−a,j+b). Records.offsets and Records.compile eliminate every internal shift in favour of these actual reading values. No intermediate signed grid, positive combination, or rescaling is claimed to be physically prepared. The negative scalar implication only extracts a negative leaf.

## Closure and strictness

**B1 fails as an unrestricted gate restriction.** If both outputs of the X shear are freely usable, squaring it supplies the opposite sign over F₃. Arbitrary placements give row additions. The product of upper(+1), lower(−1), upper(+1) gives a signed swap. Squaring gives a paired sign flip. Gaussian elimination then supplies SL, and a transposition supplies determinant −1. For dimension at least two, including permutations thus recovers all GL and its required dual action. In one dimension a sign merely relabels outcomes, or a paired flip can use an idle spare. With free stacking of singleton sources and subsequent unrestricted wiring one recovers all input lists as well.

**B2 is strict at the level of labelled input occurrences and split records.** The mixed component is a closed experiment, with one species on all the open subtrees and a fresh second species entering only in the terminal comparison. Independently completed experiments can be stacked, relabelled, repeated and their outcomes ignored or pooled. Enlarging the single-species part to all split records and allowing every outcome of each mixed apparatus still leaves a proper menu. This assertion concerns raw record fibres, prior to substituting numerical values for the tables.

To see this, designate three occurrences of three distinct labels. The full menu includes x₁=x₂=x₃ and y₁+y₂+y₃=0. Use x rows e₁,e₂−e₁,e₃−e₁, and read the latter two and the first dual row. This is a nonempty event. Even with spare, unrestricted raw coordinates, no nonempty product of allowed block atoms is contained in its cylinder. At least two blocks meet the designated occurrences, since each block uses at most two labels. Varying one block alone forces every designated x in it to be fixed and the sum of its designated y values to be fixed. For split constraints Ax=a, By=b, any fixed linear form belongs to the corresponding row span by annihilating its kernel. Those two spans are orthogonal. A designated x unit row has dot product one with the indicated y sum, a contradiction. Unions and nonnegative combinations cannot restore the missing event because each contributing nonempty atom would have to be contained in it. Fixed branches of a finite choice among subsequent fresh, disjoint completed blocks obey the same test.

The strict distinction concerns allowed record formulas. The passing sets coincide. Possible equalities among numerical functionals on repeated identical tables remain outside this argument. Free insertion of open wires from other blocks, preprocessed unlike probes or arbitrary mixtures made available as new singleton sources changes the menu. The restriction to closed experiments matters. The source family is arbitrary, including families of two elements without convex closure.

## Sharp control in one direction

Let P be the origin point and V_z(a)=(1−3·1[a=z])/6 for any z=(r,s). Both tables have unit mass. P is ordinary and violates the square bound. V_z has one entry −1/3 and eight entries 1/6. At z=0 its operator is the projector on (0,1,−1)/√2. Translating to (r,s) permutes the basis indices by r and conjugates by the diagonal entries ω^(is). Thus V_z belongs to Q. All homogeneous split measurements, including all their outcomes, pass separately for both inputs. A uniform x=0 line belongs to both O and Q.

For the ordered pair P,V_z, each P triple retains a point at zero. All agreements with zero offsets preserve this point. Therefore the terminal nine weights are precisely V_z(i,j) at every positive n,m. In the reverse order the zero-prefix triple of V_z is the zero grid. Every specified reverse weight vanishes.

The reverse apparatus even passes **all other prefix outcomes**. In one triple let h be the two recorded sums, and put d=(x,−y) for the retained differences. At the fixed h,d its weight times 216 is

    Σ_a (1−3·1[a+d=z])(1−3·1[a=z])(1−3·1[a−d+h=z]).

The constant and linear parts cancel. Each coincidence of two marked values of a contributes 9. A threefold coincidence subtracts 27. The three possible pair coincidences require d=0, d=h, d=−h respectively. For h=0 all terms cancel. For h≠0 the three choices are distinct, giving weight 9/216 on the corresponding reflected line and zero elsewhere. All later operations are ordinary fibre sums of nonnegative inputs, including the fresh point. This proves the reverse claim for any widths, any earlier differences, any final values and any unions of those complete outcomes. In the forward apparatus every nonprescribed prefix has weight zero because the P inputs are points.

Consequently the two-element family {P,V_z} passes all homogeneous tests and all mixed tests with the reverse assignment of roles, even after closing those tests under independent repetition and pooling. It fails the forward test already at n=m=1, weight −1/3 on four inputs. Each **directed role choice** therefore matters in this package. This control does not imply that every other possible mixed apparatus must use both directions.

Each of the nine offsets matters if one compares only the individual scalar inequalities. Omitting the forward z inequality at **all** widths, together with any tests that would implicitly restore its sign, leaves this example passing the other scalar inequalities. Dropping one width would not suffice. This is a logical deletion test only. If arbitrary unions involving the omitted atom remain available, pooling it with one positive forward outcome gives −1/6. A complete measurement can also expose the negative atom by normalisation. No physical minimality of individual readouts is claimed.

## Exact checks

The integer audit primitive.py is separate from the Lean proof. Its last output is logs/primitive.02.log. The first run and input snapshot remain in logs and attempts. The second run keeps the first tests, expands the complete-prefix control and replaces the illustrative 13-input example whose triple collapsed to a point with a nontrivial line-supported triple. Neither run is a search for a cutoff.

* Checked the five node dualities. For every z and both role assignments, direct enumeration uses all 6,561 words on four trit pairs. Of these 5,832 miss the prescribed triple sums and each of the nine remaining offset fibres contains 81 words. The complete 81 outcomes comprise 57 zeros and 24 values 9/216 in reverse, 72 zeros, eight values 1/6 and one −2/6 forward. No conditional denominator is used.
* Reproduced the archived nested sixteen products in numerator units. Use the row-major W=(5,0,0,1,1,−1,1,−1,1)/7. Combine widths and y shifts (1,0),(2,1),(2,−1),(3,0) with coefficients 4,2,2,1 on integer numerator grids. On two independent copies of the combination take Y₂ then compare to V₀ at (0,0). For lengths k,m and shifts s,t, hold x fixed inside each block, set the probe x to the sum of those x values, and require the y sums S+s=T+t=−yᵥ. Literal fibre sums and the nested calculation agree. Contributions by width 3 through 7 are −512, 256, −3352, 3280, −33728, totalling −34056. A term at width d has raw denominator 6·7^(d−1). Rescaling the total by 1/(6·7⁶) corresponds to a positive weighting of the actual records. This inherited bare-input example checks the translation algebra. It is not a mixed B2 test.
* In a second sixteen-term check wholly inside the homogeneous grammar use 49·D(W) before filtering, so the norm coefficient is 256 in those numerator units. Choose e=0,f=2 on this scaled grid. Equivalently use e=0,f=2/49 on D(W) and compensate the common cubic factor afterwards. Use two independent filtered occurrences in Y₂, final width-one agreements, and compare against one fresh W at the origin. Direct sums after enumerating each D fibre agree with the nested value. Contributions by original widths 5,7,9,11,13 in numerator units are 439156736, 14528512, 2384298688, −104992848, 4440623421, totalling 7173614509. With D scaled by 49 the final scalar divides by 7 for W. A positive sum can conceal negative records.
* In a mixed check use W=(5,1,0,0,2,0,0,0,1)/9, V at (2,1), n=m=2. The 13-input comparison at (2,1) has weight −662681250/1694577218886. Direct equations on four T fibres agree with the two-wire composition at all offsets. W has 1−3S₂=−4/27, determinant −35/243, R=17/729.
* The inherited signed two-negative example (1730,−742,−742,1215,−21,−21,2039,1421,1421)/6300 has determinant 51/500000>0, yet 1−3S₂=−203/5000 and R=−10201/1500000. It defeats extension of the ordinary determinant shortcut to general signed singleton tests.

## Physical interpretation and limits

Independent repetitions, prescribed contacts, actual records and their later use all require physical evidence. The common-coin control remains decisive. If a single coin selects a whole block of points or a whole block of signed Q tables, every test is a convex combination of two homogeneous passing laws. The equal mixture of the point at (1,0) and V₀ as a one-cell marginal has centre −1/6 and S₂=5/12. It lies outside both families. Stationary marginals alone do not justify product weights. A fresh independent choice per copy is a different joint law.

As a classical challenge, consider retention through a read followed by another compatible read at the same cost. An ordinary trit pair can be copied reversibly by two modular additions into two supplied blank trits, leaving the pair in place for a further read with the same fresh resources. This benchmark admits the ordinary-only point and the overlap line. It gives no such direct interpretation to the signed cell values of V_z. V_z already passes the stipulated split tests, yet its physical implementation, possible recovery and alternative ordinary representations remain unexamined. Thus stable use alone has not selected Q. The supplied classical arithmetic serves only as a logical control.

There is no fixed detection width for all signed inputs. The archived result gives a different example at each cutoff passing even the larger full menu up to that width. Its earlier upper widths, the W50 failed zero-offset and corrected 1,891-input shifted test with magnitude below 10⁻⁶³⁷ are retained as scoped controls. The T followed by X and comparison on equal inputs is also a homogeneous tree here. An arbitrarily small negative mathematical weight signals an inconsistency and cannot be measured as an event frequency. There is no new experimental resource estimate, selection principle or priority claim.
